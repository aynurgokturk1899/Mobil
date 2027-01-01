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

## Uygulama ayrıntıları

İlk durumda “Bugün nasıl yardımcı olabilirim?” başlığını ve ilaç, beslenme, doktora mesaj gönderme örneklerini göster. Yanıt kopyalandığında “Yanıt kopyalandı” bildirimi ver. Uzun metinlerde gönderme alanını görünür tut.
