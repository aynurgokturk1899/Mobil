# D06 · Öğünü düzenle

**Amaç** — Diyetisyen · Öğünü düzenle görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Ogun_Formu.md)

## Promptlar

### P-DY-D06.1 · Giriş ve kapsam

`lib/screens/expert/meal_plan_form.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. E20 içindeki kendi öğün kartında Düzenle. Mevcut satırı aynı forma aktar.

### P-DY-D06.2 · Yerleşim ve görsel hiyerarşi

Başlık “Öğünü düzenle”. D01 ile aynı boyutlar ve sırayı kullan. Danışan sabit. Gün, öğün adı, porsiyon, saat, çok satırlı yemek listesi ve kalori dolu gelir.

### P-DY-D06.3 · Etkileşim ve durum değişimi

Örnekte Her gün, Kahvaltı, 1 porsiyon, 07:00 – 09:00, iki test satırı ve 350. Yalnız kalori değişince diğer alanlar aynı kalır. Geri kaydetmez.

Kayıt kimliğini koru. Bir alanı değiştirip kaydettiğinde yeni satır oluşmamalı. Vazgeç işlemi son kaydedilen değerleri korumalı.

### P-DY-D06.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DY-D06-V13 · Öğünü düzenle

Başlığı Öğünü düzenle yap. Önceki iki satırı, zaman aralığını ve 350 değerini koru.

Renk kontrolü — (12, 14) → #14532D · (30, 740) → #087D49

![Öğünü düzenle](../Visual/13_Duzenle.png)

## Kabul kriterleri

- [ ] **AC-DY-D06-V13** Değişiklik aynı öğüne yazılmalı. Listeye dönünce tek kart olmalı.
- [ ] **AC-DY-D06-İşlev** Kaydet aynı id üzerinde güncelleme yapar. E20'de ikinci kart oluşmaz. Başkasının kaydında bu eylem sunulmaz.
- [ ] **AC-DY-D06-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/meal_plan_form.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
