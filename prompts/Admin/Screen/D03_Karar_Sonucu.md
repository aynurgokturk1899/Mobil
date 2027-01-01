# AD-D03 · Kayıt sürerken ve karar sonrasında

## Amaç

Karar penceresinde kesin seçim yapıldığında aynı işlem ikinci kez başlatılmamalıdır.

## Bağlam

[Yönetici rehberi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Modül](../Modules/Karar.md)

## Promptlar

### P-AD-D03.1 · Giriş ve kapsam

Karar penceresinde kesin seçim yapıldığında aynı işlem ikinci kez başlatılmamalıdır. Bu görünümü admin_panel.dart içinde mevcut yönetici oturumuna bağla. [Örnek verileri](../Quality/01_Ornek_Veriler.md) yalnız doğrulama sırasında kullan.

### P-AD-D03.2 · Yerleşim

Seçicinin altında doğrusal ilerleme göstergesi kullan. Kaydetme boyunca sekme ve karar düğmelerini kilitle. Alt kısımda geçici Material bildirimini göster. Başarılı onayda “Başvuru onaylandı.”, rette “Başvuru reddedildi.” yaz.

### P-AD-D03.3 · Etkileşim

Hata halinde “Karar doğrulanamadı. Güncel listeyi kontrol edin.” göster. Her iki sonuçta listeyi tekrar oku. Ağ yanıtı kaybolduğunda kararı kendiliğinden tekrarlama.

### P-AD-D03.4 · Görsel doğrulama

390 × 844 dp boyutunda [referans 04](../Visual/04_Sonuc.png) ile aynı durumu aç. Çift dokunuş tek karar çağrısı üretir. 320 dp genişlikte metin ölçeğini 1,3 yaparak uzun satırları ve erişilebilirliği ayrıca sına.

![Kayıt sürerken ve karar sonrasında](../Visual/04_Sonuc.png)

## Kabul kriterleri

- [ ] AC-AD-D03.1 · Çift dokunuş tek karar çağrısı üretir.
- [ ] AC-AD-D03.2 · Hata mesajıyla birlikte yanlış başarı mesajı çıkmaz.
- [ ] AC-AD-D03.3 · Güncellenen sayaç yeni listeyle uyumludur.

## Kapsam dışı

Hasta bağlantısı onaylama, tedavi düzenleme ve geçmiş kararını geri alma.

## Çıktılar

[Ekran](../../../lib/screens/admin/admin_panel.dart) · [Veri deposu](../../../lib/repositories/admin_repository.dart) · [İlgili test dosyası](../../../test/admin_test.dart) · [Görsel karşılaştırma](../Quality/02_Karsilastirma.md)
