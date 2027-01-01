# Kabul kriterleri

Her madde beklenen bir davranışı veya ölçüyü tanımlar. Kutular test edilene kadar boş kalır. VS Code içinde Ctrl+F ile ekran adını ara.

## Diyetisyen

### D01 · Yeni öğün

[Ekran promptunu ve görselini aç](Dietitian/Screen/D01_Yeni_Ogun.md)

- [ ] Her gün seçili olmalı. Öneri metni kayıt değeri sayılmamalı.
  - AC-DY-D01-V06

- [ ] Kaydet tek öğün oluşturmalı. 12 numaralı görünümde her iki satır görünmeli.
  - AC-DY-D01-V11

- [ ] Kaydederken “Kaydediliyor…” ve kilitli form. Başarıda E20'ye dön. Hata metni “Öğün kaydedilemedi. Bağlantınızı ve danışan onayını kontrol edin.”. Örnek yiyecek ipuçlarını gerçek kayıt olarak gönderme.
  - AC-DY-D01-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DY-D01-Ölçü

### D02 · Gün seçimi

[Ekran promptunu ve görselini aç](Dietitian/Screen/D02_Gun.md)

- [ ] Pazar sekizinci satır olmalı. Menü kapandığında alttaki girişler kaybolmamalı.
  - AC-DY-D02-V21

- [ ] Pazar seçiminde kayıt alanı gün değeri 7 olmalı. Dışarı dokunup kapatmak önceki seçimi ve metinleri korur.
  - AC-DY-D02-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DY-D02-Ölçü

### D03 · Öğün adı önerileri

[Ekran promptunu ve görselini aç](Dietitian/Screen/D03_Ogun_Adi.md)

- [ ] Seçim yalnız öğün adını değiştirmeli. Porsiyon boş kalmalı.
  - AC-DY-D03-V08

- [ ] Kahvaltı seçimi diğer alanları doldurmaz. Elle yazılabilmeli. Boş veya sadece boşlukla Kaydet işlemi D08 sonucunu verir.
  - AC-DY-D03-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DY-D03-Ölçü

### D04 · Porsiyon önerileri

[Ekran promptunu ve görselini aç](Dietitian/Screen/D04_Porsiyon.md)

- [ ] 1 porsiyon seçildiğinde Kahvaltı korunmalı ve menü kapanmalı.
  - AC-DY-D04-V09

- [ ] 1 porsiyon seç. Ardından elle değiştir. Kaydedilen değer son yazılan metin olmalı. Boş porsiyon kabul edilmez.
  - AC-DY-D04-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DY-D04-Ölçü

### D05 · Saat aralığı önerileri

[Ekran promptunu ve görselini aç](Dietitian/Screen/D05_Saat_Araligi.md)

- [ ] 07:00 – 09:00 seçimi diğer alanları değiştirmemeli. Alan temizlenebilmelidir.
  - AC-DY-D05-V10

- [ ] Öneri veya yazılmış metin gönderilebilir. Boş bırakılırsa null yazılır ve E20'de saat satırı oluşmaz.
  - AC-DY-D05-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DY-D05-Ölçü

### D06 · Öğünü düzenle

[Ekran promptunu ve görselini aç](Dietitian/Screen/D06_Ogun_Duzenle.md)

- [ ] Değişiklik aynı öğüne yazılmalı. Listeye dönünce tek kart olmalı.
  - AC-DY-D06-V13

- [ ] Kaydet aynı id üzerinde güncelleme yapar. E20'de ikinci kart oluşmaz. Başkasının kaydında bu eylem sunulmaz.
  - AC-DY-D06-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DY-D06-Ölçü

### D07 · Plan arşivlensin mi?

[Ekran promptunu ve görselini aç](Dietitian/Screen/D07_Arsiv_Onayi.md)

- [ ] Vazgeç aynı kartı korumalı. Arşivle sonrası 22 numaralı görünüm açılmalı.
  - AC-DY-D07-V14

- [ ] Yenileme arşivlenen satırı geri getirmemeli. Yeni kayıt oluşturulabilmeli.
  - AC-DY-D07-V22

- [ ] Onayda UTC archived_at gönder, geçmişi silme. Son aktif kayıt arşivlenince “Aktif plan yok.” görünür.
  - AC-DY-D07-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DY-D07-Ölçü

### D08 · Alan doğrulama durumları

[Ekran promptunu ve görselini aç](Dietitian/Screen/D08_Form_Hatalari.md)

- [ ] İsteğe bağlı saat ve kalori hata almamalı. Alanların altındaki içerik aşağı kaymalı.
  - AC-DY-D08-V07

- [ ] Kaydetme engellenmeli. 0 girip tekrar denendiğinde kalori hatası kalkmalı.
  - AC-DY-D08-V23

- [ ] −1 ile sunucu çağrısı olmamalı. 0 veya boş değer geçerli. Hatalı form kaydırılabilmeli, klavyede Kaydet erişilebilir olmalı.
  - AC-DY-D08-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DY-D08-Ölçü

### E06 · Bildirimler

[Ekran promptunu ve görselini aç](Dietitian/Screen/E06_Bildirimler.md)

- [ ] Satır konuşmayı açmalı. Boşluğa dokunmak yalnız paneli kapatmalı.
  - AC-DY-E06-V02

- [ ] Seçilen satır paneli kapatıp E31 açar. Paneli kapatmak mesajı okundu yapmaz. Bağlantı istekleri E22'ye aittir.
  - AC-DY-E06-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DY-E06-Ölçü

### E16A · Yemekler sekmesi

[Ekran promptunu ve görselini aç](Dietitian/Screen/E16A_Yemekler.md)

- [ ] Satır seçilen kişinin yönetilebilir planını açmalı. Geri dönüşte ilk plan sekmesi seçili kalmalı.
  - AC-DY-E16A-V04

- [ ] Deneme satırına dokununca E20 açılır. Geri dönünce aynı sekme seçili kalır ve liste yenilenir.
  - AC-DY-E16A-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DY-E16A-Ölçü

### E16B · İlaçlar sekmesi

[Ekran promptunu ve görselini aç](Dietitian/Screen/E16B_Ilaclar.md)

- [ ] Deneme seçilince 16 numaralı ayrıntı açılmalı. Geri dönünce ikinci plan sekmesi korunmalı.
  - AC-DY-E16B-V15

- [ ] Satır page 3 olarak E21 açar. Yemek formuna geçmez. Geri dönünce İlaçlar seçili kalır.
  - AC-DY-E16B-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DY-E16B-Ölçü

### E19 · Diyetisyen Paneli

[Ekran promptunu ve görselini aç](Dietitian/Screen/E19_Panel.md)

- [ ] İlk listede tek kişi olmalı. İki sayaç kendi sekmelerini açmalı. Kartın zarfı Deneme konuşmasına gitmeli.
  - AC-DY-E19-V01

- [ ] Kişi sayısı 2 olmalı. Yenilemede ikinci kart çoğalmamalı. Her zarf kendi kişisine ait konuşmayı açmalı.
  - AC-DY-E19-V20

- [ ] Onay Bekleyenler E22, Hasta Mesajları E24, zil E06 açar. Yenile sekmeyi değiştirmez. Onay sonrası 0 yeni istek ve 2 danışan görünür. Gelen kutusu okunsa da mesaj sayısı 1 kalabilir.
  - AC-DY-E19-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DY-E19-Ölçü

### E19A · Onay ve mesaj sayaçları

[Ekran promptunu ve görselini aç](Dietitian/Screen/E19A_Sayaclar.md)

- [ ] Sol kart Onaylar, sağ kart Mesajlar sekmesini açmalı.
  - AC-DY-E19A-V01

- [ ] Kartın tamamına InkWell uygula. Sol tab 1, sağ tab 4 açar. Rozet sayısını toplam mesaj sayısı yerine kullanma.
  - AC-DY-E19A-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DY-E19A-Ölçü

### E20 · Danışanın yemek çizelgesi

[Ekran promptunu ve görselini aç](Dietitian/Screen/E20_Yemek_Cizelgesi.md)

- [ ] Yeni kayıt formu açılmalı. İptal edilirse boş listeye tek dönüş yapılmalı.
  - AC-DY-E20-V05

- [ ] Düzenle dolu formu açmalı. Arşivle onayı Kahvaltı adını taşımalı.
  - AC-DY-E20-V12

- [ ] Yenileme arşivlenen satırı geri getirmemeli. Yeni kayıt oluşturulabilmeli.
  - AC-DY-E20-V22

- [ ] Yeni öğün D01, Düzenle D06, Arşivle D07 açar. Arşiv sonrası son satır kaybolmalı, Yeni öğün görünmeye devam etmeli. Hata ve boş durumu ayır.
  - AC-DY-E20-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DY-E20-Ölçü

### E21 · Danışanın ilaç planları

[Ekran promptunu ve görselini aç](Dietitian/Screen/E21_Ilac_Plani.md)

- [ ] Düzenle, Arşivle ve Yeni plan olmamalı.
  - AC-DY-E21-V16

- [ ] Düzenle, arşivle, alındı veya kaydet işlemi sunulmaz. Boş ve hata görünümleri E20 ile aynıdır.
  - AC-DY-E21-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DY-E21-Ölçü

### E22 · Onay İstekleri

[Ekran promptunu ve görselini aç](Dietitian/Screen/E22_Onay_Istekleri.md)

- [ ] Çift dokunuşta tek istek gönderilmeli. Başarıdan sonra 19 numaralı görünüm oluşmalı.
  - AC-DY-E22-V03

- [ ] Onayla düğmesi kalmamalı. Panel sekmesi açıldığında 20 numaralı duruma geçilmeli.
  - AC-DY-E22-V19

- [ ] Aynı satıra hızlı çift dokunmada tek güncelleme bekle. Ana Sayfa'ya dönünce yeni danışan görünmeli. Yönetici uzman başvurusu akışını açma.
  - AC-DY-E22-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DY-E22-Ölçü

### E23 · Aktif Danışanlarım kartı

[Ekran promptunu ve görselini aç](Dietitian/Screen/E23_Danisan_Karti.md)

- [ ] Zarf ve iki plan düğmesi aynı kişinin üç farklı görünümünü açmalı.
  - AC-DY-E23-V01

- [ ] İkinci kartın zarfı Yeni hasta konuşmasını açmalı.
  - AC-DY-E23-V20

- [ ] Zarf E31, ilk düğme E20, ikinci E21 açar. “Deneme” için 170 cm, 65 kg ve 01.01.2000 görülmeli. “Yeni hasta” kartında eksik alanlar boş etiket üretmemeli.
  - AC-DY-E23-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DY-E23-Ölçü

### E24 · Mesajlar

[Ekran promptunu ve görselini aç](Dietitian/Screen/E24_Mesajlar.md)

- [ ] Her iki satır da aynı Deneme konuşmasını açmalı. Tek konuşma iki ayrı kişi gibi sayılmamalı.
  - AC-DY-E24-V17

- [ ] Satır ve Yanıtla aynı E31 konuşmasını açar. Gelen kayıt yoksa “Henüz mesaj yok.”. Yeni konuşma için üst kişi listesi erişilebilir kalır.
  - AC-DY-E24-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DY-E24-Ölçü

### E31 · Danışanla konuşma

[Ekran promptunu ve görselini aç](Dietitian/Screen/E31_Danisan_Sohbeti.md)

- [ ] Yerel saat sırası 15:59 ve 16:00 olmalı. Cihazın 12 saat biçiminde 3:59 PM ve 4:00 PM karşılıklarını kullan.
  - AC-DY-E31-V18

- [ ] Boş mesaj gönderme. Hata “Mesaj gönderilemedi. Tekrar dene.” taslağı korur. Açılan kişinin rozeti düşer. Geri aynı sekmeyi yeniler.
  - AC-DY-E31-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DY-E31-Ölçü

## Doktor

### D01 · Yeni ilaç planı

[Ekran promptunu ve görselini aç](Doctor/Screen/D01_Yeni_Ilac_Plani.md)

- [ ] Bitiş tarihi seç eylemi ve Kaydet görünmeli. Boş bırakılan bitiş bugüne dönüşmemeli.
  - AC-DR-D01-V06

- [ ] Kaydet sonrasında tek Plan A kartı görünmeli.
  - AC-DR-D01-V11

- [ ] Kaydederken “Kaydediliyor…” ve kapalı düğme. Başarıda E17 yenilenir. Hata “Plan kaydedilemedi. Bağlantıyı ve hasta onayını kontrol edin.”. Değerler korunmalı.
  - AC-DR-D01-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DR-D01-Ölçü

### D02 · Gün seçimi

[Ekran promptunu ve görselini aç](Doctor/Screen/D02_Gun.md)

- [ ] Menü kapanınca sadece seçilen gün değişmeli. Dışarı dokunmak ilk seçimi korumalı.
  - AC-DR-D02-V08

- [ ] Pazar seçilirse gün değeri 7. Menü dışına dokunmak gün ve diğer alanları değiştirmez.
  - AC-DR-D02-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DR-D02-Ölçü

### D03 · Saat seçimi

[Ekran promptunu ve görselini aç](Doctor/Screen/D03_Saat.md)

- [ ] Onaylandığında formdaki saat 09:00 olmalı. İptal değeri korumalı.
  - AC-DR-D03-V09

- [ ] İptal önceki saati korur. Örnek 9:05 seçimi 09:05 görünmeli. Başka form alanına yazma.
  - AC-DR-D03-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DR-D03-Ölçü

### D04 · Başlangıç tarihi

[Ekran promptunu ve görselini aç](Doctor/Screen/D04_Baslangic.md)

- [ ] Seçim başlangıç alanına 31.12.2026 olarak dönmeli. Bitiş boş kalmalı.
  - AC-DR-D04-V10

- [ ] Seçim 31.12.2026 ise start_date 2026-12-31 olmalı. İptal tarihi değiştirmez. Tarih değişikliği mevcut bitişi otomatik silmez.
  - AC-DR-D04-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DR-D04-Ölçü

### D05 · Bitiş tarihi ve temizleme

[Ekran promptunu ve görselini aç](Doctor/Screen/D05_Bitis.md)

- [ ] 15 Aralık seçilip kaydedilince 23 numaralı hata durumu oluşmalı.
  - AC-DR-D05-V21

- [ ] Başlangıçla aynı gün kabul edilir. Daha erken tarih seçilebilse de kaydetme anında D08 görünür. İptal diğer alanları etkilemez.
  - AC-DR-D05-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DR-D05-Ölçü

### D06 · Plan düzenleme

[Ekran promptunu ve görselini aç](Doctor/Screen/D06_Ilac_Duzenle.md)

- [ ] Bir alanı değiştirip kaydedince tek kart güncellenmeli.
  - AC-DR-D06-V13

- [ ] Kaydet aynı id için güncelleme yapmalı. E17'de ikinci kart oluşmamalı. Diğer doktorun planı için Düzenle sunulmaz.
  - AC-DR-D06-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DR-D06-Ölçü

### D07 · Arşivleme onayı

[Ekran promptunu ve görselini aç](Doctor/Screen/D07_Arsiv.md)

- [ ] Vazgeç aynı kartı korumalı. Arşivle sonrası 22 numaralı görünüm açılmalı.
  - AC-DR-D07-V14

- [ ] Yenileme arşivlenen satırı geri getirmemeli. Yeni kayıt oluşturulabilmeli.
  - AC-DR-D07-V22

- [ ] Onayda archived_at UTC damgası gönder. Plan aktif listeden kaybolur. Geçmiş kullanım kayıtları korunur. Son plan kalktıysa “Aktif plan yok.” görünür.
  - AC-DR-D07-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DR-D07-Ölçü

### D08 · Zorunlu alan ve tarih hataları

[Ekran promptunu ve görselini aç](Doctor/Screen/D08_Form_Hatalari.md)

- [ ] Açıklama hata almamalı. Saat ve tarih korunmalı.
  - AC-DR-D08-V07

- [ ] Yazma yapılmamalı. Bitişi temizlemek diğer alanları korumalı.
  - AC-DR-D08-V23

- [ ] Hatalı girişte repository çağrısı yapılmaz. Hatalı bitişi temizleyip kaydetmek mümkün olmalı. Yazılan ad, doz ve açıklama silinmemeli.
  - AC-DR-D08-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DR-D08-Ölçü

### E06 · Bildirimler

[Ekran promptunu ve görselini aç](Doctor/Screen/E06_Bildirimler.md)

- [ ] Satır konuşmayı açmalı. Boşluğa dokunmak yalnız paneli kapatmalı.
  - AC-DR-E06-V02

- [ ] Seçilen satır paneli kapatıp E31 açar. Paneli kapatmak mesajı okundu yapmaz. Bağlantı istekleri E22'ye aittir.
  - AC-DR-E06-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DR-E06-Ölçü

### E15 · Doktor Paneli

[Ekran promptunu ve görselini aç](Doctor/Screen/E15_Panel.md)

- [ ] İlk listede tek kişi olmalı. İki sayaç kendi sekmelerini açmalı. Kartın zarfı Deneme konuşmasına gitmeli.
  - AC-DR-E15-V01

- [ ] Kişi sayısı 2 olmalı. Yenilemede ikinci kart çoğalmamalı. Her zarf kendi kişisine ait konuşmayı açmalı.
  - AC-DR-E15-V20

- [ ] Onay Bekleyenler E22, Hasta Mesajları E24, zil E06 açar. Yenile sekmeyi değiştirmez. Onay sonrası 0 yeni istek ve 2 hasta görünür. Gelen kutusu okunsa da mesaj sayısı 1 kalabilir.
  - AC-DR-E15-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DR-E15-Ölçü

### E15A · Onay ve mesaj sayaçları

[Ekran promptunu ve görselini aç](Doctor/Screen/E15A_Sayaclar.md)

- [ ] Sol kart Onaylar, sağ kart Mesajlar sekmesini açmalı.
  - AC-DR-E15A-V01

- [ ] Kartın tamamına InkWell uygula. Sol tab 1, sağ tab 4 açar. Rozet sayısını toplam mesaj sayısı yerine kullanma.
  - AC-DR-E15A-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DR-E15A-Ölçü

### E16A · İlaçlar sekmesi

[Ekran promptunu ve görselini aç](Doctor/Screen/E16A_Ilaclar.md)

- [ ] Satır seçilen kişinin yönetilebilir planını açmalı. Geri dönüşte ilk plan sekmesi seçili kalmalı.
  - AC-DR-E16A-V04

- [ ] Deneme satırı E17 açar. Geri dönünce İlaçlar seçili kalır. Bekleyen kişi onaylanana kadar görünmemeli.
  - AC-DR-E16A-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DR-E16A-Ölçü

### E16B · Yemekler sekmesi

[Ekran promptunu ve görselini aç](Doctor/Screen/E16B_Yemekler.md)

- [ ] Deneme seçilince 16 numaralı ayrıntı açılmalı. Geri dönünce ikinci plan sekmesi korunmalı.
  - AC-DR-E16B-V15

- [ ] Hasta seçimi page 3 ile E18 açar. Geri dönünce Yemekler seçili kalır.
  - AC-DR-E16B-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DR-E16B-Ölçü

### E17 · Hastanın ilaç yönetimi

[Ekran promptunu ve görselini aç](Doctor/Screen/E17_Ilac_Yonetimi.md)

- [ ] Yeni kayıt formu açılmalı. İptal edilirse boş listeye tek dönüş yapılmalı.
  - AC-DR-E17-V05

- [ ] Düzenle aynı kaydı açmalı. Arşivle penceresinde Plan A yazmalı.
  - AC-DR-E17-V12

- [ ] Yenileme arşivlenen satırı geri getirmemeli. Yeni kayıt oluşturulabilmeli.
  - AC-DR-E17-V22

- [ ] Yeni plan D01, Düzenle D06, Arşivle D07 açar. Son kayıt arşivlenince ekleme düğmesi kalır. Hatada “Yüklenemedi. Tekrar dene” görünür.
  - AC-DR-E17-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DR-E17-Ölçü

### E18 · Hastanın yemek planı

[Ekran promptunu ve görselini aç](Doctor/Screen/E18_Yemek_Plani.md)

- [ ] Düzenle, Arşivle ve Yeni öğün görünmemeli.
  - AC-DR-E18-V16

- [ ] Ekleme, düzenleme, arşivleme ve tamamlanma kutusu yoktur. Güncelleme yalnız listeyi yeniden çeker. Boş liste ve erişim hatasını ayır.
  - AC-DR-E18-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DR-E18-Ölçü

### E22 · Onay İstekleri

[Ekran promptunu ve görselini aç](Doctor/Screen/E22_Onay_Istekleri.md)

- [ ] Çift dokunuşta tek istek gönderilmeli. Başarıdan sonra 19 numaralı görünüm oluşmalı.
  - AC-DR-E22-V03

- [ ] Onayla düğmesi kalmamalı. Panel sekmesi açıldığında 20 numaralı duruma geçilmeli.
  - AC-DR-E22-V19

- [ ] Aynı satıra hızlı çift dokunmada tek güncelleme bekle. Panele dönünce yeni hasta görünmeli. Yönetici uzman başvurusu akışını açma.
  - AC-DR-E22-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DR-E22-Ölçü

### E23 · Kayıtlı Hastalarım kartı

[Ekran promptunu ve görselini aç](Doctor/Screen/E23_Hasta_Karti.md)

- [ ] Zarf ve iki plan düğmesi aynı kişinin üç farklı görünümünü açmalı.
  - AC-DR-E23-V01

- [ ] İkinci kartın zarfı Yeni hasta konuşmasını açmalı.
  - AC-DR-E23-V20

- [ ] Zarf E31, ilk düğme E17, ikinci E18 açar. “Deneme” için 170 cm, 65 kg ve 01.01.2000 görülmeli. “Yeni hasta” kartında eksik alanlar boş etiket üretmemeli.
  - AC-DR-E23-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DR-E23-Ölçü

### E24 · Mesajlar

[Ekran promptunu ve görselini aç](Doctor/Screen/E24_Mesajlar.md)

- [ ] Her iki satır da aynı Deneme konuşmasını açmalı. Tek konuşma iki ayrı kişi gibi sayılmamalı.
  - AC-DR-E24-V17

- [ ] Satır ve Yanıtla aynı E31 konuşmasını açar. Gelen kayıt yoksa “Henüz mesaj yok.”. Yeni konuşma için üst kişi listesi erişilebilir kalır.
  - AC-DR-E24-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DR-E24-Ölçü

### E31 · Hastala konuşma

[Ekran promptunu ve görselini aç](Doctor/Screen/E31_Hasta_Sohbeti.md)

- [ ] Yerel saat sırası 15:59 ve 16:00 olmalı. Cihazın 12 saat biçiminde 3:59 PM ve 4:00 PM karşılıklarını kullan.
  - AC-DR-E31-V18

- [ ] Boş mesaj gönderme. Hata “Mesaj gönderilemedi. Tekrar dene.” taslağı korur. Açılan kişinin rozeti düşer. Geri aynı sekmeyi yeniler.
  - AC-DR-E31-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-DR-E31-Ölçü

## Hasta

### E04 · Hasta profil kartı • PatientDashboard

[Ekran promptunu ve görselini aç](Patient/Screen/E04_Hasta_Profil_Karti.md)

- [ ] Kart ve sağ simge aynı profil formunu açmalı.
  - AC-H-E04-V01

- [ ] Kart ve ikonla ayrı ayrı dene. İkisi de aynı kişiyi düzenlemeli. İptal sonrası ad aynı, başarılı kayıttan sonra güncel olmalı.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.
  - AC-H-E04-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-H-E04-Ölçü

### E05 · Profilimi düzenle • _PatientProfile

[Ekran promptunu ve görselini aç](Patient/Screen/E05_Hasta_Profili_Duzenle.md)

- [ ] Kaydırma sırasında Değişiklikleri kaydet erişilebilir kalmalı. Boş isteğe bağlı alanlarda örnek veri uydurulmamalı.
  - AC-H-E05-V02

- [ ] Çakışmada “Kullanıcı adı veya telefon zaten kayıtlı.” görünür. Girdiler kaybolmaz. Başarıda “Profil güncellendi.” görünür.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.
  - AC-H-E05-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-H-E05-Ölçü

### E06 · Bildirimler • showInbox

[Ekran promptunu ve görselini aç](Patient/Screen/E06_Bildirimler_Alt_Paneli.md)

- [ ] Paneli dışarı dokunarak kapatınca rozet kalmalı. Satır Test A konuşmasını açmalı.
  - AC-H-E06-V13

- [ ] İki farklı gönderende yalnız seçilen kişinin konuşması açılmalı. Paneli sürükleyip kapatmak mesajları okundu yapmamalı.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.
  - AC-H-E06-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-H-E06-Ölçü

### E07 · Hasta Portalı • PatientDashboard

[Ekran promptunu ve görselini aç](Patient/Screen/E07_Hasta_Portali.md)

- [ ] İlaç özeti haftalık ilaçlara, öğün özeti haftalık menüye geçmeli. Bekleyen uzmana mesaj başlatılmamalı.
  - AC-H-E07-V01

- [ ] “Özet yüklenemedi. Tekrar dene” ile yenile. Bir onaylı bir bekleyen uzmanla yalnız onaylı olana mesaj yazılabilir. E10 ve E11 mevcut sekmeler arasında değildir.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.
  - AC-H-E07-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-H-E07-Ölçü

### E08 · İlaçlarım • PatientSchedule

[Ekran promptunu ve görselini aç](Patient/Screen/E08_Ilaclarim.md)

- [ ] 0 / 1 ilerlemesinde kutu boş olmalı. İşaretleyince 15 numaralı duruma geçmeli.
  - AC-H-E08-V03

- [ ] Plan A tek satır kalmalı. İşaret kaldırılınca 03 numaralı duruma dönmeli.
  - AC-H-E08-V15

- [ ] İşaret kutusu gizlenmeli. Bugün eylemi 31 Aralık tarihine dönmeli.
  - AC-H-E08-V16

- [ ] Özette “Planlı ilaç yok.”. Tüm hafta boşsa “Doktorunuzun eklediği ilaçlar burada görünecek.”. Yalnız seçili gün boşsa “Planları görmek için noktalı bir gün seçin.”. Yazma hatasında önceki işareti koru.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.
  - AC-H-E08-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-H-E08-Ölçü

### E09 · Yemek Çizelgem • PatientSchedule

[Ekran promptunu ve görselini aç](Patient/Screen/E09_Yemek_Cizelgem.md)

- [ ] Yemekler sekmesi seçili kalmalı. Öğün değişince ilaç ilerlemesi etkilenmemeli.
  - AC-H-E09-V04

- [ ] Özette “Planlı öğün yok.”. Boş haftada “Diyetisyeninizin eklediği öğünler burada görünecek.”. Bu pazartesi işaretini sonraki pazartesiye taşıma.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.
  - AC-H-E09-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-H-E09-Ölçü

### E12 · Mesajlarım • PatientDashboard

[Ekran promptunu ve görselini aç](Patient/Screen/E12_Hasta_Mesaj_Listesi.md)

- [ ] Satıra dokunulduğunda Test A konuşması açılmalı. İkinci bir sohbet oluşmamalı.
  - AC-H-E12-V05

- [ ] Doktor onaylı, diyetisyen beklemede iken tek kart vardır. Onay değişip yenilenince ikinci kişi görünür. Gelen mesaj doğru rozeti artırır.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.
  - AC-H-E12-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-H-E12-Ölçü

### E13 · Oyun odası

[Ekran promptunu ve görselini aç](Patient/Screen/E13_Oyun_Lobisi.md)

- [ ] Boş kodda hata alanı görünmeli. Tek başıma çiz bağlantı beklemeden kelime seçimini açmalı.
  - AC-H-E13-V07

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-H-E13-Ölçü

### E14 · Tur geçmişi

[Ekran promptunu ve görselini aç](Patient/Screen/E14_Tur_Gecmisi.md)

- [ ] Bir satır ve +10 puan görünmeli. Paneli kapatınca ikinci tur korunmalı.
  - AC-H-E14-V11

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-H-E14-Ölçü

### E30 · E-postayı değiştir • AlertDialog

[Ekran promptunu ve görselini aç](Patient/Screen/E30_Eposta_Degistir.md)

- [ ] Vazgeç profil taslağını değiştirmeden pencereyi kapatmalı. Aynı adrese doğrulama başlatılmamalı.
  - AC-H-E30-V09

- [ ] Vazgeç ağ isteği oluşturmaz. Başarısız işlemde “E-posta değişikliği başlatılamadı. Tekrar deneyin.” mesajı görünür.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.
  - AC-H-E30-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-H-E30-Ölçü

### E31 · Uzmanla konuşma • PatientMessagesScreen

[Ekran promptunu ve görselini aç](Patient/Screen/E31_Uzmanla_Konusma.md)

- [ ] Gönderim sonrası son mesaj altta kalmalı. Diğer uzmanların mesajları bu listede görünmemeli.
  - AC-H-E31-V14

- [ ] “Henüz mesaj yok.” ve “Mesajlar alınamadı. Tekrar dene” farklıdır. Okuma yalnız görünür konuşmada gerçekleşir. Tekrar deneme ikinci balon üretmez.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.
  - AC-H-E31-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-H-E31-Ölçü

### E32 · GöktürkAI • GokturkChat

[Ekran promptunu ve görselini aç](Patient/Screen/E32_GokturkAI.md)

- [ ] Sohbetler arşivi açmalı. Klavye açıldığında soru alanı ve gönderme düğmesi birlikte görünmeli.
  - AC-H-E32-V06

- [ ] 300 karakteri aşınca “Sorunu 300 karaktere kısalt.”. Bağlantı hatası taslağı korur. Yeni sohbet eski kaydı silmez. Sohbetler E33 açar.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.
  - AC-H-E32-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-H-E32-Ölçü

### E33 · Sohbetler • _Archive

[Ekran promptunu ve görselini aç](Patient/Screen/E33_GokturkAI_Arsiv.md)

- [ ] Arşiv boşken favori grubu açılmamalı. Dolu arşivde sonuçsuz arama ayrı mesaj vermeli.
  - AC-H-E33-V10

- [ ] Boş arşiv “Henüz kaydedilmiş sohbet yok.”. Eşleşmeyen arama “Eşleşen sohbet yok.”. Silmeyi iptal etmek konuşmayı korur.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.
  - AC-H-E33-İşlev

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-H-E33-Ölçü

### E34 · Davet ve bekleme odası

[Ekran promptunu ve görselini aç](Patient/Screen/E34_Oyun_Davet.md)

- [ ] Yalnız Ada başlatabilmeli. Katılım kendiliğinden oyunu başlatmamalı. QR ile kopyalanan bağlantı aynı odaya gitmeli.
  - AC-H-E34-V17

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-H-E34-Ölçü

### E35 · Kelime seçimi

[Ekran promptunu ve görselini aç](Patient/Screen/E35_Oyun_Kelime_Secimi.md)

- [ ] İlk seçenek vurgulu olmalı. Seçimden önce süre azalmamalı. FIRÇA seçilince 12 numaralı durum açılmalı.
  - AC-H-E35-V08

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-H-E35-Ölçü

### E36 · Çizim ve tahmin

[Ekran promptunu ve görselini aç](Patient/Screen/E36_Oyun_Tuval.md)

- [ ] Çizerin tahmin kutusu olmamalı. Temizle eylemi tur süresini başa almamalı.
  - AC-H-E36-V12

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-H-E36-Ölçü

### E37 · Oyun sonu

[Ekran promptunu ve görselini aç](Patient/Screen/E37_Oyun_Sonuc.md)

- [ ] 6 tur • 50 takım puanı görünmeli. Yedinci tur başlamamalı. Ana menü lobiye dönmeli.
  - AC-H-E37-V18

- [ ] Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.
  - AC-H-E37-Ölçü
