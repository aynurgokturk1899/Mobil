# E07 · Hasta Portalı • PatientDashboard

**Amaç** — Hasta · Hasta Portalı görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Gunluk_Ozet.md) · [Uzman kartları](../Modules/Uzman_Kartlari.md)

## Promptlar

### P-H-E07.1 · Giriş ve kapsam

Mevcut Flutter görünümünü yeniden üret. Doğrulanmış hasta oturumu → ilk sekme. Profil [E04](E04_Hasta_Profil_Karti.md), zil [E06](E06_Bildirimler_Alt_Paneli.md), GöktürkAI [E32](E32_GokturkAI.md), çıkış ile giriş ekranı.

Kaynak bileşenler `lib/screens/patient/patient_dashboard.dart`, `lib/screens/patient/patient_schedule.dart`.

### P-H-E07.2 · Yerleşim ve görsel hiyerarşi

Zemin #EFFBF8. #10534F üstte “Hasta Portalı”, sağda zil, GöktürkAI ve çıkış. Aynı renkte alt çubuk, beyaz 11 sp etiketler, #327570 seçili işaret. Ana Sayfa, İlaçlarım, Yemekler, Mesajlar, Oyun sırasını koru.

E04 kartından 16 dp sonra Sorumlu Doktor ve Sorumlu Diyetisyen kartları. Araları 10 dp. Kullanılabilir genişlik 310 dp altındaysa veya 14 sp yazı 18'i aşıyorsa alt alta diz. Doktor #E5EFFF üzerinde #1D55AF, diyetisyen #DFF9E9 üzerinde #15703B.

Ana sayfada 390 dp örneği için ilk kart x16 y72, 358 × 99. Uzmanlar y187, ilaç özeti y377, öğün özeti y577. Yükseklikleri örnek veri belirler. Üstte 56, altta 70 dp çubuk. Uzmanlar ve Bugünkü planlar modüllerini birlikte uygula.

### P-H-E07.3 · Etkileşim ve durum değişimi

Uzman yoksa “Bağlantı yok”, bekliyorsa “Onay bekliyor”, onaylıysa unvan, ad, kurum ve “Mesaj yaz”. Altında sırasıyla “Bugünkü İlaçlarınız” ve “Bugünkü Beslenme Planı”. Tüm Çizelge → E08, Haftalık Menü → E09. Oyun E13'e ayrı rota açar.

### P-H-E07.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### H-E07-V01 · Portal açılışı

Test hesabında üstte karşılama, solda doktor ve sağda diyetisyen kartını kur. İlkinde Mesaj yaz, ikincisinde Onay bekliyor görünsün. Altında Plan A ve Plan B tek satırlık özetler olsun.

Renk kontrolü — (32, 90) → #FFFFFF · (80, 220) → #E5EFFF · (240, 210) → #DFF9E9

![Portal açılışı](../Visual/01_Hasta_Portali.png)

## Kabul kriterleri

- [ ] **AC-H-E07-V01** İlaç özeti haftalık ilaçlara, öğün özeti haftalık menüye geçmeli. Bekleyen uzmana mesaj başlatılmamalı.
- [ ] **AC-H-E07-İşlev** “Özet yüklenemedi. Tekrar dene” ile yenile. Bir onaylı bir bekleyen uzmanla yalnız onaylı olana mesaj yazılabilir. E10 ve E11 mevcut sekmeler arasında değildir.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.
- [ ] **AC-H-E07-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/patient/patient_dashboard.dart’, ‘lib/screens/patient/patient_schedule.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
