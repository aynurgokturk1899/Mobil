# E08 · İlaçlarım • PatientSchedule

**Amaç** — Hasta · İlaçlarım görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Gunluk_Ozet.md)

## Promptlar

### P-H-E08.1 · Giriş ve kapsam

Mevcut Flutter görünümünü yeniden üret. [E07](E07_Hasta_Portali.md) ikinci sekme veya “Tüm Çizelge →”. Aynı portal çerçevesini kullan.

Kaynak bileşenler `lib/screens/patient/patient_schedule.dart`.

### P-H-E08.2 · Yerleşim ve görsel hiyerarşi

Mavi #1665A7 vurgu. Beyaz tarih kartında “İlaçlarım”, gün, Türkçe ay ve yıl. Pzt–Paz yedi eşit gün hücresi, altında ayın günü. Seçili zemini mavi, yazısı beyaz yap. Plan günlerinin altına nokta koy.

Başlangıç bugündür. Diğer günlerde “Bugün” dönüşü sun. “●  Plan olan günler” açıklaması. Bugünde “Bugün · {tamamlanan} / {toplam} tamamlandı”, ilerleme ve “Aldığınız ilaçları işaretleyin.”. Diğer günlerde gün adı ve ilaç sayısı.

Örnek kontrol sırası Per 31 → Plan A kutusu → 1 / 1 → Pzt 28 → Bugün. Pazartesi “Pazartesi · 1 ilaç” görünür. Mavi ilerleme ve işaret kaybolur. Bugüne dönünce seçili durum korunur.

### P-H-E08.3 · Etkileşim ve durum değişimi

14 dp köşeli kartlar, altta 6 dp aralık. Ad, Doz, saat ve varsa talimat. Bugünde CheckboxListTile, diğer günlerde salt okunur liste. Yazma bitene kadar yinelenen dokunuşu engelle.

Pazartesiden pazara yedi günü sırala. Bugünü, seçili günü ve planlı gün işaretini birbirinden ayır. “Aldığınız ilaçları işaretleyin.” metnini kullan. Gün değişiminde işaretlerin tarih ve plan kimliğiyle eşleştiğini doğrula.

### P-H-E08.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### H-E08-V03 · Bugünkü ilaç

31 Aralık 2026 Perşembe gününü seç. Gün şeridi 28 Aralık ile 3 Ocak arasında olsun. Plan A altında 09:00 ve “Doz: Test” görünsün.

Renk kontrolü — (21, 95) → #FFFFFF · (20, 395) → #FFFFFF

![Bugünkü ilaç](../Visual/03_Ilaclarim.png)

#### H-E08-V15 · İlaç işaretlendi

31 Aralık satırında kutuyu doldur. 1 / 1 tamamlandı ve tam genişlikte mavi ilerleme göster.

Renk kontrolü — (20, 395) → #FFFFFF · (195, 317) → #1665A7

![İlaç işaretlendi](../Visual/15_Isaretli.png)

#### H-E08-V16 · Başka gün

28 Aralık Pazartesi seçildiğinde sağ üstte Bugün eylemini göster. İlerleme yerine Pazartesi · 1 ilaç yaz.

Renk kontrolü — (20, 92) → #FFFFFF · (20, 470) → #EFFBF8

![Başka gün](../Visual/16_Diger_Gun.png)

## Kabul kriterleri

- [ ] **AC-H-E08-V03** 0 / 1 ilerlemesinde kutu boş olmalı. İşaretleyince 15 numaralı duruma geçmeli.
- [ ] **AC-H-E08-V15** Plan A tek satır kalmalı. İşaret kaldırılınca 03 numaralı duruma dönmeli.
- [ ] **AC-H-E08-V16** İşaret kutusu gizlenmeli. Bugün eylemi 31 Aralık tarihine dönmeli.
- [ ] **AC-H-E08-İşlev** Özette “Planlı ilaç yok.”. Tüm hafta boşsa “Doktorunuzun eklediği ilaçlar burada görünecek.”. Yalnız seçili gün boşsa “Planları görmek için noktalı bir gün seçin.”. Yazma hatasında önceki işareti koru.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.
- [ ] **AC-H-E08-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/patient/patient_schedule.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
