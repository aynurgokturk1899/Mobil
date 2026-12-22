# 06 – Hesap ve profil

## Hasta profilini düzenleme

Hasta Portalı karşılama kartından ve profil simgesinden aynı düzenleme ekranını aç. Koyu turkuaz başlık, açık zemin ve kişisel bilgiler, sağlık bilgileri, giriş e-postası için ayrı kartlar kullan. Mevcut değerleri doldur. Kullanıcı adı en az üç karakter olsun. Telefon ve doğum tarihi için ContactFields kullan. Boy ve kiloda virgül veya nokta kabul et ve yalnız pozitif sonlu değerleri kaydet.

PatientRepository üzerinden yalnız oturum sahibinin hasta kaydındaki username, phone, birth_date, height, weight ve health_info alanlarını güncelle. Temizlenen isteğe bağlı alanları null yap. Hata durumunda formu koru. Başarıda paneli yeniden yükle. E-posta değişikliğini ayrı bir Supabase Auth doğrulama isteğiyle başlat.

**Amaç**  Oturumu doğru kullanıcı profiline ve yetkili panele bağla.

**Bağlam**  A01–A03, A05, P10

G01 • E1, E2, E3, E4, E5 • users

[Gereksinimler](../02-functional-requirements.md) · [Mimari](../03-technical-architecture.md) · [Şema](../04-database-design.md) · [Ekranlar](../05-ui-ux-guidelines.md) · [Yetkiler](../06-authentication-authorization.md)

## Promptlar

Mevcut kodu incele ve yalnız eksik davranışı tamamla. Canlı veriyi değiştirme. Form hatalarını alan altında göster. Liste yüklenirken, boşken ve hata verdiğinde ayrı görünümler kullan.

### P01.1 – Kayıt

```text
Hesap ve profil için kayıt adımını uygula.
Kayıt formunda iletişim alanlarını contact_fields.dart ile doğrula. Uzman talebini profil rolünden ayrı tut. Doğrulama gerekiyorsa bekleme durumunu, eksik profilde kurulumu göster. Başarısız istekte parolayı günlüğe yazma.
AC-P01.1 için şu davranışı test et. Uzman talebi onaylanmadan uzman paneli açılmaz.
```

### P01.2 – Oturum

```text
Hesap ve profil için oturum adımını uygula.
AuthWrapper içinde oturum değişince eski profil sonucunu geçersiz kıl. profile ile sunucudaki rolü oku. Yüklenirken panel gösterme. Ağ hatasında yeniden deneme sun. logout sonrası korumalı rotaları temizle.
AC-P01.2 için şu davranışı test et. A hesabından B hesabına geçilince A profili görünmez.
```

### P01.3 – Profil ve kurtarma

```text
Hesap ve profil için profil ve kurtarma adımını uygula.
E4 özetinden E5 düzenlemeye geç. İzinli alanları gönder, rol ve auth_id değişikliklerini sunucuda reddet. E3 parola yenilemede mevcut kimlik akışıyla uyumlu dönüş bağlantısını doğrula. Hesabın varlığını açıklamayan yanıt göster.
AC-P01.3 için şu davranışı test et. İptal edilen düzenleme özeti değiştirmez. Geçersiz dönüş bağlantısı oturum açmaz.
```

## Kabul kriterleri

- **AC-P01.1** Uzman talebi onaylanmadan uzman paneli açılmaz.
- **AC-P01.2** A hesabından B hesabına geçilince A profili görünmez.
- **AC-P01.3** İptal edilen düzenleme özeti değiştirmez. Geçersiz dönüş bağlantısı oturum açmaz.

## İlgili test senaryoları

- T01A — Oturumu yeniden açınca profil korunur. Çıkıştan sonra geri tuşu paneli açmaz.
- T01B — Kayıt isteğinde DOCTOR gönderilse de uzman yetkisi kazanılamaz.

## Çıktılar

İlgili dosyaları aşağıdaki listeden seç. Önerilen yolları kullanmadan önce aynı işi yapan bir bileşen olup olmadığını kontrol et.

- [lib/screens/auth/login_screen.dart](../../lib/screens/auth/login_screen.dart)
- [lib/screens/auth/register_screen.dart](../../lib/screens/auth/register_screen.dart)
- [lib/screens/auth/profile_setup.dart](../../lib/screens/auth/profile_setup.dart)
- [lib/repositories/auth_repository.dart](../../lib/repositories/auth_repository.dart)
- [lib/main.dart](../../lib/main.dart)
- [test/profile_repository_test.dart](../../test/profile_repository_test.dart)

[Test planına](../07-test-scenarios.md) göre doğrula. Değişen yolları, komutları ve açık kalan kriterleri [günlüğe](README.md) kaydet.

### P01.4 – Hastane seçimi

```text
Doktor ve diyetisyen kaydında public.hospitals tablosundan aktif adları sırala.
Serbest metin kabul etme. Liste boşsa veya bağlantı kesilirse yenileme sun.
Hastadan kurum isteme. Profil oluşurken seçilen adı sunucuda doğrula.
Başvuruyu P10 yönetici listesine beklemede ekle. Onayda kurumu profile aktar.
```

- **AC-P01.4** Aktif hastane seçmeden uzman kaydı yapılamaz. Hasta kaydı listeye bağlı değildir. Yönetici seçilen adı görür.
