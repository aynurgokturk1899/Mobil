# E19A · Onay ve mesaj sayaçları

**Amaç** — Diyetisyen · Onay ve mesaj sayaçları görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md)

## Promptlar

### P-DY-E19A.1 · Giriş ve kapsam

`lib/screens/expert/clinician_panel.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. E19 karşılama bölümünün hemen altı. Yeni rota ekleme.

### P-DY-E19A.2 · Yerleşim ve görsel hiyerarşi

Eşit genişlikte iki Expanded. Örnek genişlik 174, aralık 10, yükseklik yaklaşık 115. Köşeler 18, dolgular 14 dp. Solda #AA5100–#CC7200, sağda #13803E–#008166 yatay gradyan.

### P-DY-E19A.3 · Etkileşim ve durum değişimi

Sol üstte #69E3A3 hourglass_top, diğerinde beyaz mail_outline. 14 dp sonra 13 sp beyaz etiket ve 4 dp sonra 18 sp kalın beyaz değer. “Onay Bekleyenler” altında “1 yeni istek”, “Hasta Mesajları” altında “1 mesaj”.

Sayaç kartlarında 18 dp köşe yarıçapı ve 14 dp iç boşluk kullan. Sayı ile açıklamayı 4 dp aralıkla yerleştir. Boş listede sıfır göster.

### P-DY-E19A.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DY-E19A-V01 · Diyetisyen sayaçları

Durum satırının altındaki turuncu ve yeşil kartları eşit genişlikte tut.

Renk kontrolü — (12, 12) → #14532D

![Diyetisyen sayaçları](../Visual/01_Panel.png)

## Kabul kriterleri

- [ ] **AC-DY-E19A-V01** Sol kart Onaylar, sağ kart Mesajlar sekmesini açmalı.
- [ ] **AC-DY-E19A-İşlev** Kartın tamamına InkWell uygula. Sol tab 1, sağ tab 4 açar. Rozet sayısını toplam mesaj sayısı yerine kullanma.
- [ ] **AC-DY-E19A-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Bağımsız sayfa ekleme. Yalnız işaret edilen panel bölümünü düzenle.

## Çıktılar

‘lib/screens/expert/clinician_panel.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
