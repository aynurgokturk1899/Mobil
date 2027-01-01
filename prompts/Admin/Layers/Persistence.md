# Supabase veri erişimi

## Amaç

AdminRepository içinde admin_applications ile doğrulanmış başvuruları oku. applicant, username, email, requested_role, institution, status, submitted_at ve reviewed_at alanlarını eşleştir. Kurum yoksa Kurum belirtilmedi yaz.

## Bağlam

[Yönetici işlem sırası](../README.md) · [Referans ekranlar](../Visual/README.md)

## P-AD-K04 · Uygulama talimatı

review_expert çağrısına p_applicant ve p_approve gönder. admin_patients ile patient_id, patient_name ve experts listesini ada göre sıralı 200 satırlık sayfalarda al. Son parça 200 satırdan kısa olana kadar devam et. Uzman nesnesinde name, role ve approved kullan.

## Kabul kontrolü

201 hastalık örnekte son satır gelmeli. Hiç bağlantısı olmayan hasta için boş uzman listesi bekle. Bir sayfa hata verirse eksik dizini tam liste gibi sunma.

## Çıktılar

İlgili ekran ve veri erişimi için [panel](../../../lib/screens/admin/admin_panel.dart), [hasta dizini](../../../lib/screens/admin/patient_directory.dart) ve [veri deposu](../../../lib/repositories/admin_repository.dart) eşleşmelerini kontrol et. [Kabul listesinde](../Quality/03_Kabul_Kriterleri.md) etkilenen maddeleri doğrula.
