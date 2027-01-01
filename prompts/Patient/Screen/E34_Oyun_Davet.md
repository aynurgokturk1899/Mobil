# E34 · Davet ve bekleme odası

**Amaç** — Hasta · Davet ve bekleme odası görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Cizim_Oyunu.md) · [Oda](../Layers/Oyun.md) · [Misafir](../Security/Oyun.md) · [Oyun testleri](../Quality/03_Oyun.md)

## Promptlar

### P-H-E34.1 · Giriş ve kapsam

Oda oluşturulduktan veya katılım onaylandıktan sonra bekleme durumunu göster.

### P-H-E34.2 · Yerleşim ve görsel hiyerarşi

Bağlanırken yükleme, başarısızlıkta açıklama ve geri dönüş göster. Lobiye girince üst başlık Davet olsun. Oyuncular • n/5 altında sırayla her oyuncuya bir satır ayır. Kendine (sen), oda sahibine ★ ekle. Örnekte Ada, Ece ve Can ile 6 tur görünür.

Tek oyuncuda başlatma eylemini gizle. 2–5 kişide toplam turu yaz. Yalnız kurucuya Oda hazır • Başlat düğmesini ver. Misafire bekleme metni göster. Yeni katılımcı geldiğinde otomatik başlatma. Kodu büyük, harf aralıklı göster. Paylaş, bağlantı kopyala, kod kopyala ve QR aç/kapat eylemlerini ayrı tut. QR ve paylaşılan URL aynı olmalı. Paylaşım kullanılamazsa bağlantıyı panoya kopyala. Oyun başlayınca E35'e geç.

### P-H-E34.3 · Etkileşim ve durum değişimi

Oyuncu başlığını 22 sp kalın, kodu 32 sp kalın ve 3 dp harf aralıklı göster. QR görselini 200 dp kare yap. Kopyalama engellenirse bağlantıyı seçilebilir metin olarak göster. Bağlantı kurulurken “Odaya bağlanılıyor…” yaz. Hata durumunda “Lobiye dön” eylemi sun.

### P-H-E34.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### H-E34-V17 · Üç kişilik oda

Ada kurucu, Ece ve Can katılımcı olsun. Oyuncular • 3/5 ve 6 tur görünsün. ABCDE23456 kodunu paylaşım kartında göster.

Renk kontrolü — (47, 370) → #202640

![Üç kişilik oda](../Visual/17_Davet.png)

## Kabul kriterleri

- [ ] **AC-H-E34-V17** Yalnız Ada başlatabilmeli. Katılım kendiliğinden oyunu başlatmamalı. QR ile kopyalanan bağlantı aynı odaya gitmeli.
- [ ] **AC-H-E34-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Mevcut oyun rotasındaki durumu koru. Sağlık verilerini davet veya oda olaylarına ekleme.

## Çıktılar

‘lib/screens/patient/game_room_screen.dart’, ‘lib/screens/patient/sketch_game.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
