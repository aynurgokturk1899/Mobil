# E34 · Davet ve bekleme odası

[Oyun kuralları](../Modules/Cizim_Oyunu.md) · [Doğrulama](../Quality/03_Oyun.md)

## Uygulama görevi

Bağlanırken yükleme, başarısızlıkta açıklama ve geri dönüş göster. Lobiye girince üst başlık Davet olsun. Oyuncular • n/5 altında sırayla her oyuncuya bir satır ayır. Kendine (sen), oda sahibine ★ ekle. Örnekte Ada, Ece ve Can ile 6 tur görünür.

Tek oyuncuda başlatma eylemini gizle. 2–5 kişide toplam turu yaz. Yalnız kurucuya Oda hazır • Başlat düğmesini ver. Misafire bekleme metni göster. Yeni katılımcı geldiğinde otomatik başlatma. Kodu büyük, harf aralıklı göster. Paylaş, bağlantı kopyala, kod kopyala ve QR aç/kapat eylemlerini ayrı tut. QR ve paylaşılan URL aynı olmalı. Paylaşım kullanılamazsa bağlantıyı panoya kopyala. Oyun başlayınca E35'e geç.

## Flutter görünümü

390 × 844 dp, DPR 1 ve metin ölçeği 1 ile karşılaştır. E13 içindeki tema ve ortak bileşenleri kullan. Küçük ekranda içeriği kaydırılabilir tut.

![Davet ve bekleme odası](../Visual/17_Davet.png)

## Uygulama ayrıntıları

Oyuncu başlığını 22 sp kalın, kodu 32 sp kalın ve 3 dp harf aralıklı göster. QR görselini 200 dp kare yap. Kopyalama engellenirse bağlantıyı seçilebilir metin olarak göster. Bağlantı kurulurken “Odaya bağlanılıyor…” yaz. Hata durumunda “Lobiye dön” eylemi sun.
