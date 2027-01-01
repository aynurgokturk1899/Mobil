# AD-D01 · Başvuruyu reddetme

## Amaç

Bekleyen kartta Reddet seçildiğinde aday bilgilerini son kez doğrulat.

## Bağlam

[Yönetici rehberi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Modül](../Modules/Karar.md)

## Promptlar

### P-AD-D01.1 · Giriş ve kapsam

Bekleyen kartta Reddet seçildiğinde aday bilgilerini son kez doğrulat. Bu görünümü admin_panel.dart içinde mevcut yönetici oturumuna bağla. [Örnek verileri](../Quality/01_Ornek_Veriler.md) yalnız doğrulama sırasında kullan.

### P-AD-D01.2 · Yerleşim

Karartılmış panel üzerinde yuvarlatılmış Material 3 iletişim kutusunu ortala. Başlığı “Başvuru reddedilsin mi?” yap. Ad ve rolü orta noktayla ayır. Sonraki satırlarda e-posta ve kurum yer alsın. Bir boş satırdan sonra “Bu hesaba uzman yetkisi verilmeyecek.” yaz.

### P-AD-D01.3 · Etkileşim

Altta kişi listesi simgesi, Vazgeç ve dolu Reddet düğmesi yer alır. Yalnız son düğme seçili aday için olumsuz karar gönderir. Geri tuşuyla kapatma onay sayılmaz.

### P-AD-D01.4 · Görsel doğrulama

390 × 844 dp boyutunda [referans 02](../Visual/02_Ret.png) ile aynı durumu aç. Vazgeç sonrasında bekleyen sayı değişmez. 320 dp genişlikte metin ölçeğini 1,3 yaparak uzun satırları ve erişilebilirliği ayrıca sına.

![Başvuruyu reddetme](../Visual/02_Ret.png)

## Kabul kriterleri

- [ ] AC-AD-D01.1 · Vazgeç sonrasında bekleyen sayı değişmez.
- [ ] AC-AD-D01.2 · Ret sonrasında uzman rolü verilmez.
- [ ] AC-AD-D01.3 · Geçmişte Reddedildi görünür.

## Kapsam dışı

Hasta bağlantısı onaylama, tedavi düzenleme ve geçmiş kararını geri alma.

## Çıktılar

[Ekran](../../../lib/screens/admin/admin_panel.dart) · [Veri deposu](../../../lib/repositories/admin_repository.dart) · [İlgili test dosyası](../../../test/admin_test.dart) · [Görsel karşılaştırma](../Quality/02_Karsilastirma.md)
