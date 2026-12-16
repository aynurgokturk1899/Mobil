# Prompt günlüğü

14 Aralık 2026 • Kullanıcı Jakarta ekranlarını ve sekiz tablonun SQL tanımını paylaştı. Türkçe PDD belgelerinin hazırlanmasını onayladı. Çıktı bu docs klasörüdür. c24bd2a öncesindeki geliştirme promptları bilinmiyor.

## Gelecek geliştirme talimatları

- [P01 • Hesap ve profil](P01.md) — hazırlandı, uygulanmadı.
- [P02 • Uzman bağlantıları ve paneller](P02.md) — hazırlandı, uygulanmadı.
- [P03 • İlaç takibi](P03.md) — hazırlandı, uygulanmadı.
- [P04 • Beslenme takibi](P04.md) — hazırlandı, uygulanmadı.
- [P05 • Mesajlaşma](P05.md) — hazırlandı, uygulanmadı.
- [P06 • Sağlık ölçümleri](P06.md) — hazırlandı, uygulanmadı.
- [P07 • Su takibi](P07.md) — hazırlandı, uygulanmadı.
- [P08 • Bildirimler](P08.md) — hazırlandı, uygulanmadı.
- [P09 • Çizim oyunu](P09.md) — hazırlandı, uygulanmadı.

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

## 15 Aralık 2026 • [P10](P10.md) • Yönetici paneli

Kullanıcı ayrı yönetici rolü ile uzman başvurularının uygulamadan onaylanmasını seçti. E25, admin_repository.dart ve 20261215000200_admin.sql eklendi. Test PostgreSQL kümesinde local.sql, identity.sql ve admin.sql geçti. flutter test --no-pub 17 test geçti. Canlı dağıtım ve ilk hesap oluşturma bekliyor.

## 15 Aralık 2026 • G02, G04, G05 • Diyetisyen paneli

Kullanıcı Jakarta diyetisyen ekranını paylaştı. E19, E23 ve E24 için doktor ve diyetisyen akışları clinician_panel.dart, clinician_patient_page.dart ve clinician_repository.dart içinde ortaklaştırıldı. Yeşil menüde onaylar, yemekler, ilaçlar ve mesajlar yer alır. Yemekler ekranında meal_plan_form.dart açılır. Danışan seçiminden sonra yalnız kendi öğünlerini ekleme, düzenleme ve arşivleme yetkisi vardır. İlaçlar salt okunur. Liste manuel yenilenir. T.C. gösterilmez.

360 × 780 widget testi zorunlu alanları, öğün oluşturmayı, düzenlemeyi, arşivlemeyi ve ilaç ekranındaki yetkileri doğruladı. Canlı diyetisyen hesabıyla veri yazılmadı.

## 16 Aralık 2026 • Hasta paneli

Paylaşılan Jakarta hasta paneli E7, E9, E10 ve E12 için referans alındı. Hasta ekranı oturumdaki profil, uzman dizini, onaylı ve bekleyen bağlantılar, günlük kayıtlar ve bu haftanın planlarını kullanır. İlaç tarih aralığı dahildir. Tamamlanma yalnız yerel gün için değiştirilebilir. Sohbetler onaylı uzmanlara açıktır ve elle yenilenir. Oyun odası mevcut prototiptir. Profil özeti salt okunurdur. Test verileri test/patient_panel_test.dart içindedir.
