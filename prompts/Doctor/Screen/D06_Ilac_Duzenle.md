# D06 · Plan düzenleme

[Doktor dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_patient_page.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. E17 → Düzenle. İlaç satırını ve hastayı aynı forma aktar.

## Yerleşim
Ekleme ile aynı “İlaç planı” başlığını ve alt çizgili alanları kullan. Deneme üst çubukta kalır. Alan etiketleri dolu değerlerin üzerinde küçük gösterilir.

## İçerik ve durum
Örnek Plan A, Test, Örnek açıklama, Her gün, 09:00, 31.12.2026 ve boş bitiş. Yalnız değişen alanı güncelle. Form geri tuşunda kayıt üretme.

## Kabul
Kaydet aynı id için güncelleme yapmalı. E17'de ikinci kart oluşmamalı. Diğer doktorun planı için Düzenle sunulmaz.

## Görsel referans

![13_Duzenle](../Visual/13_Duzenle.png)

## Uygulama ayrıntıları

Kayıt kimliğini koru. Bir alanı değiştirip kaydettiğinde yeni satır oluşmamalı. Vazgeç işlemi son kaydedilen değerleri korumalı.
