# E18 · Hastanın yemek planı

[Doktor dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_patient_page.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. E16B veya E23 Yemek Planı eylemi.

## Yerleşim
Üstte açık yüzey, geri oku, hasta adı ve yenileme. İkinci satırdaki başlık tekil “Yemek Planı”. Sağda ekleme düğmesi bulunmaz.

## İçerik ve durum
Kartta Kahvaltı başlığı, “Her gün · 1 porsiyon”, “07:00 – 09:00”, Test satırı 1 ve Test satırı 2, “350 kcal”. Dolu açıklama satır sonlarını koru. Boş alanlara null yazma.

## Kabul
Ekleme, düzenleme, arşivleme ve tamamlanma kutusu yoktur. Güncelleme yalnız listeyi yeniden çeker. Boş liste ve erişim hatasını ayır.

## Görsel referans

![16_Yemek_Plani](../Visual/16_Yemek_Plani.png)

## Uygulama ayrıntıları

Yenileme sırasında seçili kişiyi koru. Veri alınamadığında “Yüklenemedi. Tekrar dene”, boş listede “Aktif plan yok.” göster. Liste çevresinde 12 dp bırak. Başka uzmana ait planı görüntülerken kayıt değiştirme düğmelerini gizle.
