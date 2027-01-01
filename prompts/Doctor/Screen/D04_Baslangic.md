# D04 · Başlangıç tarihi

**Amaç** — Doktor · Başlangıç tarihi görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Ilac_Formu.md)

## Promptlar

### P-DR-D04.1 · Giriş ve kapsam

`lib/screens/expert/clinician_patient_page.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. D01 veya D06 Başlangıç satırı.

### P-DR-D04.2 · Yerleşim ve görsel hiyerarşi

Açık temalı showDatePicker. Referansta x16 y138. Üst bölüm seçili gün ve kalem simgesi, alt bölüm ay ve ileri geri okları, hafta günleri ve ay ızgarası. Dolu turkuaz daire seçili günü gösterir.

### P-DR-D04.3 · Etkileşim ve durum değişimi

Yeni kayıtta bugün, düzenlemede mevcut tarih seçili. Alt sağ iptal ve onay. Örnekte test ortamı İngilizce olduğundan Select date ve December 2026 görünür. Bu yazıları elle sabitleme.

Tarih seçiciyi mevcut başlangıç gününde aç. Yalnız tarihi kaydet.

### P-DR-D04.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DR-D04-V10 · Başlangıç takvimi

Aralık 2026 takviminde 31 Perşembe seçilsin. Başlık, ay gezinmesi, gün ızgarası ve iki eylemi koru.

Renk kontrolü — (18, 245) → #E3EAE7

![Başlangıç takvimi](../Visual/10_Baslangic.png)

## Kabul kriterleri

- [ ] **AC-DR-D04-V10** Seçim başlangıç alanına 31.12.2026 olarak dönmeli. Bitiş boş kalmalı.
- [ ] **AC-DR-D04-İşlev** Seçim 31.12.2026 ise start_date 2026-12-31 olmalı. İptal tarihi değiştirmez. Tarih değişikliği mevcut bitişi otomatik silmez.
- [ ] **AC-DR-D04-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/clinician_patient_page.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
