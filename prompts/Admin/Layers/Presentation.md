# Sunum ve durum yönetimi

## Amaç

AdminPanel üst çubuğu, sekme seçimini ve işlem kilidini yönetir. PatientDirectory arama metni ve hasta listesi için ayrı durum taşır. İki sayfa aynı AdminRepository örneğini kullanır.

## Bağlam

[Yönetici işlem sırası](../README.md) · [Referans ekranlar](../Visual/README.md)

## P-AD-K05 · Uygulama talimatı

Başvuru ve dizin sorgularında yükleniyor, hata, boş ve dolu durumlarını ayır. Yenileme isteğini durum güncellemesinin dışında başlat. Sonucu beklerken kapanan ekranda bildirim veya durum değişikliği üretme.

## Kabul kontrolü

Hasta dizininde ipek filtresini uygula, yenile ve geri dön. Filtre yenilemede korunmalı. Panel daha önce seçilen sekmede kalmalı.

## Çıktılar

İlgili ekran ve veri erişimi için [panel](../../../lib/screens/admin/admin_panel.dart), [hasta dizini](../../../lib/screens/admin/patient_directory.dart) ve [veri deposu](../../../lib/repositories/admin_repository.dart) eşleşmelerini kontrol et. [Kabul listesinde](../Quality/03_Kabul_Kriterleri.md) etkilenen maddeleri doğrula.
