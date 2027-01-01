# AD-E25C · Boş başvuru ve geçmiş görünümü

## Amaç

Başarıyla okunmuş veri içinde seçilen sekmenin satırı yoksa boş durumu göster.

## Bağlam

[Yönetici rehberi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Modül](../Modules/Basvurular.md)

## Promptlar

### P-AD-E25C.1 · Giriş ve kapsam

Başarıyla okunmuş veri içinde seçilen sekmenin satırı yoksa boş durumu göster. Bu görünümü admin_panel.dart içinde mevcut yönetici oturumuna bağla. [Örnek verileri](../Quality/01_Ornek_Veriler.md) yalnız doğrulama sırasında kullan.

### P-AD-E25C.2 · Yerleşim

Üst çubuğu, başlığı, sayaçları ve seçiciyi koru. Kart alanında 24 dp iç boşlukla ortalanmış tek metin kullan. Bekleyenler için “Bekleyen başvuru yok.”, Geçmiş için “Henüz karar verilmedi.” yaz.

### P-AD-E25C.3 · Etkileşim

Liste kısa veya boş olsa da aşağı çekerek yenilemeye izin ver. Geçmişe geçildiğinde önceki sekmenin boş metnini kaldır. Bağlantı hatasını boş listeye dönüştürme.

### P-AD-E25C.4 · Görsel doğrulama

390 × 844 dp boyutunda [referans 05](../Visual/05_Bos.png) ile aynı durumu aç. Boş bekleyen listesinde işlem düğmesi yoktur. 320 dp genişlikte metin ölçeğini 1,3 yaparak uzun satırları ve erişilebilirliği ayrıca sına.

![Boş başvuru ve geçmiş görünümü](../Visual/05_Bos.png)

## Kabul kriterleri

- [ ] AC-AD-E25C.1 · Boş bekleyen listesinde işlem düğmesi yoktur.
- [ ] AC-AD-E25C.2 · Geçmiş boşken bekleyen sayaçlar sıfırlanmaz.
- [ ] AC-AD-E25C.3 · Yenileme yeni gelen başvuruyu görünür kılar.

## Kapsam dışı

Hasta bağlantısı onaylama, tedavi düzenleme ve geçmiş kararını geri alma.

## Çıktılar

[Ekran](../../../lib/screens/admin/admin_panel.dart) · [Veri deposu](../../../lib/repositories/admin_repository.dart) · [İlgili test dosyası](../../../test/admin_test.dart) · [Görsel karşılaştırma](../Quality/02_Karsilastirma.md)
