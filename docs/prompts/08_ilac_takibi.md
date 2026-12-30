# 08 – İlaç takibi

**Amaç**  Doktorun planı ile hastanın günlük alım kaydını eşleştir.

**Bağlam**  P02, A04

G03 • E8, E17, E21 • medication_schedule, medication_logs

[Gereksinimler](../02-functional-requirements.md) · [Mimari](../03-technical-architecture.md) · [Şema](../04-database-design.md) · [Ekranlar](../05-ui-ux-guidelines.md) · [Yetkiler](../06-authentication-authorization.md)

## Promptlar

Mevcut kodu incele ve yalnız eksik davranışı tamamla. Canlı veriyi değiştirme. Form hatalarını alan altında göster. Liste yüklenirken, boşken ve hata verdiğinde ayrı görünümler kullan.

### P03.1 – Plan formu

```text
İlaç takibi için plan formu adımını uygula.
Onaylı hastada ilaç adı, doz, saat, gün, başlangıç, isteğe bağlı bitiş ve talimat alanlarını aç. Boş ad ve dozu, ters tarih aralığını reddet. doctor_id değerini oturumdan doğrula.
AC-P03.1 için şu davranışı test et. Aynı başlangıç ve bitiş günü kabul edilir.
```

### P03.2 – Plan değişikliği

```text
İlaç takibi için plan değişikliği adımını uygula.
Düzenlemede mevcut alanları doldur. Sunucuda yalnız plan sahibi doktorun değişikliğine izin ver. Arşivleme öncesi teyit al ve archived_at kullan. Önceki alım kayıtlarını koru.
AC-P03.2 için şu davranışı test et. Arşivlenen plan aktif listeden çıkar ve önceki kayıtlar silinmez.
```

### P03.3 – Günlük alım

```text
İlaç takibi için günlük alım adımını uygula.
İlaçlarım sekmesinde A04 gün seçicisini mavi vurguyla kullan. Kartta ilaç adını, saati, dozu ve varsa talimatı ayrı satırlara yerleştir. Bugünün planı varsa alınan ilaç sayısını, toplamı ve ilerleme çubuğunu göster. Diğer günleri salt okunur aç.
A04 ile haftayı oluştur. Yalnız bugün için mark çağrısında medication değerini true gönder. Plan ve yerel tarih üzerinden taken değerini güncelle. Yanıt beklerken ikinci dokunuşu engelle, hatada eski işareti geri getir.
AC-P03.3 için şu davranışı test et. Dünkü kayıt bugünü işaretlemez. Ağ hatası sonrasında aynı işlem tekrar denenebilir.
```

## Kabul kriterleri

- **AC-P03.1** Aynı başlangıç ve bitiş günü kabul edilir.
- **AC-P03.2** Arşivlenen plan aktif listeden çıkar ve önceki kayıtlar silinmez.
- **AC-P03.3** Dünkü kayıt bugünü işaretlemez. Ağ hatası sonrasında aynı işlem tekrar denenebilir.

## İlgili test senaryoları

- T03A — Her gün ve bugüne özel planlar birlikte görünür. Çift dokunuş tek kayıt üretir.
- T03B — Geçersiz tarih aralığı ve diyetisyenin düzenleme isteği reddedilir.

## Çıktılar

İlgili dosyaları aşağıdaki listeden seç. Önerilen yolları kullanmadan önce aynı işi yapan bir bileşen olup olmadığını kontrol et.

- [lib/screens/expert/clinician_patient_page.dart](../../lib/screens/expert/clinician_patient_page.dart)
- [lib/repositories/clinician_repository.dart](../../lib/repositories/clinician_repository.dart)
- [lib/screens/patient/patient_schedule.dart](../../lib/screens/patient/patient_schedule.dart)
- [lib/repositories/patient_repository.dart](../../lib/repositories/patient_repository.dart)
- [test/patient_panel_test.dart](../../test/patient_panel_test.dart)

[Test planına](../07-test-scenarios.md) göre doğrula. Değişen yolları, komutları ve açık kalan kriterleri [günlüğe](README.md) kaydet.
