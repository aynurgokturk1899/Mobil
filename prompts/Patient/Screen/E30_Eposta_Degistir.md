# E30 · E-postayı değiştir • AlertDialog

[Hasta paketi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Ortak bileşenler](../Layers/Presentation.md)

## Görev ve giriş
Mevcut Flutter görünümünü yeniden üret. [E05](E05_Hasta_Profili_Duzenle.md) Giriş e-postası kartından aç. Arka formu ve kaydırma konumunu koru.

Kaynak bileşenler `lib/screens/patient/patient_profile.dart`.

## Yerleşim
Ekranı karart. Ortada açık Material diyaloğu. Başlık “E-postayı değiştir”. Tek alan “Yeni e-posta”. Klavye açıkken eylemleri erişilebilir tut.

Solda Vazgeç, sağda Doğrulama iste. Aynı adres veya geçersiz biçimde “Farklı ve geçerli bir adres girin” hatasını göster.

## Eylemler ve görsel durumlar
Sadece yeni adres için doğrulama iste. Başarı mesajı “Değişiklik istendi. Mevcut ve yeni adresinize gelen doğrulama bağlantılarını kontrol edin.”. Kullanıcı kaydının e-posta alanını doğrudan güncelleme.

## Ölçü ve örnek durum
Referansta diyalog x55 y310, 280 × 224. Girdi alt çizgili. Vazgeç metin düğmesi, Doğrulama iste koyu dolgulu kapsül.

## Kabul testi
Vazgeç ağ isteği oluşturmaz. Başarısız işlemde “E-posta değişikliği başlatılamadı. Tekrar deneyin.” mesajı görünür.

390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

## Görsel referans

![09_Eposta](../Visual/09_Eposta.png)

## Uygulama ayrıntıları

Yeni adresin baş ve son boşluklarını temizle. Boşluk, eksik alan adı veya mevcut adresle aynı değer varsa “Farklı ve geçerli bir adres girin” göster. Vazgeç işlemi doğrulama isteği göndermemeli.
