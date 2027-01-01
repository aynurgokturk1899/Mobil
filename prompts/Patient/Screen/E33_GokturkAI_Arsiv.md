# E33 · Sohbetler • _Archive

[Hasta paketi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Ortak bileşenler](../Layers/Presentation.md)

## Görev ve giriş
Mevcut Flutter görünümünü yeniden üret. [E32](E32_GokturkAI.md) → Sohbetler. Geri oku veya seçimle önceki ekrana dön.

Kaynak bileşenler `lib/screens/patient/gokturk_chat.dart`.

## Yerleşim
Aynı koyu tema. “Sohbetler” çubuğunun altında 14 dp boşluk, arama simgeli dolgulu “Sohbetlerde ara” alanı. Liste yan boşluğu 14 dp.

Boş olmayan grupları Favoriler, Bugün, Dün, Daha önce sırasıyla göster. Favori bir kez görünür. Satırda ilk sorudan tek satırlık başlık, gün.ay.yıl ve yanıt sayısı.

## Eylemler ve görsel durumlar
Arama değiştikçe filtrele. Türkçe büyük İ ve I dönüşümünü uygula. Seçim ilgili konuşmayı açar. Silme onayı sohbet sayfasında “Sohbet silinsin mi?”, “Bu konuşma cihazdan kalıcı olarak silinecek.”, Vazgeç ve Sil.

## Ölçü ve örnek durum
Arama alanı x14 y70, genişlik 362, yükseklik 56. Boşluk açıklaması altında yatay ortalıdır. Satır alt bilgisi gün.ay.yıl · yanıt sayısı biçiminde.

## Kabul testi
Boş arşiv “Henüz kaydedilmiş sohbet yok.”. Eşleşmeyen arama “Eşleşen sohbet yok.”. Silmeyi iptal etmek konuşmayı korur.

390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

## Görsel referans

![10_Arsiv](../Visual/10_Arsiv.png)

## Uygulama ayrıntıları

Arşivi Favoriler, Bugün, Dün ve Daha önce gruplarında göster. “Sohbetlerde ara” sonucunda eşleşme yoksa “Eşleşen sohbet yok.”, arşiv tamamen boşsa “Henüz kaydedilmiş sohbet yok.” yaz.
