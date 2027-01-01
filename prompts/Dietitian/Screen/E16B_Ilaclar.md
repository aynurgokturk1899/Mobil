# E16B · İlaçlar sekmesi

**Amaç** — Diyetisyen · İlaçlar sekmesi görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Planlar.md)

## Promptlar

### P-DY-E16B.1 · Giriş ve kapsam

`lib/screens/expert/clinician_panel.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. Alt çubuk sıra 3, medication_outlined. Üst başlık “İlaç Planları”.

### P-DY-E16B.2 · Yerleşim ve görsel hiyerarşi

Aktif Danışanlarım ve sayı. E16A ile aynı avatar, ad ve sağ ok. Bekleyen kişiler görünmez.

### P-DY-E16B.3 · Etkileşim ve durum değişimi

Liste boşsa “Henüz onaylı danışanınız yok.” göster. Onay sonrasında geri dönünce güncel kişiler görünür.

İkincil çizelgeye geçişte kişi seçimini koru. Yetkisiz ekleme, düzenleme ve arşiv eylemi gösterme.

### P-DY-E16B.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DY-E16B-V15 · İlaçlar sekmesi

Kişi sayısı 1 olan salt okunur plan sekmesinde D avatarı, Deneme ve ileri okunu göster.

Renk kontrolü — (15, 18) → #14532D · (285, 155) → #FFFFFF

![İlaçlar sekmesi](../Visual/15_Ilaclar.png)

## Kabul kriterleri

- [ ] **AC-DY-E16B-V15** Deneme seçilince 16 numaralı ayrıntı açılmalı. Geri dönünce ikinci plan sekmesi korunmalı.
- [ ] **AC-DY-E16B-İşlev** Satır page 3 olarak E21 açar. Yemek formuna geçmez. Geri dönünce İlaçlar seçili kalır.
- [ ] **AC-DY-E16B-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/clinician_panel.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
