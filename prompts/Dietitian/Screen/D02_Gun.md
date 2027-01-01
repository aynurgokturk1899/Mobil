# D02 · Gün seçimi

**Amaç** — Diyetisyen · Gün seçimi görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Ogun_Formu.md)

## Promptlar

### P-DY-D02.1 · Giriş ve kapsam

`lib/screens/expert/meal_plan_form.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. D01 veya D06 içinde Gün alanına dokun.

### P-DY-D02.2 · Yerleşim ve görsel hiyerarşi

DropdownButtonFormField kullan. İlk değer “Her gün”. Açık menü örnekte y120 civarında başlar, yatayda ekranı kaplar, seçili satır koyulaşır. Satırlar 48 dp.

### P-DY-D02.3 · Etkileşim ve durum değişimi

Her gün, Pazartesi, Salı, Çarşamba, Perşembe, Cuma, Cumartesi, Pazar sırasını 0–7 ile eşleştir. Metin girişine izin verme.

Pazartesi ile Pazar arasındaki yedi günün her birini ve Her gün seçeneğini sırayla dene. Önceki değeri yalnız yeni satır seçildiğinde değiştir. Kaydı yeniden açtığında aynı etiket görünmeli.

### P-DY-D02.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DY-D02-V21 · Gün menüsü

Gün alanında Her gün seçiliyken haftanın yedi gününü aşağı doğru aç. İlk satırı koyu yüzeyle ayır.

Renk kontrolü — (12, 14) → #14532D · (318, 163) → #D6DCDA

![Gün menüsü](../Visual/21_Gun.png)

## Kabul kriterleri

- [ ] **AC-DY-D02-V21** Pazar sekizinci satır olmalı. Menü kapandığında alttaki girişler kaybolmamalı.
- [ ] **AC-DY-D02-İşlev** Pazar seçiminde kayıt alanı gün değeri 7 olmalı. Dışarı dokunup kapatmak önceki seçimi ve metinleri korur.
- [ ] **AC-DY-D02-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/meal_plan_form.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
