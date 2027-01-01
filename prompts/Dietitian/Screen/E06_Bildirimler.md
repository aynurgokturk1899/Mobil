# E06 · Bildirimler

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/message_inbox.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. Beş sekmenin üst çubuğundaki zil.

## Yerleşim
showModalBottomSheet ve SafeArea. Üst köşeler yuvarlak, ortada tutamaç. Örnekte başlangıç y654. Sol ve sağ 16, alt 24 dp. Başlık headlineSmall ve 14 dp ara.

## İçerik ve durum
Yalnız okunmamış gönderenler. Baş harf yerine zarf avatarı, Deneme, “1 okunmamış mesaj” ve sağ ok. Yüklenirken doğrusal gösterge. Boşta “Okunmamış mesajın yok.”, hatada “Mesajlar güncellenemedi. Tekrar dene”.

## Kabul
Seçilen satır paneli kapatıp E31 açar. Paneli kapatmak mesajı okundu yapmaz. Bağlantı istekleri E22'ye aittir.

## Görsel referans

![02_Bildirimler](../Visual/02_Bildirimler.png)

### Flutter referansı · message_inbox.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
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
