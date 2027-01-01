# Başvuru listesini yönet

## Amaç

Panel açılışında tek bir başvuru listesi yükle. Bekleyenler varsayılan seçimdir. Geçmiş seçilince yalnız sonuçlanmış satırları göster. Sayaçları filtrelenmiş kartlardan türetme.

## Bağlam

[Yönetici işlem sırası](../README.md) · [Referans ekranlar](../Visual/README.md)

## P-AD-K07 · Uygulama talimatı

Aşağı çekme ve Yenile aynı veri kaynağını çağırır. Tarih sırası sunucudan gelir. Boş görünümde de aşağı çekmeyi koru. Hata halinde yeniden deneme sun.

## Kabul kontrolü

Geçmişte bir reddedilmiş kişi ve bir açık başvuru olduğunda geçmiş yalnız reddedileni, sayaç açık başvuruyu gösterir.

## Çıktılar

İlgili ekran ve veri erişimi için [panel](../../../lib/screens/admin/admin_panel.dart), [hasta dizini](../../../lib/screens/admin/patient_directory.dart) ve [veri deposu](../../../lib/repositories/admin_repository.dart) eşleşmelerini kontrol et. [Kabul listesinde](../Quality/03_Kabul_Kriterleri.md) etkilenen maddeleri doğrula.
