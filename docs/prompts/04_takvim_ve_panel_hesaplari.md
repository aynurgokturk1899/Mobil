# 04 – Takvim ve panel hesapları

**Amaç**  Günlük listeleri ve panel sayaçlarını aynı kurallarla hesapla.

**Bağlam**  A02, A03



[Gereksinimler](../02-functional-requirements.md) · [Mimari](../03-technical-architecture.md) · [Şema](../04-database-design.md) · [Ekranlar](../05-ui-ux-guidelines.md) · [Yetkiler](../06-authentication-authorization.md)

## Promptlar

Mevcut kodu incele ve yalnız eksik davranışı tamamla. Canlı veriyi değiştirme. Form hatalarını alan altında göster. Liste yüklenirken, boşken ve hata verdiğinde ayrı görünümler kullan.

### A04.1 – Gün seçimi

```text
Takvim ve panel hesapları için gün seçimi adımını uygula.
Testte sabitlenebilen bir yerel tarih kullan. Gün 0 ve o günün ISO numarasına ait planları seç. Arşivlenenleri çıkar. İlaç başlangıç ve bitişini dahil et.
AC-A04.1 için şu davranışı test et. Pazartesi için 0 ve 1 görünür, 2 görünmez.
```

### A04.2 – Tamamlanma

```text
Takvim ve panel hesapları için tamamlanma adımını uygula.
Günlük kaydı plan türü, plan kimliği ve local_date ile eşleştir. Yalnız tamamlananları say. İlaç ve öğün sayaçlarını ayrı hesapla.
AC-A04.2 için şu davranışı test et. Aynı id değerli ilaç ve öğün birbirini işaretlemez.
```

### A04.3 – Panel özeti

```text
Takvim ve panel hesapları için panel özeti adımını uygula.
Bugünkü tamamlanan ve toplam plan sayılarını göster. Plan yoksa boş durum sun. Gün değiştiğinde ve uygulama tekrar öne geldiğinde özeti yenile.
İlaçlarım ve Yemekler sekmelerinde pazartesiden pazara yedi günlük bir seçici göster. Bugün seçili açılsın. Planlı günleri noktayla belirt. Yalnız seçilen günün kartlarını göster. Başka bir günde Bugün düğmesiyle geri dönüş sun. Hafta boşsa tek açıklama göster. Yalnız seçilen gün boşsa kullanıcıyı noktalı günlere yönlendir.
AC-A04.3 için şu davranışı test et. İki plandan biri tamamlanmışsa 1/2 görünür.
```

## Kabul kriterleri

- **AC-A04.1** Pazartesi için 0 ve 1 görünür, 2 görünmez.
- **AC-A04.2** Aynı id değerli ilaç ve öğün birbirini işaretlemez.
- **AC-A04.3** İki plandan biri tamamlanmışsa 1/2 görünür.

## Çıktılar

İlgili dosyaları aşağıdaki listeden seç. Önerilen yolları kullanmadan önce aynı işi yapan bir bileşen olup olmadığını kontrol et.

- [lib/screens/patient/patient_schedule.dart](../../lib/screens/patient/patient_schedule.dart)
- [lib/screens/patient/patient_dashboard.dart](../../lib/screens/patient/patient_dashboard.dart)
- [test/patient_panel_test.dart](../../test/patient_panel_test.dart)

[Test planına](../07-test-scenarios.md) göre doğrula. Değişen yolları, komutları ve açık kalan kriterleri [günlüğe](README.md) kaydet.
