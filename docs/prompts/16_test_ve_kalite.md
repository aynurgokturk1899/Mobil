# 16 – Test ve kalite

**Amaç**  Her kabul kriteri için tekrarlanabilir kanıt üret.

**Bağlam**  A01–A05 ve incelenen P modülü



[Gereksinimler](../02-functional-requirements.md) · [Mimari](../03-technical-architecture.md) · [Şema](../04-database-design.md) · [Ekranlar](../05-ui-ux-guidelines.md) · [Yetkiler](../06-authentication-authorization.md)

## Promptlar

Mevcut kodu incele ve yalnız eksik davranışı tamamla. Canlı veriyi değiştirme. Form hatalarını alan altında göster. Liste yüklenirken, boşken ve hata verdiğinde ayrı görünümler kullan.

### A06.1 – Birim testleri

```text
Test ve kalite için birim testleri adımını uygula.
İlgili AC kimliğini test adında kullan. Sabit tarih ve sentetik kayıtlarla normal, boş ve sınır durumlarını ayrı test et. Beklenen satır sayısını ve değeri açıkça belirt.
AC-A06.1 için şu davranışı test et. Testler çalıştıkları haftadan bağımsız sonuç verir.
```

### A06.2 – Widget ve entegrasyon

```text
Test ve kalite için widget ve entegrasyon adımını uygula.
360 × 780 ve geniş ekranda yükleme, boş liste, hata, yeniden deneme ve çift dokunmayı sınayıp taşmaları kontrol et. Android test ortamında iki ayrı hesapla yazma, yeniden giriş ve yetki reddini doğrula.
AC-A06.2 için şu davranışı test et. Widget sonucu ile çevrimiçi cihaz sonucu ayrı kaydedilir.
```

### A06.3 – Teslim kontrolü

```text
Test ve kalite için teslim kontrolü adımını uygula.
flutter analyze ve flutter test çalıştır. Değişen SQL işlemleri için ilgili yerel testleri yürüt. Komut, ortam, sonuç, başarısız AC ve eksik kontrolleri günlüğe ekle.
AC-A06.3 için şu davranışı test et. Çalıştırılmayan testler bekliyor olarak işaretlenir.
```

## Kabul kriterleri

- **AC-A06.1** Testler çalıştıkları haftadan bağımsız sonuç verir.
- **AC-A06.2** Widget sonucu ile çevrimiçi cihaz sonucu ayrı kaydedilir.
- **AC-A06.3** Çalıştırılmayan testler bekliyor olarak işaretlenir.

## Çıktılar

İlgili dosyaları aşağıdaki listeden seç. Önerilen yolları kullanmadan önce aynı işi yapan bir bileşen olup olmadığını kontrol et.

- [lib/main.dart](../../lib/main.dart)
- [test/widget_test.dart](../../test/widget_test.dart)

Boş haftada tek açıklama çıktığını, gün değişince yalnız o güne ait kartların göründüğünü ve Bugün düğmesinin işaretleme kontrollerini geri getirdiğini doğrula. Diyetisyen formunda hazır bir öğün seç, özel porsiyon yaz ve iki satırlı yemek listesini kaydet. Düzenlemede satır sonlarının korunduğunu ve hastanın aynı listeyi gördüğünü kontrol et.

Hasta profilini 360 px genişlikte aç. Geçersiz ölçüde kayıt yapılmadığını, virgüllü boyun sayıya dönüştüğünü ve güncel adın karşılama kartında göründüğünü doğrula. Ayrıca tarih temizleme, çakışan telefon, kaydetmeden geri dönme ve ayrı e-posta doğrulama akışlarını sınayın.

[Test planına](../07-test-scenarios.md) göre doğrula. Değişen yolları, komutları ve açık kalan kriterleri [günlüğe](README.md) kaydet.
