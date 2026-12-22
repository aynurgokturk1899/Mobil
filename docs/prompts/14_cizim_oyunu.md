# 14 – Çizim oyunu

**Amaç**  İki hastanın aynı odada çizim ve tahmin turunu tamamlamasını sağla.

**Bağlam**  P01, A05

G09 • E13, E14 • game_words, game_rooms, game_players, game_scores, game_history

[Gereksinimler](../02-functional-requirements.md) · [Mimari](../03-technical-architecture.md) · [Şema](../04-database-design.md) · [Ekranlar](../05-ui-ux-guidelines.md) · [Yetkiler](../06-authentication-authorization.md)

## Promptlar

Mevcut kodu incele ve yalnız eksik davranışı tamamla. Canlı veriyi değiştirme. Form hatalarını alan altında göster. Liste yüklenirken, boşken ve hata verdiğinde ayrı görünümler kullan.

### P09.1 – Oda

```text
Çizim oyunu için oda adımını uygula.
Prototipteki yerel oda durumunu incele. Oda koduyla katılımı sunucuda doğrula. Oda ve kullanıcı çiftiyle üyeliği yenile. Ayrılırken left_at kaydet ve eski kanal aboneliğini kapat.
AC-P09.1 için şu davranışı test et. Tekrar bağlanma ikinci oyuncu satırı üretmez.
```

### P09.2 – Tur

```text
Çizim oyunu için tur adımını uygula.
Sunucuda çizeri ve etkin kelimeyi seç. Gizli kelimeyi ve kimliğini tahminci yanıtından çıkar. Çizim noktalarını tuval boyutuna oranla ve yalnız oda üyelerine ilet. Tahmin ve süreyi sunucuda denetle.
AC-P09.2 için şu davranışı test et. Farklı boyuttaki tuvallere gönderilen merkez noktası ikisinde de merkezde görünür.
```

### P09.3 – Sonuç

```text
Çizim oyunu için sonuç adımını uygula.
Süre dolunca yeni tahminleri durdur. Sunucuda oyuncu ve tur için tek puan satırı oluştur. Son turda game_history kaydını tek işlemle yaz. Sonuç listesini yeniden bağlantıda sunucudan getir.
AC-P09.3 için şu davranışı test et. Tur kapatma iki kez çağrıldığında toplam puan değişmez.
```

## Kabul kriterleri

- **AC-P09.1** Tekrar bağlanma ikinci oyuncu satırı üretmez.
- **AC-P09.2** Farklı boyuttaki tuvallere gönderilen merkez noktası ikisinde de merkezde görünür.
- **AC-P09.3** Tur kapatma iki kez çağrıldığında toplam puan değişmez.

## İlgili test senaryoları

- T09A — İki oyuncu aynı çizimi ve tur sonu sıralamasını görür. Yeniden bağlanan oyuncu çoğalmaz.
- T09B — Tahminci aktif kelimeyi sorgulayamaz. İstemciden puan yazma reddedilir.

## Çıktılar

İlgili dosyaları aşağıdaki listeden seç. Önerilen yolları kullanmadan önce aynı işi yapan bir bileşen olup olmadığını kontrol et.

- [lib/screens/patient/game_room_screen.dart](../../lib/screens/patient/game_room_screen.dart)
- Önerilen dosya `lib/repositories/game_repository.dart`
- Önerilen dosya `test/game_repository_test.dart`

[Test planına](../07-test-scenarios.md) göre doğrula. Değişen yolları, komutları ve açık kalan kriterleri [günlüğe](README.md) kaydet.
