# E31 · Danışanla konuşma

**Amaç** — Diyetisyen · Danışanla konuşma görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Mesajlar.md)

## Promptlar

### P-DY-E31.1 · Giriş ve kapsam

`lib/screens/patient/patient_messages_screen.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. E06, E23 veya E24. Rol diyetisyen olsa da aynı PatientMessagesScreen kullanılır.

### P-DY-E31.2 · Yerleşim ve görsel hiyerarşi

#EFF4FB arka plan, #1658AC üst çubuk, geri, 17 dp yarıçaplı kişi avatarı ve 10 dp sonra danışan adı. Alt gezinme yok. Liste 14 dp iç paylı, son mesaj altta. Gün ayıracı Bugün veya gün.ay.yıl.

### P-DY-E31.3 · Etkileşim ve durum değişimi

Sen balonu sağda #1658AC üzerine beyaz. Gelen solda beyaz üzerine #192C48. Maksimum genişlik %78, iç pay 14/10/14/8, köşe 17, gönderen yönünde alt köşe 4. Gönderen, içerik ve saat ayrı satırlar. Altta 12 dp paylı beyaz şerit, 26 dp yuvarlak “Mesajınızı yazın…” en fazla 4 satır, 8 dp sonra mavi Gönder.

Liste çevresinde 14 dp pay bırak. Aynı güne ait mesajları tek tarih başlığında topla. Bugünün başlığı “Bugün” olsun. Balon genişliği ekranın %78’ini aşmasın. İç boşlukları soldan başlayarak 14, 10, 14, 8 dp yap. Gönderen 12 sp, içerik 16 sp ve 1,35 satır yüksekliğinde, saat 11 sp olsun. Alt giriş çevresinde 12 dp pay ve 26 dp köşe yarıçapı kullan. Boş mesajı gönderme. Hata durumunda taslağı koru.

### P-DY-E31.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DY-E31-V18 · Kişiyle sohbet

Mavi çubukta geri, kişi simgesi ve Deneme olsun. 12.12.2026 ayracı altında sağda “Merhaba, çizelgeniz hazır.”, solda “Örnek mesaj” göster.

Renk kontrolü — (155, 15) → #1658AC · (25, 310) → #EFF4FB · (10, 820) → #FFFFFF

![Kişiyle sohbet](../Visual/18_Sohbet.png)

## Kabul kriterleri

- [ ] **AC-DY-E31-V18** Yerel saat sırası 15:59 ve 16:00 olmalı. Cihazın 12 saat biçiminde 3:59 PM ve 4:00 PM karşılıklarını kullan.
- [ ] **AC-DY-E31-İşlev** Boş mesaj gönderme. Hata “Mesaj gönderilemedi. Tekrar dene.” taslağı korur. Açılan kişinin rozeti düşer. Geri aynı sekmeyi yeniler.
- [ ] **AC-DY-E31-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/patient/patient_messages_screen.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
