# E23 · Aktif Danışanlarım kartı

**Amaç** — Diyetisyen · Aktif Danışanlarım kartı görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md)

## Promptlar

### P-DY-E23.1 · Giriş ve kapsam

`lib/screens/expert/clinician_panel.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. E19 içinde her onaylı danışan için bir kart. Ayrı detay sayfası oluşturma.

### P-DY-E23.2 · Yerleşim ve görsel hiyerarşi

Ortak beyaz kart içine 14 dp pay. Sol üst baş harf avatarı, 12 dp sonra 17 sp kalın kullanıcı adı, sağda #2256AC zarf ve “Mesaj gönder” açıklaması. 8 dp altında sağlık notu #A52943, null ise blueGrey “Sağlık notu girilmemiş”. E-posta yalnız doluysa görünür.

### P-DY-E23.3 · Etkileşim ve durum değişimi

Boy cm, kilo kg, cinsiyet ve doğum tarihi sırasıyla kompakt Chip. Arka plan #EEF7FA, kenarlıksız, Wrap aralığı 8, satır aralığı 4. Divider altında restaurant simgeli “Yemek Çizelgesi” ve medication_outlined simgeli “İlaç Planları”.

Kişinin adını ve Mesaj gönder eylemini üstte tut. Sağlık bilgisi boşsa “Sağlık notu girilmemiş” yaz. E-posta, boy, kilo, cinsiyet ve doğum tarihini aynı kişiye bağla. İlaç ve yemek eylemlerinin doğru kişiyi açtığını iki ayrı kayıtla doğrula.

### P-DY-E23.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DY-E23-V01 · İlk kişi kartı

Deneme kartında D avatarı ile zarfı aynı satırda tut. Ölçü etiketleri eylemlerden önce gelsin.

Renk kontrolü — (12, 12) → #14532D

![İlk kişi kartı](../Visual/01_Panel.png)

#### DY-E23-V20 · İkinci kişi eklendi

Yeni hasta kartını Deneme kartının altına yerleştir. Eksik bilgileri ilk karttan kopyalama.

Renk kontrolü — (12, 14) → #14532D

![İkinci kişi eklendi](../Visual/20_Onay_Sonrasi.png)

## Kabul kriterleri

- [ ] **AC-DY-E23-V01** Zarf ve iki plan düğmesi aynı kişinin üç farklı görünümünü açmalı.
- [ ] **AC-DY-E23-V20** İkinci kartın zarfı Yeni hasta konuşmasını açmalı.
- [ ] **AC-DY-E23-İşlev** Zarf E31, ilk düğme E20, ikinci E21 açar. “Deneme” için 170 cm, 65 kg ve 01.01.2000 görülmeli. “Yeni hasta” kartında eksik alanlar boş etiket üretmemeli.
- [ ] **AC-DY-E23-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Bağımsız sayfa ekleme. Yalnız ilgili panel bölümünü düzenle.

## Çıktılar

‘lib/screens/expert/clinician_panel.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
