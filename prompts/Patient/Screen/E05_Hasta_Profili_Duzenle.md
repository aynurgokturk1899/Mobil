# E05 · Profilimi düzenle • _PatientProfile

**Amaç** — Hasta · Profilimi düzenle görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md)

## Promptlar

### P-H-E05.1 · Giriş ve kapsam

Mevcut Flutter görünümünü yeniden üret. [E04](E04_Hasta_Profil_Karti.md) → [E05](E05_Hasta_Profili_Duzenle.md). Kaydetme sonrası [E07](E07_Hasta_Portali.md) yenilenir. E-posta işlemi [E30](E30_Eposta_Degistir.md) diyaloğudur.

Kaynak bileşenler `lib/screens/patient/patient_profile.dart`, `lib/screens/auth/contact_fields.dart`.

### P-H-E05.2 · Yerleşim ve görsel hiyerarşi

#F1F8F6 zemin, #10534F üst çubuk, beyaz geri oku. “Kişisel bilgiler” kartında kişi simgesi, Kullanıcı adı, Telefon No ve Doğum Tarihi bulunur. Mevcut değerleri doldur.

#15703B kalp simgeli “Sağlık bilgileri” bölümünde Boy (cm) ve Kilo (kg) yan yana, altında çok satırlı Sağlık notu. Ondalık virgülü kabul et. #1D55AF zarflı “Giriş e-postası” bölümünde adres ve “E-postayı değiştir”.

Üç beyaz bölümün köşesi 18, sol renk şeridi 3, iç pay ve alt marj 16 dp. Başlık simgesinden 10 dp sonra 18 sp kalın yazı. Alanlar üstten 16 dp aralıklı. 390 dp görünümde ilk bölüm y72, ikinci y362 ve üçüncü y628. Alt sabit düğme x16 y782, genişlik 358, yükseklik 50. Telefon isteğe bağlı, + işareti ve 10–15 rakam. Tarih seçici temizlenebilir.

### P-H-E05.3 · Etkileşim ve durum değişimi

En altta onay simgeli “Değişiklikleri kaydet”. İşlem sırasında “İşleniyor…”. Kullanıcı adı en az üç karakter, dolu boy ve kilo pozitif olmalı. Yetki alanı sunma.

Ad için en az üç karakter iste. Boy ve kiloda ondalık virgülü kabul et ve sıfırdan büyük değer ara. İsteğe bağlı telefonda başta tek artı işareti ve 10–15 rakam kabul et. Geçersiz değerde “10–15 rakam girin” göster. Doğum tarihi 1900 yılından önce veya gelecekte olamaz.

### P-H-E05.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### H-E05-V02 · Profil formu

Profil simgesinden aç. Kişisel bilgiler kartında Test, telefon ve doğum tarihi, Sağlık bilgileri kartında yan yana boy ve kilo, altında not, son kartta e-posta ve değiştirme eylemi yer alsın.

Renk kontrolü — (6, 20) → #10534F · (24, 145) → #FFFFFF

![Profil formu](../Visual/02_Profil.png)

## Kabul kriterleri

- [ ] **AC-H-E05-V02** Kaydırma sırasında Değişiklikleri kaydet erişilebilir kalmalı. Boş isteğe bağlı alanlarda örnek veri uydurulmamalı.
- [ ] **AC-H-E05-İşlev** Çakışmada “Kullanıcı adı veya telefon zaten kayıtlı.” görünür. Girdiler kaybolmaz. Başarıda “Profil güncellendi.” görünür.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.
- [ ] **AC-H-E05-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/patient/patient_profile.dart’, ‘lib/screens/auth/contact_fields.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
