# 03 – Doğrulama kuralları

**Amaç**  Form ve sunucu kontrollerinin aynı girdide tutarlı davranmasını sağla.

**Bağlam**  A02, docs/06-authentication-authorization.md



[Gereksinimler](../02-functional-requirements.md) · [Mimari](../03-technical-architecture.md) · [Şema](../04-database-design.md) · [Ekranlar](../05-ui-ux-guidelines.md) · [Yetkiler](../06-authentication-authorization.md)

## Promptlar

Mevcut kodu incele ve yalnız eksik davranışı tamamla. Canlı veriyi değiştirme. Form hatalarını alan altında göster. Liste yüklenirken, boşken ve hata verdiğinde ayrı görünümler kullan.

### A03.1 – Kimlik alanları

```text
Doğrulama kuralları için kimlik alanları adımını uygula.
Giriş ve kayıt için mevcut kimlik kurallarını incele. E-posta çevresindeki boşlukları temizle. Parolayı değiştirme. İsteğe bağlı telefon doluysa mevcut formatı denetle. Alan bazlı Türkçe hata döndür.
AC-A03.1 için şu davranışı test et. Boş zorunlu alanla kayıt isteği oluşmaz.
```

### A03.2 – Plan alanları

```text
Doğrulama kuralları için plan alanları adımını uygula.
Gün için 0 veya 1–7 kabul et. İlaçta bitiş başlangıçtan önceyse ve öğünde porsiyon yalnız boşluksa reddet. Aynı koşulları SQL kısıtlarıyla karşılaştır.
AC-A03.2 için şu davranışı test et. Gün 0 ve 7 geçer, 8 reddedilir.
```

### A03.3 – Hata sunumu

```text
Doğrulama kuralları için hata sunumu adımını uygula.
İlk geçersiz alana odaklan. Ağ hatasında güvenli girdileri koru. Sunucu hata metni yerine Türkçe mesaj göster. Form kapandıktan sonra durum güncelleme.
AC-A03.3 için şu davranışı test et. Başarısız istekte kullanıcı düzeltme yapabilir.
```

## Kabul kriterleri

- **AC-A03.1** Boş zorunlu alanla kayıt isteği oluşmaz.
- **AC-A03.2** Gün 0 ve 7 geçer, 8 reddedilir.
- **AC-A03.3** Başarısız istekte kullanıcı düzeltme yapabilir.

## Çıktılar

İlgili dosyaları aşağıdaki listeden seç. Önerilen yolları kullanmadan önce aynı işi yapan bir bileşen olup olmadığını kontrol et.

- [lib/screens/auth/contact_fields.dart](../../lib/screens/auth/contact_fields.dart)
- Önerilen dosya `test/validation_test.dart`

[Test planına](../07-test-scenarios.md) göre doğrula. Değişen yolları, komutları ve açık kalan kriterleri [günlüğe](README.md) kaydet.
