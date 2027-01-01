# E22 · Onay İstekleri

**Amaç** — Diyetisyen · Onay İstekleri görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md)

## Promptlar

### P-DY-E22.1 · Giriş ve kapsam

`lib/screens/expert/clinician_panel.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. Onaylar veya E19'daki sol sayaç. Alt seçim 1.

### P-DY-E22.2 · Yerleşim ve görsel hiyerarşi

Üst çubuk Onay İstekleri. y102'de yeşil çizgili Onay Bekleyenler, sağ uçta sayı. Altında y136'da beyaz kart. Sol üstte Yeni hasta, altında 12.12.2026 · 15:30. Sağda 40 dp yüksekliğinde dolgulu Onayla kapsülü. Profil bilgisi ve ret düğmesi ekleme.

### P-DY-E22.3 · Etkileşim ve durum değişimi

Onay süresince seçilen düğme “…” olur, diğer istekler de kilitlenir. Başarı sonrası aynı sekmede sayı 0 ve “Bekleyen bağlantı isteği yok.” kartı. Hata “İstek onaylanamadı. Listeyi yenileyin.”.

Başvuruları ad ve istek tarihine göre tanınabilir yap. Onayla seçildiğinde ilgili satırda işlem göstergesi kullan. Son başarılı onaydan sonra “Bekleyen bağlantı isteği yok.” durumuna geç. Başarısız isteği listeden kaldırma.

### P-DY-E22.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DY-E22-V03 · Bekleyen başvuru

Onay İstekleri sekmesinde Onay Bekleyenler başlığının sağına 1 koy. Yeni hasta satırında 12.12.2026 ve 15:30 göster. Sağda Onayla bulunsun.

Renk kontrolü — (15, 15) → #14532D · (22, 164) → #FFFFFF

![Bekleyen başvuru](../Visual/03_Onaylar.png)

#### DY-E22-V19 · Başvuru kalmadı

Onay Bekleyenler sayısı 0 olsun. Tek beyaz yüzeyde Bekleyen bağlantı isteği yok. yaz.

Renk kontrolü — (12, 18) → #14532D · (33, 180) → #FFFFFF

![Başvuru kalmadı](../Visual/19_Bos_Onaylar.png)

## Kabul kriterleri

- [ ] **AC-DY-E22-V03** Çift dokunuşta tek istek gönderilmeli. Başarıdan sonra 19 numaralı görünüm oluşmalı.
- [ ] **AC-DY-E22-V19** Onayla düğmesi kalmamalı. Panel sekmesi açıldığında 20 numaralı duruma geçilmeli.
- [ ] **AC-DY-E22-İşlev** Aynı satıra hızlı çift dokunmada tek güncelleme bekle. Ana Sayfa'ya dönünce yeni danışan görünmeli. Yönetici uzman başvurusu akışını açma.
- [ ] **AC-DY-E22-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/clinician_panel.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
