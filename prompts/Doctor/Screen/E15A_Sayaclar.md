# E15A · Onay ve mesaj sayaçları

**Amaç** — Doktor · Onay ve mesaj sayaçları görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md)

## Promptlar

### P-DR-E15A.1 · Giriş ve kapsam

`lib/screens/expert/clinician_panel.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. E15 karşılama bölümünün hemen altı. Yeni rota ekleme.

### P-DR-E15A.2 · Yerleşim ve görsel hiyerarşi

Eşit genişlikte iki Expanded. Örnek genişlik 174, aralık 10, yükseklik yaklaşık 115. Köşeler 18, dolgular 14 dp. Solda #10192C–#213755, sağda #A54A05–#C06A04 yatay gradyan.

### P-DR-E15A.3 · Etkileşim ve durum değişimi

Sol üstte #69E3A3 task_alt, diğerinde beyaz mail_outline. 14 dp sonra 13 sp beyaz etiket ve 4 dp sonra 18 sp kalın beyaz değer. “Onay Bekleyenler” altında “1 yeni istek”, “Hasta Mesajları” altında “1 mesaj”.

Sayaç kartlarında 18 dp köşe yarıçapı ve 14 dp iç boşluk kullan. Sayı ile açıklamayı 4 dp aralıkla yerleştir. Boş listede sıfır göster.

### P-DR-E15A.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DR-E15A-V01 · Doktor sayaçları

Soldaki koyu kartta 1 yeni istek, sağdaki turuncu kartta 1 mesaj göster.

Renk kontrolü — (12, 12) → #10192C

![Doktor sayaçları](../Visual/01_Panel.png)

## Kabul kriterleri

- [ ] **AC-DR-E15A-V01** Sol kart Onaylar, sağ kart Mesajlar sekmesini açmalı.
- [ ] **AC-DR-E15A-İşlev** Kartın tamamına InkWell uygula. Sol tab 1, sağ tab 4 açar. Rozet sayısını toplam mesaj sayısı yerine kullanma.
- [ ] **AC-DR-E15A-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Bağımsız sayfa ekleme. Yalnız işaret edilen panel bölümünü düzenle.

## Çıktılar

‘lib/screens/expert/clinician_panel.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
