# D06 · Öğünü düzenle

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/meal_plan_form.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. E20 içindeki kendi öğün kartında Düzenle. Mevcut satırı aynı forma aktar.

## Yerleşim
Başlık “Öğünü düzenle”. D01 ile aynı boyutlar ve sırayı kullan. Danışan sabit. Gün, öğün adı, porsiyon, saat, çok satırlı yemek listesi ve kalori dolu gelir.

## İçerik ve durum
Örnekte Her gün, Kahvaltı, 1 porsiyon, 07:00 – 09:00, iki test satırı ve 350. Yalnız kalori değişince diğer alanlar aynı kalır. Geri kaydetmez.

## Kabul
Kaydet aynı id üzerinde güncelleme yapar. E20'de ikinci kart oluşmaz. Başkasının kaydında bu eylem sunulmaz.

## Görsel referans

![13_Duzenle](../Visual/13_Duzenle.png)

## Uygulama ayrıntıları

Kayıt kimliğini koru. Bir alanı değiştirip kaydettiğinde yeni satır oluşmamalı. Vazgeç işlemi son kaydedilen değerleri korumalı.
