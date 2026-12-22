# 10 – Mesajlaşma

**Amaç**  Yalnız onaylı hasta ve uzman arasında özel konuşma sağla.

**Bağlam**  P02, A05

G05 • E12, E24 • messages, patient_connection

[Gereksinimler](../02-functional-requirements.md) · [Mimari](../03-technical-architecture.md) · [Şema](../04-database-design.md) · [Ekranlar](../05-ui-ux-guidelines.md) · [Yetkiler](../06-authentication-authorization.md)

## Promptlar

Mevcut kodu incele ve yalnız eksik davranışı tamamla. Canlı veriyi değiştirme. Form hatalarını alan altında göster. Liste yüklenirken, boşken ve hata verdiğinde ayrı görünümler kullan.

### P05.1 – Konuşma seçimi

```text
Mesajlaşma için konuşma seçimi adımını uygula.
Onaylı bağlantıları listele. Seçilen kişi ile oturum sahibinin iki yöndeki mesajlarını getir. sent_at ve eşitlikte id ile sırala. Kişi değişince önceki isteğin geç sonucunu yok say.
AC-P05.1 için şu davranışı test et. B konuşması açıkken A yanıtı gelirse B listesi değişmez.
```

### P05.2 – Gönderim

```text
Mesajlaşma için gönderim adımını uygula.
Boşlukları kırp. Boş içeriği reddet. Yeni mesaj için bir client_id üret ve belirsiz ağ sonucunda tekrar denerken aynı değeri kullan. Sunucuda göndereni ve bağlantıyı doğrula. Başarıdan sonra metni temizle.
AC-P05.2 için şu davranışı test et. Aynı gönderim iki kez ulaşsa da tek satır tutulur.
```

### P05.3 – Yenileme

```text
Mesajlaşma için yenileme adımını uygula.
Her iki ekrana elle yenileme ekle. İlk yükleme, boş konuşma ve bağlantı hatasını ayır. Bağlantı iptalinde geçmişi görünümden temizle, gönderimi kapat. Mesaj içeriğini hata kaydına yazma.
AC-P05.3 için şu davranışı test et. İptal edilmiş bağlantıyla yeni mesaj yazılamaz.
```

## Kabul kriterleri

- **AC-P05.1** B konuşması açıkken A yanıtı gelirse B listesi değişmez.
- **AC-P05.2** Aynı gönderim iki kez ulaşsa da tek satır tutulur.
- **AC-P05.3** İptal edilmiş bağlantıyla yeni mesaj yazılamaz.

## İlgili test senaryoları

- T05A — İki cihazda mesaj yalnız bir kez ve doğru konuşmada görünür.
- T05B — Üçüncü hesap konuşmayı okuyamaz. Boş mesaj gönderilemez.

## Çıktılar

İlgili dosyaları aşağıdaki listeden seç. Önerilen yolları kullanmadan önce aynı işi yapan bir bileşen olup olmadığını kontrol et.

- [lib/repositories/message_repository.dart](../../lib/repositories/message_repository.dart)
- [lib/screens/patient/patient_messages_screen.dart](../../lib/screens/patient/patient_messages_screen.dart)
- [lib/screens/expert/expert_messages_screen.dart](../../lib/screens/expert/expert_messages_screen.dart)
- Önerilen dosya `test/message_repository_test.dart`

[Test planına](../07-test-scenarios.md) göre doğrula. Değişen yolları, komutları ve açık kalan kriterleri [günlüğe](README.md) kaydet.
