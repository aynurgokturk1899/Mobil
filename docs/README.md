# Sağlık Takip Mobil • PDD rehberi

14 Aralık 2026 • Başlangıç sürümü [c24bd2a](https://github.com/aynurgokturk1899/Mobil/commit/c24bd2a)

Önce kapsamı ve ilgili modülün kabul koşullarını oku. Ardından ilgili promptu mimari, ekran ve erişim kurallarıyla birlikte kullan. Kod incelemesinden sonra test kanıtını ve commit kimliğini günlüğe ekle.

1. [Kapsam ve mevcut durum](01-project-overview.md)
2. [İş kuralları ve modüller](02-functional-requirements.md)
3. [Teknik mimari](03-technical-architecture.md)
4. [15 tablo ve ilişki diyagramı](04-database-design.md)
5. [25 ekran ve kullanıcı akışları](05-ui-ux-guidelines.md)
6. [Kimlik ve yetkiler](06-authentication-authorization.md)
7. [Test planı](07-test-scenarios.md)
8. [Prompt günlüğü](prompts/README.md)

## Teslim ölçütü

En az 15 anlamlı tablo ve 15 ayrı kullanılabilir ekran, kalıcı çevrimiçi işlemler, dört rol, sunucuda yetki kontrolü ve Android cihaz testi gerekir. Bir ekranı saymak için ona menüden ulaşılmalı ve temel işlemi çalışmalıdır. Aynı ekranın rol varyasyonlarını iki kez sayma. Planlanan 25 ekranın bazıları uygulamada birleşebilir. Tasarım belgeleri tek başına bu ölçütlerin karşılandığını göstermez.
