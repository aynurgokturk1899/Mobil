# E16A · İlaçlar sekmesi

**Amaç** — Doktor · İlaçlar sekmesi görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Planlar.md)

## Promptlar

### P-DR-E16A.1 · Giriş ve kapsam

`lib/screens/expert/clinician_panel.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. Alt çubuk sıra 2, medication_outlined. Başlık “İlaç Yönetimi”.

### P-DR-E16A.2 · Yerleşim ve görsel hiyerarşi

Turkuaz çizgili “Kayıtlı Hastalarım” yanında sayı. İlk beyaz satır x16 y136, 358 × 56 dp. Solda açık mavi baş harf avatarı, x88 hasta adı, sağda chevron_right.

### P-DR-E16A.3 · Etkileşim ve durum değişimi

Onaylı hastaları kullanıcı adına göre sırala. Bu listede sağlık notu, reçete veya arama kutusu gösterme. Boşsa “Henüz onaylı hastanız yok.”.

Yalnız onaylı kişileri listele. Bir kişi seçildiğinde onun kimliğini ayrıntı sayfasına aktar. Geri dönünce doğru sekmeyi yenile.

### P-DR-E16A.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DR-E16A-V04 · Kişi seçimi

İlaçlar sekmesinde bölüm sayısı 1 olsun. Tek beyaz satırda solda D avatarı, ortada Deneme, sağda ileri oku göster.

Renk kontrolü — (12, 14) → #10192C · (285, 155) → #FFFFFF

![Kişi seçimi](../Visual/04_Ilaclar.png)

## Kabul kriterleri

- [ ] **AC-DR-E16A-V04** Satır seçilen kişinin yönetilebilir planını açmalı. Geri dönüşte ilk plan sekmesi seçili kalmalı.
- [ ] **AC-DR-E16A-İşlev** Deneme satırı E17 açar. Geri dönünce İlaçlar seçili kalır. Bekleyen kişi onaylanana kadar görünmemeli.
- [ ] **AC-DR-E16A-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/clinician_panel.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
