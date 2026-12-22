# 13 – Bildirimler

**Amaç**  Hesaba özel olayları kalıcı bir okunma durumuyla göster.

**Bağlam**  P02, P10, A05

G08 • E6 • notifications, patient_connection

[Gereksinimler](../02-functional-requirements.md) · [Mimari](../03-technical-architecture.md) · [Şema](../04-database-design.md) · [Ekranlar](../05-ui-ux-guidelines.md) · [Yetkiler](../06-authentication-authorization.md)

## Promptlar

Mevcut kodu incele ve yalnız eksik davranışı tamamla. Canlı veriyi değiştirme. Form hatalarını alan altında göster. Liste yüklenirken, boşken ve hata verdiğinde ayrı görünümler kullan.

### P08.1 – Olay üretimi

```text
Bildirimler için olay üretimi adımını uygula.
Bağlantı onayında sunucuda hasta için bildirim oluştur. Mevcut yönetici karar bildirimlerini incele. user_id ve event_key tekilliğini kullan. Yeni bağlantı talebini eski olayla karıştırma. Hassas içerik saklama.
AC-P08.1 için şu davranışı test et. Aynı onay yeniden işlendiğinde tek bildirim oluşur.
```

### P08.2 – Liste ve rozet

```text
Bildirimler için liste ve rozet adımını uygula.
E6 ekranına panellerden erişim sağla. Yalnız oturum sahibinin bildirimlerini en yeni önce göster. read_at boş satırları say. Boş listede rozet gösterme.
AC-P08.2 için şu davranışı test et. Üç kayıttan biri okunmuşsa rozet 2 gösterir.
```

### P08.3 – Okuma

```text
Bildirimler için okuma adımını uygula.
İlk açılışta yalnız alıcının read_at alanını güncelle. Hedef ekranın güncel yetkisini kontrol et. Erişim kalkmışsa bilgi ver ve listede kal.
AC-P08.3 için şu davranışı test et. Okunmuş bildirimi tekrar açmak sayacı azaltmaz.
```

## Kabul kriterleri

- **AC-P08.1** Aynı onay yeniden işlendiğinde tek bildirim oluşur.
- **AC-P08.2** Üç kayıttan biri okunmuşsa rozet 2 gösterir.
- **AC-P08.3** Okunmuş bildirimi tekrar açmak sayacı azaltmaz.

## İlgili test senaryoları

- T08A — Okunmamış bildirim sayısı azalır ve yeniden girişte korunur.
- T08B — Tekrarlanan olay ikinci bildirim oluşturmaz. Başkasının bildirimi güncellenemez.

## Çıktılar

İlgili dosyaları aşağıdaki listeden seç. Önerilen yolları kullanmadan önce aynı işi yapan bir bileşen olup olmadığını kontrol et.

- Önerilen dosya `lib/screens/notifications_screen.dart`
- Önerilen dosya `lib/repositories/notification_repository.dart`
- Önerilen dosya `test/notification_repository_test.dart`

[Test planına](../07-test-scenarios.md) göre doğrula. Değişen yolları, komutları ve açık kalan kriterleri [günlüğe](README.md) kaydet.
