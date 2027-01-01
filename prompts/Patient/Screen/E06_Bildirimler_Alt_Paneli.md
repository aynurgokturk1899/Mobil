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

## Uygulama ayrıntıları

Alt panelde solda ve sağda 16 dp, altta 24 dp pay bırak. Bildirimler başlığından sonra 14 dp boşluk kullan. Okunmamış mesajı olan kişiler için simge, ad, okunmamış adet ve sağ ok göster. Satıra dokununca paneli kapat ve seçilen konuşmayı aç. Dışarı dokunarak kapatıldığında konuşma açma.
