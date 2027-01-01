# E31 · Uzmanla konuşma • PatientMessagesScreen

[Hasta paketi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Ortak bileşenler](../Layers/Presentation.md)

## Görev ve giriş
Mevcut Flutter görünümünü yeniden üret. [E12](E12_Hasta_Mesaj_Listesi.md), [E06](E06_Bildirimler_Alt_Paneli.md) veya [E07](E07_Hasta_Portali.md) Mesaj yaz üzerinden. Tam sayfa aç. Geri dönüşte panel sekmesini koru.

Kaynak bileşenler `lib/screens/patient/patient_messages_screen.dart`.

## Yerleşim
#EFF4FB zemin. #1658AC üst çubuk, beyaz geri oku ve beyaz %24 dairede 17 dp yarıçaplı kişi avatarı. 10 dp sonra uzman adı. İçerik kenarı 14 dp. Gün ayraçları 12 dp dikey aralıklı “Bugün” veya gün.ay.yıl.

En yeni altta. Kendi balonun sağda mavi, metin beyaz. Gelen solda beyaz, metin #192C48. Genişlik en fazla ekranın %78'i. İç boşluk 14/10/14/8. Köşe 17 dp, gönderen yönünde alt köşe 4 dp. Sen veya uzman adı, 1,35 satır yüksekliğinde içerik ve saat.

## Eylemler ve görsel durumlar
Beyaz sabit giriş satırında 12 dp boşluk. Açık mavi, 26 dp köşeli “Mesajınızı yazın…” en çok 4 satır. 8 dp sonra mavi Gönder. Boş metin gönderme. Hata “Mesaj gönderilemedi. Tekrar dene.” ve taslağı koru.

## Ölçü ve örnek durum
Örnekte sağdaki Sen balonu y570, soldaki Test A y660. Son mesaj ile giriş kutusu bitişik kalmaz. Alt beyaz panel y764 başlar. Kısa geçmişi ekranın altına yasla.

## Kabul testi
“Henüz mesaj yok.” ve “Mesajlar alınamadı. Tekrar dene” farklıdır. Okuma yalnız görünür konuşmada gerçekleşir. Tekrar deneme ikinci balon üretmez.

390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

## Görsel referans

![14_Konusma](../Visual/14_Konusma.png)

## Uygulama ayrıntıları

Liste çevresinde 14 dp pay bırak. Aynı güne ait mesajları tek tarih başlığında topla. Bugünün başlığı “Bugün” olsun. Balon genişliği ekranın %78’ini aşmasın. İç boşlukları soldan başlayarak 14, 10, 14, 8 dp yap. Gönderen 12 sp, içerik 16 sp ve 1,35 satır yüksekliğinde, saat 11 sp olsun. Alt giriş çevresinde 12 dp pay ve 26 dp köşe yarıçapı kullan. Boş mesajı gönderme. Hata durumunda taslağı koru.
