# Alan modeli ve iş kuralları

## Amaç

Başvuruda aday kimliği, ad, e-posta, istenen rol, kurum, durum ve tarih taşı. PENDING açık, APPROVED olumlu ve REJECTED olumsuz karardır. Bir karar diğer adaylara uygulanmaz.

## Bağlam

[Yönetici işlem sırası](../README.md) · [Referans ekranlar](../Visual/README.md)

## P-AD-K03 · Uygulama talimatı

Karar tarihini varsa öncelikli kullan, yoksa başvuru tarihini yerel saate dönüştür. Bekleyenleri role göre say. Uzman rolünün verilmesiyle hastanın bağlantı isteğinin onaylanmasını ayrı işlemler olarak ele al.

## Kabul kontrolü

Tek doktor başvurusunu onayla. Doktor sayacı bir azalır. Diyetisyen sayacı ve hastaların bağlantı durumları değişmez.

## Çıktılar

İlgili ekran ve veri erişimi için [panel](../../../lib/screens/admin/admin_panel.dart), [hasta dizini](../../../lib/screens/admin/patient_directory.dart) ve [veri deposu](../../../lib/repositories/admin_repository.dart) eşleşmelerini kontrol et. [Kabul listesinde](../Quality/03_Kabul_Kriterleri.md) etkilenen maddeleri doğrula.
