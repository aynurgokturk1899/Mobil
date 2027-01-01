# Uzman başvurusunu değerlendir

## Amaç

Adayın rolünü, kurumunu ve e-posta adresini göstererek karar iste. Vazgeç ve sistem geri hareketi yazma başlatmaz. Son düğmenin metni seçilen kararla aynı olmalıdır.

## Bağlam

[Yönetici işlem sırası](../README.md) · [Referans ekranlar](../Visual/README.md)

## P-AD-K08 · Uygulama talimatı

Karar sırasında başvuruyu kilitle. Onayda istenen rol ve kurum atanır. Rette uzman yetkisi verilmez. Her iki sonuçta inceleyen yönetici, tarih ve karar saklanır. Adaya karar bildirimi oluşturulur.

## Kabul kontrolü

İki yönetici aynı istek için eşzamanlı karar verirse tek karar kalmalı. Geçersiz ikinci işlemin ardından liste yeniden okunmalı ve yanlış başarı mesajı gösterilmemeli.

## Çıktılar

İlgili ekran ve veri erişimi için [panel](../../../lib/screens/admin/admin_panel.dart), [hasta dizini](../../../lib/screens/admin/patient_directory.dart) ve [veri deposu](../../../lib/repositories/admin_repository.dart) eşleşmelerini kontrol et. [Kabul listesinde](../Quality/03_Kabul_Kriterleri.md) etkilenen maddeleri doğrula.
