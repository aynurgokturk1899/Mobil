# A05 · Uzman kaydı ve kurum

## Amaç ve bağlam

Rolü Doktor veya Diyetisyen yap. Ekranı formun altına kaydır. [Ortak kurallar](../README.md) · [Ölçü dizini](../../Gorsel_Olculer.md)

## Promptlar

### P-AU-05.1 · Yerleşim

Şifre tekrarından sonra Kurumsal Bilgiler başlığını, Çalıştığınız Hastane / Kurum listesini ve Hastaneleri yenile eylemini göster. Açık bilgi kutusunda solda bilgi simgesi, 10 dp ara ve 13 sp açıklama kullan. Alt düğme köşeleri 12 dp, dikey dolgusu 15 dp olsun.

### P-AU-05.2 · Davranış

Kurum seçilmeden başvuru oluşturma. Liste yüklenmezse yenileme olanağı ver. Profil tamamlandığında yöneticiye başvuru iletileceğini açıkla. Onay almadan uzman panelini açma.

### P-AU-05.3 · Görsel kontrol

390 × 844 dp, 1× yazı ölçeği ve örnek verilerle aşağıdaki durumu üret. 320 dp genişlikte klavye açıkken son alana kaydırmayı da dene.

![Uzman kaydı ve kurum](../Visual/05_Kurum.png)

## Kabul kriterleri

- [ ] AC-AU-05.1 · Seçilen kurum ilgili adayın başvurusuna bağlanır.
- [ ] AC-AU-05.2 · Kurum listesini yenilemek hesap kaydetmez.

## Kapsam dışı

Otomatik uzman onayı, sosyal ağ girişi ve yönetici hesabı oluşturma.

## Çıktılar

[Arayüz](../../../lib/screens/auth/register_screen.dart) · [Kimlik deposu](../../../lib/repositories/auth_repository.dart) · [Oturum testleri](../../../test/widget_test.dart)
