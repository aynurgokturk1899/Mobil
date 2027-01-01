# D08 · Zorunlu alan ve tarih hataları

**Amaç** — Doktor · Zorunlu alan ve tarih hataları görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Ilac_Formu.md)

## Promptlar

### P-DR-D08.1 · Giriş ve kapsam

`lib/screens/expert/clinician_patient_page.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. Boş formu gönder veya başlangıçtan erken bitiş seçip kaydet.

### P-DR-D08.2 · Yerleşim ve görsel hiyerarşi

Boş ilaç adı ve dozda etiket, alt çizgi ve “Bu alan gerekli” kırmızı. Açıklamada hata yok. İki alan hatasında Kaydet y544'e kayar. Boşluklardan oluşan değerleri reddet.

### P-DR-D08.3 · Etkileşim ve durum değişimi

Başlangıç 31.12.2026 ve bitiş 15.12.2026 olsun. Bitiş satırının altında “Bitiş tarihi başlangıçtan önce olamaz.” göster. Kaydet düğmesi örnekte y524. Formu kapatma.

İlk hatalı denemede veritabanına yazma. Geçerli alanları ve seçilen günü koru. Hatalı değeri düzelttikten sonra yeniden gönderildiğinde yalnız bir plan oluşmalı.

### P-DR-D08.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DR-D08-V07 · Eksik ilaç

Boş formu gönder. İlaç adı ve Doz alanlarının alt çizgilerini kırmızı yap. İkisinin altında Bu alan gerekli göster.

Renk kontrolü — (10, 340) → #F4FBF8 · (40, 562) → #006A61

![Eksik ilaç](../Visual/07_Zorunlu.png)

#### DR-D08-V23 · Tarih sırası hatası

Başlangıç 31.12.2026 iken bitişi 15.12.2026 yap. Sağda temizleme simgesi ve altta Bitiş tarihi başlangıçtan önce olamaz. uyarısı göster.

Renk kontrolü — (10, 340) → #F4FBF8 · (40, 543) → #006A61

![Tarih sırası hatası](../Visual/23_Tarih_Hatasi.png)

## Kabul kriterleri

- [ ] **AC-DR-D08-V07** Açıklama hata almamalı. Saat ve tarih korunmalı.
- [ ] **AC-DR-D08-V23** Yazma yapılmamalı. Bitişi temizlemek diğer alanları korumalı.
- [ ] **AC-DR-D08-İşlev** Hatalı girişte repository çağrısı yapılmaz. Hatalı bitişi temizleyip kaydetmek mümkün olmalı. Yazılan ad, doz ve açıklama silinmemeli.
- [ ] **AC-DR-D08-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/clinician_patient_page.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
