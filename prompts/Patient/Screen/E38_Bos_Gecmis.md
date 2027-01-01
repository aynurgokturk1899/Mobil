# Boş oyun geçmişi

## Amaç ve bağlam

[Oyun akışı](../Modules/Cizim_Oyunu.md) · [Örnek oyun](../Quality/04_Puan_ve_Arsiv.md) · [Rol sınırları](../Security/Oyun.md)

## P-H-E38 · Ekranı oluştur

Henüz tur bitirmemiş hesapta lobiden Oyun geçmişi seç. Tutamaçlı paneli ekranın yüzde 72 yüksekliğinde göster. Başlık 22 sp kalın, ikincil metin Bu cihazdaki son 50 oyun olsun. Dikey 24 dp boşlukta Henüz tamamlanan tur yok. yaz. Kapatınca lobi korunur.

![Boş oyun geçmişi](../Visual/19_Bos_Gecmis.png)

## Kabul kriterleri

- [ ] AC-H-E38.1 · Referanstaki oyun durumu, görünür metinler ve kontrol sırası aynı olmalıdır.
- [ ] AC-H-E38.2 · Bu görünümü açmak skoru değiştirmemeli, turu yinelememeli veya aktif cevabı ifşa etmemelidir.

## Kapsam dışı ve çıktılar

Yeni bir sağlık rotası açma. GameRoomScreen içinde uygula. Geçişi ve görünmeyen kontrolleri widget testiyle doğrula.
