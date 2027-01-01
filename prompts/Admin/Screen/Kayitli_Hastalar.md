# AD-E26 · Kayıtlı hastalar dizini

## Amaç

FR-03 kapsamında Yönetici Paneli üst çubuğundaki iki kişi simgesinden ayrı sayfa aç. Kayıtlı hasta ile bekleyen uzman adayını ayır.

## Bağlam

[Yönetici rehberi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Modül](../Modules/Hasta_Dizini.md)

## Promptlar

### P-AD-E26.1 · Giriş ve kapsam

FR-03 kapsamında Yönetici Paneli üst çubuğundaki iki kişi simgesinden ayrı sayfa aç. Kayıtlı hasta ile bekleyen uzman adayını ayır. Bu görünümü patient_directory.dart içinde mevcut yönetici oturumuna bağla. [Örnek verileri](../Quality/01_Ornek_Veriler.md) yalnız doğrulama sırasında kullan.

### P-AD-E26.2 · Yerleşim

Açık tema üzerinde solda geri oku, yanında Kayıtlı hastalar başlığı, sağda Yenile simgesi kullan. Üst çubuk altındaki arama alanını 16 dp kenar boşluğuyla yerleştir. Liste kalan alanı doldursun. İlk satırda Can, ikinci satırda İpek örneğini göster.

### P-AD-E26.3 · Etkileşim

Arama alanını sabit tut, yalnız liste kaydırılsın. Yenile her sayfayı tekrar alır. Geri düğmesi yönetici paneline döner. Liste satırından klinik ayrıntı açma.

### P-AD-E26.4 · Görsel doğrulama

390 × 844 dp boyutunda [referans 07](../Visual/07_Hastalar.png) ile aynı durumu aç. Uzmanı olmayan Can da listelenir. 320 dp genişlikte metin ölçeğini 1,3 yaparak uzun satırları ve erişilebilirliği ayrıca sına.

![Kayıtlı hastalar dizini](../Visual/07_Hastalar.png)

## Kabul kriterleri

- [ ] AC-AD-E26.1 · Uzmanı olmayan Can da listelenir.
- [ ] AC-AD-E26.2 · Yenile arama metnini ve filtreyi korur.
- [ ] AC-AD-E26.3 · Özel mesajlar ve sağlık notu görünmez.

## Kapsam dışı

Hasta düzenleme, uzman atama ve konuşma içeriği.

## Çıktılar

[Ekran](../../../lib/screens/admin/patient_directory.dart) · [Veri deposu](../../../lib/repositories/admin_repository.dart) · [İlgili test dosyası](../../../test/shared_care_test.dart) · [Görsel karşılaştırma](../Quality/02_Karsilastirma.md)
