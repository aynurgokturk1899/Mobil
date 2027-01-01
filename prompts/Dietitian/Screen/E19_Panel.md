# E19 · Diyetisyen Paneli

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_panel.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. Onaylı diyetisyen oturumu veya Ana Sayfa sekmesi. Başlangıç tab 0.

## Yerleşim
İlk satırda #14964B, 16 dp köşeli ve 12 dp iç paylı kare içinde beyaz spa_outlined. 12 dp sonra “Hoş geldiniz” #51637C, altına 25 sp serif kalın #10192C “Dyt. Test”. Baştaki Dr veya Dyt unvanını kaldırıp Dyt. önekini yalnız bir kez yaz. Varsa uzmanlık notunu ekle. 14 dp sonra 16 dp #13803E onay simgesi, 7 dp aralık ve #14633C w600 “Danışan listesi güncellendi”.

## İçerik ve durum
20 dp sonra y186'da iki sayaç. Ardından y327'de Aktif Danışanlarım ve sayı, E23 kartları, turuncu Gelen Mesajlar başlığı ve E24 satırları. 390 dp testinde ilk kart x16 y361, genişlik 358. Başlangıçta bir danışan ve bir istek vardır.

## Kabul
Onay Bekleyenler E22, Hasta Mesajları E24, zil E06 açar. Yenile sekmeyi değiştirmez. Onay sonrası 0 yeni istek ve 2 danışan görünür. Gelen kutusu okunsa da mesaj sayısı 1 kalabilir.

## Görsel referans

![01_Panel](../Visual/01_Panel.png)

![20_Onay_Sonrasi](../Visual/20_Onay_Sonrasi.png)

## Uygulama ayrıntıları

Karşılama adını 25 sp serif yazıyla göster. Onay Bekleyenler ile mesaj sayacını farklı veri kaynaklarından hesapla. Bir sayaca dokunup geri döndüğünde kişi listesini yenile. Yenileme sırasında aynı isteğin iki kez onaylanmasına izin verme.
