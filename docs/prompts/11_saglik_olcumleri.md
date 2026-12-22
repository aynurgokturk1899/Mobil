# 11 – Sağlık ölçümleri

**Amaç**  Hastanın kendi ölçümlerini kaydetmesini ve karşılaştırmasını sağla.

**Bağlam**  P01, A03, A05

G06 • E10 • health_measurements

[Gereksinimler](../02-functional-requirements.md) · [Mimari](../03-technical-architecture.md) · [Şema](../04-database-design.md) · [Ekranlar](../05-ui-ux-guidelines.md) · [Yetkiler](../06-authentication-authorization.md)

## Promptlar

Mevcut kodu incele ve yalnız eksik davranışı tamamla. Canlı veriyi değiştirme. Form hatalarını alan altında göster. Liste yüklenirken, boşken ve hata verdiğinde ayrı görünümler kullan.

### P06.1 – Ölçüm girişi

```text
Sağlık ölçümleri için ölçüm girişi adımını uygula.
Hasta panelinden E10 ölçümlerine ayrı giriş ekle. Tür, değer, birim ve ölçüm zamanı al. Desteklenen tür ve birim çiftlerini SQL ile karşılaştır. Sonlu olmayan sayıları reddet. measured_at değerini UTC olarak gönder.
AC-P06.1 için şu davranışı test et. Geçersiz tür ve birimde yazma yapılmaz.
```

### P06.2 – Liste ve değişiklik

```text
Sağlık ölçümleri için liste ve değişiklik adımını uygula.
Oturum sahibinin kayıtlarını yeniden eskiye sırala. Düzenleme formunu kayıtla doldur. Silmeden önce tarih ve değeri göster. Sunucuda başka hastanın okuma ve değiştirme isteğini reddet.
AC-P06.2 için şu davranışı test et. İptal edilen silme satır sayısını değiştirmez.
```

### P06.3 – Eğilim

```text
Sağlık ölçümleri için eğilim adımını uygula.
Aynı metric ve unit çiftini seçerek zamanı artan sırada göster. Tek kayıtta nokta ve değer, boş durumda ölçüm ekleme eylemi sun. Tıbbi yorum üretme.
AC-P06.3 için şu davranışı test et. Farklı birimdeki ikinci kayıt ilk seriye eklenmez.
```

## Kabul kriterleri

- **AC-P06.1** Geçersiz tür ve birimde yazma yapılmaz.
- **AC-P06.2** İptal edilen silme satır sayısını değiştirmez.
- **AC-P06.3** Farklı birimdeki ikinci kayıt ilk seriye eklenmez.

## İlgili test senaryoları

- T06A — Düzeltilen ölçüm yeniden girişte güncel değeriyle görünür.
- T06B — Farklı birimler aynı grafikte toplanmaz.

## Çıktılar

İlgili dosyaları aşağıdaki listeden seç. Önerilen yolları kullanmadan önce aynı işi yapan bir bileşen olup olmadığını kontrol et.

- Önerilen dosya `lib/screens/patient/measurements_screen.dart`
- Önerilen dosya `lib/repositories/measurement_repository.dart`
- Önerilen dosya `test/measurement_repository_test.dart`

[Test planına](../07-test-scenarios.md) göre doğrula. Değişen yolları, komutları ve açık kalan kriterleri [günlüğe](README.md) kaydet.
