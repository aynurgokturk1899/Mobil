# E16A · Yemekler sekmesi

**Amaç** — Diyetisyen · Yemekler sekmesi görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Planlar.md)

## Promptlar

### P-DY-E16A.1 · Giriş ve kapsam

`lib/screens/expert/clinician_panel.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. Alt çubuk sıra 2, restaurant_outlined. Başlık Yemek Çizelgesi.

### P-DY-E16A.2 · Yerleşim ve görsel hiyerarşi

Aktif Danışanlarım başlığı ve sayı. Altına onaylı kullanıcıları ada göre sırala. Beyaz 358 × 56 dp örnek satırda x32 avatar, x88 Deneme, sağda chevron_right.

### P-DY-E16A.3 · Etkileşim ve durum değişimi

Liste kartında sağlık notu, kalori, öğün düzenleyicisi veya arama alanı bulunmaz. Liste boşsa “Henüz onaylı danışanınız yok.” göster.

Yalnız onaylı kişileri listele. Bir kişi seçildiğinde onun kimliğini ayrıntı sayfasına aktar. Geri dönünce doğru sekmeyi yenile.

### P-DY-E16A.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DY-E16A-V04 · Kişi seçimi

Yemekler sekmesinde bölüm sayısı 1 olsun. Tek beyaz satırda solda D avatarı, ortada Deneme, sağda ileri oku göster.

Renk kontrolü — (12, 14) → #14532D · (285, 155) → #FFFFFF

![Kişi seçimi](../Visual/04_Yemekler.png)

## Kabul kriterleri

- [ ] **AC-DY-E16A-V04** Satır seçilen kişinin yönetilebilir planını açmalı. Geri dönüşte ilk plan sekmesi seçili kalmalı.
- [ ] **AC-DY-E16A-İşlev** Deneme satırına dokununca E20 açılır. Geri dönünce aynı sekme seçili kalır ve liste yenilenir.
- [ ] **AC-DY-E16A-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/clinician_panel.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
