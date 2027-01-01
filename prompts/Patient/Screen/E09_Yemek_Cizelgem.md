# E09 · Yemek Çizelgem • PatientSchedule

[Hasta paketi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Ortak bileşenler](../Layers/Presentation.md)

## Görev ve giriş
Mevcut Flutter görünümünü yeniden üret. [E07](E07_Hasta_Portali.md) üçüncü sekme veya “Haftalık Menü →”.

Kaynak bileşenler `lib/screens/patient/patient_schedule.dart`.

## Yerleşim
Yeşil #107841 simge ve vurgu. Üstte “Yemek Çizelgem”, tarih, Pzt–Paz gün ve tarih şeridi. Seçili hücre yeşil üstüne beyaz. Planlı günlerde nokta ve altta “●  Plan olan günler”.

Bugünde tamamlanan / toplam, ilerleme ve “Tamamladığınız öğünleri işaretleyin.”. Diğer günlerde “Bugün” dönüşü ve gün adıyla öğün sayısı. Öğün adı altında Porsiyon, mevcut saat aralığı, kalori ve Yemek listesi. Yiyecek satır sonlarını koru.

## Eylemler ve görsel durumlar
Beyaz kart, 14 dp köşe ve 6 dp alt boşluk. Bugün kutucuk, diğer tarihlerde salt okunur. Özet görünümünde yeşilin %5,5 opak tonunu kullan.

## Ölçü ve örnek durum
Örnekte başlık y92, günler y151, özet y287, yeşil ilerleme y316 ve Plan B kartı y365. İlaç işaretinin öğün sayısını etkilemediğini doğrula. Dolu açıklamayı “Yemek listesi” başlığı altında göster.

## Kabul testi
Özette “Planlı öğün yok.”. Boş haftada “Diyetisyeninizin eklediği öğünler burada görünecek.”. Bu pazartesi işaretini sonraki pazartesiye taşıma.

390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

## Görsel referans

![04_Yemekler](../Visual/04_Yemekler.png)

### Flutter referansı · patient_meals_screen.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
List<Object?> mealDetails(Map<String, dynamic> p) => [
  p['portion'],
  p['time_range'],
  p['description'],
  if (p['calories'] != null) "${p['calories']} kcal",
];
```
