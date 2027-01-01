# D06 · Plan düzenleme

**Amaç** — Doktor · Plan düzenleme görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Ilac_Formu.md)

## Promptlar

### P-DR-D06.1 · Giriş ve kapsam

`lib/screens/expert/clinician_patient_page.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. E17 → Düzenle. İlaç satırını ve hastayı aynı forma aktar.

### P-DR-D06.2 · Yerleşim ve görsel hiyerarşi

Ekleme ile aynı “İlaç planı” başlığını ve alt çizgili alanları kullan. Deneme üst çubukta kalır. Alan etiketleri dolu değerlerin üzerinde küçük gösterilir.

### P-DR-D06.3 · Etkileşim ve durum değişimi

Örnek Plan A, Test, Örnek açıklama, Her gün, 09:00, 31.12.2026 ve boş bitiş. Yalnız değişen alanı güncelle. Form geri tuşunda kayıt üretme.

Kayıt kimliğini koru. Bir alanı değiştirip kaydettiğinde yeni satır oluşmamalı. Vazgeç işlemi son kaydedilen değerleri korumalı.

### P-DR-D06.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DR-D06-V13 · Dolu ilaç formu

Düzenle üzerinden aç. Plan A, Test ve Örnek açıklama kayıtlı değerleriyle dolu, bitiş boş olsun.

Renk kontrolü — (10, 340) → #F4FBF8 · (40, 523) → #006A61

![Dolu ilaç formu](../Visual/13_Duzenle.png)

## Kabul kriterleri

- [ ] **AC-DR-D06-V13** Bir alanı değiştirip kaydedince tek kart güncellenmeli.
- [ ] **AC-DR-D06-İşlev** Kaydet aynı id için güncelleme yapmalı. E17'de ikinci kart oluşmamalı. Diğer doktorun planı için Düzenle sunulmaz.
- [ ] **AC-DR-D06-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/clinician_patient_page.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
