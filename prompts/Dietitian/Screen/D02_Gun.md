# D02 · Gün seçimi

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/meal_plan_form.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. D01 veya D06 içinde Gün alanına dokun.

## Yerleşim
DropdownButtonFormField kullan. İlk değer “Her gün”. Açık menü örnekte y120 civarında başlar, yatayda ekranı kaplar, seçili satır koyulaşır. Satırlar 48 dp.

## İçerik ve durum
Her gün, Pazartesi, Salı, Çarşamba, Perşembe, Cuma, Cumartesi, Pazar sırasını 0–7 ile eşleştir. Metin girişine izin verme.

## Kabul
Pazar seçiminde kayıt alanı gün değeri 7 olmalı. Dışarı dokunup kapatmak önceki seçimi ve metinleri korur.

## Görsel referans

![21_Gun](../Visual/21_Gun.png)

## Uygulama ayrıntıları

Pazartesi ile Pazar arasındaki yedi günün her birini ve Her gün seçeneğini sırayla dene. Önceki değeri yalnız yeni satır seçildiğinde değiştir. Kaydı yeniden açtığında aynı etiket görünmeli.
