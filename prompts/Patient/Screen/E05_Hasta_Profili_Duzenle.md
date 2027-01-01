# E05 · Profilimi düzenle • _PatientProfile

[Hasta paketi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Ortak bileşenler](../Layers/Presentation.md)

## Görev ve giriş
Mevcut Flutter görünümünü yeniden üret. [E04](E04_Hasta_Profil_Karti.md) → [E05](E05_Hasta_Profili_Duzenle.md). Kaydetme sonrası [E07](E07_Hasta_Portali.md) yenilenir. E-posta işlemi [E30](E30_Eposta_Degistir.md) diyaloğudur.

Kaynak bileşenler `lib/screens/patient/patient_profile.dart`, `lib/screens/auth/contact_fields.dart`.

## Yerleşim
#F1F8F6 zemin, #10534F üst çubuk, beyaz geri oku. “Kişisel bilgiler” kartında kişi simgesi, Kullanıcı adı, Telefon No ve Doğum Tarihi bulunur. Mevcut değerleri doldur.

#15703B kalp simgeli “Sağlık bilgileri” bölümünde Boy (cm) ve Kilo (kg) yan yana, altında çok satırlı Sağlık notu. Ondalık virgülü kabul et. #1D55AF zarflı “Giriş e-postası” bölümünde adres ve “E-postayı değiştir”.

## Eylemler ve görsel durumlar
En altta onay simgeli “Değişiklikleri kaydet”. İşlem sırasında “İşleniyor…”. Kullanıcı adı en az üç karakter, dolu boy ve kilo pozitif olmalı. Yetki alanı sunma.

## Ölçü ve örnek durum
Üç beyaz bölümün köşesi 18, sol renk şeridi 3, iç pay ve alt marj 16 dp. Başlık simgesinden 10 dp sonra 18 sp kalın yazı. Alanlar üstten 16 dp aralıklı. 390 dp görünümde ilk bölüm y72, ikinci y362 ve üçüncü y628. Alt sabit düğme x16 y782, genişlik 358, yükseklik 50. Telefon isteğe bağlı, + işareti ve 10–15 rakam. Tarih seçici temizlenebilir.

## Kabul testi
Çakışmada “Kullanıcı adı veya telefon zaten kayıtlı.” görünür. Girdiler kaybolmaz. Başarıda “Profil güncellendi.” görünür.

390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

## Görsel referans

![02_Profil](../Visual/02_Profil.png)

## Uygulama ayrıntıları

Ad için en az üç karakter iste. Boy ve kiloda ondalık virgülü kabul et ve sıfırdan büyük değer ara. İsteğe bağlı telefonda başta tek artı işareti ve 10–15 rakam kabul et. Geçersiz değerde “10–15 rakam girin” göster. Doğum tarihi 1900 yılından önce veya gelecekte olamaz.
