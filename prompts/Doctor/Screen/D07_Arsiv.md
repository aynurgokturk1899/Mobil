# D07 · Arşivleme onayı

**Amaç** — Doktor · Arşivleme onayı görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Planlar.md)

## Promptlar

### P-DR-D07.1 · Giriş ve kapsam

`lib/screens/expert/clinician_patient_page.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. E17 → Arşivle. Arkada aynı hasta ve kart kalır.

### P-DR-D07.2 · Yerleşim ve görsel hiyerarşi

Karartılmış ekran üzerinde x55 y328 yaklaşık 280 × 188 dp Material AlertDialog. Başlık “Plan arşivlensin mi?”. Altına seçili ilacın adını yaz. Örnekte Plan A.

### P-DR-D07.3 · Etkileşim ve durum değişimi

Sağ altta Vazgeç metin düğmesi ve Arşivle dolgulu kapsül. Dışarı dokunma, geri ve vazgeçme yazma üretmez.

“Plan arşivlensin mi?” sorusunun altında seçilen kaydın adını göster. Vazgeç, geri ve dışarı dokunma işlemleri veriyi değiştirmesin. Yalnız Arşivle onayında arşiv tarihini kaydet.

### P-DR-D07.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DR-D07-V14 · Arşiv onayı

Dolu listeyi karart. Ortada Plan arşivlensin mi? sorusu, altında “Plan A”, sağ altta Vazgeç ve Arşivle bulunsun.

Renk kontrolü — (68, 425) → #E3EAE7 · (14, 350) → #A6AAA8

![Arşiv onayı](../Visual/14_Arsivle.png)

#### DR-D07-V22 · Arşiv sonrası

Arşivle onayından sonra pencereyi kapat. Son etkin plan arşivlendiğinde Deneme başlığı, yenile ve ekleme eylemi kalsın. Orta alanda Aktif plan yok. göster.

Renk kontrolü — (10, 310) → #F4FBF8 · (280, 70) → #006A61

![Arşiv sonrası](../Visual/22_Arsiv_Sonrasi.png)

## Kabul kriterleri

- [ ] **AC-DR-D07-V14** Vazgeç aynı kartı korumalı. Arşivle sonrası 22 numaralı görünüm açılmalı.
- [ ] **AC-DR-D07-V22** Yenileme arşivlenen satırı geri getirmemeli. Yeni kayıt oluşturulabilmeli.
- [ ] **AC-DR-D07-İşlev** Onayda archived_at UTC damgası gönder. Plan aktif listeden kaybolur. Geçmiş kullanım kayıtları korunur. Son plan kalktıysa “Aktif plan yok.” görünür.
- [ ] **AC-DR-D07-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/clinician_patient_page.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
