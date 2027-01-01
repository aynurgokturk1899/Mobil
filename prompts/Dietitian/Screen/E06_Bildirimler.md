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

## Uygulama ayrıntıları

Alt panelde solda ve sağda 16 dp, altta 24 dp pay bırak. Bildirimler başlığından sonra 14 dp boşluk kullan. Okunmamış mesajı olan kişiler için simge, ad, okunmamış adet ve sağ ok göster. Satıra dokununca paneli kapat ve seçilen konuşmayı aç. Dışarı dokunarak kapatıldığında konuşma açma.
