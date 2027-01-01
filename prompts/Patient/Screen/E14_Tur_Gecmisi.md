# E14 · Tur geçmişi

[Oyun kuralları](../Modules/Cizim_Oyunu.md) · [Doğrulama](../Quality/03_Oyun.md)

## Uygulama görevi

Üstteki geçmiş ikonundan sürükleme tutamaçlı SafeArea alt panelini aç. Tur geçmişi başlığını 21 sp kalın, Bu oturumdaki sonuçlar yazısını ikincil renkte göster. Son tamamlanan tur en üsttedir. Açık oyunun sonuçlarını önceki yerel sonuçlarla birleştir. Aktif kelimeyi gizle. Boşsa Henüz tamamlanan tur yok. metnini yaz. Kapatıp açmak satırları çoğaltmamalı. E37'nin kronolojik sırasını burada ters çevir.

## Flutter görünümü

390 × 844 dp, DPR 1 ve metin ölçeği 1 ile karşılaştır. E13 içindeki tema ve ortak bileşenleri kullan. Küçük ekranda içeriği kaydırılabilir tut.

![Tur geçmişi](../Visual/11_Gecmis.png)

## Uygulama ayrıntıları

Sürükleme tutamacı altında solda, sağda ve altta 20 dp boşluk bırak. Boş durumda metnin üst ve altına 24 dp ekle. Dolu listede her sonucu altın kupa simgesiyle başlat.
