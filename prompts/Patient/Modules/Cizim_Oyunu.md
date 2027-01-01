# Çizelim • G09

İki giriş yolunu tek GameRoomScreen üzerinde birleştir. Hasta E07 içinden gelir. Web misafiri ayrı lib/game_main.dart ile uygulama hesabı açmadan oynar. [Oturum ve yetki](../Security/Oyun.md), [Oda iletişimi](../Layers/Oyun.md) ve [Kabul testleri](../Quality/03_Oyun.md) birlikte uygulanır.

## Ekran akışı

1. [E13 · Oyun odası](../Screen/E13_Oyun_Lobisi.md)
2. [E34 · Davet ve bekleme odası](../Screen/E34_Oyun_Davet.md)
3. [E35 · Kelime seçimi](../Screen/E35_Oyun_Kelime_Secimi.md)
4. [E36 · Çizim ve tahmin](../Screen/E36_Oyun_Tuval.md)
5. [E37 · Oyun sonu](../Screen/E37_Oyun_Sonuc.md)
6. [E14 · Oyun geçmişi](../Screen/E14_Tur_Gecmisi.md)

E14 üst çubuktan açılan geçici paneldir. Tek başıma çiz seçiminde E34 ve E37 aşamalarını atla. Tek kişilik alıştırma Bitir ile seçime döner.

## Çok oyunculu tur kuralları

| Kişi | Tur | Tüm turlar bilinirse oyuncu puanları toplamı |
|---|---|---|
| 2 | 4 | 60 |
| 3 | 6 | 90 |
| 4 | 8 | 120 |
| 5 | 10 | 150 |

Kurucuyla başlayan listeyi başlatma anında sabitle. Sıfır tabanlı tur indeksinin oyuncu sayısına bölümünden kalanı çizer indeksi olarak kullan. Herkes iki kez çizer. Çizer kelimeyi seçince 60 saniyeyi başlat. Türkçe tahmini baş ve son boşlukları temizleyerek, iç boşlukları teke indirerek ve i, İ, ı, I harflerini eşdeğer sayarak karşılaştır. İlk doğru cevap +10, çizen +5, pas veya süre aşımı iki taraf için 0. İkinci kez bitiş işleme. Her turda tuvali, tahminleri ve saati sıfırla. Son tur bittiğinde yeni seçim üretme.

## Kelime havuzu

283 kelimelik listeyi aynen koru. Kullanılan ve önerilen kelimeleri ayrı kümelerde tut. Kullanılmamış ve önerilmemiş kelimelerden rastgele üç farklı seçenek sun. Üç seçenek kalmadığında önce öneri kümesini temizle. Seçilmiş cevaplar aynı çok oyunculu maçta tekrarlanmaz. Alıştırmada havuz tükenince kümeleri sıfırla.

## Uygulama ayrıntıları

[283 kelimelik listeyi](Oyun_Kelimeleri.md) kullan. Tur başında yalnız boşluklar dışındaki harf sayısını paylaş. Ekranda son beş tahmini göster, bellekte en fazla 30 tahmin tut. Aynı tur bittiğinde gecikmiş bir çizim veya ikinci doğru yanıt yeni turu etkilememeli.

[Karşılaştırmalı tur örneği ve kayıt sözleşmesi](../Quality/04_Puan_ve_Arsiv.md)
