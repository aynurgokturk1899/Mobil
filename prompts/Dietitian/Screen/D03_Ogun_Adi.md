# D03 · Öğün adı önerileri

**Amaç** — Diyetisyen · Öğün adı önerileri görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Ogun_Formu.md)

## Promptlar

### P-DY-D03.1 · Giriş ve kapsam

`lib/screens/expert/meal_plan_form.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. D01 ve D06 içinde “Öğün adı seç” okuna dokun.

### P-DY-D03.2 · Yerleşim ve görsel hiyerarşi

Alan içindeki #14532D expand_more simgesi PopupMenuButton açar. Örnek menü sağa dayalı x200 y197. Material menü kullan. Alt sayfa veya tam ekran gösterme.

### P-DY-D03.3 · Etkileşim ve durum değişimi

Kahvaltı, Sabah ara öğünü, Öğle yemeği, İkindi ara öğünü, Akşam yemeği, Gece ara öğünü seçeneklerini sırayla sun. Seçim ilgili controller metnini değiştirir.

Önerileri Kahvaltı, Sabah ara öğünü, Öğle yemeği, İkindi ara öğünü, Akşam yemeği ve Gece ara öğünü sırasıyla göster.

### P-DY-D03.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DY-D03-V08 · Öğün seçenekleri

Öğün adı alanının sağ tarafında altı seçenekli menüyü aç. Kahvaltı en üstte, Gece ara öğünü en altta olsun.

Renk kontrolü — (12, 14) → #14532D · (320, 210) → #E9EFED

![Öğün seçenekleri](../Visual/08_Ogun_Adi.png)

## Kabul kriterleri

- [ ] **AC-DY-D03-V08** Seçim yalnız öğün adını değiştirmeli. Porsiyon boş kalmalı.
- [ ] **AC-DY-D03-İşlev** Kahvaltı seçimi diğer alanları doldurmaz. Elle yazılabilmeli. Boş veya sadece boşlukla Kaydet işlemi D08 sonucunu verir.
- [ ] **AC-DY-D03-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/meal_plan_form.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
