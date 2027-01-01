# Kabul testleri • henüz çalıştırılmadı

İzole test ortamında iki hasta, iki doktor, bir diyetisyen oluştur. İlk hastayı bir doktora bağla. Diyetisyen isteğini beklet. İkinci hastayı bağımsız bırak. Her testten önce gerekli bağlantıyı kur ve sonrasında başlangıç durumuna dön. A ve B senaryolarının adımlarını aynı numaralı [modül](02-functional-requirements.md) belirler.

| Test | Beklenen sonuç |
|---|---|
| T01A | Oturumu yeniden açınca profil korunur. Çıkıştan sonra geri tuşu paneli açmaz. |
| T01B | Kayıt isteğinde DOCTOR gönderilse de uzman yetkisi kazanılamaz. |
| T02A | Doktor onayı yalnız kendi listesine hastayı ekler. Diyetisyen isteği bekler. |
| T02B | Başka uzmanın isteğini onaylama ve bağlantı kaldırıldıktan sonra hasta detayına erişme reddedilir. |
| T03A | Her gün ve bugüne özel planlar birlikte görünür. Çift dokunuş tek kayıt üretir. |
| T03B | Geçersiz tarih aralığı ve diyetisyenin düzenleme isteği reddedilir. |
| T04A | Pazartesi tamamlanan öğün sonraki pazartesi tamamlanmış görünmez. |
| T04B | Boş porsiyon ve doktorun plan silme isteği reddedilir. |
| T05A | İki cihazda mesaj yalnız bir kez ve doğru konuşmada görünür. |
| T05B | Üçüncü hesap konuşmayı okuyamaz. Boş mesaj gönderilemez. |
| T06A | Düzeltilen ölçüm yeniden girişte güncel değeriyle görünür. |
| T06B | Farklı birimler aynı grafikte toplanmaz. |
| T07A | 250 ve 300 ml kayıtları 550 ml gösterir. İlkini silince 300 ml kalır. |
| T07B | Negatif miktar reddedilir. Başka hastanın su kaydı değiştirilemez. |
| T08A | Okunmamış bildirim sayısı azalır ve yeniden girişte korunur. |
| T08B | Tekrarlanan olay ikinci bildirim oluşturmaz. Başkasının bildirimi güncellenemez. |
| T09A | Kurucu 2–5 kişide başlatır. 4/6/8/10 turdan sonra takım toplamı gösterilir. |
| T09B | Seçenekleri yalnız çizer görür. Altıncı kişi ve maç başladıktan sonra gelenler reddedilir. |


## Sürüm kontrolü

1. Boş geliştirme veritabanına migration uygula. 15 tabloyu, anahtarları ve rol politikalarını kontrol et. Normal kullanıcı oturumlarıyla doğrudan izinli ve yasak CRUD işlemlerini dene.
2. Flutter projesinde `flutter analyze` ve `flutter test` çalıştır. Android emülatöründe `flutter run` ile dört rolü dene. Cihazı, sürümü ve commit'i kaydet.
3. Küçük ekran, büyütülmüş yazı, ağ kesintisi, boş liste, oturum süresi dolması ve hesap değişimini doğrula. Başka hesap verisi görünmemeli.
4. Her test için beklenen, gözlenen, geçti/kaldı/engelli durumu ve anonim kanıt yolunu kaydet. Çalıştırılmayan testi başarılı sayma.


## Yönetici testleri

T10A yetkisiz liste ve karar çağrıları reddedilir. T10B onay rolü ve kurumu günceller, ret uzman rolü vermez. T10C ikinci karar ilkini değiştiremez. T10D mobil onay, ret, vazgeçme ve geçmiş akışları doğrulanır. İlk üç kontrol supabase/tests/admin.sql, son kontrol test/admin_test.dart içindedir.
