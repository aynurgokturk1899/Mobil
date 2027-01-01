# E12 · Mesajlarım • PatientDashboard

[Hasta paketi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Ortak bileşenler](../Layers/Presentation.md)

## Görev ve giriş
Mevcut Flutter görünümünü yeniden üret. [E07](E07_Hasta_Portali.md) dördüncü sekme. Konuşma satırı → [E31](E31_Uzmanla_Konusma.md).

Kaynak bileşenler `lib/screens/patient/patient_dashboard.dart`, `lib/screens/message_inbox.dart`.

## Yerleşim
Hasta Portalı çerçevesini koru. “Mesajlarım” headlineSmall başlığından 12 dp sonra onaylı uzmanları ConversationPreview kartlarıyla göster.

Uzmanın adı, son konuşma bilgisi ve okunmamış rozetini aynı kişi kimliğine bağla. Bekleyenleri listeleme. Mesaj sekmesini açınca hem gelen kutusunu hem uzman listesini yenile.

## Eylemler ve görsel durumlar
Onaylı uzman yoksa “Mesaj göndermek için uzmanınızın bağlantı isteğini onaylaması gerekir.” göster. Kart seçilince uzman kaydını ve aynı gelen kutusunu sohbete aktar.

## Ölçü ve örnek durum
Beyaz kartın elevation değeri 0, alt aralığı 10, yatay iç payı 12 ve dikey payı 6 dp. Doktor #1658AC ve diyetisyen #10765B. Avatar zemini aynı rengin alpha 24 tonu. İsim okunmamışsa w800, aksi halde w600. İçerik en çok iki satır. Saat 11 sp, altında kırmızı rozet veya 18 dp sağ ok.

## Kabul testi
Doktor onaylı, diyetisyen beklemede iken tek kart vardır. Onay değişip yenilenince ikinci kişi görünür. Gelen mesaj doğru rozeti artırır.

390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

## Görsel referans

![05_Mesajlar](../Visual/05_Mesajlar.png)
