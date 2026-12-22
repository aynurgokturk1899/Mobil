# 12 – Su takibi

**Amaç**  Hastaya yerel gün içindeki su tüketimini göster.

**Bağlam**  P01, A04, A05

G07 • E11 • water_tracking

[Gereksinimler](../02-functional-requirements.md) · [Mimari](../03-technical-architecture.md) · [Şema](../04-database-design.md) · [Ekranlar](../05-ui-ux-guidelines.md) · [Yetkiler](../06-authentication-authorization.md)

## Promptlar

Mevcut kodu incele ve yalnız eksik davranışı tamamla. Canlı veriyi değiştirme. Form hatalarını alan altında göster. Liste yüklenirken, boşken ve hata verdiğinde ayrı görünümler kullan.

### P07.1 – Kayıt

```text
Su takibi için kayıt adımını uygula.
E11 ekranında mililitre alanı ve kaydet eylemi oluştur. amount_ml pozitif tam sayı olmalı. Hasta kimliğini oturumdan doğrula. Yazma sürerken düğmeyi kapat.
AC-P07.1 için şu davranışı test et. 0, -1 ve 1,5 reddedilir. 250 kabul edilir.
```

### P07.2 – Gün görünümü

```text
Su takibi için gün görünümü adımını uygula.
Yerel gün başlangıcı ile ertesi gün başlangıcını UTC sınırlarına çevir. recorded_at için başlangıcı dahil, üst sınırı hariç tut. Satırları saatleriyle ve toplamı ml cinsinden göster.
AC-P07.2 için şu davranışı test et. Tam gece yarısı girilen kayıt yalnız yeni gün toplamına katılır.
```

### P07.3 – Düzeltme

```text
Su takibi için düzeltme adımını uygula.
Satır kimliğiyle düzelt veya teyit sonrasında sil. Başarıda günlük kayıtları ve toplamı birlikte yenile. Hata halinde önceki toplamı koru ve yeniden deneme sun.
AC-P07.3 için şu davranışı test et. 250 ml kaydı 200 ml olarak değiştirilince toplam 50 ml azalır.
```

## Kabul kriterleri

- **AC-P07.1** 0, -1 ve 1,5 reddedilir. 250 kabul edilir.
- **AC-P07.2** Tam gece yarısı girilen kayıt yalnız yeni gün toplamına katılır.
- **AC-P07.3** 250 ml kaydı 200 ml olarak değiştirilince toplam 50 ml azalır.

## İlgili test senaryoları

- T07A — 250 ve 300 ml kayıtları 550 ml gösterir. İlkini silince 300 ml kalır.
- T07B — Negatif miktar reddedilir. Başka hastanın su kaydı değiştirilemez.

## Çıktılar

İlgili dosyaları aşağıdaki listeden seç. Önerilen yolları kullanmadan önce aynı işi yapan bir bileşen olup olmadığını kontrol et.

- Önerilen dosya `lib/screens/patient/water_screen.dart`
- Önerilen dosya `lib/repositories/water_repository.dart`
- Önerilen dosya `test/water_repository_test.dart`

[Test planına](../07-test-scenarios.md) göre doğrula. Değişen yolları, komutları ve açık kalan kriterleri [günlüğe](README.md) kaydet.
