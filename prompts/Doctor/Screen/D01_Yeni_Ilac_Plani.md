# D01 · Yeni ilaç planı

[Doktor dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_patient_page.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. E17 → Yeni plan. _PlanForm satır olmadan açılır.

## Yerleşim
Üstte geri oku ve Deneme. Gövde Form içinde 20 dp paylı ListView. Yüzey açık. x20 y76 “İlaç planı” headlineSmall. 350 dp genişlikte üç alt çizgili alan. İlaç adı, Doz, Açıklama (isteğe bağlı). Alt çizgiler y164, 220 ve 276. Yuvarlak kutu veya fazladan simge ekleme.

## İçerik ve durum
Gün açılır alanı, Saat, Başlangıç, Bitiş tarihi seç sırasını koru. Gün ilk değeri Her gün. Saat sağda 09:00. Başlangıçta yerel tarih. ListTile başlıkları x36. En altta x20 y504, 350 × 40 dp dolgulu Kaydet. Düğme içerikle kayar.

## Kabul
Kaydederken “Kaydediliyor…” ve kapalı düğme. Başarıda E17 yenilenir. Hata “Plan kaydedilemedi. Bağlantıyı ve hasta onayını kontrol edin.”. Değerler korunmalı.

## Görsel referans

![06_Yeni_Plan](../Visual/06_Yeni_Plan.png)

![11_Dolu_Form](../Visual/11_Dolu_Form.png)

## Uygulama ayrıntıları

Formu kaydırılabilir yap. Klavye açıldığında son alan ve Kaydet düğmesine ulaşılabilsin. Üstte seçilen kişinin adını göster. Başarıyla kaydedildiğinde yalnız ilgili plan listesini yenile.
