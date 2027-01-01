# A01 · Giriş

## Amaç ve bağlam

Oturumu olmayan kişi karşılamayı görür. Kayıtlı oturum varsa profilin rolü çözülene kadar panel gösterme. [Ortak kurallar](../README.md) · [Ölçü dizini](../../Gorsel_Olculer.md)

## Promptlar

### P-AU-01.1 · Yerleşim

Gövdeyi 24 dp kenar boşluğuyla ortala. 342 dp genişliğinde mavi geçişli kartı #1064E8 ve #008BBB ile çiz. İç boşluk 24 dp. Üstte 54 dp beyaz sağlık simgesi, 28 sp kalın Hoş Geldiniz ve Lütfen giriş bilgilerinizi giriniz yer alır. Altında hasta, doktor ve diyetisyen hesaplarını açıklayan satır, kimlik alanı, şifre alanı ve #105DD6 Giriş Yap düğmesi bulunur.

### P-AU-01.2 · Davranış

Tek kutuda kullanıcı adı, T.C. veya e-posta kabul et. Şifre gizli başlar. Göz simgesi metni silmeden görünürlüğü değiştirir. Giriş Yap sırasında ikinci isteği engelle. Kayıt Ol bağlantısı yeni rota açar.

### P-AU-01.3 · Görsel kontrol

390 × 844 dp, 1× yazı ölçeği ve örnek verilerle aşağıdaki durumu üret. 320 dp genişlikte klavye açıkken son alana kaydırmayı da dene.

![Giriş](../Visual/01_Giris.png)

## Kabul kriterleri

- [ ] AC-AU-01.1 · Başarılı oturum doğru role yönlenir.
- [ ] AC-AU-01.2 · Kayıttan dönen e-posta ilk alana gelir ve şifre temizlenir.

## Kapsam dışı

Otomatik uzman onayı, sosyal ağ girişi ve yönetici hesabı oluşturma.

## Çıktılar

[Arayüz](../../../lib/screens/auth/login_screen.dart) · [Kimlik deposu](../../../lib/repositories/auth_repository.dart) · [Oturum testleri](../../../test/widget_test.dart)
