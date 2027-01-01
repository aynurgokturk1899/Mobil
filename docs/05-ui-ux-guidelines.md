# Ekran kataloğu

| ID | Ekran | Erişim | Gereksinim |
|---|---|---|---|
| E1 | Giriş | Misafir | G01 |
| E2 | Kayıt ve uzman seçimi | Misafir | G01, G02 |
| E3 | Parola sıfırlama | Misafir | G01 |
| E4 | Profil | Tüm oturumlar | G01 |
| E5 | Profil düzenleme | Tüm oturumlar | G01 |
| E6 | Bildirimler | Tüm oturumlar | G08 |
| E7 | Hasta ana sayfası | Hasta | G02 |
| E8 | İlaç takvimi | Hasta | G03 |
| E9 | Öğün takvimi | Hasta | G04 |
| E10 | Ölçümler | Hasta | G06 |
| E11 | Su takibi | Hasta | G07 |
| E12 | Hasta mesajları | Hasta | G05 |
| E13 | Oyun odası | Hasta ve web misafiri | G09 |
| E14 | Tur geçmişi | Hasta ve web misafiri | G09 |
| E34–E37 | Davet, seçim, tuval, sonuç | Hasta ve web misafiri | G09 |
| E15 | Doktor paneli | Doktor | G02 |
| E16 | Hastalarım | İki uzman rolü | G02 |
| E17 | İlaç planı düzenleme | Doktor | G03 |
| E18 | Beslenme planı inceleme | Doktor | G04 |
| E19 | Diyetisyen paneli | Diyetisyen | G02 |
| E20 | Öğün planı düzenleme | Diyetisyen | G04 |
| E21 | İlaç planı inceleme | Diyetisyen | G03 |
| E22 | Bekleyen bağlantılar | İki uzman rolü | G02 |
| E23 | Hasta detayı | İki uzman rolü | G02 |
| E24 | Uzman mesajları | İki uzman rolü | G05 |
| E25 | Yönetici paneli | Yönetici | G10 |

## Gezinme

- E1 → E25. Bekleyenler ve Geçmiş sekmeleri yöneticiye özeldir.

- E1 → E2 veya E3 → E1. Geçerli oturumda rol yüklenene kadar panel açılmaz.
- E7 → E8–E13. E13 → E14. Bugünün kartından ilgili takvimin seçili gününe geçilir.
- E15 veya E19 → E22 → E16 → E23. Doktor E17 ve E18, diyetisyen E20 ve E21 açar. İkisi de E24 kullanır.
- Her panelde profil E4 → E5 ve bildirimler E6 erişilebilir. Kaydetmeden geri dönüşte değişiklik varsa uyar.

## Görsel kurallar

Material 3 ve mevcut #0D9488 ana rengini koru. Durumu metin ve simgeyle belirt. Dar ekranda tek sütun, geniş ekranda liste ve detay kullan. Klavye açıkken kaydet düğmesine kaydırarak ulaşılmalı. Dokunma alanları en az 48 mantıksal piksel olsun. Büyük yazı ve ekran okuyucu etiketlerini doğrula.

Yüklemede ilerleme göstergesi, boş takvimde “Bugün için plan yok”, ağ hatasında “Tekrar dene”, yetki kaybında güvenli panele dönüş sun. Silme ve iptal öncesi onay iste.
