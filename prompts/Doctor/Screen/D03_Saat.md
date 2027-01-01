# D03 · Saat seçimi

**Amaç** — Doktor · Saat seçimi görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Ilac_Formu.md)

## Promptlar

### P-DR-D03.1 · Giriş ve kapsam

`lib/screens/expert/clinician_patient_page.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. Saat satırına dokun. Seçici başlangıç saati mevcut period değeridir.

### P-DR-D03.2 · Yerleşim ve görsel hiyerarşi

Material showTimePicker kullan. Ekranı karart, ortada yuvarlatılmış diyalog. 390 dp örneğinde x16 y164. Üstte büyük saat ve dakika, altta kadran, sol altta klavye simgesi, sağda iptal ve onay.

### P-DR-D03.3 · Etkileşim ve durum değişimi

Test ortamında 9:00 AM gösterilir. Material düğme metinleri ve 12/24 saat düzeni uygulama yerelleştirmesini izlesin. Form satırında iki basamaklı 24 saat HH:mm biçimi kullan.

Saati iki basamaklı saat ve dakika şeklinde göster. Seçim iptalinde ilk değer korunmalı.

### P-DR-D03.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DR-D03-V09 · Saat penceresi

Formu karart. Analog seçicide 9, 00 ve AM durumunu göster. Altta klavye simgesi ve iptal ile onay eylemleri yer alsın.

Renk kontrolü — (50, 250) → #9EF2E6 · (20, 230) → #E3EAE7

![Saat penceresi](../Visual/09_Saat.png)

## Kabul kriterleri

- [ ] **AC-DR-D03-V09** Onaylandığında formdaki saat 09:00 olmalı. İptal değeri korumalı.
- [ ] **AC-DR-D03-İşlev** İptal önceki saati korur. Örnek 9:05 seçimi 09:05 görünmeli. Başka form alanına yazma.
- [ ] **AC-DR-D03-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/clinician_patient_page.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
