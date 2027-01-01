# E20 · Danışanın yemek çizelgesi

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_patient_page.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. E16A satırı veya E23 Yemek Çizelgesi → page 2. Alt navigasyon görünmez.

## Yerleşim
Üstte açık tema yüzeyi, geri oku, danışan adı Deneme, sağda Yenile. İkinci satırda x16 “Yemek Çizelgesi”, sağda x238 y64 artı simgeli “Yeni öğün”. Boşken kalan alan ortasında “Aktif plan yok.”.

## İçerik ve durum
Dolu örnek kart x16 y128. Başlık Kahvaltı. Ayrı satırlarda Her gün · 1 porsiyon, 07:00 – 09:00, Test satırı 1, Test satırı 2, 350 kcal. Boş isteğe bağlı alanlar yer tutmasın. Kendi kaydında altta ortalanan Düzenle ve Arşivle.

## Kabul
Yeni öğün D01, Düzenle D06, Arşivle D07 açar. Arşiv sonrası son satır kaybolmalı, Yeni öğün görünmeye devam etmeli. Hata ve boş durumu ayır.

## Görsel referans

![05_Bos_Cizelge](../Visual/05_Bos_Cizelge.png)

![12_Cizelge](../Visual/12_Cizelge.png)

![22_Arsiv_Sonrasi](../Visual/22_Arsiv_Sonrasi.png)

## Uygulama ayrıntıları

Yenileme sırasında seçili kişiyi koru. Veri alınamadığında “Yüklenemedi. Tekrar dene”, boş listede “Aktif plan yok.” göster. Liste çevresinde 12 dp bırak. Başka uzmana ait planı görüntülerken kayıt değiştirme düğmelerini gizle.
