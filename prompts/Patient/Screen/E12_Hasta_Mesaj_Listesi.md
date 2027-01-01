# E12 · Mesajlarım • PatientDashboard

**Amaç** — Hasta · Mesajlarım görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Mesajlar.md)

## Promptlar

### P-H-E12.1 · Giriş ve kapsam

Mevcut Flutter görünümünü yeniden üret. [E07](E07_Hasta_Portali.md) dördüncü sekme. Konuşma satırı → [E31](E31_Uzmanla_Konusma.md).

Kaynak bileşenler `lib/screens/patient/patient_dashboard.dart`, `lib/screens/message_inbox.dart`.

### P-H-E12.2 · Yerleşim ve görsel hiyerarşi

Hasta Portalı çerçevesini koru. “Mesajlarım” headlineSmall başlığından 12 dp sonra onaylı uzmanları ConversationPreview kartlarıyla göster.

Uzmanın adı, son konuşma bilgisi ve okunmamış rozetini aynı kişi kimliğine bağla. Bekleyenleri listeleme. Mesaj sekmesini açınca hem gelen kutusunu hem uzman listesini yenile.

Beyaz kartın elevation değeri 0, alt aralığı 10, yatay iç payı 12 ve dikey payı 6 dp. Doktor #1658AC ve diyetisyen #10765B. Avatar zemini aynı rengin alpha 24 tonu. İsim okunmamışsa w800, aksi halde w600. İçerik en çok iki satır. Saat 11 sp, altında kırmızı rozet veya 18 dp sağ ok.

### P-H-E12.3 · Etkileşim ve durum değişimi

Onaylı uzman yoksa “Mesaj göndermek için uzmanınızın bağlantı isteğini onaylaması gerekir.” göster. Kart seçilince uzman kaydını ve aynı gelen kutusunu sohbete aktar.

### P-H-E12.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### H-E12-V05 · Mesaj listesi

Test A satırında son mesaj önizlemesini, sağda saati ve altında kırmızı 1 rozetini göster. Liste altında boş alan bırak.

Renk kontrolü — (28, 133) → #FFFFFF · (20, 300) → #EFFBF8

![Mesaj listesi](../Visual/05_Mesajlar.png)

## Kabul kriterleri

- [ ] **AC-H-E12-V05** Satıra dokunulduğunda Test A konuşması açılmalı. İkinci bir sohbet oluşmamalı.
- [ ] **AC-H-E12-İşlev** Doktor onaylı, diyetisyen beklemede iken tek kart vardır. Onay değişip yenilenince ikinci kişi görünür. Gelen mesaj doğru rozeti artırır.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.
- [ ] **AC-H-E12-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/patient/patient_dashboard.dart’, ‘lib/screens/message_inbox.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
