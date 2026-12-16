# Amaç ve kapsam

Hasta günlük ilaç ve öğünlerini tek yerde görür. Doktor ilaç, diyetisyen beslenme planını yönetir. Hasta bir uzmanı seçer, uzman bağlantıyı onaylar. Hasta tamamladığı işlemleri kaydeder. Uzman ilgili kayıtları takip eder. Oyun odası sosyal etkileşim içindir. Uygulama otomatik tedavi kararı üretmez.

## Başlangıç envanteri

- Jakarta kaynağı, paylaşılan 17 XHTML dosyası, ilişkili Java sınıfları ve sekiz PostgreSQL tablosudur. RegistrationBean bağlantı başlatır, UserFacade onayı işler. GameEndpoint çizim oyununu WebSocket üzerinden yürütür. LoginBean diyetisyen için dietitian_dashboard.xhtml açar. Benzer adlı ikinci dosya ek ekran sayılmaz.
- Flutter içinde 11 ekran sınıfı, UserModel, MealModel ve MedicationModel bulunuyor. [AuthWrapper](../lib/main.dart) oturumu bellekte tutuyor. [Giriş](../lib/screens/auth/login_screen.dart) örnek hesapları kullanıyor. [Kayıt](../lib/screens/auth/register_screen.dart) yönetici onayından bahsediyor. Doktor ve diyetisyen ortak paneli kullanıyor.
- Mobilde uzak veritabanı, kalıcı kimlik doğrulama ve sunucu yetkileri henüz kurulmadı. Mevcut ekranların Android çalışma testi bu incelemeye dahil değil.

## Sıra ve kararlar

1. Android ve Supabase önerisini, kimlik eşlemesini ve uzman rolünü kimin vereceğini netleştir. Geliştirme ortamında sentetik veri kullan.
2. Önce hesap, uzman seçimi, onay, ilaç ve öğün akışlarını iki ayrı oturumla doğrula.
3. Mesaj, takip ve bildirimleri bağla. Ardından çok oyunculu oyunu tamamla.
4. Kapsamı gerçek ekran, tablo ve test kanıtlarıyla tekrar say.

Ek yedi tablo, ayrı uzman panelleri ve takip modülleri mobil sürüm önerileridir. Jakarta verilerinin canlı aktarımı bu aşamanın dışında. Yeni hesapların T.C. eşleştirmesi için [kimlik tasarımına](06-authentication-authorization.md) bakın.
