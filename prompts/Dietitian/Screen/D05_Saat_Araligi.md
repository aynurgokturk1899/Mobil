# D05 · Saat aralığı önerileri

**Amaç** — Diyetisyen · Saat aralığı önerileri görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Ogun_Formu.md)

## Promptlar

### P-DY-D05.1 · Giriş ve kapsam

`lib/screens/expert/meal_plan_form.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. D01 veya D06 içinde “Saat aralığı (isteğe bağlı) seç”.

### P-DY-D05.2 · Yerleşim ve görsel hiyerarşi

Dolgulu girişin sağında aşağı ok. PopupMenuButton ile altı satır aç. Saat seçici diyaloğu veya ikinci bitiş alanı ekleme.

### P-DY-D05.3 · Etkileşim ve durum değişimi

07:00 – 09:00, 10:00 – 11:00, 12:00 – 14:00, 15:00 – 16:00, 18:00 – 20:00, 21:00 – 22:00. Uzun çizgi ve boşlukları koru.

Sırayla 07:00 – 09:00, 10:00 – 11:00, 12:00 – 14:00, 15:00 – 16:00, 18:00 – 20:00 ve 21:00 – 22:00 öner. Boş bırakılabilsin.

### P-DY-D05.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DY-D05-V10 · Saat önerileri

Kahvaltı ve 1 porsiyon doluyken saat alanının sağında altı aralık göster.

Renk kontrolü — (12, 14) → #14532D · (310, 370) → #E9EFED

![Saat önerileri](../Visual/10_Saat.png)

## Kabul kriterleri

- [ ] **AC-DY-D05-V10** 07:00 – 09:00 seçimi diğer alanları değiştirmemeli. Alan temizlenebilmelidir.
- [ ] **AC-DY-D05-İşlev** Öneri veya yazılmış metin gönderilebilir. Boş bırakılırsa null yazılır ve E20'de saat satırı oluşmaz.
- [ ] **AC-DY-D05-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/meal_plan_form.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
