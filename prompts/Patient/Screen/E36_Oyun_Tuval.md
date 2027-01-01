# E36 · Çizim ve tahmin

**Amaç** — Hasta · Çizim ve tahmin görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Cizim_Oyunu.md) · [Oda](../Layers/Oyun.md) · [Misafir](../Security/Oyun.md) · [Oyun testleri](../Quality/03_Oyun.md)

## Promptlar

### P-H-E36.1 · Giriş ve kapsam

Kelime seçildiğinde 60 saniyelik çizim durumunu aç.

### P-H-E36.2 · Yerleşim ve görsel hiyerarşi

Çizerde seçilen kelime, diğerlerinde boşluksuz harf sayısı görünür. Kalan saniyeyi ve ilerleme çubuğunu aynı saatten besle. Kalan süre 10 saniyenin altına indiğinde uyarı rengi kullan. Kare beyaz tuvalde dokunuşu nokta, sürüklemeyi yuvarlak uçlu çizgi yap. Çizgileri 0–1000 aralığında normalize et.

Çizere yedi renk, kalınlık, beyaz silgi, temizleme ve Pas ver. Alıştırmada Pas yerine Bitir göster. Diğer oyuncularda çizerin adı, en çok 60 karakterli tahmin alanı ve gönderme eylemi olsun. En yeni beş tahmini göster. İlk doğru tahmine 10 ve çizene 5 puan ekle. İkinci doğruya ek puan verme. Son turda E37 aç.

### P-H-E36.3 · Etkileşim ve durum değişimi

Tuvali en çok 480 dp genişlikte, iki yanda en az 16 dp payla göster. Renk sırası #20243B, #EB4261, #386EE8, #0D996E, #FF9F19, #8F50DF ve #75432B olsun. Kalınlığı 4 ile 28 arasında altı eşit aralığa böl. Silgi açıkken kalınlık değişince ilk renge dön. Temizleme, gönderilmemiş çizgileri de silsin.

### P-H-E36.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### H-E36-V12 · Çizer görünümü

Tur 1/6, 0 puan ve 60 saniye ile başla. FIRÇA ve Pas altında boş beyaz tuval, renkler, kalınlık, silgi ve temizleme yer alsın.

Renk kontrolü — (195, 300) → #FFFFFF · (13, 270) → #16192F

![Çizer görünümü](../Visual/12_Tuval.png)

## Kabul kriterleri

- [ ] **AC-H-E36-V12** Çizerin tahmin kutusu olmamalı. Temizle eylemi tur süresini başa almamalı.
- [ ] **AC-H-E36-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Mevcut oyun rotasındaki durumu koru. Sağlık verilerini davet veya oda olaylarına ekleme.

## Çıktılar

‘lib/screens/patient/game_room_screen.dart’, ‘lib/screens/patient/sketch_game.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
