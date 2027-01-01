# E20 · Danışanın yemek çizelgesi

**Amaç** — Diyetisyen · Danışanın yemek çizelgesi görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Planlar.md)

## Promptlar

### P-DY-E20.1 · Giriş ve kapsam

`lib/screens/expert/clinician_patient_page.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. E16A satırı veya E23 Yemek Çizelgesi → page 2. Alt navigasyon görünmez.

### P-DY-E20.2 · Yerleşim ve görsel hiyerarşi

Üstte açık tema yüzeyi, geri oku, danışan adı Deneme, sağda Yenile. İkinci satırda x16 “Yemek Çizelgesi”, sağda x238 y64 artı simgeli “Yeni öğün”. Boşken kalan alan ortasında “Aktif plan yok.”.

### P-DY-E20.3 · Etkileşim ve durum değişimi

Dolu örnek kart x16 y128. Başlık Kahvaltı. Ayrı satırlarda Her gün · 1 porsiyon, 07:00 – 09:00, Test satırı 1, Test satırı 2, 350 kcal. Boş isteğe bağlı alanlar yer tutmasın. Kendi kaydında altta ortalanan Düzenle ve Arşivle.

Yenileme sırasında seçili kişiyi koru. Veri alınamadığında “Yüklenemedi. Tekrar dene”, boş listede “Aktif plan yok.” göster. Liste çevresinde 12 dp bırak. Başka uzmana ait planı görüntülerken kayıt değiştirme düğmelerini gizle.

### P-DY-E20.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DY-E20-V05 · Boş plan

Deneme başlığında geri ve yenile bulunmalı. Plan türü solda, ekleme eylemi sağda, Aktif plan yok. ekran ortasında olmalı.

Renk kontrolü — (10, 310) → #F4FBF8 · (280, 70) → #006A61

![Boş plan](../Visual/05_Bos_Cizelge.png)

#### DY-E20-V12 · Öğün kartı

Yemek Çizelgesi altında Kahvaltı, Her gün, 1 porsiyon, saat aralığı, iki ayrı satır ve 350 kcal göster. Alta Düzenle ve Arşivle yerleştir.

Renk kontrolü — (10, 330) → #F4FBF8 · (295, 175) → #EFF5F2

![Öğün kartı](../Visual/12_Cizelge.png)

#### DY-E20-V22 · Arşiv sonrası

Son etkin plan arşivlendiğinde Deneme başlığı, yenile ve ekleme eylemi kalsın. Orta alanda Aktif plan yok. göster.

Renk kontrolü — (10, 310) → #F4FBF8 · (280, 70) → #006A61

![Arşiv sonrası](../Visual/22_Arsiv_Sonrasi.png)

## Kabul kriterleri

- [ ] **AC-DY-E20-V05** Yeni kayıt formu açılmalı. İptal edilirse boş listeye tek dönüş yapılmalı.
- [ ] **AC-DY-E20-V12** Düzenle dolu formu açmalı. Arşivle onayı Kahvaltı adını taşımalı.
- [ ] **AC-DY-E20-V22** Yenileme arşivlenen satırı geri getirmemeli. Yeni kayıt oluşturulabilmeli.
- [ ] **AC-DY-E20-İşlev** Yeni öğün D01, Düzenle D06, Arşivle D07 açar. Arşiv sonrası son satır kaybolmalı, Yeni öğün görünmeye devam etmeli. Hata ve boş durumu ayır.
- [ ] **AC-DY-E20-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/clinician_patient_page.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
