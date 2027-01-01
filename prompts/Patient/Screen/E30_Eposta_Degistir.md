# E30 · E-postayı değiştir • AlertDialog

**Amaç** — Hasta · E-postayı değiştir görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md)

## Promptlar

### P-H-E30.1 · Giriş ve kapsam

Mevcut Flutter görünümünü yeniden üret. [E05](E05_Hasta_Profili_Duzenle.md) Giriş e-postası kartından aç. Arka formu ve kaydırma konumunu koru.

Kaynak bileşenler `lib/screens/patient/patient_profile.dart`.

### P-H-E30.2 · Yerleşim ve görsel hiyerarşi

Ekranı karart. Ortada açık Material diyaloğu. Başlık “E-postayı değiştir”. Tek alan “Yeni e-posta”. Klavye açıkken eylemleri erişilebilir tut.

Solda Vazgeç, sağda Doğrulama iste. Aynı adres veya geçersiz biçimde “Farklı ve geçerli bir adres girin” hatasını göster.

Referansta diyalog x55 y310, 280 × 224. Girdi alt çizgili. Vazgeç metin düğmesi, Doğrulama iste koyu dolgulu kapsül.

### P-H-E30.3 · Etkileşim ve durum değişimi

Sadece yeni adres için doğrulama iste. Başarı mesajı “Değişiklik istendi. Mevcut ve yeni adresinize gelen doğrulama bağlantılarını kontrol edin.”. Kullanıcı kaydının e-posta alanını doğrudan güncelleme.

Yeni adresin baş ve son boşluklarını temizle. Boşluk, eksik alan adı veya mevcut adresle aynı değer varsa “Farklı ve geçerli bir adres girin” göster. Vazgeç işlemi doğrulama isteği göndermemeli.

### P-H-E30.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### H-E30-V09 · E-posta penceresi

Profil ekranını karart. Ortada E-postayı değiştir başlığı, Yeni e-posta alanı, Vazgeç ve Doğrulama iste eylemleri bulunsun.

Renk kontrolü — (82, 330) → #E3EAE7 · (10, 300) → #A4A8A7

![E-posta penceresi](../Visual/09_Eposta.png)

## Kabul kriterleri

- [ ] **AC-H-E30-V09** Vazgeç profil taslağını değiştirmeden pencereyi kapatmalı. Aynı adrese doğrulama başlatılmamalı.
- [ ] **AC-H-E30-İşlev** Vazgeç ağ isteği oluşturmaz. Başarısız işlemde “E-posta değişikliği başlatılamadı. Tekrar deneyin.” mesajı görünür.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.
- [ ] **AC-H-E30-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/patient/patient_profile.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
