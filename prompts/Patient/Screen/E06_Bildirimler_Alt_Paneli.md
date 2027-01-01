# E06 · Bildirimler • showInbox

[Hasta paketi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Ortak bileşenler](../Layers/Presentation.md)

## Görev ve giriş
Mevcut Flutter görünümünü yeniden üret. Hasta ve uzman üst çubuğundaki zil → modal alt panel. Satıra dokununca panel kapanır ve [E31](E31_Uzmanla_Konusma.md) açılır.

Kaynak bileşenler `lib/screens/message_inbox.dart`.

## Yerleşim
Üstte sürükleme tutamacı, SafeArea, yatay 16 dp ve alt 24 dp boşluk. “Bildirimler” headlineSmall, ardından 14 dp aralık. İçeriğe göre uzayan liste.

Yalnız okunmamış sayısı pozitif konuşmalar. Solda dairesel zarf, ortada gönderen adı ve “{sayı} okunmamış mesaj”, sağda chevron_right. Mesaj gövdesini gösterme.

## Eylemler ve görsel durumlar
Açılışta gelen kutusunu yenile. LinearProgressIndicator, “Okunmamış mesajın yok.” ve “Mesajlar güncellenemedi. Tekrar dene” durumlarını ayır. Bağlantı onayı bildirimleri bu paketin kapsamı dışındadır, bu liste şu anda mesajlara aittir.

## Ölçü ve örnek durum
Örnekte panel y654 konumundan başlar. Üst köşeler yuvarlak. Okunmamış tek satırda Test A ve “1 okunmamış mesaj” görünür. Satır sayısıyla yükseklik değişir.

## Kabul testi
İki farklı gönderende yalnız seçilen kişinin konuşması açılmalı. Paneli sürükleyip kapatmak mesajları okundu yapmamalı.

390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

## Görsel referans

![13_Bildirimler](../Visual/13_Bildirimler.png)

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
