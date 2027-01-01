# E32 · GöktürkAI • GokturkChat

[Hasta paketi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Ortak bileşenler](../Layers/Presentation.md)

## Görev ve giriş
Mevcut Flutter görünümünü yeniden üret. [E07](E07_Hasta_Portali.md) auto_awesome → bağımsız koyu sayfa. Geri ile önceki sekmeye dön.

Kaynak bileşenler `lib/screens/patient/gokturk_chat.dart`.

## Yerleşim
Zemin #0E1414, panel #1B2626, vurgu #69D7C5, açıklama #ACBDBC. Üstte geri ve GöktürkAI. Alt satırda geçmiş simgeli Sohbetler ve nane yeşili artı simgeli Yeni sohbet. İçerik oluşunca yıldız ve çöp kutusu sun.

22 dp kenarlı karşılama. Parıltı simgesi, 23 sp w600 “Bugün nasıl yardımcı olabilirim?” ve cihazda saklama açıklaması. 14 dp köşeli, 8 dp aralıklı üç kart “İlaçlarımı nerede görürüm?”, “Beslenme programım nerede?”, “Doktoruma nasıl mesaj yazarım?”.

## Eylemler ve görsel durumlar
Altta 14 dp yan boşluklu 22 dp köşeli “GöktürkAI’a sor…” en çok üç satır, sağda dairesel yukarı ok. 11 sp “Yanıtlar hatalı olabilir. Tanı ve tedavi için uzmanına danış.”. Beklemede “Yanıt hazırlanıyor…”. Yanıt seçilebilir 16 sp, satır yüksekliği 1,55 ve kopyalama simgesi.

## Ölçü ve örnek durum
Koyu ekran üst düğmeleri y60, ince ayırıcı y112. Öneriler x22, genişlik 346, yükseklik 56. İkonlar ilaç, çatal bıçak ve mesaj. Kullanıcı balonu #164E47, köşeler 18 dp. Gönderim hatasında “Yanıt alınamadı. GöktürkAI bağlantısını kontrol edip tekrar dene.”.

## Kabul testi
300 karakteri aşınca “Sorunu 300 karaktere kısalt.”. Bağlantı hatası taslağı korur. Yeni sohbet eski kaydı silmez. Sohbetler E33 açar.

390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

## Görsel referans

![06_GokturkAI](../Visual/06_GokturkAI.png)

### Flutter referansı · gokturk_chat.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
  Widget question(String q) => Align(
    alignment: Alignment.centerRight,
    child: Container(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.sizeOf(context).width * .78,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xff164e47),
        borderRadius: BorderRadius.circular(18),
      ),
      child: SelectableText(q, style: const TextStyle(height: 1.45)),
    ),
  );
  Widget answer(String a) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          const Icon(Icons.auto_awesome, color: mint, size: 17),
          const SizedBox(width: 8),
          const Text(
            'GöktürkAI',
            style: TextStyle(color: mint, fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          IconButton(
            tooltip: 'Yanıtı kopyala',
            icon: const Icon(Icons.copy_rounded, size: 17, color: muted),
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: a));
              if (mounted)
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Yanıt kopyalandı'),
                    duration: Duration(seconds: 1),
                  ),
                );
            },
          ),
        ],
      ),
      SelectableText(a, style: const TextStyle(height: 1.55, fontSize: 16)),
      const SizedBox(height: 26),
    ],
  );
  Widget welcome() => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        children: [
          const Icon(Icons.auto_awesome, size: 38, color: mint),
          const SizedBox(height: 14),
          const Text(
            'Bugün nasıl yardımcı olabilirim?',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          const Text(
            'Sohbetlerin bu cihazda saklanır. Sorun ve son üç mesaj çifti bilgisayarındaki GöktürkAI’a iletilir.',
            textAlign: TextAlign.center,
            style: TextStyle(color: muted, height: 1.45),
          ),
          const SizedBox(height: 24),
          for (final item in [
            (Icons.medication_outlined, 'İlaçlarımı nerede görürüm?'),
            (Icons.restaurant_rounded, 'Beslenme programım nerede?'),
            (Icons.forum_outlined, 'Doktoruma nasıl mesaj yazarım?'),
          ])
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                tileColor: panel,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                leading: Icon(item.$1, color: mint, size: 20),
                trailing: const Icon(Icons.north_west, size: 16, color: muted),
                title: Text(item.$2, style: const TextStyle(fontSize: 14)),
                onTap: () {
                  input.text = item.$2;
                  input.selection = TextSelection.collapsed(
                    offset: input.text.length,
                  );
                },
              ),
            ),
        ],
      ),
    ),
  );

  @override
```
