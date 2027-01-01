# A02 · Giriş doğrulaması

## Amaç ve bağlam

İki alan boşken Giriş Yap seçilir. Formu aynı sayfada tut. [Ortak kurallar](../README.md) · [Ölçü dizini](../../Gorsel_Olculer.md)

## Promptlar

### P-AU-02.1 · Yerleşim

Kartın altındaki iki kutunun kenar ve etiketlerini hata rengine dönüştür. İlk alanın altında Giriş bilgini gir, ikincisinde Şifre boş bırakılamaz yaz. Hata satırlarını alan yüksekliğine ekle ve düğmeyi aşağı taşı.

### P-AU-02.2 · Davranış

Eksik alanlar varken oturum isteği gönderme. İki alan geçerliyse isteği başlat. Sunucu hatasını geçici alt bildirimde göster, ham hata ayrıntısı veya şifre gösterme.

### P-AU-02.3 · Görsel kontrol

390 × 844 dp, 1× yazı ölçeği ve örnek verilerle aşağıdaki durumu üret. 320 dp genişlikte klavye açıkken son alana kaydırmayı da dene.

![Giriş doğrulaması](../Visual/02_Hata.png)

## Kabul kriterleri

- [ ] AC-AU-02.1 · Boş gönderimde iki uyarı birlikte görünür.
- [ ] AC-AU-02.2 · Hatalı oturumda hiçbir rol paneli açılmaz.

## Kapsam dışı

Otomatik uzman onayı, sosyal ağ girişi ve yönetici hesabı oluşturma.

## Çıktılar

[Arayüz](../../../lib/screens/auth/login_screen.dart) · [Kimlik deposu](../../../lib/repositories/auth_repository.dart) · [Oturum testleri](../../../test/widget_test.dart)
