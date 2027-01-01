# AD-E26B · Türkçe hasta araması

## Amaç

Dizin yüklendiğinde hasta adına göre yerel alt metin araması yap.

## Bağlam

[Yönetici rehberi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Modül](../Modules/Hasta_Dizini.md)

## Promptlar

### P-AD-E26B.1 · Giriş ve kapsam

Dizin yüklendiğinde hasta adına göre yerel alt metin araması yap. Bu görünümü patient_directory.dart içinde mevcut yönetici oturumuna bağla. [Örnek verileri](../Quality/01_Ornek_Veriler.md) yalnız doğrulama sırasında kullan.

### P-AD-E26B.2 · Yerleşim

Solunda büyüteç olan alt çizgili Hasta adıyla ara alanı kullan. Odakta etiketi yukarı taşı. Metin değişirken alanı ve imleci yeniden oluşturma. Eşleşen satırları ilk konumdan başlat.

### P-AD-E26B.3 · Etkileşim

Sorgunun kenar boşluklarını temizle. Hem ad hem sorgu için önce İ harfini i ve I harfini ı yap, sonra küçük harfe dönüştür. Uzman adları arama kapsamına girmez.

### P-AD-E26B.4 · Görsel doğrulama

390 × 844 dp boyutunda [referans 08](../Visual/08_Arama.png) ile aynı durumu aç. ipek sorgusu İpek sonucunu verir. 320 dp genişlikte metin ölçeğini 1,3 yaparak uzun satırları ve erişilebilirliği ayrıca sına.

![Türkçe hasta araması](../Visual/08_Arama.png)

## Kabul kriterleri

- [ ] AC-AD-E26B.1 · ipek sorgusu İpek sonucunu verir.
- [ ] AC-AD-E26B.2 · Boşluklardan oluşan sorgu tüm listeyi döndürür.
- [ ] AC-AD-E26B.3 · Yenilemeden sonra Can filtre dışı kalır.

## Kapsam dışı

Hasta düzenleme, uzman atama ve konuşma içeriği.

## Çıktılar

[Ekran](../../../lib/screens/admin/patient_directory.dart) · [Veri deposu](../../../lib/repositories/admin_repository.dart) · [İlgili test dosyası](../../../test/shared_care_test.dart) · [Görsel karşılaştırma](../Quality/02_Karsilastirma.md)
