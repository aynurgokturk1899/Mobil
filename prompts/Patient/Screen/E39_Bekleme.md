# Kelime seçimini bekleme

## Amaç ve bağlam

[Oyun akışı](../Modules/Cizim_Oyunu.md) · [Örnek oyun](../Quality/04_Puan_ve_Arsiv.md) · [Rol sınırları](../Security/Oyun.md)

## P-H-E39 · Ekranı oluştur

Ada olarak ikinci turu bekle. Tur 2/6 ve 5 puan, Ece adı, sıralama ve FIRÇA sonucunu göster. Ortada kum saati ve Arkadaşın kelime seçiyor… metni yer alsın. Çizerin seçeneklerini, aktif cevabı ve tahmin alanını açma. Seçimle E40 görünümüne geç.

![Kelime seçimini bekleme](../Visual/20_Bekleme.png)

## Kabul kriterleri

- [ ] AC-H-E39.1 · Referanstaki oyun durumu, görünür metinler ve kontrol sırası aynı olmalıdır.
- [ ] AC-H-E39.2 · Bu görünümü açmak skoru değiştirmemeli, turu yinelememeli veya aktif cevabı ifşa etmemelidir.

## Kapsam dışı ve çıktılar

Yeni bir sağlık rotası açma. GameRoomScreen içinde uygula. Geçişi ve görünmeyen kontrolleri widget testiyle doğrula.
