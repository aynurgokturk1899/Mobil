# E16A · Yemekler sekmesi

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_panel.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. Alt çubuk sıra 2, restaurant_outlined. Başlık Yemek Çizelgesi.

## Yerleşim
Aktif Danışanlarım başlığı ve sayı. Altına onaylı kullanıcıları ada göre sırala. Beyaz 358 × 56 dp örnek satırda x32 avatar, x88 Deneme, sağda chevron_right.

## İçerik ve durum
Liste kartında sağlık notu, kalori, öğün düzenleyicisi veya arama alanı bulunmaz. Liste boşsa “Henüz onaylı danışanınız yok.” göster.

## Kabul
Deneme satırına dokununca E20 açılır. Geri dönünce aynı sekme seçili kalır ve liste yenilenir.

## Görsel referans

![04_Yemekler](../Visual/04_Yemekler.png)

## Uygulama ayrıntıları

Yalnız onaylı kişileri listele. Bir kişi seçildiğinde onun kimliğini ayrıntı sayfasına aktar. Geri dönünce doğru sekmeyi yenile.
