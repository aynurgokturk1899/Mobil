# 15 – Yönetici paneli

**Amaç**  Uzman başvurusunu yetkili karar ve geçmiş kaydıyla sonuçlandır.

**Bağlam**  P01 oturum akışı, A05

G10 • E25 • users, mobil_private.expert_applications, notifications

[Gereksinimler](../02-functional-requirements.md) · [Mimari](../03-technical-architecture.md) · [Şema](../04-database-design.md) · [Ekranlar](../05-ui-ux-guidelines.md) · [Yetkiler](../06-authentication-authorization.md)

## Promptlar

Mevcut kodu incele ve yalnız eksik davranışı tamamla. Canlı veriyi değiştirme. Form hatalarını alan altında göster. Liste yüklenirken, boşken ve hata verdiğinde ayrı görünümler kullan.

### P10.1 – Başvuru listesi

```text
Yönetici paneli için başvuru listesi adımını uygula.
ADMIN profilini E25 ekranına yönlendir. admin_applications sonucunu bekleyen ve geçmiş olarak ayır. Boş liste, hata ve elle yenileme durumlarını göster. Kayıt formunda yönetici seçeneği sunma.
AC-P10.1 için şu davranışı test et. Yetkisiz kullanıcı doğrudan liste çağrısıyla veri alamaz.
```

### P10.2 – Karar diyaloğu

```text
Yönetici paneli için karar diyaloğu adımını uygula.
Ad, e-posta, istenen rol ve kurumu göster. Onayla, reddet ve vazgeç seçenekleri sun. review çağrısı sürerken yinelenen kararı engelle. Hata sonrası listeyi yenile.
AC-P10.2 için şu davranışı test et. Vazgeçme sunucuya karar göndermez.
```

### P10.3 – Sunucu işlemi

```text
Yönetici paneli için sunucu işlemi adımını uygula.
20261215000200_admin.sql içindeki karar işlemini incele. Yönetici rolünü ve bekleyen durumu sunucuda doğrula. Onayda rol ve kurumu güncelle. Rette rolü koru. Karar, karar veren ve bildirim aynı işlemde kaydedilsin.
AC-P10.3 için şu davranışı test et. İki yönetici aynı anda karar verirse yalnız biri başarılı olur.
```

## Kabul kriterleri

- **AC-P10.1** Yetkisiz kullanıcı doğrudan liste çağrısıyla veri alamaz.
- **AC-P10.2** Vazgeçme sunucuya karar göndermez.
- **AC-P10.3** İki yönetici aynı anda karar verirse yalnız biri başarılı olur.

## İlgili test senaryoları

- T10A yönetici olmayanların liste ve karar istekleri reddedilir.
- T10B onay rolü değiştirir, ret değiştirmez.
- T10C ikinci karar reddedilir.
- T10D dar ekranda vazgeçme, karar ve geçmiş test edilir.

## Çıktılar

İlgili dosyaları aşağıdaki listeden seç. Önerilen yolları kullanmadan önce aynı işi yapan bir bileşen olup olmadığını kontrol et.

- [lib/screens/admin/admin_panel.dart](../../lib/screens/admin/admin_panel.dart)
- [lib/repositories/admin_repository.dart](../../lib/repositories/admin_repository.dart)
- [lib/main.dart](../../lib/main.dart)
- [test/admin_test.dart](../../test/admin_test.dart)

[Test planına](../07-test-scenarios.md) göre doğrula. Değişen yolları, komutları ve açık kalan kriterleri [günlüğe](README.md) kaydet.
