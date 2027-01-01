# Yetki sınırları

## Amaç

Başvuru okuma, karar verme ve hasta dizini işlemlerinde sunucunun oturumdan ADMIN rolünü doğrulamasını iste. İstemcinin gönderdiği rolü yetki kaynağı olarak kullanma.

## Bağlam

[Yönetici işlem sırası](../README.md) · [Referans ekranlar](../Visual/README.md)

## P-AD-K02 · Uygulama talimatı

Kendi başvurusunu değerlendirmeyi, sonuçlanmış kaydı tekrar değiştirmeyi ve henüz doğrulanmamış adaya yetki vermeyi engelle. Yönetici yalnız hasta adını ve uzman ilişkilerini okuyabilir. Mesajlar, ilaçlar, öğünler ve sağlık notları dizine taşınmaz.

## Kabul kontrolü

Hasta, doktor ve diyetisyen ile admin_patients isteği reddedilmeli. Yönetici hesabı care_messages satırlarını okuyamamalı. İzole ortamda supabase/tests/admin.sql ve shared_care.sql ile denetle.

## Çıktılar

İlgili ekran ve veri erişimi için [panel](../../../lib/screens/admin/admin_panel.dart), [hasta dizini](../../../lib/screens/admin/patient_directory.dart) ve [veri deposu](../../../lib/repositories/admin_repository.dart) eşleşmelerini kontrol et. [Kabul listesinde](../Quality/03_Kabul_Kriterleri.md) etkilenen maddeleri doğrula.
