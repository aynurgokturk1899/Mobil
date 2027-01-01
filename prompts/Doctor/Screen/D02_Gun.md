# D02 · Gün seçimi

**Amaç** — Doktor · Gün seçimi görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Ilac_Formu.md)

## Promptlar

### P-DR-D02.1 · Giriş ve kapsam

`lib/screens/expert/clinician_patient_page.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. D01 veya D06 içindeki Gün alanına dokunarak aç.

### P-DR-D02.2 · Yerleşim ve görsel hiyerarşi

Alt çizgili DropdownButtonFormField kullan. Üstte Gün etiketi, altta seçilen metin ve sağda aşağı ok. Menü açıldığında aktif satırı vurgula.

### P-DR-D02.3 · Etkileşim ve durum değişimi

Her gün, Pazartesi, Salı, Çarşamba, Perşembe, Cuma, Cumartesi, Pazar sırasını 0–7 değerlerine eşleştir. Tek seçim yap. Günleri elle yazdırma.

Pazartesi ile Pazar arasındaki yedi günün her birini ve Her gün seçeneğini sırayla dene. Önceki değeri yalnız yeni satır seçildiğinde değiştir. Kaydı yeniden açtığında aynı etiket görünmeli.

### P-DR-D02.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DR-D02-V08 · Gün menüsü

Gün alanını aç. Her gün vurgusu altında Pazartesi ile Pazar arasındaki yedi seçeneği sırala.

Renk kontrolü — (290, 355) → #F4FBF8

![Gün menüsü](../Visual/08_Gun.png)

## Kabul kriterleri

- [ ] **AC-DR-D02-V08** Menü kapanınca sadece seçilen gün değişmeli. Dışarı dokunmak ilk seçimi korumalı.
- [ ] **AC-DR-D02-İşlev** Pazar seçilirse gün değeri 7. Menü dışına dokunmak gün ve diğer alanları değiştirmez.
- [ ] **AC-DR-D02-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/clinician_patient_page.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
