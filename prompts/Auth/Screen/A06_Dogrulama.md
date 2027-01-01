# A06 · Kayıt hataları ve doğrulama

## Amaç ve bağlam

Uzman formunda boş alanlarla Kaydı Tamamla seçilir. [Ortak kurallar](../README.md) · [Ölçü dizini](../../Gorsel_Olculer.md)

## Promptlar

### P-AU-06.1 · Yerleşim

Kullanıcı adı, kimlik, e-posta, şifre ve kurum hatalarını ilgili alanın altında göster. Telefon ve doğum tarihi isteğe bağlıdır. Hatalar üst üste binmeden listeyi uzatır. Şifre tekrarını ilk şifreyle karşılaştır.

### P-AU-06.2 · Davranış

Kırpılmış ad 3–100 karakter olmalı, @ içermemeli ve 11 rakamdan ibaret olmamalıdır. Kimlik 11 rakamdır ve ilk rakam sıfır olamaz. E-posta alanında @ ara. Telefon girilmişse isteğe bağlı artı ve 10–15 rakam kabul et. Şifre en az altı karakter olmalı. Doğrulama gerekiyorsa E-postanı kontrol et penceresi ve Girişe dön eylemi sun.

### P-AU-06.3 · Görsel kontrol

390 × 844 dp, 1× yazı ölçeği ve örnek verilerle aşağıdaki durumu üret. 320 dp genişlikte klavye açıkken son alana kaydırmayı da dene.

![Kayıt hataları ve doğrulama](../Visual/06_Dogrulama.png)

## Kabul kriterleri

- [ ] AC-AU-06.1 · Geçersiz kayıtta servis çağrılmaz.
- [ ] AC-AU-06.2 · Başarısız denemede geçerli alanlar silinmez.

## Kapsam dışı

Otomatik uzman onayı, sosyal ağ girişi ve yönetici hesabı oluşturma.

## Çıktılar

[Arayüz](../../../lib/screens/auth/register_screen.dart) · [Kimlik deposu](../../../lib/repositories/auth_repository.dart) · [Oturum testleri](../../../test/widget_test.dart)
