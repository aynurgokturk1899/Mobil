# İlk yönetici kurulumu

1. Supabase SQL Editor içinde [yönetici migration dosyasını](../migrations/20261215000200_admin.sql) bir kez çalıştır. Önceki migration dosyalarını tekrar çalıştırma.
2. Authentication → Users bölümünde ayrı bir yönetici hesabı oluştur. Yalnız kontrol ettiğin bir e-posta kullan ve doğrulamasını tamamla. Henüz mobilde bu hesapla giriş yapma. Auth UID değerini kopyala.
3. [first_admin.sql](first_admin.sql) içindeki YONETICI_UID yer tutucusunu yalnız Supabase SQL Editor içinde bu UID ile değiştirip çalıştır. İlk yönetici oluşturulunca ikinci çalıştırma engellenir. Mevcut hasta veya uzman hesabını kullanma.
4. Uygulamada uzman hesabından çık. Yönetici e-postasıyla giriş yap. Bekleyenler listesinden doğruladığın uzmanı onayla. Uzman hesabına dön ve paneli kontrol et.

Eski approve_doctor.sql elle onay yöntemini yönetici paneliyle birlikte kullanma. Bekleyen ve reddedilen başvurular için otomatik yeniden başvuru yoktur.
