# Yönetici oturumu

## Amaç

Supabase Auth oturumunu doğrula. Kullanıcı profilini oturum kimliğinden bul. ADMIN rolü dönerse Yönetici Paneli aç. Genel kayıt formuna yönetici seçeneği ekleme. İlk yöneticinin kurulumu yönetim işlemi olarak kalsın.

## Bağlam

[Yönetici işlem sırası](../README.md) · [Referans ekranlar](../Visual/README.md)

## P-AD-K01 · Uygulama talimatı

Kayıtlı oturumla uygulamayı yeniden aç. Profil okunmadan başvuru göstermemelisin. Çıkış yapıldığında yönetici sayfalarını ve önceki hesabın listesini kaldır. Rol bilinmiyorsa erişimi reddet.

## Kabul kontrolü

Hasta hesabıyla yönetici rotasını açmayı dene. Başvuru ve dizin verisi yüklenmemeli. Oturum kapandıktan sonra geri tuşuyla önceki liste açılmamalı.

## Çıktılar

İlgili ekran ve veri erişimi için [panel](../../../lib/screens/admin/admin_panel.dart), [hasta dizini](../../../lib/screens/admin/patient_directory.dart) ve [veri deposu](../../../lib/repositories/admin_repository.dart) eşleşmelerini kontrol et. [Kabul listesinde](../Quality/03_Kabul_Kriterleri.md) etkilenen maddeleri doğrula.
