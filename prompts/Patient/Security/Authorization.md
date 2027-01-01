# Hasta erişimi

[Hasta oturumunu](Authentication.md) doğruladıktan sonra her veri isteğinde rol ve kayıt sahipliğini sunucuda denetle. Mevcut Supabase RLS politikalarını koru. Ekranda gizlenen bir işlem doğrudan veri isteğiyle de gerçekleştirilememeli.

| Kaynak | İzin | Sınama |
|---|---|---|
| Profil | Kendi username, phone, birth_date, height, weight ve health_info alanlarını güncelle | Başka hastanın profili, rol, kimlik ve kurum değişmez |
| E-posta | Değişikliği Supabase Auth üzerinden doğrulamaya gönder | Profil kaydı doğrudan e-posta değiştirmez |
| Uzman bağlantısı | Bekleyen uzmanın adını ve varsa kurumunu görüntüle | Hasta kendi isteğini onaylayamaz. Bekleyen uzmana Mesaj yaz görünmez |
| İlaç planı | Kendi planını oku ve yalnız bugünkü alım durumunu değiştir | İlaç adı, doz, saat ve başka hastanın kaydı değişmez |
| Beslenme planı | Kendi öğününü oku ve yalnız bugünkü tamamlanma durumunu değiştir | Porsiyon, kalori ve diğer günlerin kayıtları değişmez |
| Mesajlar | Onaylı bağlantının tarafı olarak geçmişi oku ve mesaj gönder | Üçüncü hesap içeriğe erişemez. Bağlantı kaldırılınca açık sohbetten gönderim durur |
| Bildirimler | Kendi okunmamış konuşmalarını gör ve ilgili sohbeti aç | Zilden açarken bağlantıyı yeniden doğrula. Diğer kişinin rozeti değişmez |
| GöktürkAI | Yalnız mevcut hastanın cihazdaki arşivini aç | Profil ve plan verilerini otomatik gönderme. Hesap değişince önceki arşivi gösterme |
| Çizim oyunu | Katıldığı odada rolüne uygun çizim veya tahmin yap | Tahminciye gizli kelimeyi gösterme. Çizim alanına kişisel bilgi ekleme |

Yetki kaybında ilgili ayrıntıları kapat ve izinli verileri yeniden yükle. İki kurgu hasta hesabıyla izinli ve reddedilen işlemleri ayrı dene. Reddedilen isteğin kayıtları değiştirmediğini doğrula. Canlı veriye yazma. Testlerde ve ekran görüntülerinde gerçek kullanıcı bilgisi kullanma.


## Web misafiri

[Çizelim oturum kurallarını](Oyun.md) uygula. Misafir erişimini yalnız oyunla sınırla.
