# E07 · Hasta Portalı • PatientDashboard

[Hasta paketi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Ortak bileşenler](../Layers/Presentation.md)

## Görev ve giriş
Mevcut Flutter görünümünü yeniden üret. Doğrulanmış hasta oturumu → ilk sekme. Profil [E04](E04_Hasta_Profil_Karti.md), zil [E06](E06_Bildirimler_Alt_Paneli.md), GöktürkAI [E32](E32_GokturkAI.md), çıkış ile giriş ekranı.

Kaynak bileşenler `lib/screens/patient/patient_dashboard.dart`, `lib/screens/patient/patient_schedule.dart`.

## Yerleşim
Zemin #EFFBF8. #10534F üstte “Hasta Portalı”, sağda zil, GöktürkAI ve çıkış. Aynı renkte alt çubuk, beyaz 11 sp etiketler, #327570 seçili işaret. Ana Sayfa, İlaçlarım, Yemekler, Mesajlar, Oyun sırasını koru.

E04 kartından 16 dp sonra Sorumlu Doktor ve Sorumlu Diyetisyen kartları. Araları 10 dp. Kullanılabilir genişlik 310 dp altındaysa veya 14 sp yazı 18'i aşıyorsa alt alta diz. Doktor #E5EFFF üzerinde #1D55AF, diyetisyen #DFF9E9 üzerinde #15703B.

## Eylemler ve görsel durumlar
Uzman yoksa “Bağlantı yok”, bekliyorsa “Onay bekliyor”, onaylıysa unvan, ad, kurum ve “Mesaj yaz”. Altında sırasıyla “Bugünkü İlaçlarınız” ve “Bugünkü Beslenme Planı”. Tüm Çizelge → E08, Haftalık Menü → E09. Oyun E13'e ayrı rota açar.

## Ölçü ve örnek durum
Ana sayfada 390 dp örneği için ilk kart x16 y72, 358 × 99. Uzmanlar y187, ilaç özeti y377, öğün özeti y577. Yükseklikleri örnek veri belirler. Üstte 56, altta 70 dp çubuk. Uzmanlar ve Bugünkü planlar modüllerini birlikte uygula.

## Kabul testi
“Özet yüklenemedi. Tekrar dene” ile yenile. Bir onaylı bir bekleyen uzmanla yalnız onaylı olana mesaj yazılabilir. E10 ve E11 mevcut sekmeler arasında değildir.

390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

## Görsel referans

![01_Hasta_Portali](../Visual/01_Hasta_Portali.png)
