# Prompt günlüğü

14 Aralık 2026 • Kullanıcı Jakarta ekranlarını ve sekiz tablonun SQL tanımını paylaştı. Türkçe PDD belgelerinin hazırlanmasını onayladı. Çıktı bu docs klasörüdür. c24bd2a öncesindeki geliştirme promptları bilinmiyor.

## Prompt kullanım rehberi

Dosya adları 01–16 sırasını izler. A ve P kodları eski günlük kayıtlarıyla kabul kriterlerini eşleştirmek için korunmuştur.

Önce A01–A05 ile ortamı, modelleri ve ortak kuralları incele. Ardından ilgili P dosyasını seç. Yönetici kararı gereken akışlarda P01 sonrasında P10 kullan. Her değişikliği A06 ile doğrula. A dosyaları ortak teknik adımlardır. P numaraları mevcut G gereksinimleriyle eşleşir.

Her adımda dosyanın amaç ve bağlamını, seçilen adımın talimatlarını ve aynı numaralı kabul kriterini birlikte ver. Örneğin P03.2 için arşivleme davranışını AC-P03.2 ve T03B ile kontrol et. Sonucu aşağıdaki günlüğe ekle.

| Dosya | Kodda ilk bakılacak yer | Test yolu | Test dosyası |
|---|---|---|---|
| [A01 · Mimari ve kurulum](01_mimari_ve_kurulum.md) | lib/main.dart | test/widget_test.dart | Mevcut |
| [A02 · Veri modelleri](02_veri_modelleri.md) | lib/models/user_model.dart | test/models_test.dart | Öneri |
| [A03 · Doğrulama kuralları](03_dogrulama_kurallari.md) | lib/screens/auth/contact_fields.dart | test/validation_test.dart | Öneri |
| [A04 · Takvim ve panel hesapları](04_takvim_ve_panel_hesaplari.md) | lib/screens/patient/patient_schedule.dart | test/patient_panel_test.dart | Mevcut |
| [A05 · Supabase veri erişimi](05_supabase_veri_erisimi.md) | lib/repositories/auth_repository.dart | test/profile_repository_test.dart | Mevcut |
| [P01 · Hesap ve profil](06_hesap_ve_profil.md) | lib/screens/auth/login_screen.dart | test/profile_repository_test.dart | Mevcut |
| [P02 · Uzman bağlantıları ve paneller](07_uzman_baglantilari_ve_paneller.md) | lib/screens/patient/patient_dashboard.dart | test/doctor_panel_test.dart | Mevcut |
| [P03 · İlaç takibi](08_ilac_takibi.md) | lib/screens/expert/clinician_patient_page.dart | test/patient_panel_test.dart | Mevcut |
| [P04 · Beslenme takibi](09_beslenme_takibi.md) | lib/screens/expert/meal_plan_form.dart | test/doctor_panel_test.dart | Mevcut |
| [P05 · Mesajlaşma](10_mesajlasma.md) | lib/repositories/message_repository.dart | test/message_repository_test.dart | Öneri |
| [P06 · Sağlık ölçümleri](11_saglik_olcumleri.md) | lib/screens/patient/measurements_screen.dart (öneri) | test/measurement_repository_test.dart | Öneri |
| [P07 · Su takibi](12_su_takibi.md) | lib/screens/patient/water_screen.dart (öneri) | test/water_repository_test.dart | Öneri |
| [P08 · Bildirimler](13_bildirimler.md) | lib/screens/notifications_screen.dart (öneri) | test/notification_repository_test.dart | Öneri |
| [P09 · Çizim oyunu](14_cizim_oyunu.md) | lib/screens/patient/game_room_screen.dart | test/sketch_test.dart | Uygulandı |
| [P10 · Yönetici paneli](15_yonetici_paneli.md) | lib/screens/admin/admin_panel.dart | test/admin_test.dart | Mevcut |
| [A06 · Test ve kalite](16_test_ve_kalite.md) | lib/main.dart | test/widget_test.dart | Mevcut |

Test dosyasının varlığı tüm kriterlerin sınandığını göstermez. SQL kontrolleri için [yerel testler](../../supabase/tests/) dizinini kullan.

## Modüllerin durumu • 18 Aralık 2026

- [P01 • Hesap ve profil](06_hesap_ve_profil.md) — Auth ve profil kurulumu mevcut. Hasta profil özeti salt okunur.
- [P02 • Uzman bağlantıları ve paneller](07_uzman_baglantilari_ve_paneller.md) — Hasta ve uzman panelleri mevcut. İki oturumla onayı doğrula.
- [P03 • İlaç takibi](08_ilac_takibi.md) — Doktor planı ve hasta takibi mevcut. Günlük kayıt tekrarını sınamaya devam et.
- [P04 • Beslenme takibi](09_beslenme_takibi.md) — Diyetisyen formu ve hasta takibi mevcut. Kalıcılığı doğrula.
- [P05 • Mesajlaşma](10_mesajlasma.md) — Mesajlar elle yenileniyor. Karşılıklı teslimi doğrula.
- [P06 • Sağlık ölçümleri](11_saglik_olcumleri.md) — Tablo mevcut. Mobil akış bekliyor.
- [P07 • Su takibi](12_su_takibi.md) — Tablo mevcut. Mobil akış bekliyor.
- [P08 • Bildirimler](13_bildirimler.md) — Tablo mevcut. Mobil akış bekliyor.
- [P09 • Çizim oyunu](14_cizim_oyunu.md) — 2–5 kişilik oda, web daveti ve takım puanı. Gerçek cihazlarla ayrıca doğrula.

- [P10 • Yönetici paneli](15_yonetici_paneli.md) — Başvuru yönetimi mevcut. Canlı ortamda ilk yönetici ve onay akışını doğrula.

## Her uygulamada eklenecek kayıt

Tarih, gereksinim, kullanılan prompt dosyasının commit kimliği, varsa ek komutun tam metni, etkilenen dosyalar, test kimlikleri ve gözlenen sonuçlar, kod commit'i, kalan eksikler. Hassas veri ve erişim anahtarı kaydetme.


## Kapsam güncellemesi

14 Aralık 2026 • Kullanıcı 15 tabloluk kapsamı onayladı. Ekranlar yeniden numaralandırıldı. P06 ölçümler, P07 su takibi, P08 bildirimler için güncellendi. Yeni sürüm 24 ekran ve 18 test içeriyor.
14 Aralık 2026 • Kullanıcı 15 tablolu Supabase SQL hazırlığını onayladı. G01–G09 veri katmanı için [migration ve yerel test](../../supabase/README.md) oluşturuldu. Yerel SQL testi geçti. Modül promptlarının tamamı ve mobil kabul testleri bekliyor.

## 15 Aralık 2026 • G01 / P01, E1 ve E2

Supabase Auth kayıt, doğrulama mesajı, giriş, oturum geri yükleme ve çıkış eklendi. lib/repositories/auth_repository.dart oturum açıldığında users profilini okur, yoksa kullanıcı adıyla oluşturur. Yetki yalnız users.role alanından gelir. requested_role yalnızca kullanıcının beyanıdır. Uzman rolünü proje sorumlusu doğrulama sonrası atar. Rol değişikliğinden sonra yeniden giriş gerekir. Örnek hesaplar ve UserModel.password kaldırıldı.

test/widget_test.dart sahte oturumlarla yönlendirmeyi sınar. Canlı kullanıcıyla test, parola yenileme, profil düzenleme ve uzman bağlantısı bekliyor. Panellerdeki takip verileri hâlâ örnektir.

## 15 Aralık 2026 • Web kayıt formları, G01 ve G02

Kullanıcı doktor ve diyetisyen kaydının aynı olduğunu gösteren üç ekran paylaştı. register_screen.dart iki uzman rolünde ortak hastane/kurum metni ister. requested_hospital ve requested_role, Auth kullanıcı beyanıdır. Proje sorumlusu doğrulama sonrası users.role ile users.hospital değerlerini birlikte günceller. Giriş e-posta ve şifreyle yapılır. T.C. numarası alınmaz.

Yeni hesaplarda ilk oturumda profile_setup.dart telefon ve doğum tarihi alır. Hasta isterse boy ve kilo girer, expert_directory üzerinden doktor ve diyetisyen seçer. Profil ve bağlantılar ayrı işlemlerdir. Bağlantı yazımı başarısız olursa ekrandan ayrılmadan tekrar dene. Eski profiller korunur. Flutter widget testlerinde iki uzman rolü aynı formu gösterdi. Canlı kayıt ve uzman onayı henüz denenmedi.

## 15 Aralık 2026 • G01, T.C. ve kullanıcı adıyla giriş

Kullanıcı web sürümündeki T.C. kaydı ve giriş seçeneklerini onayladı. Önceki T.C. alınmayacağı kararını günceller. Flutter kayıt tamamlama ve giriş formları, auth_repository.dart, identity-login fonksiyonu ve özel SQL eşleştirmesi eklendi. Yerel PostgreSQL geçici veritabanında tests/local.sql ve tests/identity.sql geçti. Canlı dağıtım ve uçtan uca test bekliyor.

## 15 Aralık 2026 • T.C. alanının konumu

Hasta, doktor ve diyetisyen için ilk kayıt ekranında kullanıcı adının hemen altında maskeli alan bulunur. Supabase Auth kaydına yalnız rastgele işlem etiketi eklenir. Numara aynı uygulama sürecinde 30 dakika boyunca doğrulama dönüşünü bekler. Eşleşen kayıt için profil formuna maskeli aktarılır. Uygulama kapanırsa veya süre aşılırsa numara yeniden girilir. Kalıcı eşleştirme profil kaydında yapılır.

## 15 Aralık 2026 • Ortak kayıt alanları

Hasta, doktor ve diyetisyen için ilk kayıt formuna e-postadan sonra telefon ve doğum tarihi eklendi. İki alan da isteğe bağlıdır. Gelecek tarih seçilemez. Doğrulama dönüşünde aynı kaydın 30 dakikalık bellek taslağından aktarılır. Profil tamamlandığında users.phone ve users.birth_date alanlarına yazılır.

## G01 • Bekleyen uzman yönlendirmesi

Doktor veya diyetisyen başvurusu ile varsayılan PATIENT rolü birlikte geldiğinde panel yerine bekleme ekranı gösterilir. Onayı kontrol et düğmesi users.role değerini yeniden okur. Başvuru bilgisi tek başına uzman erişimi vermez. Bu işlem hasta bağlantısı onayından bağımsızdır. [Doktor için yönetici sorgusu](../../supabase/admin/approve_doctor.sql).

## 15 Aralık 2026 • Doktor paneli, P02–P05

Kullanıcı Jakarta doktor panelinin ekran görüntüsünü paylaştı. E15 mobil uyarlaması lib/screens/expert/doctor_panel.dart içinde. Alt menü Panel, Onaylar, İlaçlar, Yemekler ve Mesajlar bölümlerine ulaşır. Doktor rolü doğrulandıktan sonra lib/repositories/doctor_repository.dart onaylı bağlantıları, pending_requests görünümünü ve gelen mesajları okur. T.C. gösterilmez. Kayıtlı olmayan sağlık bilgileri varsayılan olarak normal kabul edilmez.

doctor_patient_page.dart doktorun kendi ilaç planını ekleme, güncelleme ve arşivlemesini, yemek planı incelemesini ve hasta ile yazışmasını sağlar. Güncellemeler elle yenilenir. Hasta ve diyetisyen ekranları ayrı geliştirme bekliyor. test/doctor_panel_test.dart 360 × 780 mantıksal pikselde örnek kayıtlarla geçti. flutter test --no-pub toplam 15 başarılı test verdi. Canlı doktor oturumu ve karşılıklı mesaj teslimi doğrulanmadı.

## 15 Aralık 2026 • [P10](15_yonetici_paneli.md) • Yönetici paneli

Kullanıcı ayrı yönetici rolü ile uzman başvurularının uygulamadan onaylanmasını seçti. E25, admin_repository.dart ve 20261215000200_admin.sql eklendi. Test PostgreSQL kümesinde local.sql, identity.sql ve admin.sql geçti. flutter test --no-pub 17 test geçti. Canlı dağıtım ve ilk hesap oluşturma bekliyor.

## 15 Aralık 2026 • G02, G04, G05 • Diyetisyen paneli

Kullanıcı Jakarta diyetisyen ekranını paylaştı. E19, E23 ve E24 için doktor ve diyetisyen akışları clinician_panel.dart, clinician_patient_page.dart ve clinician_repository.dart içinde ortaklaştırıldı. Yeşil menüde onaylar, yemekler, ilaçlar ve mesajlar yer alır. Yemekler ekranında meal_plan_form.dart açılır. Danışan seçiminden sonra yalnız kendi öğünlerini ekleme, düzenleme ve arşivleme yetkisi vardır. İlaçlar salt okunur. Liste manuel yenilenir. T.C. gösterilmez.

360 × 780 widget testi zorunlu alanları, öğün oluşturmayı, düzenlemeyi, arşivlemeyi ve ilaç ekranındaki yetkileri doğruladı. Canlı diyetisyen hesabıyla veri yazılmadı.

## 16 Aralık 2026 • Hasta paneli

Paylaşılan Jakarta hasta paneli E7, E9, E10 ve E12 için referans alındı. Hasta ekranı oturumdaki profil, uzman dizini, onaylı ve bekleyen bağlantılar, günlük kayıtlar ve bu haftanın planlarını kullanır. İlaç tarih aralığı dahildir. Tamamlanma yalnız yerel gün için değiştirilebilir. Sohbetler onaylı uzmanlara açıktır ve elle yenilenir. Oyun odası mevcut prototiptir. Profil özeti salt okunurdur. Test verileri test/patient_panel_test.dart içindedir.

## 18 Aralık 2026 • PDD incelemesi

Girdi, dönem projesi yönergesi ve mevcut PDD belgeleriydi. SQL tanımları, Flutter dosyaları, test envanteri ve önceki günlük kayıtları karşılaştırıldı. docs/README.md içinde teslim kontrolleri, 01-project-overview.md içinde güncel kapsam ve bu dizinde modül durumları güncellendi. Durumlar mevcut uygulama izlerini gösterir. Geçmişte hangi promptun birebir çalıştırıldığı bilinmiyor. Bu incelemede uygulama testleri çalıştırılmadı.

## 21 Aralık 2026 • Prompt düzenlemesi

Öğretmenin öğrenci otomasyonu örneğindeki adım ve kabul kriteri yapısı Sağlık Takip projesine uyarlandı. A01–A06 eklendi, P01–P10 genişletildi. Yeni talimatlar ileriye dönük kullanım içindir. Uygulama kodu değişmedi.

| Tarih | Prompt ve sürüm | AC ve test | Değişen dosya veya commit | Komut ve ortam | Beklenen ve gerçekleşen sonuç | Açık kalan |
|---|---|---|---|---|---|---|
| … | … | … | … | … | … | … |
## 22 Aralık 2026 • Hasta profilini düzenleme

P01 ve test promptları güncellendi. patient_dashboard.dart üzerinden patient_profile.dart açılıyor. patient_repository.dart profil kaydını ve e-posta değişikliği isteğini yönetiyor. Değişen Dart dosyalarında `dart analyze` temiz çıktı. `flutter test --no-pub test/patient_panel_test.dart` ile iki test geçti. Canlı Supabase kaydı ve e-posta doğrulaması denenmedi.

## 21 Aralık 2026 • P01.4 ve P10

Uzman kaydında hastanelerin veritabanından seçilmesi ve yönetici başvurusunda görünmesi istendi. register_screen.dart, auth_repository.dart ve hospitals migration güncellendi. flutter test --no-pub ile 20 test geçti. Geçici PostgreSQL 16 kümesinde local, identity, admin ve hospitals SQL testleri geçti. Uzak kurulum ve gerçek hastane girişleri bekliyor.
