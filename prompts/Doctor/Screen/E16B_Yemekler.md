# E16B · Yemekler sekmesi

**Amaç** — Doktor · Yemekler sekmesi görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Planlar.md)

## Promptlar

### P-DR-E16B.1 · Giriş ve kapsam

`lib/screens/expert/clinician_panel.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. Alt çubuk sıra 3, restaurant_outlined. Başlık “Yemek Planları”.

### P-DR-E16B.2 · Yerleşim ve görsel hiyerarşi

Turkuaz çizgili Kayıtlı Hastalarım ve sayı. E16A ile aynı hasta satırı düzeni. Renk ve avatarlar doktor paletinde kalır.

### P-DR-E16B.3 · Etkileşim ve durum değişimi

Onaylı hastaları listele. Boşsa “Henüz onaylı hastanız yok.” göster. Satırdaki ok ayrıntıya gider.

İkincil çizelgeye geçişte kişi seçimini koru. Yetkisiz ekleme, düzenleme ve arşiv eylemi gösterme.

### P-DR-E16B.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DR-E16B-V15 · Yemekler sekmesi

Kişi sayısı 1 olan salt okunur plan sekmesinde D avatarı, Deneme ve ileri okunu göster.

Renk kontrolü — (15, 18) → #10192C · (285, 155) → #FFFFFF

![Yemekler sekmesi](../Visual/15_Yemekler.png)

## Kabul kriterleri

- [ ] **AC-DR-E16B-V15** Deneme seçilince 16 numaralı ayrıntı açılmalı. Geri dönünce ikinci plan sekmesi korunmalı.
- [ ] **AC-DR-E16B-İşlev** Hasta seçimi page 3 ile E18 açar. Geri dönünce Yemekler seçili kalır.
- [ ] **AC-DR-E16B-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/clinician_panel.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
