# E35 · Kelime seçimi

[Oyun kuralları](../Modules/Cizim_Oyunu.md) · [Doğrulama](../Quality/03_Oyun.md)

## Uygulama görevi

Üstte Tur 1/6 · 0 puan örneğindeki gibi bir tabanlı turu göster. Çizer kendi sırasını, diğerleri çizerin adını görür. Önceki turun tek satırlık sonucunu sonraki seçimde göster. Çizerde kalem simgesi ve üç kelime düğmesi, diğerlerinde kum saati ve bekleme açıklaması kullan. İlk seçeneği turuncu vurgula. Başka kelimeler puanı ve sırayı değiştirmez. Süre ancak seçimle başlar. Alıştırmada diğer oyunculara ait bilgileri gizle.

## Flutter görünümü

390 × 844 dp, DPR 1 ve metin ölçeği 1 ile karşılaştır. E13 içindeki tema ve ortak bileşenleri kullan. Küçük ekranda içeriği kaydırılabilir tut.

![Kelime seçimi](../Visual/08_Kelime.png)

## Uygulama ayrıntıları

Sıra metnini altın renkte, durum simgesini 52 dp, soruyu 23 sp kalın ve ortalanmış göster. Çizere “Ne çizmek istersin?”, bekleyenlere “Arkadaşın kelime seçiyor…” yaz. Başka kelimeler eylemi yalnız çizerde görünsün.
