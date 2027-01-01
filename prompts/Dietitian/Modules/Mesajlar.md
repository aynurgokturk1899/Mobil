# Gelen kutusu ve konuşma

Tek Inbox örneğini tüm panel sekmeleri ve PatientMessagesScreen ile paylaş. İlk yüklemede d.incoming, gelen kutusu hazır olduğunda inbox.threads kullan. Son 200 gelen mesajı gönderen bazında birleştir. Görünen adları onaylı danışan kimliklerinden çöz. Son görülen kimlikten büyük mesajları okunmamış say. Toplam rozet, gönderen rozeti ve konuşma sayısını karıştırma.

Konuşma geçmişini iki yönlü sorgula. En yeni mesaj altta. Ekran öndeyken yalnız seçilen kişinin görülen mesajlarını okundu işaretle. Yazma tekrarında aynı client_id ile yinelenen mesajı önle. Eski ExpertMessagesScreen örnek konuşmalarını kullanma.


### Flutter referansı · message_repository.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
import 'dart:math';

import 'package:supabase_flutter/supabase_flutter.dart';

typedef RecordData = Map<String, dynamic>;

class MessageRepository {
  final int sender;
  MessageRepository(this.sender);
  SupabaseClient get db => Supabase.instance.client;
  Future<List<RecordData>> conversation(int recipient) async {
    return db
        .from('messages')
        .select('id,content,sent_at,sender_id')
        .or(
          'and(sender_id.eq.$sender,recipient_id.eq.$recipient),and(sender_id.eq.$recipient,recipient_id.eq.$sender)',
        )
        .order('sent_at', ascending: false)
        .order('id', ascending: false);
  }

  Future<List<RecordData>> received() async => db
      .from('messages')
      .select(
        'id,sender_id,content,sent_at,person:users!messages_sender_id_fkey(username)',
      )
      .eq('recipient_id', sender)
      .order('id', ascending: false)
      .limit(200);

  String messageId() {
    final random = Random.secure();
    return List.generate(
      16,
      (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
  }

  Future<void> send(int recipient, String content, String key) async {
    try {
      await db.from('messages').insert({
        'sender_id': sender,
        'recipient_id': recipient,
        'content': content,
        'client_id': key,
      });
    } on PostgrestException catch (e) {
      if (e.code != '23505') {
        rethrow;
      }
    }
  }
}
```

### Flutter referansı · message_inbox.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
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

```
