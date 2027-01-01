# E14 · Oyun geçmişi

**Amaç** — Hasta · Oyun geçmişi görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Cizim_Oyunu.md) · [Oda](../Layers/Oyun.md) · [Misafir](../Security/Oyun.md) · [Oyun testleri](../Quality/03_Oyun.md)

## Promptlar

### P-H-E14.1 · Giriş ve kapsam

Oyun üst çubuğundaki geçmiş simgesiyle alt paneli aç.

### P-H-E14.2 · Yerleşim ve görsel hiyerarşi

Lobide Oyun geçmişi veya üstteki geçmiş simgesiyle tutamaçlı SafeArea panelini aç. Oyun geçmişi 22 sp kalın. Hesapta Bu cihazdaki son 50 oyun, misafirde Bu oturumdaki sonuçlar yaz. İlk oyun açık, diğerleri kapalı olsun. Tarih, kişisel skor, sıralama ve son turdan ilkine sonuçları göster. Aktif kelimeyi açığa çıkarma. Hata halinde Cihaz arşivine erişilemedi. yaz.

### P-H-E14.3 · Etkileşim ve durum değişimi

Panel yüksekliği ekranın %72’si, yatay boşluk 18 dp, alt boşluk 24 dp olsun. Boş durumda metnin üst ve altına 24 dp ekle. Dolu listede her sonucu altın kupa simgesiyle başlat.

### P-H-E14.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### H-E14-V11 · Final sonrası arşiv

Finalden geçmişi aç. Ada 30, Can 25, Ece 20 sıralaması ve 01.01.2027 12:00 örneğiyle ilk oyun açık olsun.

Renk kontrolü — (25, 695) → #242B4A · (15, 220) → #242B4A

![Final sonrası arşiv](../Visual/11_Gecmis.png)

## Kabul kriterleri

- [ ] **AC-H-E14-V11** Son oyun açık olmalı. Son tur en üstte, FIRÇA en altta görünmeli. Paneli kapatınca sonuç ekranı korunmalı.
- [ ] **AC-H-E14-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Mevcut oyun rotasındaki durumu koru. Sağlık verilerini davet veya oda olaylarına ekleme.

## Çıktılar

‘lib/screens/patient/game_room_screen.dart’, ‘lib/screens/patient/sketch_game.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
