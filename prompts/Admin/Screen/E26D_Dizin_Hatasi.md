# AD-E26D · Hasta listesini yeniden yükleme

## Amaç

Hasta sorgusu başarısız olunca kullanıcıya tekrar deneme olanağı ver.

## Bağlam

[Yönetici rehberi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Modül](../Modules/Hasta_Dizini.md)

## Promptlar

### P-AD-E26D.1 · Giriş ve kapsam

Hasta sorgusu başarısız olunca kullanıcıya tekrar deneme olanağı ver. Bu görünümü patient_directory.dart içinde mevcut yönetici oturumuna bağla. [Örnek verileri](../Quality/01_Ornek_Veriler.md) yalnız doğrulama sırasında kullan.

### P-AD-E26D.2 · Yerleşim

Üst çubuk ve arama alanını görünür tut. Alt bölümde ortalanmış “Hastalar yüklenemedi. Tekrar dene” metin düğmesi göster. Önceki hasta listesini hatalı sonuçla birlikte gösterme.

### P-AD-E26D.3 · Etkileşim

Tekrar dene ve üstteki Yenile aynı sorguyu başlatır. Yükleme boyunca liste alanında ortalı dairesel gösterge kullan. Sonuç gelince mevcut sorguyu tekrar uygula.

### P-AD-E26D.4 · Görsel doğrulama

390 × 844 dp boyutunda [referans 10](../Visual/10_Dizin_Hata.png) ile aynı durumu aç. Başarısız istek Hasta bulunamadı yazısına dönüşmez. 320 dp genişlikte metin ölçeğini 1,3 yaparak uzun satırları ve erişilebilirliği ayrıca sına.

![Hasta listesini yeniden yükleme](../Visual/10_Dizin_Hata.png)

## Kabul kriterleri

- [ ] AC-AD-E26D.1 · Başarısız istek Hasta bulunamadı yazısına dönüşmez.
- [ ] AC-AD-E26D.2 · Yenileme Flutter durum hatası üretmez.
- [ ] AC-AD-E26D.3 · Yetkisiz istek hasta satırı döndürmez.

## Kapsam dışı

Hasta düzenleme, uzman atama ve konuşma içeriği.

## Çıktılar

[Ekran](../../../lib/screens/admin/patient_directory.dart) · [Veri deposu](../../../lib/repositories/admin_repository.dart) · [İlgili test dosyası](../../../test/shared_care_test.dart) · [Görsel karşılaştırma](../Quality/02_Karsilastirma.md)
