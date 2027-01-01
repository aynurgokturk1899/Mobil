# E06 · Bildirimler • showInbox

**Amaç** — Hasta · Bildirimler görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Mesajlar.md)

## Promptlar

### P-H-E06.1 · Giriş ve kapsam

Mevcut Flutter görünümünü yeniden üret. Hasta ve uzman üst çubuğundaki zil → modal alt panel. Satıra dokununca panel kapanır ve [E31](E31_Uzmanla_Konusma.md) açılır.

Kaynak bileşenler `lib/screens/message_inbox.dart`.

### P-H-E06.2 · Yerleşim ve görsel hiyerarşi

Üstte sürükleme tutamacı, SafeArea, yatay 16 dp ve alt 24 dp boşluk. “Bildirimler” headlineSmall, ardından 14 dp aralık. İçeriğe göre uzayan liste.

Yalnız okunmamış sayısı pozitif konuşmalar. Solda dairesel zarf, ortada gönderen adı ve “{sayı} okunmamış mesaj”, sağda chevron_right. Mesaj gövdesini gösterme.

Örnekte panel y654 konumundan başlar. Üst köşeler yuvarlak. Okunmamış tek satırda Test A ve “1 okunmamış mesaj” görünür. Satır sayısıyla yükseklik değişir.

### P-H-E06.3 · Etkileşim ve durum değişimi

Açılışta gelen kutusunu yenile. LinearProgressIndicator, “Okunmamış mesajın yok.” ve “Mesajlar güncellenemedi. Tekrar dene” durumlarını ayır. Bağlantı onayı bildirimleri bu paketin kapsamı dışındadır, bu liste şu anda mesajlara aittir.

Alt panelde solda ve sağda 16 dp, altta 24 dp pay bırak. Bildirimler başlığından sonra 14 dp boşluk kullan. Okunmamış mesajı olan kişiler için simge, ad, okunmamış adet ve sağ ok göster. Satıra dokununca paneli kapat ve seçilen konuşmayı aç. Dışarı dokunarak kapatıldığında konuşma açma.

### P-H-E06.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### H-E06-V13 · Hasta bildirimleri

Mesajlar listesini karart. Alttan açılan Bildirimler panelinde Test A ve bir okunmamış mesaj göster.

Renk kontrolü — (25, 690) → #EFF5F2 · (15, 220) → #A2AAA8

![Hasta bildirimleri](../Visual/13_Bildirimler.png)

## Kabul kriterleri

- [ ] **AC-H-E06-V13** Paneli dışarı dokunarak kapatınca rozet kalmalı. Satır Test A konuşmasını açmalı.
- [ ] **AC-H-E06-İşlev** İki farklı gönderende yalnız seçilen kişinin konuşması açılmalı. Paneli sürükleyip kapatmak mesajları okundu yapmamalı.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.
- [ ] **AC-H-E06-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/message_inbox.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
