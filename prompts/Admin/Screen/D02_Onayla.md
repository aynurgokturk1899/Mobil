# AD-D02 · Uzman yetkisini onaylama

## Amaç

Bekleyen adayın doktor veya diyetisyen rolünü doğrulamak için Onayla seçeneğini aç.

## Bağlam

[Yönetici rehberi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Modül](../Modules/Karar.md)

## Promptlar

### P-AD-D02.1 · Giriş ve kapsam

Bekleyen adayın doktor veya diyetisyen rolünü doğrulamak için Onayla seçeneğini aç. Bu görünümü admin_panel.dart içinde mevcut yönetici oturumuna bağla. [Örnek verileri](../Quality/01_Ornek_Veriler.md) yalnız doğrulama sırasında kullan.

### P-AD-D02.2 · Yerleşim

Referansta kutu x40–350 ve y262–582 arasındadır. 24 dp iç kenar kullan. “Uzman yetkisi verilsin mi?” başlığı altında ad, rol, e-posta ve kurumu göster. Ardından “Yalnızca kimliğini ve görevini doğruladığınız başvuruları onaylayın.” yaz.

### P-AD-D02.3 · Etkileşim

Alt sırada hasta dizini simgesi, Vazgeç ve Onayla bulunur. Dizin simgesi karar vermez. Onayla seçilirse aday numarası ve olumlu karar gönderilir. Kurum ve rolü adayın bekleyen başvurusundan al.

### P-AD-D02.4 · Görsel doğrulama

390 × 844 dp boyutunda [referans 03](../Visual/03_Onay.png) ile aynı durumu aç. Aday bilgileri dokunulan kartla aynıdır. 320 dp genişlikte metin ölçeğini 1,3 yaparak uzun satırları ve erişilebilirliği ayrıca sına.

![Uzman yetkisini onaylama](../Visual/03_Onay.png)

## Kabul kriterleri

- [ ] AC-AD-D02.1 · Aday bilgileri dokunulan kartla aynıdır.
- [ ] AC-AD-D02.2 · Geri veya Vazgeç isteği değiştirmez.
- [ ] AC-AD-D02.3 · Başarılı onay otomatik hasta bağlantısı üretmez.

## Kapsam dışı

Hasta bağlantısı onaylama, tedavi düzenleme ve geçmiş kararını geri alma.

## Çıktılar

[Ekran](../../../lib/screens/admin/admin_panel.dart) · [Veri deposu](../../../lib/repositories/admin_repository.dart) · [İlgili test dosyası](../../../test/admin_test.dart) · [Görsel karşılaştırma](../Quality/02_Karsilastirma.md)
