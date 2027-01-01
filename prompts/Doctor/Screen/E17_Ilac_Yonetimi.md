# E17 · Hastanın ilaç yönetimi

**Amaç** — Doktor · Hastanın ilaç yönetimi görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Planlar.md)

## Promptlar

### P-DR-E17.1 · Giriş ve kapsam

`lib/screens/expert/clinician_patient_page.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. E16A satırı veya E23 İlaç Yönetimi düğmesi, page 2.

### P-DR-E17.2 · Yerleşim ve görsel hiyerarşi

Üstte açık renkli çubuk, geri oku, hasta adı ve Yenile. Alt çubuk yok. İkinci satır x16 “İlaç Yönetimi”, sağda x243 y64 artı simgeli “Yeni plan”. Boşsa kalan alanın ortasında “Aktif plan yok.”.

### P-DR-E17.3 · Etkileşim ve durum değişimi

Kayıtlı kart x16 y128. Başlık Plan A, ayrıntılar sırayla “Test · Her gün · 09:00”, “31.12.2026 itibarıyla” ve “Örnek açıklama”. Bitiş varsa tarihleri uzun çizgi ile ayır. Yalnız kendi planında altta ortalı Düzenle ve Arşivle.

Yenileme sırasında seçili kişiyi koru. Veri alınamadığında “Yüklenemedi. Tekrar dene”, boş listede “Aktif plan yok.” göster. Liste çevresinde 12 dp bırak. Başka uzmana ait planı görüntülerken kayıt değiştirme düğmelerini gizle.

### P-DR-E17.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DR-E17-V05 · Boş plan

Deneme başlığında geri ve yenile bulunmalı. Plan türü solda, ekleme eylemi sağda, Aktif plan yok. ekran ortasında olmalı.

Renk kontrolü — (10, 310) → #F4FBF8 · (280, 70) → #006A61

![Boş plan](../Visual/05_Bos_Plan.png)

#### DR-E17-V12 · İlaç kartı

İlaç Yönetimi altında Plan A, doz Test, Her gün, 09:00, başlangıç ve açıklamayı göster. Son satır Düzenle ve Arşivle olsun.

Renk kontrolü — (10, 330) → #F4FBF8 · (310, 163) → #EFF5F2

![İlaç kartı](../Visual/12_Plan.png)

#### DR-E17-V22 · Arşiv sonrası

Son etkin plan arşivlendiğinde Deneme başlığı, yenile ve ekleme eylemi kalsın. Orta alanda Aktif plan yok. göster.

Renk kontrolü — (10, 310) → #F4FBF8 · (280, 70) → #006A61

![Arşiv sonrası](../Visual/22_Arsiv_Sonrasi.png)

## Kabul kriterleri

- [ ] **AC-DR-E17-V05** Yeni kayıt formu açılmalı. İptal edilirse boş listeye tek dönüş yapılmalı.
- [ ] **AC-DR-E17-V12** Düzenle aynı kaydı açmalı. Arşivle penceresinde Plan A yazmalı.
- [ ] **AC-DR-E17-V22** Yenileme arşivlenen satırı geri getirmemeli. Yeni kayıt oluşturulabilmeli.
- [ ] **AC-DR-E17-İşlev** Yeni plan D01, Düzenle D06, Arşivle D07 açar. Son kayıt arşivlenince ekleme düğmesi kalır. Hatada “Yüklenemedi. Tekrar dene” görünür.
- [ ] **AC-DR-E17-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/clinician_patient_page.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
