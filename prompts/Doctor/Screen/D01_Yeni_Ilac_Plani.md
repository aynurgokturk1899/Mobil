# D01 · Yeni ilaç planı

**Amaç** — Doktor · Yeni ilaç planı görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Ilac_Formu.md)

## Promptlar

### P-DR-D01.1 · Giriş ve kapsam

`lib/screens/expert/clinician_patient_page.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. E17 → Yeni plan. _PlanForm satır olmadan açılır.

### P-DR-D01.2 · Yerleşim ve görsel hiyerarşi

Üstte geri oku ve Deneme. Gövde Form içinde 20 dp paylı ListView. Yüzey açık. x20 y76 “İlaç planı” headlineSmall. 350 dp genişlikte üç alt çizgili alan. İlaç adı, Doz, Açıklama (isteğe bağlı). Alt çizgiler y164, 220 ve 276. Yuvarlak kutu veya fazladan simge ekleme.

### P-DR-D01.3 · Etkileşim ve durum değişimi

Gün açılır alanı, Saat, Başlangıç, Bitiş tarihi seç sırasını koru. Gün ilk değeri Her gün. Saat sağda 09:00. Başlangıçta yerel tarih. ListTile başlıkları x36. En altta x20 y504, 350 × 40 dp dolgulu Kaydet. Düğme içerikle kayar.

Formu kaydırılabilir yap. Klavye açıldığında son alan ve Kaydet düğmesine ulaşılabilsin. Üstte seçilen kişinin adını göster. Başarıyla kaydedildiğinde yalnız ilgili plan listesini yenile.

### P-DR-D01.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DR-D01-V06 · Yeni ilaç planı

Deneme altında İlaç planı başlığını göster. Ad, doz ve isteğe bağlı açıklama boş, gün Her gün, saat 09:00, başlangıç 31.12.2026 olsun.

Renk kontrolü — (10, 340) → #F4FBF8 · (40, 523) → #006A61

![Yeni ilaç planı](../Visual/06_Yeni_Plan.png)

#### DR-D01-V11 · Kayda hazır ilaç

Plan A, Test ve Örnek açıklama gir. Her gün, 09:00 ve 31.12.2026 değerleriyle bitişi boş bırak.

Renk kontrolü — (10, 340) → #F4FBF8 · (40, 523) → #006A61

![Kayda hazır ilaç](../Visual/11_Dolu_Form.png)

## Kabul kriterleri

- [ ] **AC-DR-D01-V06** Bitiş tarihi seç eylemi ve Kaydet görünmeli. Boş bırakılan bitiş bugüne dönüşmemeli.
- [ ] **AC-DR-D01-V11** Kaydet sonrasında tek Plan A kartı görünmeli.
- [ ] **AC-DR-D01-İşlev** Kaydederken “Kaydediliyor…” ve kapalı düğme. Başarıda E17 yenilenir. Hata “Plan kaydedilemedi. Bağlantıyı ve hasta onayını kontrol edin.”. Değerler korunmalı.
- [ ] **AC-DR-D01-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/clinician_patient_page.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
