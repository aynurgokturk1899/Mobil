# AD-E26C · Arama sonucu bulunamadı

## Amaç

Aranan hasta yoksa veya sunucu boş hasta listesi döndürmüşse aynı boş görünümü kullan.

## Bağlam

[Yönetici rehberi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Modül](../Modules/Hasta_Dizini.md)

## Promptlar

### P-AD-E26C.1 · Giriş ve kapsam

Aranan hasta yoksa veya sunucu boş hasta listesi döndürmüşse aynı boş görünümü kullan. Bu görünümü patient_directory.dart içinde mevcut yönetici oturumuna bağla. [Örnek verileri](../Quality/01_Ornek_Veriler.md) yalnız doğrulama sırasında kullan.

### P-AD-E26C.2 · Yerleşim

Geri oku, başlığı, Yenile simgesini ve arama alanını koru. Listenin yerinde kalan alanın ortasına “Hasta bulunamadı.” yaz. Örnek sorgu xyz olsun.

### P-AD-E26C.3 · Etkileşim

Kullanıcı metni silince yerel tam listeyi geri getir. Yazı değişiminde gereksiz sunucu çağrısı yapma. Bu durumda teknik hata düğmesi gösterme.

### P-AD-E26C.4 · Görsel doğrulama

390 × 844 dp boyutunda [referans 09](../Visual/09_Sonucsuz.png) ile aynı durumu aç. xyz ile hiçbir hasta satırı kalmaz. 320 dp genişlikte metin ölçeğini 1,3 yaparak uzun satırları ve erişilebilirliği ayrıca sına.

![Arama sonucu bulunamadı](../Visual/09_Sonucsuz.png)

## Kabul kriterleri

- [ ] AC-AD-E26C.1 · xyz ile hiçbir hasta satırı kalmaz.
- [ ] AC-AD-E26C.2 · Arama alanı düzenlenebilir kalır.
- [ ] AC-AD-E26C.3 · Sorgu silinince Can ve İpek yeniden görünür.

## Kapsam dışı

Hasta düzenleme, uzman atama ve konuşma içeriği.

## Çıktılar

[Ekran](../../../lib/screens/admin/patient_directory.dart) · [Veri deposu](../../../lib/repositories/admin_repository.dart) · [İlgili test dosyası](../../../test/shared_care_test.dart) · [Görsel karşılaştırma](../Quality/02_Karsilastirma.md)
