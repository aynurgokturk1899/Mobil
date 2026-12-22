# 07 – Uzman bağlantıları ve paneller

**Amaç**  Hastanın doktor ve diyetisyen isteklerini bağımsız yönet.

**Bağlam**  P01, A05

G02 • E2, E7, E15, E16, E19, E22, E23 • users, patient_connection

[Gereksinimler](../02-functional-requirements.md) · [Mimari](../03-technical-architecture.md) · [Şema](../04-database-design.md) · [Ekranlar](../05-ui-ux-guidelines.md) · [Yetkiler](../06-authentication-authorization.md)

## Promptlar

Mevcut kodu incele ve yalnız eksik davranışı tamamla. Canlı veriyi değiştirme. Form hatalarını alan altında göster. Liste yüklenirken, boşken ve hata verdiğinde ayrı görünümler kullan.

### P02.1 – Uzman seçimi

```text
Uzman bağlantıları ve paneller için uzman seçimi adımını uygula.
directory sonucunu mesleğe göre ayır. Her grupta seçimsiz devam etme olanağı ver. Oturum kurulduğunda seçimleri tekrar doğrula ve patient_connection kaydını beklemede oluştur. Tekrarda onayı sıfırlama.
AC-P02.1 için şu davranışı test et. Aynı hasta ve uzman için iki istek tek satır bırakır.
```

### P02.2 – Onay

```text
Uzman bağlantıları ve paneller için onay adımını uygula.
Uzman panelinde bekleyenleri ve onaylıları ayır. Onay sırasında satırı kilitle. Sunucuda clinician_id ile oturumu eşleştir. Başarıda iki listeyi ve sayaçları yenile. Hata olursa bekleyen kaydı koru.
AC-P02.2 için şu davranışı test et. Bir onay bekleyen sayısını bir azaltır ve hastayı tek kez ekler.
```

### P02.3 – Hasta detayı

```text
Uzman bağlantıları ve paneller için hasta detayı adımını uygula.
Detay açılırken bağlantıyı yeniden oku. Doktora ilaç, diyetisyene öğün düzenleme eylemi sun. Bağlantı kaldırıldığında açık detayın sonraki isteğinde hasta verisini temizle ve listeye dön.
AC-P02.3 için şu davranışı test et. Bağlantısı kaldırılan hasta yenileme sonrası detayda görünmez.
```

## Kabul kriterleri

- **AC-P02.1** Aynı hasta ve uzman için iki istek tek satır bırakır.
- **AC-P02.2** Bir onay bekleyen sayısını bir azaltır ve hastayı tek kez ekler.
- **AC-P02.3** Bağlantısı kaldırılan hasta yenileme sonrası detayda görünmez.

## İlgili test senaryoları

- T02A — Doktor onayı yalnız kendi listesine hastayı ekler. Diyetisyen isteği bekler.
- T02B — Başka uzmanın isteğini onaylama ve bağlantı kaldırıldıktan sonra hasta detayına erişme reddedilir.

## Çıktılar

İlgili dosyaları aşağıdaki listeden seç. Önerilen yolları kullanmadan önce aynı işi yapan bir bileşen olup olmadığını kontrol et.

- [lib/screens/patient/patient_dashboard.dart](../../lib/screens/patient/patient_dashboard.dart)
- [lib/screens/expert/clinician_panel.dart](../../lib/screens/expert/clinician_panel.dart)
- [lib/screens/expert/clinician_patient_page.dart](../../lib/screens/expert/clinician_patient_page.dart)
- [lib/repositories/clinician_repository.dart](../../lib/repositories/clinician_repository.dart)
- [test/doctor_panel_test.dart](../../test/doctor_panel_test.dart)

[Test planına](../07-test-scenarios.md) göre doğrula. Değişen yolları, komutları ve açık kalan kriterleri [günlüğe](README.md) kaydet.
