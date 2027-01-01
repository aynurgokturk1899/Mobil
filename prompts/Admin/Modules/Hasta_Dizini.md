# FR-03 · Hasta dizini

## Amaç

PATIENT rolündeki kişileri listele. Uzman başvurusu hâlâ bekleyen adayları hariç tut. Uzman ilişkisi bulunmayan hastayı sonuçlardan çıkarma.

## Bağlam

[Yönetici işlem sırası](../README.md) · [Referans ekranlar](../Visual/README.md)

## P-AD-K09 · Uygulama talimatı

İlişkileri DOCTOR ve DIETITIAN olarak ayır. Her ilişkiyi kendi onay bilgisinden etiketle. Aramayı hasta adıyla sınırla. Kullanıcının yazdığı metni korurken karşılaştırmada Türkçe büyük ve küçük harf dönüşümü yap.

## Kabul kontrolü

Can için iki Atanmamış, İpek için ayrı onay durumları bekle. Deniz adıyla arama İpek satırını getirmemeli.

## Çıktılar

İlgili ekran ve veri erişimi için [panel](../../../lib/screens/admin/admin_panel.dart), [hasta dizini](../../../lib/screens/admin/patient_directory.dart) ve [veri deposu](../../../lib/repositories/admin_repository.dart) eşleşmelerini kontrol et. [Kabul listesinde](../Quality/03_Kabul_Kriterleri.md) etkilenen maddeleri doğrula.
