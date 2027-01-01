# Yönetici paneli · Prompt odaklı geliştirme

Yönetici uzman başvurularını değerlendirir ve kayıtlı hastaların uzman bağlantılarını inceler. Bu bölüm iki ana sayfayı, bileşenlerini ve farklı durumlarını 14 ayrı ekran belgesinde açıklar.

## Uygulama sırası

1. [Görünüm](Rules/01_Gorunum.md), [kimlik doğrulama](Security/Authentication.md) ve [yetkilendirme](Security/Authorization.md) kurallarını oku.
2. [Alan modeli](Layers/Domain.md), [veri erişimi](Layers/Persistence.md) ve [sunum](Layers/Presentation.md) katmanlarını sırayla uygula.
3. [Başvurular](Modules/Basvurular.md), [karar](Modules/Karar.md) ve [hasta dizini](Modules/Hasta_Dizini.md) akışlarını bağla.
4. Aşağıdaki ekranları [örnek verilerle](Quality/01_Ornek_Veriler.md) aç. Her belgenin dört promptunu sırayla uygula.
5. [42 kabul kriterini](Quality/03_Kabul_Kriterleri.md) ve [görsel ölçütleri](Quality/02_Karsilastirma.md) ayrı değerlendir.

## Ekran ve görsel eşleşmesi

| Sıra | Ekran veya durum | Görsel | Kimlik |
|---|---|---|---|
| 01 | [Yönetici Paneli](Screen/E25_Panel.md) | [01](Visual/01_Panel.png) | AD-E25 |
| 02 | [Bekleyen başvuru sayaçları](Screen/E25A_Sayaclar.md) | [01](Visual/01_Panel.png) | AD-E25A |
| 03 | [Bekleyenler ve başvuru kartı](Screen/E25B_Basvuru_Karti.md) | [01](Visual/01_Panel.png) | AD-E25B |
| 04 | [Başvuruyu reddetme](Screen/D01_Reddet.md) | [02](Visual/02_Ret.png) | AD-D01 |
| 05 | [Uzman yetkisini onaylama](Screen/D02_Onayla.md) | [03](Visual/03_Onay.png) | AD-D02 |
| 06 | [Kayıt sürerken ve karar sonrasında](Screen/D03_Karar_Sonucu.md) | [04](Visual/04_Sonuc.png) | AD-D03 |
| 07 | [Boş başvuru ve geçmiş görünümü](Screen/E25C_Bos_Liste.md) | [05](Visual/05_Bos.png) | AD-E25C |
| 08 | [Başvuru geçmişi](Screen/E25D_Gecmis.md) | [06](Visual/06_Gecmis.png) | AD-E25D |
| 09 | [Kayıtlı hastalar dizini](Screen/Kayitli_Hastalar.md) | [07](Visual/07_Hastalar.png) | AD-E26 |
| 10 | [Hasta satırı ve uzman durumları](Screen/E26A_Uzman_Baglantilari.md) | [07](Visual/07_Hastalar.png) | AD-E26A |
| 11 | [Türkçe hasta araması](Screen/E26B_Arama.md) | [08](Visual/08_Arama.png) | AD-E26B |
| 12 | [Arama sonucu bulunamadı](Screen/E26C_Sonuc_Yok.md) | [09](Visual/09_Sonucsuz.png) | AD-E26C |
| 13 | [Hasta listesini yeniden yükleme](Screen/E26D_Dizin_Hatasi.md) | [10](Visual/10_Dizin_Hata.png) | AD-E26D |
| 14 | [Başvuru yükleme ve hata durumu](Screen/E25E_Panel_Hatasi.md) | [11](Visual/11_Panel_Hata.png) | AD-E25E |

## Test ve kaynaklar

[Karar testleri](../../test/admin_test.dart) · [Hasta arama ve yenileme](../../test/shared_care_test.dart) · [Başvuru SQL kuralları](../../supabase/migrations/20261215000200_admin.sql) · [Hasta dizini SQL kuralları](../../supabase/migrations/20270101000100_shared_care.sql)

Görsel kontrolleri [11 referans](Visual/README.md) ile yap. Yalnız ekran örneği bulunan durumları otomatik test geçmiş gibi işaretleme.
