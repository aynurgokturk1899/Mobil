# 02 – Veri modelleri

**Amaç**  SQL satırları ile Dart modelleri arasında tutarlı dönüşüm sağla.

**Bağlam**  A01, docs/04-database-design.md



[Gereksinimler](../02-functional-requirements.md) · [Mimari](../03-technical-architecture.md) · [Şema](../04-database-design.md) · [Ekranlar](../05-ui-ux-guidelines.md) · [Yetkiler](../06-authentication-authorization.md)

## Promptlar

Mevcut kodu incele ve yalnız eksik davranışı tamamla. Canlı veriyi değiştirme. Form hatalarını alan altında göster. Liste yüklenirken, boşken ve hata verdiğinde ayrı görünümler kullan.

### A02.1 – Profil

```text
Veri modelleri için profil adımını uygula.
UserModel ile users satırını karşılaştır. auth_id UUID ile sayısal profil id değerini ayır. Boş olabilen iletişim alanlarını koru. Bilinmeyen rolde ayrıcalıklı panel açma.
AC-A02.1 için şu davranışı test et. Eksik telefon profil okumasını bozmaz.
```

### A02.2 – İlaç

```text
Veri modelleri için ilaç adımını uygula.
MedicationModel ve aktif repository satır tiplerini karşılaştır. Plan kimliği, doz, saat, gün, başlangıç ve nullable bitişi eşleştir. Tarih alanlarını saat dilimi dönüşümüyle kaydırma.
AC-A02.2 için şu davranışı test et. Bitişsiz plan dönüşümden sonra bitişsiz kalır.
```

### A02.3 – Öğün

```text
Veri modelleri için öğün adımını uygula.
MealModel ve panelde kullanılan kayıt tiplerini incele. Porsiyon, gün, açıklama, kalori ve saat aralığını eşleştir. Günlük tüketimi plan nesnesinden ayrı tut. Kullanılmayan modelleri çoğaltma.
AC-A02.3 için şu davranışı test et. Boş kalori ile sıfır kalori farklı değerler olarak korunur.
```

## Kabul kriterleri

- **AC-A02.1** Eksik telefon profil okumasını bozmaz.
- **AC-A02.2** Bitişsiz plan dönüşümden sonra bitişsiz kalır.
- **AC-A02.3** Boş kalori ile sıfır kalori farklı değerler olarak korunur.

## Çıktılar

İlgili dosyaları aşağıdaki listeden seç. Önerilen yolları kullanmadan önce aynı işi yapan bir bileşen olup olmadığını kontrol et.

- [lib/models/user_model.dart](../../lib/models/user_model.dart)
- [lib/models/medication_model.dart](../../lib/models/medication_model.dart)
- [lib/models/meal_model.dart](../../lib/models/meal_model.dart)
- Önerilen dosya `test/models_test.dart`

[Test planına](../07-test-scenarios.md) göre doğrula. Değişen yolları, komutları ve açık kalan kriterleri [günlüğe](README.md) kaydet.
