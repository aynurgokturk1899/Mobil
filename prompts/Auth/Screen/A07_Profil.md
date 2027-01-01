# A07 · İlk oturumda profili tamamlama

## Amaç ve bağlam

Oturum profil tamamlaması gerektiriyorsa Kaydı tamamla ekranını aç. Normal hasta profili düzenlemesinden ayrı tut. [Ortak kurallar](../README.md) · [Ölçü dizini](../../Gorsel_Olculer.md)

## Promptlar

### P-AU-07.1 · Yerleşim

Sağ üstte çıkış simgesi, ardından Temel Bilgiler ve iletişim alanları gelir. Gerekli kimlik alanının altında tek seferlik bağlama açıklamasını göster. Hasta için Klinik Bağlantıları ve Fiziksel Veriler gruplarını ekle. Boy ve kilo girişlerinin ardından geniş kayıt düğmesi yer alır.

### P-AU-07.2 · Davranış

Doktor ve diyetisyen seçimi isteğe bağlıdır. Seçilen her uzmana ayrı bekleyen istek gönder. Uzman yoksa seçiciyi boş durumla göster. Dizin hatasında Uzmanlar yüklenemedi. Tekrar dene eylemi sun. Kayıt sürerken Kaydediliyor… yaz.

### P-AU-07.3 · Görsel kontrol

390 × 844 dp, 1× yazı ölçeği ve örnek verilerle aşağıdaki durumu üret. 320 dp genişlikte klavye açıkken son alana kaydırmayı da dene.

![İlk oturumda profili tamamlama](../Visual/07_Profil.png)

## Kabul kriterleri

- [ ] AC-AU-07.1 · Uzman seçmeyen hasta profilini tamamlayabilir.
- [ ] AC-AU-07.2 · Uzman seçimi onaylı bağlantı oluşturmaz.

## Kapsam dışı

Otomatik uzman onayı, sosyal ağ girişi ve yönetici hesabı oluşturma.

## Çıktılar

[Arayüz](../../../lib/screens/auth/profile_setup.dart) · [Kimlik deposu](../../../lib/repositories/auth_repository.dart) · [Oturum testleri](../../../test/widget_test.dart)
