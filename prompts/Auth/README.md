# Ortak giriş ve kayıt

Flutter Material 3 açık tema, renk tohumu #0D9488 ve Roboto kullan. Metinler Türkçe olsun. Alanlar arasında 16 dp bırak. Kayıt ekranı 24 dp kenarlı, tek sütunlu ve kaydırılabilir olmalı. Örnek hesap Deneme, kurum Örnek Hastane. Görsel testlerde gerçek kimlik, parola veya canlı hizmet kullanma.

1. [Giriş](Screen/A01_Giris.md) · [Görsel](Visual/01_Giris.png)
2. [Giriş doğrulaması](Screen/A02_Giris_Hatalari.md) · [Görsel](Visual/02_Hata.png)
3. [Hasta kaydı](Screen/A03_Kayit.md) · [Görsel](Visual/03_Kayit.png)
4. [Kayıt rolü seçimi](Screen/A04_Rol.md) · [Görsel](Visual/04_Rol.png)
5. [Uzman kaydı ve kurum](Screen/A05_Kurum.md) · [Görsel](Visual/05_Kurum.png)
6. [Kayıt hataları ve doğrulama](Screen/A06_Dogrulama.md) · [Görsel](Visual/06_Dogrulama.png)
7. [İlk oturumda profili tamamlama](Screen/A07_Profil.md) · [Görsel](Visual/07_Profil.png)

## Oturum ve veri sınırı

Kimlik doğrulama, rol çözümleme ve profil tamamlama ayrı adımlardır. Oturum yoksa girişe dön. Eksik profilde A07 çalışır. Tam profilde PATIENT, DOCTOR, DIETITIAN ve ADMIN değerlerini sırasıyla hasta, doktor, diyetisyen ve yöneticiye yönlendir. Uzman başvurusunun durumunu yetkili profilden kontrol et. Bilinmeyen rolü reddet. Çıkışta önceki hesabın verilerini ve ekran yığınını kaldır. Ek doğrulama için [ana rehbere](../MASTER_PROMPT.md) dön.
