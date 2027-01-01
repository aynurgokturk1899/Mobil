# Görünüm kuralları

## Amaç

Material 3 açık tema, başlangıç rengi #0D9488 ve Roboto kullan. Panel zemini #F3F6FA, üst çubuk ve sayaç #10192C, simgeler #62DFD7, rol yazısı #00796B ve kartlar #FFFFFF. Dizin kendi açık tema yüzeyini kullanır.

## Bağlam

[Yönetici işlem sırası](../README.md) · [Referans ekranlar](../Visual/README.md)

## P-AD-K06 · Uygulama talimatı

İçeriği üst ortada en fazla 680 dp genişlikte tut. Panel yatay boşluğu 16 dp, kart içi 16 dp, sayaç içi ve yarıçapı 18 dp. Kartlar arası 14 dp bırak. Liste ekranından ayrı bir alt menü üretme.

## Kabul kontrolü

390 × 844 referansında ana bileşenler için 2 dp sapma hedefle. Küçük genişlikte metni sardır, simge açıklamalarını ve işlem düğmelerini koru.

## Çıktılar

İlgili ekran ve veri erişimi için [panel](../../../lib/screens/admin/admin_panel.dart), [hasta dizini](../../../lib/screens/admin/patient_directory.dart) ve [veri deposu](../../../lib/repositories/admin_repository.dart) eşleşmelerini kontrol et. [Kabul listesinde](../Quality/03_Kabul_Kriterleri.md) etkilenen maddeleri doğrula.
