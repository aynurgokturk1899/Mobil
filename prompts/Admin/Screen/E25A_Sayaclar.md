# AD-E25A · Bekleyen başvuru sayaçları

## Amaç

Başvurular geldikten sonra iki rolün bekleyen kayıtlarını ayrı say. Geçmiş seçilse de kaynak tüm başvuru listesidir.

## Bağlam

[Yönetici rehberi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Modül](../Modules/Basvurular.md)

## Promptlar

### P-AD-E25A.1 · Giriş ve kapsam

Başvurular geldikten sonra iki rolün bekleyen kayıtlarını ayrı say. Geçmiş seçilse de kaynak tüm başvuru listesidir. Bu görünümü admin_panel.dart içinde mevcut yönetici oturumuna bağla. [Örnek verileri](../Quality/01_Ornek_Veriler.md) yalnız doğrulama sırasında kullan.

### P-AD-E25A.2 · Yerleşim

Başlıktan 16 dp sonra 358 dp genişliğinde, 18 dp köşe yarıçaplı lacivert alan kur. İç boşluk 18 dp. Eşit iki sütunun solunda doktor çantası, sağında çatal bıçak simgesi kullan. Simge rengi #62DFD7. 10 dp aşağıda rolü beyaz yüzde 70 opaklıkta, sayıyı beyaz 17 dp kalın göster.

### P-AD-E25A.3 · Etkileşim

Solda Doktor ve sağda Diyetisyen yer alır. Sayıdan sonra bekliyor yaz. Karar sonrası sunucudan dönen listeyle hesapla. Sayaçlar bilgi verir, sayfayı filtrelemez.

### P-AD-E25A.4 · Görsel doğrulama

390 × 844 dp boyutunda [referans 01](../Visual/01_Panel.png) ile aynı durumu aç. Deniz beklerken doktor sayısı 1 olur. 320 dp genişlikte metin ölçeğini 1,3 yaparak uzun satırları ve erişilebilirliği ayrıca sına.

![Bekleyen başvuru sayaçları](../Visual/01_Panel.png)

## Kabul kriterleri

- [ ] AC-AD-E25A.1 · Deniz beklerken doktor sayısı 1 olur.
- [ ] AC-AD-E25A.2 · Reddedilen Ece diyetisyen sayısını artırmaz.
- [ ] AC-AD-E25A.3 · Son bekleyen başvuru karara bağlanınca iki değer de sıfır olur.

## Kapsam dışı

Hasta bağlantısı onaylama, tedavi düzenleme ve geçmiş kararını geri alma.

## Çıktılar

[Ekran](../../../lib/screens/admin/admin_panel.dart) · [Veri deposu](../../../lib/repositories/admin_repository.dart) · [İlgili test dosyası](../../../test/admin_test.dart) · [Görsel karşılaştırma](../Quality/02_Karsilastirma.md)
