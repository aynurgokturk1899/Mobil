# D05 · Bitiş tarihi ve temizleme

**Amaç** — Doktor · Bitiş tarihi ve temizleme görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Ilac_Formu.md)

## Promptlar

### P-DR-D05.1 · Giriş ve kapsam

`lib/screens/expert/clinician_patient_page.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. Bitiş tarihi seç satırına dokun.

### P-DR-D05.2 · Yerleşim ve görsel hiyerarşi

D04 ile aynı görünümü kullan. Önceden seçilmiş bitiş yoksa başlangıç tarihinin ayı ve günü vurgulanır. Bitiş zorunlu değildir.

### P-DR-D05.3 · Etkileşim ve durum değişimi

Onaydan sonra “Bitiş: 15.12.2026” biçiminde göster. Satırın sağında clear simgesi. Temizle basıldığında tarih null olur ve “Bitiş tarihi seç” geri gelir.

Bitiş seçilmemişse takvimi başlangıç gününde aç. Temizlendiğinde “Bitiş tarihi seç” yazısına dön.

### P-DR-D05.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DR-D05-V21 · Bitiş takvimi

Bitiş yokken başlangıç günü 31 Aralık seçili açılsın. Takvim arkasında Plan A formunu koru.

Renk kontrolü — (18, 245) → #E3EAE7

![Bitiş takvimi](../Visual/21_Bitis.png)

## Kabul kriterleri

- [ ] **AC-DR-D05-V21** 15 Aralık seçilip kaydedilince 23 numaralı hata durumu oluşmalı.
- [ ] **AC-DR-D05-İşlev** Başlangıçla aynı gün kabul edilir. Daha erken tarih seçilebilse de kaydetme anında D08 görünür. İptal diğer alanları etkilemez.
- [ ] **AC-DR-D05-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/clinician_patient_page.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
