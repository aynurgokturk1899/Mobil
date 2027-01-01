# Gelen kutusu ve konuşma

[Kabul ve renk dizini](../../00_Kabul_ve_Renk_Dizini.md) · [Görseller](../../Ekran_Dizini.md) · [E06_Bildirimler_Alt_Paneli](../Screen/E06_Bildirimler_Alt_Paneli.md) · [E12_Hasta_Mesaj_Listesi](../Screen/E12_Hasta_Mesaj_Listesi.md) · [E31_Uzmanla_Konusma](../Screen/E31_Uzmanla_Konusma.md)

## Amaç

Uzman ile yapılan konuşmaya mesaj listesinden ve bildirim panelinden ulaşılmasını sağla. İki girişte de aynı konuşmayı ve okunmamış sayısını göster.

## Gelen kutusu

- Yalnız oturum sahibine gönderilmiş son 200 mesajı, kayıt numarası en büyük olandan başlayarak getir. Her gönderen için en yeni mesajı tek satırda göster.
- Kişi adını onaylı uzman bağlantısından çöz. Başlangıçta panelle gelen mesajları kullan. Gelen kutusu hazır olunca bütün sekmeleri aynı güncel listeye bağla.
- Her kişi için son görülen mesaj numarasını ayrı tut. Bundan daha büyük numaralı gelen mesajları say. Satırdaki rozet yalnız o kişiyi, zil tüm okunmamış mesajları temsil eder. Sıfırda rozeti gizle, 99 üzerindeki değerlerde “99+” göster.
- Bildirimler açıldığında veriyi yenile ve yalnız okunmamış konuşmaları listele. Yüklenirken doğrusal ilerleme göstergesi, hata halinde “Mesajlar güncellenemedi. Tekrar dene”, boşken “Okunmamış mesajın yok.” göster.

## Konuşma ve gönderim

1. Seçilen kişiyle her iki yöndeki mesajları getir. Gönderim zamanı eşitse büyük kayıt numarasını daha yeni kabul et. En yeni mesaj ekranın altında görünsün.
2. Yalnız ekranda açık olan konuşmadaki görülen gelen mesajları okundu say. Uygulama arka plandayken veya yalnız bildirim paneli açıldığında sayaçları sıfırlama.
3. Göndereni oturumdan, alıcıyı seçilen kişiden al. Yeni mesaj için güvenli rastgele 16 baytı 32 onaltılık karakterle ifade eden bir kimlik üret. Mesaj metniyle birlikte bu kimliği messages tablosunun client_id alanına kaydet.
4. Gönderim başarısızsa taslağı koru. Aynı gönderimi yeniden denerken kimliği değiştirme. Tekillik ihlalinde aynı mesajı ikinci kez oluşturma. Diğer hatalarda yeniden deneme sun.
5. Yeni mesajda listeyi yenile. Hesap değiştiğinde eski kullanıcının konuşmalarını ve rozetlerini kaldır.

## Kabul örneği

İlk kişiden iki, ikinci kişiden bir okunmamış mesaj geldiğinde zil 3 göstermeli. İlk konuşmayı açıp mesajları gördüğünde zil 1 olmalı. İkinci kişi bildirimlerde kalmalı. Aynı mesajı bağlantı hatasından sonra tekrar göndermek tek satır oluşturmalı.

Bugünkü mesajların saatini cihazın yerel biçiminde, eski mesajların tarihini gün.ay biçiminde göster. Uzman kartı da aynı konuşmayı açmalı.
