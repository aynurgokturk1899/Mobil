import 'package:material_ui/material_ui.dart';

import '../../repositories/message_repository.dart';
import '../message_inbox.dart';
import '../visible_refresh.dart';

class PatientMessagesScreen extends StatefulWidget {
  final RecordData expert;
  final MessageRepository messages;
  final Inbox? inbox;
  const PatientMessagesScreen({
    super.key,
    required this.expert,
    required this.messages,
    required this.inbox,
  });
  @override
  State<PatientMessagesScreen> createState() => _ChatState();
}

class _ChatState extends State<PatientMessagesScreen>
    with VisibleRefresh<PatientMessagesScreen>, WidgetsBindingObserver {
  final input = TextEditingController();
  final scroll = ScrollController();
  int get peer => widget.expert['id'];
  String get name => widget.expert['username'];
  late Future<List<RecordData>> history = widget.messages.conversation(peer);
  String? key;
  bool busy = false;
  int last = 0;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    widget.inbox?.viewing = peer;
    last = widget.inbox?.latest(peer)?['id'] ?? 0;
    widget.inbox?.addListener(changed);
    poll(
      () => !busy,
      () => widget.messages.conversation(peer),
      (v) => history = Future.value(v),
    );
  }

  void changed() {
    final id = widget.inbox?.latest(peer)?['id'] ?? 0;
    if (id > last && mounted) {
      last = id;
      refresh();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && mounted) refresh();
  }

  void refresh() {
    invalidateRefresh();
    setState(() {
      history = widget.messages.conversation(peer);
    });
  }

  Future<void> send() async {
    final message = input.text.trim();
    if (busy || message.isEmpty) return;
    setState(() => busy = true);
    key ??= widget.messages.messageId();
    try {
      await widget.messages.send(peer, message, key!);
      if (!mounted) return;
      input.clear();
      key = null;
      if (scroll.hasClients) scroll.jumpTo(0);
      refresh();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Mesaj gönderilemedi. Tekrar dene.')),
        );
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    widget.inbox?.removeListener(changed);
    widget.inbox?.viewing = null;
    input.dispose();
    scroll.dispose();
    super.dispose();
  }

  void seen(List<RecordData> rows) {
    final row = rows.where((m) => m['sender_id'] == peer).firstOrNull;
    if (row == null || row['id'] == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted &&
          ModalRoute.of(context)?.isCurrent == true &&
          WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed) {
        widget.inbox?.read(peer, row['id']);
      }
    });
  }

  static const blue = Color(0xff1658ac);
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xffeff4fb),
    appBar: AppBar(
      backgroundColor: blue,
      foregroundColor: Colors.white,
      titleSpacing: 0,
      title: Row(
        children: [
          const CircleAvatar(
            radius: 17,
            backgroundColor: Colors.white24,
            child: Icon(Icons.person_outline, color: Colors.white),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              name,
              maxLines: widget.inbox == null ? 3 : 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
            ),
          ),
        ],
      ),
    ),
    body: SafeArea(
      child: Column(
        children: [
          Expanded(
            child: FutureBuilder<List<RecordData>>(
              future: history,
              builder: (context, s) {
                if (!s.hasData && s.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!s.hasData) {
                  return Center(
                    child: TextButton(
                      onPressed: refresh,
                      child: const Text('Mesajlar alınamadı. Tekrar dene'),
                    ),
                  );
                }
                final rows = s.requireData;
                if (rows.isEmpty) {
                  return const Center(child: Text('Henüz mesaj yok.'));
                }
                seen(rows);
                return ListView.builder(
                  controller: scroll,
                  reverse: true,
                  padding: const EdgeInsets.all(14),
                  itemCount: rows.length,
                  itemBuilder: (context, i) {
                    final m = rows[i];
                    final mine = m['sender_id'] != peer;
                    final time = DateTime.parse(m['sent_at']).toLocal();
                    final day =
                        i + 1 == rows.length ||
                        !DateUtils.isSameDay(
                          time,
                          DateTime.parse(rows[i + 1]['sent_at']).toLocal(),
                        );
                    final fg = mine ? Colors.white : const Color(0xff192c48);
                    return Column(
                      children: [
                        if (day)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Text(
                              DateUtils.isSameDay(time, DateTime.now())
                                  ? 'Bugün'
                                  : '${time.day}.${time.month}.${time.year}',
                              style: const TextStyle(
                                color: Color(0xff556983),
                                fontSize: 12,
                              ),
                            ),
                          ),
                        Align(
                          alignment: mine
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 9),
                            padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
                            constraints: BoxConstraints(
                              maxWidth: MediaQuery.sizeOf(context).width * .78,
                            ),
                            decoration: BoxDecoration(
                              color: mine ? blue : Colors.white,
                              borderRadius: BorderRadius.circular(17).copyWith(
                                bottomLeft: Radius.circular(mine ? 17 : 4),
                                bottomRight: Radius.circular(mine ? 4 : 17),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  mine ? 'Sen' : name,
                                  style: TextStyle(
                                    color: mine ? Colors.white70 : blue,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                SelectableText(
                                  m['content'],
                                  style: TextStyle(
                                    color: fg,
                                    fontSize: 16,
                                    height: 1.35,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  TimeOfDay.fromDateTime(time).format(context),
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: mine
                                        ? Colors.white70
                                        : Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
          Material(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: input,
                      enabled: !busy,
                      minLines: 1,
                      maxLines: 4,
                      onChanged: (_) => key = null,
                      decoration: InputDecoration(
                        hintText: 'Mesajınızı yazın…',
                        filled: true,
                        fillColor: const Color(0xffeff4fb),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(26),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    style: IconButton.styleFrom(backgroundColor: blue),
                    tooltip: 'Gönder',
                    onPressed: busy ? null : send,
                    icon: const Icon(Icons.send_rounded),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
