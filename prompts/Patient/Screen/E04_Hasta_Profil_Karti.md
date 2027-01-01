# E04 · Hasta profil kartı • PatientDashboard

**Amaç** — Hasta · Hasta profil kartı görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md)

## Promptlar

### P-H-E04.1 · Giriş ve kapsam

Mevcut Flutter görünümünü yeniden üret. [E07](E07_Hasta_Portali.md) ana sayfasındaki ilk kart. Ayrı profil özet sayfası açma.

Kaynak bileşenler `lib/screens/patient/patient_dashboard.dart`.

### P-H-E04.2 · Yerleşim ve görsel hiyerarşi

Beyaz kart, dış marj sıfır, ListTile iç boşluğu 14 dp. Sol üstte “Merhaba, {kullanıcı adı}” koyu #10534F, serif 23 sp kalın.

Altına “{gün adı} · Bugünkü sağlık özetiniz” yaz. Sağda 32 dp account_circle_outlined. Erişilebilir adı “Profili aç”.

Örnek ad Test, ikinci satır “Perşembe · Bugünkü sağlık özetiniz”. Sol metin x30, sağ ikon merkezi x322. Uzun isimde metni sardır ve dokunma alanını daraltma.

### P-H-E04.3 · Etkileşim ve durum değişimi

Kart gövdesi ve simge aynı E05 rotasını açar. Sunucu profilinde ad yoksa oturumdaki tam adı kullan. Çıkış işlemi E07 üst çubuğundadır.

Profil adında 23 sp serif yazı kullan. “Profili aç” eylemi oturum sahibinin bilgilerini getirsin. Geri dönüldüğünde aynı kartta güncel ad görünsün.

### P-H-E04.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### H-E04-V01 · Profil kartı

Üstteki beyaz kartta “Merhaba, Test” başlığını ve Perşembe bilgisini solda, profil simgesini sağda tut.

Renk kontrolü — (32, 90) → #FFFFFF · (80, 220) → #E5EFFF · (240, 210) → #DFF9E9

![Profil kartı](../Visual/01_Hasta_Portali.png)

## Kabul kriterleri

- [ ] **AC-H-E04-V01** Kart ve sağ simge aynı profil formunu açmalı.
- [ ] **AC-H-E04-İşlev** Kart ve ikonla ayrı ayrı dene. İkisi de aynı kişiyi düzenlemeli. İptal sonrası ad aynı, başarılı kayıttan sonra güncel olmalı.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.
- [ ] **AC-H-E04-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Bağımsız sayfa ekleme. Yalnız işaret edilen panel bölümünü düzenle.

## Çıktılar

‘lib/screens/patient/patient_dashboard.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
