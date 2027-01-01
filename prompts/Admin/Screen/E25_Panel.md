# AD-E25 · Yönetici Paneli

## Amaç

Doğrulanmış yönetici oturumundan başvuru yönetimine gir. İlk açılışta Bekleyenler seçili olsun. Alt gezinme çubuğu ekleme.

## Bağlam

[Yönetici rehberi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Modül](../Modules/Basvurular.md)

## Promptlar

### P-AD-E25.1 · Giriş ve kapsam

Doğrulanmış yönetici oturumundan başvuru yönetimine gir. İlk açılışta Bekleyenler seçili olsun. Alt gezinme çubuğu ekleme. Bu görünümü admin_panel.dart içinde mevcut yönetici oturumuna bağla. [Örnek verileri](../Quality/01_Ornek_Veriler.md) yalnız doğrulama sırasında kullan.

### P-AD-E25.2 · Yerleşim

390 dp genişlikte 56 dp lacivert üst çubuk kullan. Solda beyaz Yönetici Paneli, sağda sırayla Kayıtlı hastalar, Yenile ve Çıkış yap simgeleri bulunsun. İçerikte 16 dp yan boşluk ve 6 dp üst aradan sonra kalın Uzman başvuruları başlığını göster.

### P-AD-E25.3 · Etkileşim

İnsanlar simgesi hasta dizinini açar. Yenile başvuruları tekrar okur. Çıkış yap oturumu kapatma akışını çağırır. Kartlar kayarken üst çubuk sabit kalır.

### P-AD-E25.4 · Görsel doğrulama

390 × 844 dp boyutunda [referans 01](../Visual/01_Panel.png) ile aynı durumu aç. İlk açılışta yalnız bekleyen kayıtlar görünür. 320 dp genişlikte metin ölçeğini 1,3 yaparak uzun satırları ve erişilebilirliği ayrıca sına.

![Yönetici Paneli](../Visual/01_Panel.png)

## Kabul kriterleri

- [ ] AC-AD-E25.1 · İlk açılışta yalnız bekleyen kayıtlar görünür.
- [ ] AC-AD-E25.2 · Hasta listesinden geri dönünce önceki sekme korunur.
- [ ] AC-AD-E25.3 · Karar kaydedilirken yenileme ve çıkış devre dışıdır.

## Kapsam dışı

Hasta bağlantısı onaylama, tedavi düzenleme ve geçmiş kararını geri alma.

## Çıktılar

[Ekran](../../../lib/screens/admin/admin_panel.dart) · [Veri deposu](../../../lib/repositories/admin_repository.dart) · [İlgili test dosyası](../../../test/admin_test.dart) · [Görsel karşılaştırma](../Quality/02_Karsilastirma.md)
