# Tahmin gönderme

## Amaç ve bağlam

[Oyun akışı](../Modules/Cizim_Oyunu.md) · [Örnek oyun](../Quality/04_Puan_ve_Arsiv.md) · [Rol sınırları](../Security/Oyun.md)

## P-H-E40 · Ekranı oluştur

Çizer Ece kelimeyi seçince 5 harf ve 60 sn görünür. Tuvali beyaz ve yalnız okunur yap. Altında Tahminini yaz… alanı ve gönder simgesi yer alır. Boş tahmini yollama. 60 karakter sınırı kullan. En yeni beş tahmini göster. İlk doğru yanıtta turu bir kez bitir. Çizim araçlarını gizle.

![Tahmin gönderme](../Visual/21_Tahmin.png)

## Kabul kriterleri

- [ ] AC-H-E40.1 · Referanstaki oyun durumu, görünür metinler ve kontrol sırası aynı olmalıdır.
- [ ] AC-H-E40.2 · Bu görünümü açmak skoru değiştirmemeli, turu yinelememeli veya aktif cevabı ifşa etmemelidir.

## Kapsam dışı ve çıktılar

Yeni bir sağlık rotası açma. GameRoomScreen içinde uygula. Geçişi ve görünmeyen kontrolleri widget testiyle doğrula.
