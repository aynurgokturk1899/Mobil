# E21 · Danışanın ilaç planları

**Amaç** — Diyetisyen · Danışanın ilaç planları görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Planlar.md)

## Promptlar

### P-DY-E21.1 · Giriş ve kapsam

`lib/screens/expert/clinician_patient_page.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. E16B veya E23 İlaç Planları eylemi.

### P-DY-E21.2 · Yerleşim ve görsel hiyerarşi

Açık yüzeyli çubukta geri, Deneme ve Yenile. Altında x16 İlaç Planları. Sağ üstte Yeni plan veya Yeni öğün bulunmaz.

### P-DY-E21.3 · Etkileşim ve durum değişimi

İlk kartta Test plan, “Test · Her gün · 10:00”, “01.01.2026 itibarıyla”. Bitiş varsa başlangıç – bitiş kullan. Talimat doluysa yeni satıra ekle. Kartta işlem satırı yok.

Yenileme sırasında seçili kişiyi koru. Veri alınamadığında “Yüklenemedi. Tekrar dene”, boş listede “Aktif plan yok.” göster. Liste çevresinde 12 dp bırak. Başka uzmana ait planı görüntülerken kayıt değiştirme düğmelerini gizle.

### P-DY-E21.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DY-E21-V16 · İlaç Planları

Deneme için Test plan, Test, Her gün, 10:00 ve 01.01.2026 başlangıcını göster.

Renk kontrolü — (10, 330) → #F4FBF8 · (315, 143) → #EFF5F2

![İlaç Planları](../Visual/16_Ilac_Plani.png)

## Kabul kriterleri

- [ ] **AC-DY-E21-V16** Düzenle, Arşivle ve Yeni plan olmamalı.
- [ ] **AC-DY-E21-İşlev** Düzenle, arşivle, alındı veya kaydet işlemi sunulmaz. Boş ve hata görünümleri E20 ile aynıdır.
- [ ] **AC-DY-E21-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/clinician_patient_page.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
