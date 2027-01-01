# E24 · Mesajlar

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_panel.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. Son sekme veya Hasta Mesajları sayacı.

## Yerleşim
“Mesaj gönder” başlığı, yeşil çizgi ve onaylı kişi sayısı. Altta danışan seçimi. y228'de turuncu çizgi ve “Gelen Mesajlar” sayısı. Gönderim listesi ile gelen listesini ayrı tut.

## İçerik ve durum
Gelen kartında avatar, ad, içerik ve yerel tarih. Alt metin en fazla üç satır ve üç nokta. Sağda Yanıtla simgesi ve kişi rozeti. Sadece onaylı danışanla eşleşen satırı aç.

## Kabul
Satır ve Yanıtla aynı E31 konuşmasını açar. Gelen kayıt yoksa “Henüz mesaj yok.”. Yeni konuşma için üst kişi listesi erişilebilir kalır.

## Görsel referans

![17_Mesajlar](../Visual/17_Mesajlar.png)

## Uygulama ayrıntıları

Gelen Mesajlar bölümünde kişi adını, mesaj önizlemesini, yerel tarihi ve okunmamış sayısını ayır. “Yanıtla” yalnız ilgili kişinin konuşmasını açsın. Liste boşsa “Henüz mesaj yok.” göster.
