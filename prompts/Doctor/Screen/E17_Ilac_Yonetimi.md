# E17 · Hastanın ilaç yönetimi

[Doktor dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_patient_page.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. E16A satırı veya E23 İlaç Yönetimi düğmesi, page 2.

## Yerleşim
Üstte açık renkli çubuk, geri oku, hasta adı ve Yenile. Alt çubuk yok. İkinci satır x16 “İlaç Yönetimi”, sağda x243 y64 artı simgeli “Yeni plan”. Boşsa kalan alanın ortasında “Aktif plan yok.”.

## İçerik ve durum
Kayıtlı kart x16 y128. Başlık Plan A, ayrıntılar sırayla “Test · Her gün · 09:00”, “31.12.2026 itibarıyla” ve “Örnek açıklama”. Bitiş varsa tarihleri uzun çizgi ile ayır. Yalnız kendi planında altta ortalı Düzenle ve Arşivle.

## Kabul
Yeni plan D01, Düzenle D06, Arşivle D07 açar. Son kayıt arşivlenince ekleme düğmesi kalır. Hatada “Yüklenemedi. Tekrar dene” görünür.

## Görsel referans

![05_Bos_Plan](../Visual/05_Bos_Plan.png)

![12_Plan](../Visual/12_Plan.png)

![22_Arsiv_Sonrasi](../Visual/22_Arsiv_Sonrasi.png)

## Uygulama ayrıntıları

Yenileme sırasında seçili kişiyi koru. Veri alınamadığında “Yüklenemedi. Tekrar dene”, boş listede “Aktif plan yok.” göster. Liste çevresinde 12 dp bırak. Başka uzmana ait planı görüntülerken kayıt değiştirme düğmelerini gizle.
