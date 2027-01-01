# E32 · GöktürkAI • GokturkChat

**Amaç** — Hasta · GöktürkAI görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/GokturkAI.md)

## Promptlar

### P-H-E32.1 · Giriş ve kapsam

Mevcut Flutter görünümünü yeniden üret. [E07](E07_Hasta_Portali.md) auto_awesome → bağımsız koyu sayfa. Geri ile önceki sekmeye dön.

Kaynak bileşenler `lib/screens/patient/gokturk_chat.dart`.

### P-H-E32.2 · Yerleşim ve görsel hiyerarşi

Zemin #0E1414, panel #1B2626, vurgu #69D7C5, açıklama #ACBDBC. Üstte geri ve GöktürkAI. Alt satırda geçmiş simgeli Sohbetler ve nane yeşili artı simgeli Yeni sohbet. İçerik oluşunca yıldız ve çöp kutusu sun.

22 dp kenarlı karşılama. Parıltı simgesi, 23 sp w600 “Bugün nasıl yardımcı olabilirim?” ve cihazda saklama açıklaması. 14 dp köşeli, 8 dp aralıklı üç kart “İlaçlarımı nerede görürüm?”, “Beslenme programım nerede?”, “Doktoruma nasıl mesaj yazarım?”.

Koyu ekran üst düğmeleri y60, ince ayırıcı y112. Öneriler x22, genişlik 346, yükseklik 56. İkonlar ilaç, çatal bıçak ve mesaj. Kullanıcı balonu #164E47, köşeler 18 dp. Gönderim hatasında “Yanıt alınamadı. GöktürkAI bağlantısını kontrol edip tekrar dene.”.

### P-H-E32.3 · Etkileşim ve durum değişimi

Altta 14 dp yan boşluklu 22 dp köşeli “GöktürkAI’a sor…” en çok üç satır, sağda dairesel yukarı ok. 11 sp “Yanıtlar hatalı olabilir. Tanı ve tedavi için uzmanına danış.”. Beklemede “Yanıt hazırlanıyor…”. Yanıt seçilebilir 16 sp, satır yüksekliği 1,55 ve kopyalama simgesi.

İlk durumda “Bugün nasıl yardımcı olabilirim?” başlığını ve ilaç, beslenme, doktora mesaj gönderme örneklerini göster. Yanıt kopyalandığında “Yanıt kopyalandı” bildirimi ver. Uzun metinlerde gönderme alanını görünür tut.

### P-H-E32.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### H-E32-V06 · Yeni sohbet

GöktürkAI başlığının altına Sohbetler ve Yeni sohbet düğmelerini koy. Boş alanda yıldız simgesi, karşılama, açıklama ve üç öneri bulunmalı.

Renk kontrolü — (15, 240) → #0E1414

![Yeni sohbet](../Visual/06_GokturkAI.png)

## Kabul kriterleri

- [ ] **AC-H-E32-V06** Sohbetler arşivi açmalı. Klavye açıldığında soru alanı ve gönderme düğmesi birlikte görünmeli.
- [ ] **AC-H-E32-İşlev** 300 karakteri aşınca “Sorunu 300 karaktere kısalt.”. Bağlantı hatası taslağı korur. Yeni sohbet eski kaydı silmez. Sohbetler E33 açar.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.
- [ ] **AC-H-E32-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/patient/gokturk_chat.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
