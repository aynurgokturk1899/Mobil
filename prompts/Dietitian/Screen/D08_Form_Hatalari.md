# D08 · Alan doğrulama durumları

**Amaç** — Diyetisyen · Alan doğrulama durumları görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Ogun_Formu.md)

## Promptlar

### P-DY-D08.1 · Giriş ve kapsam

`lib/screens/expert/meal_plan_form.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. Yeni öğünde boş gönderim veya düzenlemede geçersiz kalori.

### P-DY-D08.2 · Yerleşim ve görsel hiyerarşi

Hatalı alanın sınırı ve etiketi kırmızı olur. Altına bir hata satırı açılır. Boş Öğün adı ve Porsiyon için ayrı “Bu alan gerekli” yaz. İki hatada Kaydet başlangıcı y760'a iner.

### P-DY-D08.3 · Etkileşim ve durum değişimi

Negatif, kesirli veya sınır üstü kaloriyi “Sıfır veya pozitif tam sayı girin” ile reddet. Diğer alanları silme. Doğrulama Kaydet sırasında yapılır, eski hatalar yeniden doğrulamaya kadar kalabilir.

İlk hatalı denemede veritabanına yazma. Geçerli alanları ve seçilen günü koru. Hatalı değeri düzelttikten sonra yeniden gönderildiğinde yalnız bir plan oluşmalı.

### P-DY-D08.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DY-D08-V07 · Eksik öğün

Öğün ve porsiyon seçmeden kaydet. İki alanın kenarlığını kırmızı yap. Her birinin altında Bu alan gerekli göster.

Renk kontrolü — (12, 14) → #14532D · (30, 194) → #F4FBF8

![Eksik öğün](../Visual/07_Zorunlu_Alanlar.png)

#### DY-D08-V23 · Kalori doğrulaması

Dolu düzenleme formunda kaloriye −1 gir. Alan altında Sıfır veya pozitif tam sayı girin göster.

Renk kontrolü — (12, 14) → #14532D · (35, 770) → #087D49

![Kalori doğrulaması](../Visual/23_Kalori_Hatasi.png)

## Kabul kriterleri

- [ ] **AC-DY-D08-V07** İsteğe bağlı saat ve kalori hata almamalı. Alanların altındaki içerik aşağı kaymalı.
- [ ] **AC-DY-D08-V23** Kaydetme engellenmeli. 0 girip tekrar denendiğinde kalori hatası kalkmalı.
- [ ] **AC-DY-D08-İşlev** −1 ile sunucu çağrısı olmamalı. 0 veya boş değer geçerli. Hatalı form kaydırılabilmeli, klavyede Kaydet erişilebilir olmalı.
- [ ] **AC-DY-D08-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/meal_plan_form.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
