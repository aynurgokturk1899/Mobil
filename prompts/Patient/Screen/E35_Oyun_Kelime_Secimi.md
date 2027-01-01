# E35 · Kelime seçimi

**Amaç** — Hasta · Kelime seçimi görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Cizim_Oyunu.md) · [Oda](../Layers/Oyun.md) · [Misafir](../Security/Oyun.md) · [Oyun testleri](../Quality/03_Oyun.md)

## Promptlar

### P-H-E35.1 · Giriş ve kapsam

Alıştırma başlatıldığında veya kurucu odayı başlattığında seçim durumuna geç.

### P-H-E35.2 · Yerleşim ve görsel hiyerarşi

Üstte Tur 1/6 · 0 puan örneğindeki gibi bir tabanlı turu göster. Çizer kendi sırasını, diğerleri çizerin adını görür. Önceki turun tek satırlık sonucunu sonraki seçimde göster. Çizerde kalem simgesi ve üç kelime düğmesi, diğerlerinde kum saati ve bekleme açıklaması kullan. İlk seçeneği turuncu vurgula. Başka kelimeler puanı ve sırayı değiştirmez. Süre ancak seçimle başlar. Alıştırmada diğer oyunculara ait bilgileri gizle.

### P-H-E35.3 · Etkileşim ve durum değişimi

Sıra metnini altın renkte, durum simgesini 52 dp, soruyu 23 sp kalın ve ortalanmış göster. Çizere “Ne çizmek istersin?”, bekleyenlere “Arkadaşın kelime seçiyor…” yaz. Başka kelimeler eylemi yalnız çizerde görünsün.

### P-H-E35.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### H-E35-V08 · İlk çizim sırası

Üç kişiyle başlat. İlk turda 0 puan, Çizim sırası sende, FIRÇA, ARABA ve KAPLUMBAĞA seçeneklerini sırala.

Renk kontrolü — (20, 150) → #16192F

![İlk çizim sırası](../Visual/08_Kelime.png)

## Kabul kriterleri

- [ ] **AC-H-E35-V08** İlk seçenek vurgulu olmalı. Seçimden önce süre azalmamalı. FIRÇA seçilince 12 numaralı durum açılmalı.
- [ ] **AC-H-E35-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Mevcut oyun rotasındaki durumu koru. Sağlık verilerini davet veya oda olaylarına ekleme.

## Çıktılar

‘lib/screens/patient/game_room_screen.dart’, ‘lib/screens/patient/sketch_game.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
