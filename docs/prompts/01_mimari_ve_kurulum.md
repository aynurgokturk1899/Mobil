# 01 – Mimari ve kurulum

**Amaç**  Mevcut Flutter projesini Android test ortamında başlat.

**Bağlam**  docs/03-technical-architecture.md



[Gereksinimler](../02-functional-requirements.md) · [Mimari](../03-technical-architecture.md) · [Şema](../04-database-design.md) · [Ekranlar](../05-ui-ux-guidelines.md) · [Yetkiler](../06-authentication-authorization.md)

## Promptlar

Mevcut kodu incele ve yalnız eksik davranışı tamamla. Canlı veriyi değiştirme. Form hatalarını alan altında göster. Liste yüklenirken, boşken ve hata verdiğinde ayrı görünümler kullan.

### A01.1 – Ortam

```text
Mimari ve kurulum için ortam adımını uygula.
pubspec.yaml ve supabase/README.md dosyalarını incele. Flutter sürümünü, bağımlılıkları ve main.dart içindeki ortam değişkenlerini listele. flutter pub get çalıştır. Yalnız geliştirme projesinin istemci anahtarını kullan.
AC-A01.1 için şu davranışı test et. Eksik ayar adı belirtilir ve anahtar değeri çıktıya yazılmaz.
```

### A01.2 – Katmanlar

```text
Mimari ve kurulum için katmanlar adımını uygula.
lib/models, lib/repositories ve lib/screens içindeki sorumlulukları eşleştir. Yeni sorguları repository içinde tut. Widget testlerinde gerçek bağlantı gerektirmeyen bağımlılık aktarımı kullan.
AC-A01.2 için şu davranışı test et. Sahte veri deposuyla panel ağ olmadan açılır.
```

### A01.3 – Uygulama kabuğu

```text
Mimari ve kurulum için uygulama kabuğu adımını uygula.
SaglikTakipApp ve AuthWrapper üzerinde başlatma, oturumsuz durum, profil yükleme, hata ve rol yönlendirmesini ayır. Android geri tuşuyla oturum sınırlarını test et.
AC-A01.3 için şu davranışı test et. Başlangıçta oturum yoksa giriş açılır.
```

## Kabul kriterleri

- **AC-A01.1** Eksik ayar adı belirtilir ve anahtar değeri çıktıya yazılmaz.
- **AC-A01.2** Sahte veri deposuyla panel ağ olmadan açılır.
- **AC-A01.3** Başlangıçta oturum yoksa giriş açılır.

## Çıktılar

İlgili dosyaları aşağıdaki listeden seç. Önerilen yolları kullanmadan önce aynı işi yapan bir bileşen olup olmadığını kontrol et.

- [lib/main.dart](../../lib/main.dart)
- [test/widget_test.dart](../../test/widget_test.dart)

[Test planına](../07-test-scenarios.md) göre doğrula. Değişen yolları, komutları ve açık kalan kriterleri [günlüğe](README.md) kaydet.
