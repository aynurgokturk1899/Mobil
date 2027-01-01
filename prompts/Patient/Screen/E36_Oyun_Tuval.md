# E36 · Çizim ve tahmin

[Oyun kuralları](../Modules/Cizim_Oyunu.md) · [Doğrulama](../Quality/03_Oyun.md)

## Uygulama görevi

Çizerde seçilen kelime, diğerlerinde boşluksuz harf sayısı görünür. Kalan saniyeyi ve ilerleme çubuğunu aynı saatten besle. Kalan süre 10 saniyenin altına indiğinde uyarı rengi kullan. Kare beyaz tuvalde dokunuşu nokta, sürüklemeyi yuvarlak uçlu çizgi yap. Çizgileri 0–1000 aralığında normalize et.

Çizere yedi renk, kalınlık, beyaz silgi, temizleme ve Pas ver. Alıştırmada Pas yerine Bitir göster. Diğer oyuncularda çizerin adı, en çok 60 karakterli tahmin alanı ve gönderme eylemi olsun. En yeni beş tahmini göster. Doğru cevapta yalnız bir kez 10 takım puanı ekle. Son turda E37 aç.

## Flutter görünümü

390 × 844 dp, DPR 1 ve metin ölçeği 1 ile karşılaştır. E13 içindeki tema ve ortak bileşenleri kullan. Küçük ekranda içeriği kaydırılabilir tut.

![Çizim ve tahmin](../Visual/12_Tuval.png)

## Uygulama ayrıntıları

Tuvali en çok 480 dp genişlikte, iki yanda en az 16 dp payla göster. Renk sırası #20243B, #EB4261, #386EE8, #0D996E, #FF9F19, #8F50DF ve #75432B olsun. Kalınlığı 4 ile 28 arasında altı eşit aralığa böl. Silgi açıkken kalınlık değişince ilk renge dön. Temizleme, gönderilmemiş çizgileri de silsin.
