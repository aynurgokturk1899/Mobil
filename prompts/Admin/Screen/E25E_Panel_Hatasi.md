# AD-E25E · Başvuru yükleme ve hata durumu

## Amaç

İlk açılış veya yenileme sırasında başvuru sorgusu tamamlanana kadar sonuç varmış gibi sayaç çizme.

## Bağlam

[Yönetici rehberi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Modül](../Modules/Basvurular.md)

## Promptlar

### P-AD-E25E.1 · Giriş ve kapsam

İlk açılış veya yenileme sırasında başvuru sorgusu tamamlanana kadar sonuç varmış gibi sayaç çizme. Bu görünümü admin_panel.dart içinde mevcut yönetici oturumuna bağla. [Örnek verileri](../Quality/01_Ornek_Veriler.md) yalnız doğrulama sırasında kullan.

### P-AD-E25E.2 · Yerleşim

Lacivert üst çubuğu koru. Gövde ortasında yüklerken dairesel gösterge, hata halinde yenile simgeli “Başvurular yüklenemedi. Tekrar dene” düğmesi göster.

### P-AD-E25E.3 · Etkileşim

Tekrar dene mevcut yönetici oturumuyla başvuruları tekrar okur. Başarılı yanıtta seçilmiş sekmeye geri dön. Ham veritabanı hata metnini kullanıcıya aktarma.

### P-AD-E25E.4 · Görsel doğrulama

390 × 844 dp boyutunda [referans 11](../Visual/11_Panel_Hata.png) ile aynı durumu aç. İstek sürerken eski karar düğmeleri kullanılamaz. 320 dp genişlikte metin ölçeğini 1,3 yaparak uzun satırları ve erişilebilirliği ayrıca sına.

![Başvuru yükleme ve hata durumu](../Visual/11_Panel_Hata.png)

## Kabul kriterleri

- [ ] AC-AD-E25E.1 · İstek sürerken eski karar düğmeleri kullanılamaz.
- [ ] AC-AD-E25E.2 · Hata görünümünde boş liste metni yer almaz.
- [ ] AC-AD-E25E.3 · İkinci sorgu başarılıysa hata alanı kalkar.

## Kapsam dışı

Hasta bağlantısı onaylama, tedavi düzenleme ve geçmiş kararını geri alma.

## Çıktılar

[Ekran](../../../lib/screens/admin/admin_panel.dart) · [Veri deposu](../../../lib/repositories/admin_repository.dart) · [İlgili test dosyası](../../../test/admin_test.dart) · [Görsel karşılaştırma](../Quality/02_Karsilastirma.md)
