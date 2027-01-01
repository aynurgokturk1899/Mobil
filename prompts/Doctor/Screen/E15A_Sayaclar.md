# E15A · Onay ve mesaj sayaçları

[Doktor dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_panel.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. E15 karşılama bölümünün hemen altı. Yeni rota ekleme.

## Yerleşim
Eşit genişlikte iki Expanded. Örnek genişlik 174, aralık 10, yükseklik yaklaşık 115. Köşeler 18, dolgular 14 dp. Solda #10192C–#213755, sağda #A54A05–#C06A04 yatay gradyan.

## İçerik ve durum
Sol üstte #69E3A3 task_alt, diğerinde beyaz mail_outline. 14 dp sonra 13 sp beyaz etiket ve 4 dp sonra 18 sp kalın beyaz değer. “Onay Bekleyenler” altında “1 yeni istek”, “Hasta Mesajları” altında “1 mesaj”.

## Kabul
Kartın tamamına InkWell uygula. Sol tab 1, sağ tab 4 açar. Rozet sayısını toplam mesaj sayısı yerine kullanma.

## Görsel referans

![01_Panel](../Visual/01_Panel.png)

## Uygulama ayrıntıları

Sayaç kartlarında 18 dp köşe yarıçapı ve 14 dp iç boşluk kullan. Sayı ile açıklamayı 4 dp aralıkla yerleştir. Boş listede sıfır göster.
