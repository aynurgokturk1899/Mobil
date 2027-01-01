# D01 · Yeni öğün

**Amaç** — Diyetisyen · Yeni öğün görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Ogun_Formu.md)

## Promptlar

### P-DY-D01.1 · Giriş ve kapsam

`lib/screens/expert/meal_plan_form.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. E20 Yeni öğün eylemi. Formu yeni kayıt için boş aç.

### P-DY-D01.2 · Yerleşim ve görsel hiyerarşi

56 dp #14532D üst çubuk, beyaz geri ve “Yeni öğün”. Kaydırılan form 20 dp paylı. Deneme titleLarge. 20 dp sonra y124 Gün, ardından sırasıyla y196 Öğün adı, y268 Porsiyon, y340 Saat aralığı (isteğe bağlı). Alanlar x20 ve 350 dp genişlikte. Gün dışında beyaz dolgu, köşe 14, etiket daima üstte. Önerili alanlarda “Seçin veya yazın” ve sağ ok aşağı.

### P-DY-D01.3 · Etkileşim ve durum değişimi

24 dp sonra yeşil restaurant simgesi, 10 dp aralık, 17 sp kalın “Bu öğünde ne yenilecek?”. y460 Yemek listesi alanı en az dört satır. Altında “Her yiyeceği miktarıyla ayrı satıra yazın. Hasta bu listeyi öğün kartında görecek.”. y640 Kalori (isteğe bağlı), “Örn. 350”. 20 dp sonra #087D49 tam genişlikte Kaydet, y720. Düğme form ile kaydırılır.

Formu kaydırılabilir yap. Klavye açıldığında son alan ve Kaydet düğmesine ulaşılabilsin. Üstte seçilen kişinin adını göster. Başarıyla kaydedildiğinde yalnız ilgili plan listesini yenile.

### P-DY-D01.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DY-D01-V06 · Yeni öğün

Yeşil başlığın altında Deneme, Gün, Öğün adı, Porsiyon, Saat aralığı, yemek listesi ve kalori alanlarını dikey sırala. Örnek gıdaları ipucu olarak göster.

Renk kontrolü — (12, 15) → #14532D · (34, 101) → #F4FBF8

![Yeni öğün](../Visual/06_Yeni_Ogun.png)

#### DY-D01-V11 · Kayda hazır öğün

Her gün, Kahvaltı, 1 porsiyon, 07:00 – 09:00, iki ayrı Test satırı ve 350 kalori gir. Kalori alanında odak çizgisi göster.

Renk kontrolü — (12, 15) → #14532D · (35, 740) → #087D49

![Kayda hazır öğün](../Visual/11_Dolu_Form.png)

## Kabul kriterleri

- [ ] **AC-DY-D01-V06** Her gün seçili olmalı. Öneri metni kayıt değeri sayılmamalı.
- [ ] **AC-DY-D01-V11** Kaydet tek öğün oluşturmalı. 12 numaralı görünümde her iki satır görünmeli.
- [ ] **AC-DY-D01-İşlev** Kaydederken “Kaydediliyor…” ve kilitli form. Başarıda E20'ye dön. Hata metni “Öğün kaydedilemedi. Bağlantınızı ve danışan onayını kontrol edin.”. Örnek yiyecek ipuçlarını gerçek kayıt olarak gönderme.
- [ ] **AC-DY-D01-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/meal_plan_form.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
