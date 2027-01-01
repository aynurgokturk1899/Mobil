# Supabase kurulumu

1. Yeni ve boş bir Supabase projesinde SQL Editor aç. [İlk migration](migrations/20261214000100_initial.sql) dosyasının tamamını tek seferde çalıştır. Mevcut Jakarta veritabanına uygulama. Aynı adlı tablo varsa işlem geri alınır. mobil_private şemasını Data API listesine ekleme.
2. Aşağıdaki sorguda her iki sonuç da 15 olmalı.

~~~sql
select count(*) as tables, count(*) filter (where rowsecurity) as protected_tables
from pg_tables where schemaname='public';
~~~

3. Supabase Auth ile örnek hesap açıp oturum başlat. Oturumla public.users tablosuna yalnız username gönder. auth_id ve PATIENT otomatik atanır. E-posta için Auth kaydını kullan. Uzman test hesabını proje sahibi SQL Editor üzerinden doğrulanmış auth_id ile DOCTOR veya DIETITIAN yapar. Uzman listesini oturum açtıktan sonra expert_directory üzerinden al.
4. Ayrı oturumlarla [yetki matrisini](../docs/06-authentication-authorization.md) doğrula. Oyun odalarında yalnız izinli sütunları seç. Odaya katılım, tur yönetimi, kelime dağıtımı ve puan yazma güvenilir sunucu işlemlerine ayrıldı. Bu işlemler, Realtime yapılandırması ve Flutter bağlantısı henüz uygulanmadı.
5. Gerçek veri kullanmadan önce uzak testleri tamamla. Flutter içine yönetici anahtarı ekleme. SQL değişiklikleri için yeni migration oluştur. Veri varsa geri dönüş için önce yedek al.

## Yerel doğrulama

[local.sql](tests/local.sql) yalnız boş ve geçici PostgreSQL 16 kümesinde psql ile çalışır. Auth şemasını ve rollerini taklit eder. Paylaşılan ortamlarda çalıştırma. Test veritabanını işlem sonrası at. 14 Aralık 2026 tarihinde PASS alındı. Kontroller 15 RLS tablosu, profil ve bağlantı izinleri, planlar, bildirim, su toplamı, yinelenen kayıt, mesaj gizliliği, oyun kelimesi erişimi ve bağlantı iptalini kapsar.

## Hastane listesini açma

Yönetici migration dosyasından sonra [hastane SQL dosyasını](migrations/20261221000100_hospitals.sql) bir kez çalıştır. Supabase Table Editor içinde public.hospitals tablosuna her hastane için bir satır ekle. name alanı benzersizdir. Aynı adlı kurumları şehir veya şube ekleyerek ayır. active varsayılan olarak açıktır. Örnek SQL için adı gerçek kurum adıyla değiştir.

```sql
insert into public.hospitals (name) values ('Örnek Hastane')
on conflict (name) do update set active = true;
```

Liste kayıt öncesinde okunabilir. Hasta bilgisi ekleme. Yeni seçimleri durdurmak için active değerini false yap. Geçmiş başvurular ve onaylanmış profiller kayıt anındaki adı korur. Eski sürümden henüz profil oluşturmamış uzmanların başvurusunda kurum adı aktif listeyle eşleşmelidir.

## Ortak hasta iletişimi ve yönetici dizini

Önceki geçişleri uygulanmış mobil projede [20270101000100_shared_care.sql](migrations/20270101000100_shared_care.sql) dosyasını bir kez uygulayın. Yeni tablo care_messages ile korumalı tablo sayısı bir artar. [shared_care.sql](tests/shared_care.sql) yalnızca geçici yerel test kümesinde local.sql, identity.sql ve admin.sql sonrasında çalıştırılır.
