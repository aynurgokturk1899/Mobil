# AD-E25B · Bekleyenler ve başvuru kartı

## Amaç

Yalnız PENDING durumundaki adayları göster. Kullanıcı adını ve başvuru kimliğini karıştırma.

## Bağlam

[Yönetici rehberi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Modül](../Modules/Basvurular.md)

## Promptlar

### P-AD-E25B.1 · Giriş ve kapsam

Yalnız PENDING durumundaki adayları göster. Kullanıcı adını ve başvuru kimliğini karıştırma. Bu görünümü admin_panel.dart içinde mevcut yönetici oturumuna bağla. [Örnek verileri](../Quality/01_Ornek_Veriler.md) yalnız doğrulama sırasında kullan.

### P-AD-E25B.2 · Yerleşim

Sayaçtan 18 dp aşağıda iki parçalı Bekleyenler ve Geçmiş seçicisi yer alsın. Seçiciden 14 dp sonra beyaz kartı çiz. Kart içi 16 dp, kartlar arası 14 dp. Rolü koyu turkuaz kalın, adı titleLarge, e-postayı normal yaz. 10 dp sonra kurum ve küçük tarih ekle.

### P-AD-E25B.3 · Etkileşim

26 dp yüksekliğinde ayırıcı bölgesinin altına solda çerçeveli Reddet, sağda dolu Onayla koy. İki düğme eşit genişlikte ve araları 10 dp olsun. Her biri yalnız seçilen kişinin karar penceresini açar.

### P-AD-E25B.4 · Görsel doğrulama

390 × 844 dp boyutunda [referans 01](../Visual/01_Panel.png) ile aynı durumu aç. Kurum bilgisi yoksa Kurum belirtilmedi yazılır. 320 dp genişlikte metin ölçeğini 1,3 yaparak uzun satırları ve erişilebilirliği ayrıca sına.

![Bekleyenler ve başvuru kartı](../Visual/01_Panel.png)

## Kabul kriterleri

- [ ] AC-AD-E25B.1 · Kurum bilgisi yoksa Kurum belirtilmedi yazılır.
- [ ] AC-AD-E25B.2 · Tarih 1.1.2027 biçiminde görünür.
- [ ] AC-AD-E25B.3 · İlk dokunuş veritabanını değiştirmez.

## Kapsam dışı

Hasta bağlantısı onaylama, tedavi düzenleme ve geçmiş kararını geri alma.

## Çıktılar

[Ekran](../../../lib/screens/admin/admin_panel.dart) · [Veri deposu](../../../lib/repositories/admin_repository.dart) · [İlgili test dosyası](../../../test/admin_test.dart) · [Görsel karşılaştırma](../Quality/02_Karsilastirma.md)
