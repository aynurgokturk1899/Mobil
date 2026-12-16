# Kimlik ile giriş kurulumu

Önce ilk 15 tabloyu içeren kurulumu tamamla. Mevcut SaglikTakip projesinde ilk SQL dosyasını tekrar çalıştırma.

1. SQL Editor içinde yeni sorguda [20261215000100_identity.sql](migrations/20261215000100_identity.sql) dosyasını bir kez çalıştır. public altında 15 uygulama tablosu kalır. mobil_private altında iki yardımcı tablo eklenir. Bu şemayı API'ye açma.
2. Edge Functions → Secrets bölümüne IDENTITY_PEPPER adıyla parola yöneticisinde üretilmiş en az 32 rastgele baytın 64 karakterlik hex değerini kaydet. Repoya, Flutter'a veya sohbete koyma. Kaybı veya değiştirilmesi mevcut numara eşleşmelerini geçersiz kılar.
3. Edge Functions bölümünde identity-login adlı fonksiyon oluştur. [index.ts](functions/identity-login/index.ts) içeriğini aktar. Bu fonksiyon için Verify JWT seçeneğini kapat. Giriş öncesi kullanıcı oturumu yoktur. bind işleminde fonksiyon Auth üzerinden oturumu doğrular. Diğer fonksiyonların ayarlarını değiştirme. Fonksiyon SUPABASE_URL, SUPABASE_ANON_KEY ve SUPABASE_SERVICE_ROLE_KEY sunucu değişkenlerini bekler. Yönetici anahtarını istemciye kopyalama.
4. Yeni bir test hesabını e-postayla doğrula ve e-postayla giriş yap. Kaydı tamamla ekranında sadece sentetik değer kullan. Gerçek T.C. kullanma. Çıkış yapıp önce kullanıcı adı, sonra numara ve şifreyle giriş yap. Yanlış parola ve aynı numaranın başka hesapta kullanımı reddedilmelidir. Kullanıcı adında @ ve 11 haneli sayı kullanma.
5. Kimlik başına 15 dakikada 10 çözümleme sınırı var. Kamuya açmadan önce ek istek sınırlama, sahiplik doğrulaması ve kötüye kullanım denetimi gerekir. İstek gövdesini veya tokenları kaydetme. Hatalarda e-posta girişini kullan.

Yerel testler için yalnız geçici, boş PostgreSQL ortamında psql ile sırasıyla tests/local.sql ve tests/identity.sql çalıştır. Bunları Supabase SQL Editor'de çalıştırma.
