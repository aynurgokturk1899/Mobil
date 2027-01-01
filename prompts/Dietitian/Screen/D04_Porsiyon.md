# D04 · Porsiyon önerileri

**Amaç** — Diyetisyen · Porsiyon önerileri görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Ogun_Formu.md)

## Promptlar

### P-DY-D04.1 · Giriş ve kapsam

`lib/screens/expert/meal_plan_form.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. D01 veya D06 Porsiyon alanı sağındaki ok.

### P-DY-D04.2 · Yerleşim ve görsel hiyerarşi

Sağa hizalanan sekiz satırlık öneri menüsü. Arkadaki formun konumu değişmez. Elle metin girişi korunur.

### P-DY-D04.3 · Etkileşim ve durum değişimi

Sırayı ve işaretleri koru. ½ porsiyon, 1 porsiyon, 1,5 porsiyon, 2 porsiyon, 1 kase, 1 tabak, 1 adet, 1 dilim.

Sırayla ½ porsiyon, 1 porsiyon, 1,5 porsiyon, 2 porsiyon, 1 kase, 1 tabak, 1 adet ve 1 dilim öner.

### P-DY-D04.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DY-D04-V09 · Porsiyon seçenekleri

Kahvaltı seçiliyken porsiyon menüsünü aç. Yarım porsiyondan bir dilime kadar sekiz seçeneği göster.

Renk kontrolü — (12, 14) → #14532D · (310, 280) → #E9EFED

![Porsiyon seçenekleri](../Visual/09_Porsiyon.png)

## Kabul kriterleri

- [ ] **AC-DY-D04-V09** 1 porsiyon seçildiğinde Kahvaltı korunmalı ve menü kapanmalı.
- [ ] **AC-DY-D04-İşlev** 1 porsiyon seç. Ardından elle değiştir. Kaydedilen değer son yazılan metin olmalı. Boş porsiyon kabul edilmez.
- [ ] **AC-DY-D04-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/meal_plan_form.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
