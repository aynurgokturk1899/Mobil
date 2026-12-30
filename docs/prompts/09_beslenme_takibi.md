# 09 – Beslenme takibi

**Amaç**  Diyetisyenin haftalık planını günlük tüketim kayıtlarından ayrı yönet.

**Bağlam**  P02, A04

G04 • E9, E18, E20 • meal_schedule, meal_logs

[Gereksinimler](../02-functional-requirements.md) · [Mimari](../03-technical-architecture.md) · [Şema](../04-database-design.md) · [Ekranlar](../05-ui-ux-guidelines.md) · [Yetkiler](../06-authentication-authorization.md)

## Promptlar

Mevcut kodu incele ve yalnız eksik davranışı tamamla. Canlı veriyi değiştirme. Form hatalarını alan altında göster. Liste yüklenirken, boşken ve hata verdiğinde ayrı görünümler kullan.

### P04.1 – Öğün formu

```text
Beslenme takibi için öğün formu adımını uygula.
Danışan seçildikten sonra gün listesini Her gün ve haftanın yedi günüyle aç. Öğün adı, porsiyon ve saat aralığı için hazır seçenekler sun. Diyetisyenin kendi değerini de yazabilmesini sağla. Öğün adı ve porsiyonu zorunlu tut. Saat aralığı ve kalori isteğe bağlıdır. Kalori girilmişse negatif olmayan tam sayı iste. Hataları alan altında göster.
“Bu öğünde ne yenilecek?” başlığı altında çok satırlı Yemek listesi alanı sun. Her yiyeceğin miktarıyla ayrı satıra yazılmasını örnekle göster. Listeyi description alanına kaydet. Başta ve sonda boşlukları temizle, iç satır sonlarını koru. Düzenlemede eski açıklamaları aynı alana yükle.
AC-P04.1 için şu davranışı test et. Boş porsiyonla kayıt çağrısı yapılmaz. Kalori boş bırakılabilir.
```

### P04.2 – Düzenleme ve arşiv

```text
Beslenme takibi için düzenleme ve arşiv adımını uygula.
Mevcut öğünü forma yükle. Yalnız oluşturan diyetisyenin onaylı bağlantı üzerinden yazmasına izin ver. Arşivlemeden önce öğün adını göstererek onay al. Doktor görünümünü salt okunur tut.
AC-P04.2 için şu davranışı test et. Vazgeçildiğinde satır listede kalır.
```

### P04.3 – Günlük takip

```text
Beslenme takibi için günlük takip adımını uygula.
Yemekler sekmesinde A04 gün seçicisini yeşil vurguyla kullan. Öğün kartında adı, varsa saat aralığını, porsiyonu, varsa Yemek listesi başlığıyla yiyecekleri ve kaloriyi göster. Bugünün planı varsa tamamlanan öğün sayısını, toplamı ve ilerleme çubuğunu göster. Diğer günleri salt okunur aç.
Hasta haftasında meal_schedule ile meal_logs kayıtlarını plan ve gerçek tarih üzerinden eşleştir. Bugün için mark çağrısında medication değerini false kullan. İşlem bitince yalnız ilgili satırın durumunu yenile.
AC-P04.3 için şu davranışı test et. Aynı öğünün iki hafta arayla işaretlenmesi iki ayrı tarih üretir.
```

## Kabul kriterleri

- **AC-P04.1** Boş porsiyonla kayıt çağrısı yapılmaz. Kalori boş bırakılabilir.
- **AC-P04.2** Vazgeçildiğinde satır listede kalır.
- **AC-P04.3** Aynı öğünün iki hafta arayla işaretlenmesi iki ayrı tarih üretir.

## İlgili test senaryoları

- T04A — Pazartesi tamamlanan öğün sonraki pazartesi tamamlanmış görünmez.
- T04B — Boş porsiyon ve doktorun plan silme isteği reddedilir.

## Çıktılar

İlgili dosyaları aşağıdaki listeden seç. Önerilen yolları kullanmadan önce aynı işi yapan bir bileşen olup olmadığını kontrol et.

- [lib/screens/expert/meal_plan_form.dart](../../lib/screens/expert/meal_plan_form.dart)
- [lib/repositories/clinician_repository.dart](../../lib/repositories/clinician_repository.dart)
- [lib/screens/patient/patient_schedule.dart](../../lib/screens/patient/patient_schedule.dart)
- [lib/repositories/patient_repository.dart](../../lib/repositories/patient_repository.dart)
- [test/doctor_panel_test.dart](../../test/doctor_panel_test.dart)

[Test planına](../07-test-scenarios.md) göre doğrula. Değişen yolları, komutları ve açık kalan kriterleri [günlüğe](README.md) kaydet.
