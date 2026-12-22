# 05 – Supabase veri erişimi

**Amaç**  Sorguları ve yazma işlemlerini yetki kurallarıyla birlikte tanımla.

**Bağlam**  A01–A03, supabase/migrations



[Gereksinimler](../02-functional-requirements.md) · [Mimari](../03-technical-architecture.md) · [Şema](../04-database-design.md) · [Ekranlar](../05-ui-ux-guidelines.md) · [Yetkiler](../06-authentication-authorization.md)

## Promptlar

Mevcut kodu incele ve yalnız eksik davranışı tamamla. Canlı veriyi değiştirme. Form hatalarını alan altında göster. Liste yüklenirken, boşken ve hata verdiğinde ayrı görünümler kullan.

### A05.1 – Sorgu sözleşmesi

```text
Supabase veri erişimi için sorgu sözleşmesi adımını uygula.
Her işlem için oturum, giriş parametreleri, tablo veya RPC, dönüş tipi ve hata durumunu çıkar. Var olan metotları kullan. Boş sonuç ile yetki hatasını ayrı işle.
AC-A05.1 için şu davranışı test et. Boş liste başarılı yanıt olarak görüntülenir.
```

### A05.2 – Yazma işlemi

```text
Supabase veri erişimi için yazma işlemi adımını uygula.
Plan oluşturma, arşivleme ve günlük işaretleme için sahiplik ve bağlantıyı sunucuda doğrula. Tekrarlanan isteklerde tabloya özgü tekillik kuralını uygula. Şema değişirse yeni migration ekle.
AC-A05.2 için şu davranışı test et. Aynı plan ve tarih için tek günlük satır kalır.
```

### A05.3 – Yetki testi

```text
Supabase veri erişimi için yetki testi adımını uygula.
İzole test veritabanında iki hasta, doktor, diyetisyen ve yönetici kullan. RLS ve RPC kontrollerini gerçek oturum rolleriyle dene. supabase/tests içindeki testleri kurulum rehberine göre çalıştır.
AC-A05.3 için şu davranışı test et. Bağlantısız uzman hasta planını değiştiremez.
```

## Kabul kriterleri

- **AC-A05.1** Boş liste başarılı yanıt olarak görüntülenir.
- **AC-A05.2** Aynı plan ve tarih için tek günlük satır kalır.
- **AC-A05.3** Bağlantısız uzman hasta planını değiştiremez.

## Çıktılar

İlgili dosyaları aşağıdaki listeden seç. Önerilen yolları kullanmadan önce aynı işi yapan bir bileşen olup olmadığını kontrol et.

- [lib/repositories/auth_repository.dart](../../lib/repositories/auth_repository.dart)
- [lib/repositories/clinician_repository.dart](../../lib/repositories/clinician_repository.dart)
- [lib/repositories/patient_repository.dart](../../lib/repositories/patient_repository.dart)
- [lib/repositories/message_repository.dart](../../lib/repositories/message_repository.dart)
- [lib/repositories/admin_repository.dart](../../lib/repositories/admin_repository.dart)
- [test/profile_repository_test.dart](../../test/profile_repository_test.dart)

[Test planına](../07-test-scenarios.md) göre doğrula. Değişen yolları, komutları ve açık kalan kriterleri [günlüğe](README.md) kaydet.
