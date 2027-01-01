# E09 · Yemek Çizelgem • PatientSchedule

**Amaç** — Hasta · Yemek Çizelgem görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Gunluk_Ozet.md)

## Promptlar

### P-H-E09.1 · Giriş ve kapsam

Mevcut Flutter görünümünü yeniden üret. [E07](E07_Hasta_Portali.md) üçüncü sekme veya “Haftalık Menü →”.

Kaynak bileşenler `lib/screens/patient/patient_schedule.dart`.

### P-H-E09.2 · Yerleşim ve görsel hiyerarşi

Yeşil #107841 simge ve vurgu. Üstte “Yemek Çizelgem”, tarih, Pzt–Paz gün ve tarih şeridi. Seçili hücre yeşil üstüne beyaz. Planlı günlerde nokta ve altta “●  Plan olan günler”.

Bugünde tamamlanan / toplam, ilerleme ve “Tamamladığınız öğünleri işaretleyin.”. Diğer günlerde “Bugün” dönüşü ve gün adıyla öğün sayısı. Öğün adı altında Porsiyon, mevcut saat aralığı, kalori ve Yemek listesi. Yiyecek satır sonlarını koru.

Örnekte başlık y92, günler y151, özet y287, yeşil ilerleme y316 ve Plan B kartı y365. İlaç işaretinin öğün sayısını etkilemediğini doğrula. Dolu açıklamayı “Yemek listesi” başlığı altında göster.

### P-H-E09.3 · Etkileşim ve durum değişimi

Beyaz kart, 14 dp köşe ve 6 dp alt boşluk. Bugün kutucuk, diğer tarihlerde salt okunur. Özet görünümünde yeşilin %5,5 opak tonunu kullan.

Porsiyon, saat aralığı, yemek listesi ve kalori sırasını koru. Eksik değerlerde boş satır veya gereksiz ayraç üretme. Farklı günlerde aynı öğün adı kullanıldığında işaretler birbirini değiştirmemeli. Kalori sıfırsa değeri koru.

### P-H-E09.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### H-E09-V04 · Bugünkü öğün

Aynı haftayı yeşil vurguyla göster. 31 seçiliyken Plan B satırında porsiyon bilgisi, sağda boş işaret kutusu yer alsın.

Renk kontrolü — (20, 92) → #FFFFFF · (28, 385) → #FFFFFF

![Bugünkü öğün](../Visual/04_Yemekler.png)

## Kabul kriterleri

- [ ] **AC-H-E09-V04** Yemekler sekmesi seçili kalmalı. Öğün değişince ilaç ilerlemesi etkilenmemeli.
- [ ] **AC-H-E09-İşlev** Özette “Planlı öğün yok.”. Boş haftada “Diyetisyeninizin eklediği öğünler burada görünecek.”. Bu pazartesi işaretini sonraki pazartesiye taşıma.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.
- [ ] **AC-H-E09-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/patient/patient_schedule.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
