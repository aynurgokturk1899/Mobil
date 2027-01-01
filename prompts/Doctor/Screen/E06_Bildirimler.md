# E06 · Bildirimler

**Amaç** — Doktor · Bildirimler görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Mesajlar.md)

## Promptlar

### P-DR-E06.1 · Giriş ve kapsam

`lib/screens/message_inbox.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. Beş sekmenin üst çubuğundaki zil.

### P-DR-E06.2 · Yerleşim ve görsel hiyerarşi

showModalBottomSheet ve SafeArea. Üst köşeler yuvarlak, ortada tutamaç. Örnekte başlangıç y654. Sol ve sağ 16, alt 24 dp. Başlık headlineSmall ve 14 dp ara.

### P-DR-E06.3 · Etkileşim ve durum değişimi

Yalnız okunmamış gönderenler. Baş harf yerine zarf avatarı, Deneme, “1 okunmamış mesaj” ve sağ ok. Yüklenirken doğrusal gösterge. Boşta “Okunmamış mesajın yok.”, hatada “Mesajlar güncellenemedi. Tekrar dene”.

Alt panelde solda ve sağda 16 dp, altta 24 dp pay bırak. Bildirimler başlığından sonra 14 dp boşluk kullan. Okunmamış mesajı olan kişiler için simge, ad, okunmamış adet ve sağ ok göster. Satıra dokununca paneli kapat ve seçilen konuşmayı aç. Dışarı dokunarak kapatıldığında konuşma açma.

### P-DR-E06.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DR-E06-V02 · Okunmamış bildirim

Ana panelde zili aç. Karartılmış içerik üzerinde tutamaçlı alt panel, Bildirimler başlığı, zarf simgesi, Deneme ve 1 okunmamış mesaj yer alsın.

Renk kontrolü — (20, 700) → #EFF5F2

![Okunmamış bildirim](../Visual/02_Bildirimler.png)

## Kabul kriterleri

- [ ] **AC-DR-E06-V02** Satır konuşmayı açmalı. Boşluğa dokunmak yalnız paneli kapatmalı.
- [ ] **AC-DR-E06-İşlev** Seçilen satır paneli kapatıp E31 açar. Paneli kapatmak mesajı okundu yapmaz. Bağlantı istekleri E22'ye aittir.
- [ ] **AC-DR-E06-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/message_inbox.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
