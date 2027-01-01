# Prompt Driven Development (PDP) – Sağlık Takip Mobil

Bu klasör, Sağlık Takip Mobil uygulamasını geliştirmek ve doğrulamak için başlangıç noktasıdır. Hasta günlük planlarını takip eder, doktor ilaç planını, diyetisyen öğün çizelgesini yönetir. Yönetici uzman başvurularını değerlendirir ve kayıtlı hastaların uzman bağlantılarını inceler. Her değişiklikte önce ilgili promptu ve kabul kriterini güncelle, ardından uygulamayı ve testleri aynı davranışa göre düzenle.

[Yönetici için 11 görsel](Admin/Visual/README.md) · [42 yönetici kriteri](Admin/Quality/03_Kabul_Kriterleri.md)

[85 görsel](Ekran_Dizini.md) · [239 kabul kriteri](00_Kabul_Kriterleri.md) · [Kriterlerin kaynak satırları ve 371 renk kaydı](00_Kabul_ve_Renk_Dizini.md)

[Ana üretim talimatı](MASTER_PROMPT.md) · [Ölçüler](Gorsel_Olculer.md) · [Karşılaştırma tablosu](Karsilastirma.csv)

## 1. Nereden başlamalıyım?

| Rol | İlk açılacak belge | Örnek akış | Ekran belgesi | Görsel |
|---|---|---|---:|---:|
| Giriş | [Kayıt ve giriş](Auth/README.md) | [Oturum](Auth/Screen/A01_Giris.md) | 7 | 7 |
| Hasta | [Hasta portalı rehberi](Patient/README.md) | [Günlük özet](Patient/Screen/E07_Hasta_Portali.md) → [Haftalık ilaçlar](Patient/Screen/E08_Ilaclarim.md) | 20 | 21 |
| Doktor | [Doktor rehberi](Doctor/README.md) | [Hasta seçimi](Doctor/Screen/E16A_Ilaclar.md) → [İlaç yönetimi](Doctor/Screen/E17_Ilac_Yonetimi.md) | 19 | 23 |
| Diyetisyen | [Diyetisyen rehberi](Dietitian/README.md) | [Danışan seçimi](Dietitian/Screen/E16A_Yemekler.md) → [Yemek çizelgesi](Dietitian/Screen/E20_Yemek_Cizelgesi.md) | 19 | 23 |
| Yönetici | [Yönetici rehberi](Admin/README.md) | [Panel](Admin/Screen/E25_Panel.md) → [Hasta dizini](Admin/Screen/Kayitli_Hastalar.md) | 14 | 11 |

79 ekran belgesi, ana sayfaların yanında kartları, açılır menüleri ve alt panelleri de kapsar. Aynı ekranın boş, dolu ve hatalı durumları için ayrı görseller bulunabilir. Ortak giriş akışları için [oturum rehberini](Auth/README.md) kullan. Aynı ekranın rol klasöründe ayrıntılı bir belgesi varsa önce onu oku.

## 2. Yöntem

1. **Özelliği tanımla.** Kullanıcının rolünü, başladığı ekranı, yaptığı işlemi ve beklenen sonucu yaz. Hangi verileri değiştirebileceğini belirt.
2. **Bağımlılıkları belirle.** Rolün görünüm, oturum ve yetki belgelerini oku. İlgili iş kuralını, veri erişimini ve ortak bileşeni bul.
3. **Promptları sırayla uygula.** Önce modülü, sonra ekranın giriş, yerleşim, etkileşim ve görsel doğrulama adımlarını ele al. Her adımda tek sorumluluğa odaklan.
4. **Kabul kriterlerini belirle.** Başarılı işlem, boş veri, geçersiz giriş, bağlantı hatası ve yetki sınırı için gözlenebilir sonuçlar yaz.
5. **Üret ve doğrula.** İlgili Flutter dosyalarını değiştir. Önce özellik testini, ardından statik analizi ve tüm testleri çalıştır. Görsel kontrolleri ayrıca yap.
6. **İzlenebilirliği koru.** Yeni ekran eklediğinde aşağıdaki tabloyu, rol dizinini, görsel dizinini ve kabul listelerini birlikte güncelle. Satır numaraları değiştiğinde kaynak bağlantılarını yeniden denetle.

## 3. Prompt şablonu

| Başlık | Yazılacak içerik | Diyetisyen örneği |
|---|---|---|
| **Amaç** | Kullanıcının tek cümlelik hedefi | Danışana yeni öğün ekle. |
| **Bağlam** | Rol, önceki ekran, ilgili katman ve veri | Onaylı danışan, E20 çizelgesi ve öğün formu. |
| **Promptlar** | Sırayla uygulanacak görevler | P-DY-D01.1 ile girişi, .2 ile yerleşimi, .3 ile etkileşimi, .4 ile görsel kontrolü tanımla. |
| **Kabul kriterleri** | Tekrarlanabilir işlem ve beklenen sonuç | AC-DY-D01-V11 için Kaydet tek öğün oluşturmalı ve iki yemek satırı korunmalı. |
| **Kapsam dışı** | Değişmeyecek ekranlar ve yetkiler | Diyetisyene ilaç düzenleme yetkisi verme. |
| **Çıktılar** | Uygulama dosyası, test ve karşılaştırma kanıtı | Öğün formu, ilgili panel testi ve dolu form görüntüsü. |

**Kimlikleri okuma.** P görev, AC kabul kriteri anlamına gelir. H hasta, DR doktor, DY diyetisyen rolünü gösterir. D01 gibi ekran kodları rol içinde anlam kazanır. V11 aynı rolün Visual klasöründeki 11 numaralı görseldir. Örneğin [doktor D01](Doctor/Screen/D01_Yeni_Ilac_Plani.md) ilaç planını, [diyetisyen D01](Dietitian/Screen/D01_Yeni_Ogun.md) öğün formunu açar.

## 4. Katmanlar ve sorumluluklar

Her rol kendi klasör yapısını korur. Aşağıdaki bağlantılar aynı özelliğin farklı sorumluluklarını gösterir.

| Klasör | Sorumluluk | Örnek belge |
|---|---|---|
| Rules | Tema, yazı, renk, ortak boyutlar ve gezinme | [Doktor görünümü](Doctor/Rules/01_Gorunum.md) |
| Security | Oturumun sahibi, rolü ve izin verilen eylemler | [Kimlik doğrulama](Doctor/Security/Authentication.md) · [Yetkilendirme](Doctor/Security/Authorization.md) |
| Layers | İş kuralları, veri sorguları ve sunum sorumlulukları | [Domain](Doctor/Layers/Domain.md) · [Persistence](Doctor/Layers/Persistence.md) · [Presentation](Doctor/Layers/Presentation.md) |
| Modules | Birden fazla ekranın paylaştığı özellik davranışı | [Mesajlaşma](Doctor/Modules/Mesajlar.md) |
| Screen | Ekrana giriş, bileşen sırası, geçiş ve hata durumları | [Doktor mesajları](Doctor/Screen/E24_Mesajlar.md) |
| Visual | Örnek verilerle alınan referans görüntü | [Mesajlar görseli](Doctor/Visual/17_Mesajlar.png) |
| Quality | Örnek kayıtlar, ölçüler ve değerlendirme yöntemi | [Test verileri](Doctor/Quality/01_Ornek_Veriler.md) · [Karşılaştırma](Doctor/Quality/02_Karsilastirma.md) |

## 5. Tüm promptlar için ortak talimat

Aşağıdaki metni seçilen özellik belgesi ve bağlantılı görsellerle birlikte yapay zekâya ver.

> Mevcut Sağlık Takip Mobil Flutter projesinde çalış. Önce seçilen rolün README dosyasını, sonra ilgili Rules, Security, Layers, Modules ve Screen belgelerini oku. İstenen özelliğin kapsamını koru.
>
> [pubspec.yaml](../pubspec.yaml) ve [kilit dosyasındaki](../pubspec.lock) sürümleri esas al. Material 3 temasını, Türkçe ekran metinlerini ve mevcut İngilizce kod adlarını koru. Yeni paket eklemeden önce mevcut bileşenleri incele.
>
> Veri modellerini lib/models, Supabase işlemlerini lib/repositories, görünümleri lib/screens altında sürdür. Mevcut durum yönetimini ve ortak bileşenleri kullan. Sekme, kart veya açılır pencere için fazladan rota oluşturma.
>
> Kullanıcı kimliğini oturumdan al. Rol ve sahiplik sınırlarını koru. Örnek kişileri yalnız testte kullan. Gerçek hasta verisi veya gizli anahtar paylaşma.
>
> Görseldeki bileşenleri çalışır Flutter kontrolleriyle oluştur. PNG dosyasını arka plan olarak gömme. Ekran metinlerini, sıralamayı, boşlukları, yüklenme ve hata durumlarını koru.
>
> Sonunda değişen dosyaları, çalıştırılan testleri, gözlenen farkları ve denenmeyen kabul maddelerini bildir. Uygulama kodunu prompt belgelerine kopyalama.

## 6. Özellik sırası ve izlenebilirlik

İlk sütun uygulama sırasını gösterir. Her satırda ilgili prompttan kaynak dosyaya ve test kanıtına geçebilirsin. Test bağlantıları mevcut kapsamı gösterir. Her kabul maddesinin otomatik test edildiği anlamına gelmez.

| Sıra | Prompt kümesi | Uygulama dosyaları | Test veya ek kontrol |
|---|---|---|---|
| 01 | [Mimari ve oturum](Patient/Security/Authentication.md) | [main.dart](../lib/main.dart) · [backend_config.dart](../lib/backend_config.dart) | [widget_test.dart](../test/widget_test.dart) |
| 02 | [Kullanıcı ve plan modelleri](Patient/Layers/Domain.md) | [user_model.dart](../lib/models/user_model.dart) · [medication_model.dart](../lib/models/medication_model.dart) · [meal_model.dart](../lib/models/meal_model.dart) | [patient_panel_test.dart](../test/patient_panel_test.dart) |
| 03 | [Giriş ve kayıt](Screen/E01.md) | [login_screen.dart](../lib/screens/auth/login_screen.dart) · [register_screen.dart](../lib/screens/auth/register_screen.dart) · [auth_repository.dart](../lib/repositories/auth_repository.dart) | [widget_test.dart](../test/widget_test.dart) |
| 04 | [Profil ve doğrulama](Patient/Screen/E05_Hasta_Profili_Duzenle.md) | [patient_profile.dart](../lib/screens/patient/patient_profile.dart) · [contact_fields.dart](../lib/screens/auth/contact_fields.dart) · [patient_repository.dart](../lib/repositories/patient_repository.dart) | [profile_repository_test.dart](../test/profile_repository_test.dart) |
| 05 | [Uzman başvuru kararı](Screen/E25.md) | [admin_panel.dart](../lib/screens/admin/admin_panel.dart) · [admin_repository.dart](../lib/repositories/admin_repository.dart) | [admin_test.dart](../test/admin_test.dart) |
| 06 | [Hasta portalı ve günlük özet](Patient/Modules/Gunluk_Ozet.md) | [patient_dashboard.dart](../lib/screens/patient/patient_dashboard.dart) · [patient_schedule.dart](../lib/screens/patient/patient_schedule.dart) | [patient_panel_test.dart](../test/patient_panel_test.dart) |
| 07 | [Doktor paneli ve bağlantı onayı](Doctor/Screen/E15_Panel.md) | [clinician_panel.dart](../lib/screens/expert/clinician_panel.dart) · [clinician_repository.dart](../lib/repositories/clinician_repository.dart) | [doctor_panel_test.dart](../test/doctor_panel_test.dart) |
| 08 | [İlaç planı](Doctor/Modules/Ilac_Formu.md) | [clinician_patient_page.dart](../lib/screens/expert/clinician_patient_page.dart) · [clinician_repository.dart](../lib/repositories/clinician_repository.dart) | Hasta tarafı için [takvim testi](../test/patient_panel_test.dart), form için [D01 kontrolü](Doctor/Screen/D01_Yeni_Ilac_Plani.md) |
| 09 | [Diyetisyen paneli ve öğün formu](Dietitian/Modules/Ogun_Formu.md) | [clinician_panel.dart](../lib/screens/expert/clinician_panel.dart) · [meal_plan_form.dart](../lib/screens/expert/meal_plan_form.dart) | [doctor_panel_test.dart](../test/doctor_panel_test.dart) |
| 10 | [Mesajlaşma ve rozetler](Patient/Modules/Mesajlar.md) | [message_repository.dart](../lib/repositories/message_repository.dart) · [message_inbox.dart](../lib/screens/message_inbox.dart) · [patient_messages_screen.dart](../lib/screens/patient/patient_messages_screen.dart) | [message_inbox_test.dart](../test/message_inbox_test.dart) |
| 11 | [GöktürkAI ve sohbet arşivi](Patient/Modules/GokturkAI.md) | [gokturk_chat.dart](../lib/screens/patient/gokturk_chat.dart) | [gokturk_test.dart](../test/gokturk_test.dart) |
| 12 | [Çizelim ve kişisel puanlama](Patient/Modules/Cizim_Oyunu.md) | [game_main.dart](../lib/game_main.dart) · [game_room_screen.dart](../lib/screens/patient/game_room_screen.dart) · [sketch_game.dart](../lib/screens/patient/sketch_game.dart) · [game_archive.dart](../lib/screens/patient/game_archive.dart) | [sketch_test.dart](../test/sketch_test.dart) |
| 13 | [Görsel kalite ve teslim](Ekran_Dizini.md) | [Kabul listesi](00_Kabul_Kriterleri.md) | [Hasta](Patient/Quality/02_Gorsel_Kontrol.md) · [Doktor](Doctor/Quality/02_Karsilastirma.md) · [Diyetisyen](Dietitian/Quality/02_Karsilastirma.md) |

**Test kapsamı.** Diyetisyenin öğün ekleme, düzenleme ve arşivleme senaryosu doktor paneliyle aynı test dosyasındadır. GöktürkAI testi konuşma bağlamını ve hesap ayrımını sınar. Telefon bağlantısını ayrıca cihazda doğrula.

**Çizelim sürüm notu.** [Oda iletişimi](Patient/Layers/Oyun.md), [misafir yetkileri](Patient/Security/Oyun.md) ve [oyun kontrolleri](Patient/Quality/03_Oyun.md) birlikte okunur. Güncel sürümde ilk doğru tahmine 10, çizene 5 puan verilir. Pas ve süre aşımı puan getirmez. Eşit puanlılar aynı sırayı paylaşır. Telefonda son 50 oyun cihaz ve hasta hesabına göre ayrılır. Web misafirinin geçmişi oturumla sınırlıdır. Güncel final ve arşiv referanslarını kullan.

## 7. Uçtan uca örnek • Yeni öğün

1. [Diyetisyen test verisi](Dietitian/Quality/01_Ornek_Veriler.md) ile Deneme adlı danışanı seç. [Yemek çizelgesinde](Dietitian/Screen/E20_Yemek_Cizelgesi.md) Yeni öğün eylemini aç.
2. [D01](Dietitian/Screen/D01_Yeni_Ogun.md) ve [boş formu](Dietitian/Visual/06_Yeni_Ogun.png) karşılaştır. Gün alanı Her gün olmalı. Öğün adını ve porsiyonu boş bırakarak [D08 hata durumunu](Dietitian/Screen/D08_Form_Hatalari.md) doğrula.
3. Kahvaltı, 1 porsiyon ve 07:00 – 09:00 seç. Yemek listesini iki ayrı satırda yaz. Kaloriye 350 gir. [Dolu formu](Dietitian/Visual/11_Dolu_Form.png) karşılaştır.
4. Kaydet eyleminden sonra [çizelgede](Dietitian/Visual/12_Cizelge.png) tek kart ve iki yemek satırı göründüğünü kontrol et. Aynı öğünü düzenleyince ikinci kayıt oluşmamalı.
5. İlgili testi çalıştır ve AC-DY-D01-V11 sonucuna ekran görüntüsü veya test çıktısı ekle.

## 8. Doğrulama ve teslim

Proje kökünde önce `flutter pub get` ile bağımlılıkları hazırla. Yukarıdaki örnek için `flutter test test/doctor_panel_test.dart` çalıştır. Ardından `flutter analyze` ve `flutter test` sonuçlarını ayrı kaydet. Gerçek cihaz, Supabase erişimi veya yerel servis gerektiren adımları ayrıca belirt.

85 ekran durumunu aynı örnek veri, cihaz ve ölçekle karşılaştır. Her satırda beş sütuna 1 (geçti) ya da 0 (kaldı) yaz. Boş hücre denenmedi anlamına gelir. Tüm satırlar bitmeden başarı oranı bildirme. Geçen kontrol sayısını 425’e bölüp 100 ile çarp. %85 üzeri için 362, %95 üzeri için 404 başarılı kontrol gerekir. Yetki ve veri bütünlüğünü ayrıca doğrula.

Örnek akışta doktorun D02 belgesini ve 08_Gun görselini aç. Yeni ilaç planında Gün alanından Pazar seç. Kayıt değerinin 7 olduğunu ve formdaki diğer değerlerin değişmediğini doğrula. Sonucu AC-DR-D02-V08 ve işlev maddesiyle ilişkilendir.

| Rol ve durum | Kabul maddesi | Beklenen | Gözlenen | Sonuç | Kanıt |
|---|---|---|---|---|---|
| Doktor D02 | AC-DR-D02-V08 | Gün seçimi diğer alanları korur | Henüz ölçülmedi | Denenmedi | — |

## Hasta dizini ve ortak hasta iletişimi

- FR-03 · [Yönetici hasta dizini](Admin/Screen/Kayitli_Hastalar.md)
- FR-15 · [Doktor](Doctor/Screen/E24_Mesajlar.md) ve [diyetisyen](Dietitian/Screen/E24_Mesajlar.md) için ortak hasta üzerinden ayrı konuşmalar
- [Veritabanı değişikliği](../supabase/migrations/20270101000100_shared_care.sql) · [Yetki testleri](../supabase/tests/shared_care.sql) · [Ekran testleri](../test/shared_care_test.dart)
