# E37 · Oyun sonu

**Amaç** — Hasta · Oyun sonu görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Cizim_Oyunu.md) · [Oda](../Layers/Oyun.md) · [Misafir](../Security/Oyun.md) · [Oyun testleri](../Quality/03_Oyun.md)

## Promptlar

### P-H-E37.1 · Giriş ve kapsam

Toplam tur sayısı tamamlandığında finali göster.

### P-H-E37.2 · Yerleşim ve görsel hiyerarşi

Sonuçlar ekranında altın kupadan sonra Oyun bitti, tamamlanan tur ve kişisel puanı göster. 20 dp kenarlı sıralama kartında üstte Puan sıralaması ve ilk sıra altın, diğerleri beyaz olsun. Eşit puanlılar aynı sırayı paylaşır. İlk bilen +10 • Çizen +5 açıklamasını ekle. Turları ilkten sona sırala. Ana menü ile lobiye dön. Ek tur açma.

### P-H-E37.3 · Etkileşim ve durum değişimi

Kupa 60 dp, başlık 24 sp kalın olsun. Puandan sonra 16 dp boşluk, her sonuç çevresinde 6 dp pay bırak. Ana menü düğmesini birincil renkte göster. 10 turda son satıra kaydırılabildiğini doğrula.

### P-H-E37.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### H-E37-V18 · Final

FIRÇA, KİTAP, ELMA, KALEM, GÜNEŞ ve BULUT sırasını kullan. Son tur pas. İlk beş turu sırasıyla Ece, Ada, Ada, Can ve Can bilir.

Renk kontrolü — (12, 280) → #16192F

![Final](../Visual/18_Sonuc.png)

## Kabul kriterleri

- [ ] **AC-H-E37-V18** 6 tur • Senin puanın: 30 görünmeli. Sıralama Ada 30, Can 25, Ece 20 olmalı. Yedinci tur başlamamalı. Ana menü lobiye dönmeli.
- [ ] **AC-H-E37-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Mevcut oyun rotasındaki durumu koru. Sağlık verilerini davet veya oda olaylarına ekleme.

## Çıktılar

‘lib/screens/patient/game_room_screen.dart’, ‘lib/screens/patient/sketch_game.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
