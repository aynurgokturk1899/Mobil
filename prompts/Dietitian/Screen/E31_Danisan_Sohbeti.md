# E31 · Danışanla konuşma

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/patient/patient_messages_screen.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. E06, E23 veya E24. Rol diyetisyen olsa da aynı PatientMessagesScreen kullanılır.

## Yerleşim
#EFF4FB arka plan, #1658AC üst çubuk, geri, 17 dp yarıçaplı kişi avatarı ve 10 dp sonra danışan adı. Alt gezinme yok. Liste 14 dp iç paylı, son mesaj altta. Gün ayıracı Bugün veya gün.ay.yıl.

## İçerik ve durum
Sen balonu sağda #1658AC üzerine beyaz. Gelen solda beyaz üzerine #192C48. Maksimum genişlik %78, iç pay 14/10/14/8, köşe 17, gönderen yönünde alt köşe 4. Gönderen, içerik ve saat ayrı satırlar. Altta 12 dp paylı beyaz şerit, 26 dp yuvarlak “Mesajınızı yazın…” en fazla 4 satır, 8 dp sonra mavi Gönder.

## Kabul
Boş mesaj gönderme. Hata “Mesaj gönderilemedi. Tekrar dene.” taslağı korur. Açılan kişinin rozeti düşer. Geri aynı sekmeyi yeniler.

## Görsel referans

![18_Sohbet](../Visual/18_Sohbet.png)

## Uygulama ayrıntıları

Liste çevresinde 14 dp pay bırak. Aynı güne ait mesajları tek tarih başlığında topla. Bugünün başlığı “Bugün” olsun. Balon genişliği ekranın %78’ini aşmasın. İç boşlukları soldan başlayarak 14, 10, 14, 8 dp yap. Gönderen 12 sp, içerik 16 sp ve 1,35 satır yüksekliğinde, saat 11 sp olsun. Alt giriş çevresinde 12 dp pay ve 26 dp köşe yarıçapı kullan. Boş mesajı gönderme. Hata durumunda taslağı koru.
