# Görsel değerlendirme

## Amaç

Visual klasöründeki 11 PNG dosyasını birer kez değerlendir. Aynı görsel birden fazla promptta kullanıldığında ikinci puan verme. Referanslar sahte veri deposuyla gerçek Flutter ekranlarından alınmıştır.

## Bağlam

[Yönetici işlem sırası](../README.md) · [Referans ekranlar](../Visual/README.md)

## P-AD-K11 · Uygulama talimatı

Her görselde beş ayrı ölçütü puanla. Başlık ve simge sırası, ana bileşenlerin konumu, renkler ve yazı ağırlıkları, örnek verinin doğru durumu, eylem sonrası görünüm. Her ölçüt 0 veya 1 puan alır.

## Kabul kontrolü

55 üzerinden 47 puan yüzde 85 üzerindedir. Bu bir hedeftir. Yetki ihlali veya yanlış başvuruya karar verilmesi puandan bağımsız olarak kabulü engeller.

## Çıktılar

İlgili ekran ve veri erişimi için [panel](../../../lib/screens/admin/admin_panel.dart), [hasta dizini](../../../lib/screens/admin/patient_directory.dart) ve [veri deposu](../../../lib/repositories/admin_repository.dart) eşleşmelerini kontrol et. [Kabul listesinde](../Quality/03_Kabul_Kriterleri.md) etkilenen maddeleri doğrula.
