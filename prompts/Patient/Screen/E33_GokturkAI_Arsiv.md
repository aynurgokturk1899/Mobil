# E33 · Sohbetler • _Archive

**Amaç** — Hasta · Sohbetler görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/GokturkAI.md)

## Promptlar

### P-H-E33.1 · Giriş ve kapsam

Mevcut Flutter görünümünü yeniden üret. [E32](E32_GokturkAI.md) → Sohbetler. Geri oku veya seçimle önceki ekrana dön.

Kaynak bileşenler `lib/screens/patient/gokturk_chat.dart`.

### P-H-E33.2 · Yerleşim ve görsel hiyerarşi

Aynı koyu tema. “Sohbetler” çubuğunun altında 14 dp boşluk, arama simgeli dolgulu “Sohbetlerde ara” alanı. Liste yan boşluğu 14 dp.

Boş olmayan grupları Favoriler, Bugün, Dün, Daha önce sırasıyla göster. Favori bir kez görünür. Satırda ilk sorudan tek satırlık başlık, gün.ay.yıl ve yanıt sayısı.

Arama alanı x14 y70, genişlik 362, yükseklik 56. Boşluk açıklaması altında yatay ortalıdır. Satır alt bilgisi gün.ay.yıl · yanıt sayısı biçiminde.

### P-H-E33.3 · Etkileşim ve durum değişimi

Arama değiştikçe filtrele. Türkçe büyük İ ve I dönüşümünü uygula. Seçim ilgili konuşmayı açar. Silme onayı sohbet sayfasında “Sohbet silinsin mi?”, “Bu konuşma cihazdan kalıcı olarak silinecek.”, Vazgeç ve Sil.

Arşivi Favoriler, Bugün, Dün ve Daha önce gruplarında göster. “Sohbetlerde ara” sonucunda eşleşme yoksa “Eşleşen sohbet yok.”, arşiv tamamen boşsa “Henüz kaydedilmiş sohbet yok.” yaz.

### P-H-E33.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### H-E33-V10 · Boş arşiv

Sohbetler başlığı altında arama kutusu ve Henüz kaydedilmiş sohbet yok. açıklamasını göster.

Renk kontrolü — (15, 235) → #0E1414 · (118, 92) → #1B2626

![Boş arşiv](../Visual/10_Arsiv.png)

## Kabul kriterleri

- [ ] **AC-H-E33-V10** Arşiv boşken favori grubu açılmamalı. Dolu arşivde sonuçsuz arama ayrı mesaj vermeli.
- [ ] **AC-H-E33-İşlev** Boş arşiv “Henüz kaydedilmiş sohbet yok.”. Eşleşmeyen arama “Eşleşen sohbet yok.”. Silmeyi iptal etmek konuşmayı korur.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.
- [ ] **AC-H-E33-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/patient/gokturk_chat.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
