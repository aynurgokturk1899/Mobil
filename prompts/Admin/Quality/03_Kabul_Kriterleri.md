# Yönetici · 42 kabul kriteri

Her maddeyi ilgili ekran üzerinde ayrı doğrula. Kutular otomatik test sonucu değildir.

### [Yönetici Paneli](../Screen/E25_Panel.md)

- [ ] AC-AD-E25.1 · İlk açılışta yalnız bekleyen kayıtlar görünür.
- [ ] AC-AD-E25.2 · Hasta listesinden geri dönünce önceki sekme korunur.
- [ ] AC-AD-E25.3 · Karar kaydedilirken yenileme ve çıkış devre dışıdır.

### [Bekleyen başvuru sayaçları](../Screen/E25A_Sayaclar.md)

- [ ] AC-AD-E25A.1 · Deniz beklerken doktor sayısı 1 olur.
- [ ] AC-AD-E25A.2 · Reddedilen Ece diyetisyen sayısını artırmaz.
- [ ] AC-AD-E25A.3 · Son bekleyen başvuru karara bağlanınca iki değer de sıfır olur.

### [Bekleyenler ve başvuru kartı](../Screen/E25B_Basvuru_Karti.md)

- [ ] AC-AD-E25B.1 · Kurum bilgisi yoksa Kurum belirtilmedi yazılır.
- [ ] AC-AD-E25B.2 · Tarih 1.1.2027 biçiminde görünür.
- [ ] AC-AD-E25B.3 · İlk dokunuş veritabanını değiştirmez.

### [Başvuruyu reddetme](../Screen/D01_Reddet.md)

- [ ] AC-AD-D01.1 · Vazgeç sonrasında bekleyen sayı değişmez.
- [ ] AC-AD-D01.2 · Ret sonrasında uzman rolü verilmez.
- [ ] AC-AD-D01.3 · Geçmişte Reddedildi görünür.

### [Uzman yetkisini onaylama](../Screen/D02_Onayla.md)

- [ ] AC-AD-D02.1 · Aday bilgileri dokunulan kartla aynıdır.
- [ ] AC-AD-D02.2 · Geri veya Vazgeç isteği değiştirmez.
- [ ] AC-AD-D02.3 · Başarılı onay otomatik hasta bağlantısı üretmez.

### [Kayıt sürerken ve karar sonrasında](../Screen/D03_Karar_Sonucu.md)

- [ ] AC-AD-D03.1 · Çift dokunuş tek karar çağrısı üretir.
- [ ] AC-AD-D03.2 · Hata mesajıyla birlikte yanlış başarı mesajı çıkmaz.
- [ ] AC-AD-D03.3 · Güncellenen sayaç yeni listeyle uyumludur.

### [Boş başvuru ve geçmiş görünümü](../Screen/E25C_Bos_Liste.md)

- [ ] AC-AD-E25C.1 · Boş bekleyen listesinde işlem düğmesi yoktur.
- [ ] AC-AD-E25C.2 · Geçmiş boşken bekleyen sayaçlar sıfırlanmaz.
- [ ] AC-AD-E25C.3 · Yenileme yeni gelen başvuruyu görünür kılar.

### [Başvuru geçmişi](../Screen/E25D_Gecmis.md)

- [ ] AC-AD-E25D.1 · Onaylanan Deniz ve reddedilen Ece farklı etiket alır.
- [ ] AC-AD-E25D.2 · Geçmişte karar düğmesi bulunmaz.
- [ ] AC-AD-E25D.3 · Bekleyen kayıt geçmişte tekrarlanmaz.

### [Kayıtlı hastalar dizini](../Screen/Kayitli_Hastalar.md)

- [ ] AC-AD-E26.1 · Uzmanı olmayan Can da listelenir.
- [ ] AC-AD-E26.2 · Yenile arama metnini ve filtreyi korur.
- [ ] AC-AD-E26.3 · Özel mesajlar ve sağlık notu görünmez.

### [Hasta satırı ve uzman durumları](../Screen/E26A_Uzman_Baglantilari.md)

- [ ] AC-AD-E26A.1 · İpek için Deniz onaylı, Ada beklemededir.
- [ ] AC-AD-E26A.2 · Can için her iki alanda Atanmamış görünür.
- [ ] AC-AD-E26A.3 · Birden çok doktor varsa hiçbiri kaybolmaz.

### [Türkçe hasta araması](../Screen/E26B_Arama.md)

- [ ] AC-AD-E26B.1 · ipek sorgusu İpek sonucunu verir.
- [ ] AC-AD-E26B.2 · Boşluklardan oluşan sorgu tüm listeyi döndürür.
- [ ] AC-AD-E26B.3 · Yenilemeden sonra Can filtre dışı kalır.

### [Arama sonucu bulunamadı](../Screen/E26C_Sonuc_Yok.md)

- [ ] AC-AD-E26C.1 · xyz ile hiçbir hasta satırı kalmaz.
- [ ] AC-AD-E26C.2 · Arama alanı düzenlenebilir kalır.
- [ ] AC-AD-E26C.3 · Sorgu silinince Can ve İpek yeniden görünür.

### [Hasta listesini yeniden yükleme](../Screen/E26D_Dizin_Hatasi.md)

- [ ] AC-AD-E26D.1 · Başarısız istek Hasta bulunamadı yazısına dönüşmez.
- [ ] AC-AD-E26D.2 · Yenileme Flutter durum hatası üretmez.
- [ ] AC-AD-E26D.3 · Yetkisiz istek hasta satırı döndürmez.

### [Başvuru yükleme ve hata durumu](../Screen/E25E_Panel_Hatasi.md)

- [ ] AC-AD-E25E.1 · İstek sürerken eski karar düğmeleri kullanılamaz.
- [ ] AC-AD-E25E.2 · Hata görünümünde boş liste metni yer almaz.
- [ ] AC-AD-E25E.3 · İkinci sorgu başarılıysa hata alanı kalkar.
