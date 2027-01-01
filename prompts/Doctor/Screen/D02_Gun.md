# D02 · Gün seçimi

[Doktor dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_patient_page.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. D01 veya D06 içindeki Gün alanı.

## Yerleşim
Alt çizgili DropdownButtonFormField kullan. Üstte Gün etiketi, altta seçilen metin ve sağda aşağı ok. Menü açıldığında aktif satırı vurgula.

## İçerik ve durum
Her gün, Pazartesi, Salı, Çarşamba, Perşembe, Cuma, Cumartesi, Pazar sırasını 0–7 değerlerine eşleştir. Tek seçim yap. Günleri elle yazdırma.

## Kabul
Pazar seçilirse gün değeri 7. Menü dışına dokunmak gün ve diğer alanları değiştirmez.

## Görsel referans

![08_Gun](../Visual/08_Gun.png)

## Uygulama ayrıntıları

Pazartesi ile Pazar arasındaki yedi günün her birini ve Her gün seçeneğini sırayla dene. Önceki değeri yalnız yeni satır seçildiğinde değiştir. Kaydı yeniden açtığında aynı etiket görünmeli.
