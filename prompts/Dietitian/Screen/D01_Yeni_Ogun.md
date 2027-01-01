# D01 · Yeni öğün

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/meal_plan_form.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. E20 Yeni öğün eylemi. MealPlanForm row null.

## Yerleşim
56 dp #14532D üst çubuk, beyaz geri ve “Yeni öğün”. Kaydırılan form 20 dp paylı. Deneme titleLarge. 20 dp sonra y124 Gün, ardından sırasıyla y196 Öğün adı, y268 Porsiyon, y340 Saat aralığı (isteğe bağlı). Alanlar x20 ve 350 dp genişlikte. Gün dışında beyaz dolgu, köşe 14, etiket daima üstte. Önerili alanlarda “Seçin veya yazın” ve sağ ok aşağı.

## İçerik ve durum
24 dp sonra yeşil restaurant simgesi, 10 dp aralık, 17 sp kalın “Bu öğünde ne yenilecek?”. y460 Yemek listesi alanı en az dört satır. Altında “Her yiyeceği miktarıyla ayrı satıra yazın. Hasta bu listeyi öğün kartında görecek.”. y640 Kalori (isteğe bağlı), “Örn. 350”. 20 dp sonra #087D49 tam genişlikte Kaydet, y720. Düğme form ile kaydırılır.

## Kabul
Kaydederken “Kaydediliyor…” ve kilitli form. Başarıda E20'ye dön. Hata metni “Öğün kaydedilemedi. Bağlantınızı ve danışan onayını kontrol edin.”. Örnek yiyecek ipuçlarını gerçek kayıt olarak gönderme.

## Görsel referans

![06_Yeni_Ogun](../Visual/06_Yeni_Ogun.png)

![11_Dolu_Form](../Visual/11_Dolu_Form.png)

## Uygulama ayrıntıları

Formu kaydırılabilir yap. Klavye açıldığında son alan ve Kaydet düğmesine ulaşılabilsin. Üstte seçilen kişinin adını göster. Başarıyla kaydedildiğinde yalnız ilgili plan listesini yenile.
