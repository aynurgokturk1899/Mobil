# E14 · Tur geçmişi

**Amaç** — Hasta · Tur geçmişi görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Cizim_Oyunu.md) · [Oda](../Layers/Oyun.md) · [Misafir](../Security/Oyun.md) · [Oyun testleri](../Quality/03_Oyun.md)

## Promptlar

### P-H-E14.1 · Giriş ve kapsam

Oyun üst çubuğundaki geçmiş simgesiyle alt paneli aç.

### P-H-E14.2 · Yerleşim ve görsel hiyerarşi

Üstteki geçmiş ikonundan sürükleme tutamaçlı SafeArea alt panelini aç. Tur geçmişi başlığını 21 sp kalın, Bu oturumdaki sonuçlar yazısını ikincil renkte göster. Son tamamlanan tur en üsttedir. Açık oyunun sonuçlarını önceki yerel sonuçlarla birleştir. Aktif kelimeyi gizle. Boşsa Henüz tamamlanan tur yok. metnini yaz. Kapatıp açmak satırları çoğaltmamalı. E37'nin kronolojik sırasını burada ters çevir.

### P-H-E14.3 · Etkileşim ve durum değişimi

Sürükleme tutamacı altında solda, sağda ve altta 20 dp boşluk bırak. Boş durumda metnin üst ve altına 24 dp ekle. Dolu listede her sonucu altın kupa simgesiyle başlat.

### P-H-E14.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### H-E14-V11 · İlk tur sonrası

İkinci tur seçiminde geçmişi aç. Karartılmış zeminde Çizen • Ece, altta tutamaç ve ilk turun FIRÇA sonucu bulunsun.

Renk kontrolü — (25, 695) → #242B4A · (15, 220) → #0F1120

![İlk tur sonrası](../Visual/11_Gecmis.png)

## Kabul kriterleri

- [ ] **AC-H-E14-V11** Bir satır ve +10 puan görünmeli. Paneli kapatınca ikinci tur korunmalı.
- [ ] **AC-H-E14-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Mevcut oyun rotasındaki durumu koru. Sağlık verilerini davet veya oda olaylarına ekleme.

## Çıktılar

‘lib/screens/patient/game_room_screen.dart’, ‘lib/screens/patient/sketch_game.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
