# A04 · Kayıt rolü seçimi

## Amaç ve bağlam

Kayıt Olacağınız Rol alanına dokunulduğunda mevcut seçimi göster. [Ortak kurallar](../README.md) · [Ölçü dizini](../../Gorsel_Olculer.md)

## Promptlar

### P-AU-04.1 · Yerleşim

Açılır listeyi seçiciye hizala. Sıra Hasta, Doktor, Diyetisyen olmalıdır. Seçili satırı açık tonla ayır. Liste açıkken arka plandaki formun düzenini değiştirme.

### P-AU-04.2 · Davranış

Uzman seçilince kurum listesini yükle. Hasta seçimine dönüşte uzmana ait zorunlu alanı gizle. İptalde önceki değer korunur. Kayıt üzerinden yönetici rolü üretme.

### P-AU-04.3 · Görsel kontrol

390 × 844 dp, 1× yazı ölçeği ve örnek verilerle aşağıdaki durumu üret. 320 dp genişlikte klavye açıkken son alana kaydırmayı da dene.

![Kayıt rolü seçimi](../Visual/04_Rol.png)

## Kabul kriterleri

- [ ] AC-AU-04.1 · Yönetici seçeneklerde yoktur.
- [ ] AC-AU-04.2 · Doktor ve diyetisyen aynı kurumsal alanları kullanır.

## Kapsam dışı

Otomatik uzman onayı, sosyal ağ girişi ve yönetici hesabı oluşturma.

## Çıktılar

[Arayüz](../../../lib/screens/auth/register_screen.dart) · [Kimlik deposu](../../../lib/repositories/auth_repository.dart) · [Oturum testleri](../../../test/widget_test.dart)
