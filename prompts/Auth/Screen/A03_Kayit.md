# A03 · Hasta kaydı

## Amaç ve bağlam

Giriş ekranından Kayıt Ol ile geç. Varsayılan rol Hasta olsun. [Ortak kurallar](../README.md) · [Ölçü dizini](../../Gorsel_Olculer.md)

## Promptlar

### P-AU-03.1 · Yerleşim

Yeşil Yeni Hesap üst çubuğundan sonra 24 dp kenarlı kaydırılabilir sütun kur. 18 dp köşe yarıçaplı, 20 dp iç boşluklu kartta #168451 ve #08997E geçişi kullan. 36 dp kişi ekleme simgesi, 8 dp ara ve 22 sp Sağlık Takip Sistemine Katılın yer alsın. Rol seçicisini Temel Bilgiler başlığından önce göster.

### P-AU-03.2 · Davranış

Kullanıcı Adı, T.C. Kimlik No, E-posta Adresi, isteğe bağlı telefon ve doğum tarihi, Şifre, Şifre Tekrar sırasını koru. Klinik Bağlantıları ve Fiziksel Veriler altında uzman seçiminin girişten sonra yapılacağını açıkla. Kaydı Tamamla düğmesine kaydırarak eriş.

### P-AU-03.3 · Görsel kontrol

390 × 844 dp, 1× yazı ölçeği ve örnek verilerle aşağıdaki durumu üret. 320 dp genişlikte klavye açıkken son alana kaydırmayı da dene.

![Hasta kaydı](../Visual/03_Kayit.png)

## Kabul kriterleri

- [ ] AC-AU-03.1 · Hasta formunda kurum seçimi yoktur.
- [ ] AC-AU-03.2 · Kaydırırken yazılan değerler korunur.

## Kapsam dışı

Otomatik uzman onayı, sosyal ağ girişi ve yönetici hesabı oluşturma.

## Çıktılar

[Arayüz](../../../lib/screens/auth/register_screen.dart) · [Kimlik deposu](../../../lib/repositories/auth_repository.dart) · [Oturum testleri](../../../test/widget_test.dart)
