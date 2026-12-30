import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart' show MethodChannel;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart'
    show
        Supabase,
        RealtimeChannel,
        PostgresChangeEvent,
        PostgresChangeFilter,
        PostgresChangeFilterType;

import '../repositories/message_repository.dart';

class Inbox extends ChangeNotifier {
  Inbox(this.repo);
  final MessageRepository repo;
  static const _bridge = MethodChannel('portal/messages');
  static const _storage = FlutterSecureStorage();
  String get key => 'messages.v1.${repo.sender}';
  Timer? timer;
  RealtimeChannel? channel;
  bool closed = false,
      fetching = false,
      again = false,
      loaded = false,
      failed = false;
  Map<int, String> names = {};
  String name(RecordData row) =>
      names[row['sender_id']] ?? row['person']?['username'] ?? 'Mesaj';
  int? viewing;
  int notified = 0;
  List<RecordData> rows = [];
  Map<String, dynamic> seen = {};
  int count([int? peer]) => rows
      .where(
        (m) =>
            (peer == null || m['sender_id'] == peer) &&
            m['id'] > (seen['${m['sender_id']}'] ?? 0),
      )
      .length;
  RecordData? latest(int peer) =>
      rows.where((m) => m['sender_id'] == peer).firstOrNull;
  List<RecordData> get threads =>
      {for (final row in rows.reversed) row['sender_id']: row}.values.toList()
        ..sort((a, b) => (b['id'] as int).compareTo(a['id']));
  Future<bool> native(String method) async {
    try {
      return await _bridge.invokeMethod<bool>(method) ?? false;
    } catch (_) {
      return false;
    }
  }

  Future<void> start(VoidCallback open) async {
    try {
      if (Supabase.instance.client.auth.currentSession == null) return;
    } catch (_) {
      return;
    }
    try {
      final data = await _storage.read(key: key);
      if (data != null) seen = jsonDecode(data);
    } catch (_) {}
    if (closed) return;
    _bridge.setMethodCallHandler((call) async {
      if (!closed && call.method == 'inbox') open();
    });
    unawaited(native('permission'));
    if (await native('open') && !closed) open();
    if (closed) return;
    unawaited(fetch());
    timer = Timer.periodic(const Duration(seconds: 7), (_) => fetch());
    try {
      channel = repo.db
          .channel('incoming-${repo.sender}')
          .onPostgresChanges(
            event: PostgresChangeEvent.insert,
            schema: 'public',
            table: 'messages',
            filter: PostgresChangeFilter(
              type: PostgresChangeFilterType.eq,
              column: 'recipient_id',
              value: repo.sender,
            ),
            callback: (_) => fetch(),
          )
          .subscribe();
    } catch (_) {}
  }

  Future<void> fetch() async {
    if (closed) return;
    if (fetching) {
      again = true;
      return;
    }
    fetching = true;
    try {
      final next = await repo.received();
      if (closed) return;
      final id = next.isEmpty ? 0 : next.first['id'] as int;
      final changed =
          !loaded ||
          failed ||
          id != (rows.firstOrNull?['id'] ?? 0) ||
          next.length != rows.length;
      if (!changed) return;
      final initial = !loaded;
      rows = next;
      loaded = true;
      failed = false;
      if ((!initial || seen.containsKey("last")) &&
          id > (initial ? seen["last"] as int : notified) &&
          (rows.first['sender_id'] != viewing ||
              WidgetsBinding.instance.lifecycleState !=
                  AppLifecycleState.resumed) &&
          count() > 0) {
        unawaited(native('show'));
      }
      notified = id;
      seen['last'] = id;
      persist();
      if (count() == 0) unawaited(native('clear'));
      notifyListeners();
    } catch (_) {
      if (!closed && !failed) {
        failed = true;
        notifyListeners();
      }
    } finally {
      fetching = false;
      if (again) {
        again = false;
        unawaited(fetch());
      }
    }
  }

  Future<void> writes = Future.value();
  void read(int peer, int id) {
    if (closed || id <= (seen['$peer'] ?? 0)) return;
    seen['$peer'] = id;
    if (count() == 0) unawaited(native('clear'));
    persist();
    notifyListeners();
  }

  void persist() {
    final value = jsonEncode(seen);
    writes = writes
        .then((_) => _storage.write(key: key, value: value))
        .catchError((Object _) {});
  }

  @override
  void dispose() {
    closed = true;
    timer?.cancel();
    if (channel != null) unawaited(repo.db.removeChannel(channel!));
    _bridge.setMethodCallHandler(null);
    unawaited(native('clear'));
    super.dispose();
  }
}

class MessageBadge extends StatelessWidget {
  const MessageBadge(this.inbox, this.icon, {super.key, this.peer});
  final Inbox inbox;
  final IconData icon;
  final int? peer;
  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: inbox,
    builder: (_, child) {
      final n = inbox.count(peer);
      return Badge(
        isLabelVisible: n > 0,
        label: Text(n > 99 ? '99+' : '$n'),
        child: Icon(icon),
      );
    },
  );
}

Future<void> showInbox(
  BuildContext context,
  Inbox inbox,
  void Function(RecordData) open,
) async {
  unawaited(inbox.fetch());
  final person = await showModalBottomSheet<RecordData>(
    context: context,
    showDragHandle: true,
    builder: (sheet) => SafeArea(
      child: ListenableBuilder(
        listenable: inbox,
        builder: (_, child) {
          final items = inbox.threads.where(
            (r) => inbox.count(r['sender_id']) > 0,
          );
          return ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            children: [
              Text(
                'Bildirimler',
                style: Theme.of(sheet).textTheme.headlineSmall,
              ),
              const SizedBox(height: 14),
              if (inbox.failed)
                TextButton(
                  onPressed: inbox.fetch,
                  child: const Text('Mesajlar güncellenemedi. Tekrar dene'),
                )
              else if (!inbox.loaded)
                const LinearProgressIndicator()
              else if (items.isEmpty)
                const Text('Okunmamış mesajın yok.'),
              for (final row in items)
                ListTile(
                  leading: const CircleAvatar(
                    child: Icon(Icons.mark_email_unread_outlined),
                  ),
                  title: Text(inbox.name(row)),
                  subtitle: Text(
                    "${inbox.count(row['sender_id'])} okunmamış mesaj",
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.pop(sheet, <String, dynamic>{
                    'id': row['sender_id'],
                    'username': inbox.name(row),
                  }),
                ),
            ],
          );
        },
      ),
    ),
  );
  if (person != null && context.mounted) open(person);
}

class ConversationPreview extends StatelessWidget {
  const ConversationPreview(this.inbox, this.person, this.open, {super.key});
  final Inbox inbox;
  final RecordData person;
  final VoidCallback open;
  @override
  Widget build(BuildContext context) {
    final id = person['id'];
    final row = inbox.latest(id);
    final n = inbox.count(id);
    final doctor = person['role'] == 'DOCTOR';
    final tint = doctor ? const Color(0xff1658ac) : const Color(0xff10765b);
    final time = row == null ? null : DateTime.parse(row['sent_at']).toLocal();
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        leading: CircleAvatar(
          backgroundColor: tint.withAlpha(24),
          child: Icon(
            doctor ? Icons.medical_services_outlined : Icons.eco_outlined,
            color: tint,
          ),
        ),
        title: Text(
          person['username'],
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontWeight: n > 0 ? FontWeight.w800 : FontWeight.w600,
          ),
        ),
        subtitle: Text(
          row?['content'] ?? (doctor ? 'Doktor' : 'Diyetisyen'),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: n > 0 ? tint : Colors.black54),
        ),
        trailing: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (time != null)
              Text(
                DateUtils.isSameDay(time, DateTime.now())
                    ? TimeOfDay.fromDateTime(time).format(context)
                    : '${time.day}.${time.month}',
                style: const TextStyle(fontSize: 11),
              ),
            if (n > 0)
              Badge(label: Text('$n'))
            else
              const Icon(Icons.chevron_right, size: 18),
          ],
        ),
        onTap: open,
      ),
    );
  }
}
