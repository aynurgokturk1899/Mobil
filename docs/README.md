# Sağlık Takip Mobil • PDD rehberi

14 Aralık 2026 • Başlangıç sürümü [c24bd2a](https://github.com/aynurgokturk1899/Mobil/commit/c24bd2a)

Önce kapsamı ve ilgili modülün kabul koşullarını oku. Ardından ilgili promptu mimari, ekran ve erişim kurallarıyla birlikte kullan. Kod incelemesinden sonra test kanıtını ve commit kimliğini günlüğe ekle.

1. [Kapsam ve mevcut durum](01-project-overview.md)
2. [İş kuralları ve modüller](02-functional-requirements.md)
3. [Teknik mimari](03-technical-architecture.md)
4. [16 uygulama tablosu ve ilişki diyagramı](04-database-design.md)
5. [25 planlanan ekran ve kullanıcı akışları](05-ui-ux-guidelines.md)
6. [Kimlik ve yetkiler](06-authentication-authorization.md)
7. [Test planı](07-test-scenarios.md)
8. [Prompt günlüğü](prompts/README.md)

## Teslim ölçütü

En az 15 anlamlı tablo ve 15 ayrı kullanılabilir ekran, kalıcı çevrimiçi işlemler, dört rol, sunucuda yetki kontrolü ve Android cihaz testi gerekir. Bir ekranı saymak için ona menüden ulaşılmalı ve temel işlemi çalışmalıdır. Aynı ekranın rol varyasyonlarını iki kez sayma. Planlanan 25 ekranın bazıları uygulamada birleşebilir. Tasarım belgeleri tek başına bu ölçütlerin karşılandığını göstermez.

## 18 Aralık 2026 • Teslim kontrolü

| Ölçüt | Mevcut kanıt | Kabul için yapılacak kontrol |
|---|---|---|
| En az 15 tablo | [İlk SQL](../supabase/migrations/20261214000100_initial.sql) içinde public şemasında 15 tablo var. [Hastaneler](../supabase/migrations/20261221000100_hospitals.sql) ile toplam 16 uygulama tablosu oldu. [Kimlik](../supabase/migrations/20261215000100_identity.sql) ve [yönetim](../supabase/migrations/20261215000200_admin.sql) dosyalarında 3 ek özel tablo var. | Uzak test ortamında şemayı karşılaştır. Her tablonun ilgili kullanıcı işleminde nasıl kullanıldığını göster. |
| En az 15 ekran | E1–E25 tasarım kapsamıdır. Ortak uzman paneli iki rol tarafından kullanılıyor. | Android üzerinde her ekran için E kodu, rol, menü yolu, yapılan işlem ve sonucu kaydet. Birleşen ekranları bir kez say. |
| Çevrimiçi CRUD | clinician_repository.dart ve patient_repository.dart plan ve takip işlemlerini içerir. | Sentetik hasta ile plan oluştur, diğer oturumda oku, güncelle ve arşivle. Yeniden girişte sonucu kontrol et. Silmeyi destekleyen bir kayıtta silmeyi ayrıca doğrula. |
| Kimlik ve dört rol | auth_repository.dart ve admin_repository.dart ile [yönetici testi](../test/admin_test.dart) mevcut. | Onaysız uzmanın erişimini, yönetici onayını ve bağlantısız hasta verisine sunucunun erişimi reddettiğini ayrı ayrı doğrula. |
| Mobil kullanım | [Hasta](../test/patient_panel_test.dart) ve [uzman](../test/doctor_panel_test.dart) widget testleri mevcut. | Küçük ve geniş ekranlarda yükleme, boş liste, ağ kesintisi ve yeniden denemeyi kontrol et. Android cihaz veya emülatör sürümünü kaydet. |

### Bir değişiklik nasıl izlenir?

Örneğin ilaç takibi için [G03](02-functional-requirements.md) ve [P03](prompts/08_ilac_takibi.md) ile başla. Doktorun plan oluşturmasını medication_schedule, hastanın günlük işaretini medication_logs üzerinden kontrol et. [Test planındaki](07-test-scenarios.md) T03A ve T03B sonuçlarını ayrı kaydet. Her kayda kullanılan prompt metnini veya sürümünü, değişen dosyaları, commit kimliğini, test ortamını, beklenen ve gerçekleşen sonucu ekle. Kişisel verileri ve erişim anahtarlarını kayda koyma.