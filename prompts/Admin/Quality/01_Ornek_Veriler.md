# Sabit örnek veriler

## Amaç

Deniz, deniz@example.test, Doktor, Örnek Hastanesi, 1.1.2027 ve PENDING bilgileriyle başla. Ece, ece@example.test, Diyetisyen, Test Merkezi, 30.12.2026 ve REJECTED ikinci kayıttır.

## Bağlam

[Yönetici işlem sırası](../README.md) · [Referans ekranlar](../Visual/README.md)

## P-AD-K10 · Uygulama talimatı

Ret penceresini açıp vazgeç. Ardından Deniz için onay ver. Başarı bildirimini ve kapandıktan sonraki boş durumu kaydet. Geçmişte iki sonucu karşılaştır.

## Kabul kontrolü

Dizinde Can için boş ilişkiler, İpek için onaylı Deniz ve bekleyen Ada kullan. ipek ve xyz sorgularını sırayla dene. Dizin ve panel hatalarını test deposuyla ayrı üret.

## Çıktılar

İlgili ekran ve veri erişimi için [panel](../../../lib/screens/admin/admin_panel.dart), [hasta dizini](../../../lib/screens/admin/patient_directory.dart) ve [veri deposu](../../../lib/repositories/admin_repository.dart) eşleşmelerini kontrol et. [Kabul listesinde](../Quality/03_Kabul_Kriterleri.md) etkilenen maddeleri doğrula.
