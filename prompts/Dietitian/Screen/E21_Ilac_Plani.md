# E21 · Danışanın ilaç planları

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_patient_page.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. E16B veya E23 İlaç Planları eylemi.

## Yerleşim
Açık yüzeyli çubukta geri, Deneme ve Yenile. Altında x16 İlaç Planları. Sağ üstte Yeni plan veya Yeni öğün bulunmaz.

## İçerik ve durum
İlk kartta Test plan, “Test · Her gün · 10:00”, “01.01.2026 itibarıyla”. Bitiş varsa başlangıç – bitiş kullan. Talimat doluysa yeni satıra ekle. Kartta işlem satırı yok.

## Kabul
Düzenle, arşivle, alındı veya kaydet işlemi sunulmaz. Boş ve hata görünümleri E20 ile aynıdır.

## Görsel referans

![16_Ilac_Plani](../Visual/16_Ilac_Plani.png)

## Uygulama ayrıntıları

Yenileme sırasında seçili kişiyi koru. Veri alınamadığında “Yüklenemedi. Tekrar dene”, boş listede “Aktif plan yok.” göster. Liste çevresinde 12 dp bırak. Başka uzmana ait planı görüntülerken kayıt değiştirme düğmelerini gizle.
