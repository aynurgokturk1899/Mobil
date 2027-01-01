# AD-E25D · Başvuru geçmişi

## Amaç

Geçmiş seçildiğinde sonuçlanmış başvuruları karar tarihiyle göster.

## Bağlam

[Yönetici rehberi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Modül](../Modules/Basvurular.md)

## Promptlar

### P-AD-E25D.1 · Giriş ve kapsam

Geçmiş seçildiğinde sonuçlanmış başvuruları karar tarihiyle göster. Bu görünümü admin_panel.dart içinde mevcut yönetici oturumuna bağla. [Örnek verileri](../Quality/01_Ornek_Veriler.md) yalnız doğrulama sırasında kullan.

### P-AD-E25D.2 · Yerleşim

Seçicinin sağ parçasını işaretle. Kartlarda rol, ad, e-posta, kurum, tarih ve ayırıcı sırasını koru. Alt satırda Onaylandı için #00796B, Reddedildi için #C62828 ve kalın yazı kullan.

### P-AD-E25D.3 · Etkileşim

En son değerlendirilen kayıt önce gelir. Eşit tarihlerde aday kimliğiyle sıralama tutarlı kalır. Kullanıcı Bekleyenler sekmesine dönünce yalnız açık başvuruları görür.

### P-AD-E25D.4 · Görsel doğrulama

390 × 844 dp boyutunda [referans 06](../Visual/06_Gecmis.png) ile aynı durumu aç. Onaylanan Deniz ve reddedilen Ece farklı etiket alır. 320 dp genişlikte metin ölçeğini 1,3 yaparak uzun satırları ve erişilebilirliği ayrıca sına.

![Başvuru geçmişi](../Visual/06_Gecmis.png)

## Kabul kriterleri

- [ ] AC-AD-E25D.1 · Onaylanan Deniz ve reddedilen Ece farklı etiket alır.
- [ ] AC-AD-E25D.2 · Geçmişte karar düğmesi bulunmaz.
- [ ] AC-AD-E25D.3 · Bekleyen kayıt geçmişte tekrarlanmaz.

## Kapsam dışı

Hasta bağlantısı onaylama, tedavi düzenleme ve geçmiş kararını geri alma.

## Çıktılar

[Ekran](../../../lib/screens/admin/admin_panel.dart) · [Veri deposu](../../../lib/repositories/admin_repository.dart) · [İlgili test dosyası](../../../test/admin_test.dart) · [Görsel karşılaştırma](../Quality/02_Karsilastirma.md)
