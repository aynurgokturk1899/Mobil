# E15 · Doktor Paneli

[Doktor dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_panel.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. Onaylı doktor oturumu veya Panel sekmesi. Başlangıç tab 0.

## Yerleşim
İlk satırda #087CAA, 16 dp köşeli ve 12 dp iç paylı kare içinde beyaz medical_services_outlined. 12 dp sonra “Hoş geldiniz” #51637C, altına 25 sp serif kalın #10192C “Dr. Test”. Baştaki Dr veya Dyt unvanını kaldırıp Dr. önekini yalnız bir kez yaz. Varsa uzmanlık notunu ekle. Durum satırı ekleme.

## İçerik ve durum
Karşılama satırının ardından y152 konumunda iki sayaç. Ardından y293 konumunda Kayıtlı Hastalarım ve sayı, E23 kartları, turuncu Gelen Mesajlar başlığı ve E24 satırları. 390 dp testinde ilk kart x16 y327, genişlik 358. Başlangıçta bir hasta ve bir istek vardır.

## Kabul
Onay Bekleyenler E22, Hasta Mesajları E24, zil E06 açar. Yenile sekmeyi değiştirmez. Onay sonrası 0 yeni istek ve 2 hasta görünür. Gelen kutusu okunsa da mesaj sayısı 1 kalabilir.

## Görsel referans

![01_Panel](../Visual/01_Panel.png)

![20_Onay_Sonrasi](../Visual/20_Onay_Sonrasi.png)

## Uygulama ayrıntıları

Karşılama adını 25 sp serif yazıyla göster. Onay Bekleyenler ile mesaj sayacını farklı veri kaynaklarından hesapla. Bir sayaca dokunup geri döndüğünde kişi listesini yenile. Yenileme sırasında aynı isteğin iki kez onaylanmasına izin verme.
