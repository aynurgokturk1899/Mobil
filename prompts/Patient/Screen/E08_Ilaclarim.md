# E08 · İlaçlarım • PatientSchedule

[Hasta paketi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Ortak bileşenler](../Layers/Presentation.md)

## Görev ve giriş
Mevcut Flutter görünümünü yeniden üret. [E07](E07_Hasta_Portali.md) ikinci sekme veya “Tüm Çizelge →”. Aynı portal çerçevesini kullan.

Kaynak bileşenler `lib/screens/patient/patient_schedule.dart`.

## Yerleşim
Mavi #1665A7 vurgu. Beyaz tarih kartında “İlaçlarım”, gün, Türkçe ay ve yıl. Pzt–Paz yedi eşit gün hücresi, altında ayın günü. Seçili zemini mavi, yazısı beyaz yap. Plan günlerinin altına nokta koy.

Başlangıç bugündür. Diğer günlerde “Bugün” dönüşü sun. “●  Plan olan günler” açıklaması. Bugünde “Bugün · {tamamlanan} / {toplam} tamamlandı”, ilerleme ve “Aldığınız ilaçları işaretleyin.”. Diğer günlerde gün adı ve ilaç sayısı.

## Eylemler ve görsel durumlar
14 dp köşeli kartlar, altta 6 dp aralık. Ad, Doz, saat ve varsa talimat. Bugünde CheckboxListTile, diğer günlerde salt okunur liste. Yazma bitene kadar yinelenen dokunuşu engelle.

## Ölçü ve örnek durum
Örnek kontrol sırası Per 31 → Plan A kutusu → 1 / 1 → Pzt 28 → Bugün. Pazartesi “Pazartesi · 1 ilaç” görünür. Mavi ilerleme ve işaret kaybolur. Bugüne dönünce seçili durum korunur.

## Kabul testi
Özette “Planlı ilaç yok.”. Tüm hafta boşsa “Doktorunuzun eklediği ilaçlar burada görünecek.”. Yalnız seçili gün boşsa “Planları görmek için noktalı bir gün seçin.”. Yazma hatasında önceki işareti koru.

390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

## Görsel referans

![03_Ilaclarim](../Visual/03_Ilaclarim.png)

![15_Isaretli](../Visual/15_Isaretli.png)

![16_Diger_Gun](../Visual/16_Diger_Gun.png)

## Uygulama ayrıntıları

Pazartesiden pazara yedi günü sırala. Bugünü, seçili günü ve planlı gün işaretini birbirinden ayır. “Aldığınız ilaçları işaretleyin.” metnini kullan. Gün değişiminde işaretlerin tarih ve plan kimliğiyle eşleştiğini doğrula.
