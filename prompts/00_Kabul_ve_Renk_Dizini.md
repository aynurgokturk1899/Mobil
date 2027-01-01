# 177 kabul kriteri ve 131 renk kaydı

**[Yalnızca 177 kabul kriterini liste halinde aç](00_Kabul_Kriterleri.md)**

55 ekran belgesi ve 64 görsel tarandı. 177 kriter tanımlı. İşlev testleri bu taramada çalıştırılmadı. 131 renk kaydı kaynak PNG dosyalarıyla eşleşti. Aynı görselde aynı koordinatı paylaşan kayıtlar bir kez sayıldığında 118 farklı nokta var.

Dosya adına tıklayarak ilgili ekranı aç. VS Code’da Ctrl+G ile satır numarasına git. Satır numaraları bu sürüme aittir.

| Rol | Ekran | Görsel | Kriter | Renk kaydı | Farklı nokta |
|---|---:|---:|---:|---:|---:|
| [Diyetisyen](Dietitian/README.md) | 19 | 23 | 65 | 49 | 44 |
| [Doktor](Doctor/README.md) | 19 | 23 | 65 | 46 | 41 |
| [Hasta](Patient/README.md) | 17 | 18 | 47 | 36 | 33 |

[Görsel dizini](Ekran_Dizini.md) · [Ölçüm yöntemi](README.md)

## %85 hedefi nasıl ölçülür?

Her görsel için Quality belgesindeki beş kontrolü uygula. 64 × 5 = 320 kontrol içinde en az 273 geçiş gerekir. Aşağıdaki kriterler ve renkler bu kontrollerin dayanaklarıdır. Başka bir modelin ürettiği uygulamanın benzerliği henüz ölçülmedi.

## Diyetisyen • Kabul kriterleri

| Kaynak | Satır | Kimlik | Beklenen sonuç |
|---|---:|---|---|
| [D01_Yeni_Ogun](Dietitian/Screen/D01_Yeni_Ogun.md) | 45 | AC-DY-D01-V06 | Her gün seçili olmalı. Öneri metni kayıt değeri sayılmamalı. |
| [D01_Yeni_Ogun](Dietitian/Screen/D01_Yeni_Ogun.md) | 46 | AC-DY-D01-V11 | Kaydet tek öğün oluşturmalı. 12 numaralı görünümde her iki satır görünmeli. |
| [D01_Yeni_Ogun](Dietitian/Screen/D01_Yeni_Ogun.md) | 47 | AC-DY-D01-İşlev | Kaydederken “Kaydediliyor…” ve kilitli form. Başarıda E20'ye dön. Hata metni “Öğün kaydedilemedi. Bağlantınızı ve danışan onayını kontrol edin.”. Örnek yiyecek ipuçlarını gerçek kayıt olarak gönderme. |
| [D01_Yeni_Ogun](Dietitian/Screen/D01_Yeni_Ogun.md) | 48 | AC-DY-D01-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [D02_Gun](Dietitian/Screen/D02_Gun.md) | 37 | AC-DY-D02-V21 | Pazar sekizinci satır olmalı. Menü kapandığında alttaki girişler kaybolmamalı. |
| [D02_Gun](Dietitian/Screen/D02_Gun.md) | 38 | AC-DY-D02-İşlev | Pazar seçiminde kayıt alanı gün değeri 7 olmalı. Dışarı dokunup kapatmak önceki seçimi ve metinleri korur. |
| [D02_Gun](Dietitian/Screen/D02_Gun.md) | 39 | AC-DY-D02-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [D03_Ogun_Adi](Dietitian/Screen/D03_Ogun_Adi.md) | 37 | AC-DY-D03-V08 | Seçim yalnız öğün adını değiştirmeli. Porsiyon boş kalmalı. |
| [D03_Ogun_Adi](Dietitian/Screen/D03_Ogun_Adi.md) | 38 | AC-DY-D03-İşlev | Kahvaltı seçimi diğer alanları doldurmaz. Elle yazılabilmeli. Boş veya sadece boşlukla Kaydet işlemi D08 sonucunu verir. |
| [D03_Ogun_Adi](Dietitian/Screen/D03_Ogun_Adi.md) | 39 | AC-DY-D03-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [D04_Porsiyon](Dietitian/Screen/D04_Porsiyon.md) | 37 | AC-DY-D04-V09 | 1 porsiyon seçildiğinde Kahvaltı korunmalı ve menü kapanmalı. |
| [D04_Porsiyon](Dietitian/Screen/D04_Porsiyon.md) | 38 | AC-DY-D04-İşlev | 1 porsiyon seç. Ardından elle değiştir. Kaydedilen değer son yazılan metin olmalı. Boş porsiyon kabul edilmez. |
| [D04_Porsiyon](Dietitian/Screen/D04_Porsiyon.md) | 39 | AC-DY-D04-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [D05_Saat_Araligi](Dietitian/Screen/D05_Saat_Araligi.md) | 37 | AC-DY-D05-V10 | 07:00 – 09:00 seçimi diğer alanları değiştirmemeli. Alan temizlenebilmelidir. |
| [D05_Saat_Araligi](Dietitian/Screen/D05_Saat_Araligi.md) | 38 | AC-DY-D05-İşlev | Öneri veya yazılmış metin gönderilebilir. Boş bırakılırsa null yazılır ve E20'de saat satırı oluşmaz. |
| [D05_Saat_Araligi](Dietitian/Screen/D05_Saat_Araligi.md) | 39 | AC-DY-D05-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [D06_Ogun_Duzenle](Dietitian/Screen/D06_Ogun_Duzenle.md) | 37 | AC-DY-D06-V13 | Değişiklik aynı öğüne yazılmalı. Listeye dönünce tek kart olmalı. |
| [D06_Ogun_Duzenle](Dietitian/Screen/D06_Ogun_Duzenle.md) | 38 | AC-DY-D06-İşlev | Kaydet aynı id üzerinde güncelleme yapar. E20'de ikinci kart oluşmaz. Başkasının kaydında bu eylem sunulmaz. |
| [D06_Ogun_Duzenle](Dietitian/Screen/D06_Ogun_Duzenle.md) | 39 | AC-DY-D06-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [D07_Arsiv_Onayi](Dietitian/Screen/D07_Arsiv_Onayi.md) | 45 | AC-DY-D07-V14 | Vazgeç aynı kartı korumalı. Arşivle sonrası 22 numaralı görünüm açılmalı. |
| [D07_Arsiv_Onayi](Dietitian/Screen/D07_Arsiv_Onayi.md) | 46 | AC-DY-D07-V22 | Yenileme arşivlenen satırı geri getirmemeli. Yeni kayıt oluşturulabilmeli. |
| [D07_Arsiv_Onayi](Dietitian/Screen/D07_Arsiv_Onayi.md) | 47 | AC-DY-D07-İşlev | Onayda UTC archived_at gönder, geçmişi silme. Son aktif kayıt arşivlenince “Aktif plan yok.” görünür. |
| [D07_Arsiv_Onayi](Dietitian/Screen/D07_Arsiv_Onayi.md) | 48 | AC-DY-D07-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [D08_Form_Hatalari](Dietitian/Screen/D08_Form_Hatalari.md) | 45 | AC-DY-D08-V07 | İsteğe bağlı saat ve kalori hata almamalı. Alanların altındaki içerik aşağı kaymalı. |
| [D08_Form_Hatalari](Dietitian/Screen/D08_Form_Hatalari.md) | 46 | AC-DY-D08-V23 | Kaydetme engellenmeli. 0 girip tekrar denendiğinde kalori hatası kalkmalı. |
| [D08_Form_Hatalari](Dietitian/Screen/D08_Form_Hatalari.md) | 47 | AC-DY-D08-İşlev | −1 ile sunucu çağrısı olmamalı. 0 veya boş değer geçerli. Hatalı form kaydırılabilmeli, klavyede Kaydet erişilebilir olmalı. |
| [D08_Form_Hatalari](Dietitian/Screen/D08_Form_Hatalari.md) | 48 | AC-DY-D08-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E06_Bildirimler](Dietitian/Screen/E06_Bildirimler.md) | 37 | AC-DY-E06-V02 | Satır konuşmayı açmalı. Boşluğa dokunmak yalnız paneli kapatmalı. |
| [E06_Bildirimler](Dietitian/Screen/E06_Bildirimler.md) | 38 | AC-DY-E06-İşlev | Seçilen satır paneli kapatıp E31 açar. Paneli kapatmak mesajı okundu yapmaz. Bağlantı istekleri E22'ye aittir. |
| [E06_Bildirimler](Dietitian/Screen/E06_Bildirimler.md) | 39 | AC-DY-E06-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E16A_Yemekler](Dietitian/Screen/E16A_Yemekler.md) | 37 | AC-DY-E16A-V04 | Satır seçilen kişinin yönetilebilir planını açmalı. Geri dönüşte ilk plan sekmesi seçili kalmalı. |
| [E16A_Yemekler](Dietitian/Screen/E16A_Yemekler.md) | 38 | AC-DY-E16A-İşlev | Deneme satırına dokununca E20 açılır. Geri dönünce aynı sekme seçili kalır ve liste yenilenir. |
| [E16A_Yemekler](Dietitian/Screen/E16A_Yemekler.md) | 39 | AC-DY-E16A-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E16B_Ilaclar](Dietitian/Screen/E16B_Ilaclar.md) | 37 | AC-DY-E16B-V15 | Deneme seçilince 16 numaralı ayrıntı açılmalı. Geri dönünce ikinci plan sekmesi korunmalı. |
| [E16B_Ilaclar](Dietitian/Screen/E16B_Ilaclar.md) | 38 | AC-DY-E16B-İşlev | Satır page 3 olarak E21 açar. Yemek formuna geçmez. Geri dönünce İlaçlar seçili kalır. |
| [E16B_Ilaclar](Dietitian/Screen/E16B_Ilaclar.md) | 39 | AC-DY-E16B-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E19_Panel](Dietitian/Screen/E19_Panel.md) | 45 | AC-DY-E19-V01 | İlk listede tek kişi olmalı. İki sayaç kendi sekmelerini açmalı. Kartın zarfı Deneme konuşmasına gitmeli. |
| [E19_Panel](Dietitian/Screen/E19_Panel.md) | 46 | AC-DY-E19-V20 | Kişi sayısı 2 olmalı. Yenilemede ikinci kart çoğalmamalı. Her zarf kendi kişisine ait konuşmayı açmalı. |
| [E19_Panel](Dietitian/Screen/E19_Panel.md) | 47 | AC-DY-E19-İşlev | Onay Bekleyenler E22, Hasta Mesajları E24, zil E06 açar. Yenile sekmeyi değiştirmez. Onay sonrası 0 yeni istek ve 2 danışan görünür. Gelen kutusu okunsa da mesaj sayısı 1 kalabilir. |
| [E19_Panel](Dietitian/Screen/E19_Panel.md) | 48 | AC-DY-E19-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E19A_Sayaclar](Dietitian/Screen/E19A_Sayaclar.md) | 37 | AC-DY-E19A-V01 | Sol kart Onaylar, sağ kart Mesajlar sekmesini açmalı. |
| [E19A_Sayaclar](Dietitian/Screen/E19A_Sayaclar.md) | 38 | AC-DY-E19A-İşlev | Kartın tamamına InkWell uygula. Sol tab 1, sağ tab 4 açar. Rozet sayısını toplam mesaj sayısı yerine kullanma. |
| [E19A_Sayaclar](Dietitian/Screen/E19A_Sayaclar.md) | 39 | AC-DY-E19A-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E20_Yemek_Cizelgesi](Dietitian/Screen/E20_Yemek_Cizelgesi.md) | 53 | AC-DY-E20-V05 | Yeni kayıt formu açılmalı. İptal edilirse boş listeye tek dönüş yapılmalı. |
| [E20_Yemek_Cizelgesi](Dietitian/Screen/E20_Yemek_Cizelgesi.md) | 54 | AC-DY-E20-V12 | Düzenle dolu formu açmalı. Arşivle onayı Kahvaltı adını taşımalı. |
| [E20_Yemek_Cizelgesi](Dietitian/Screen/E20_Yemek_Cizelgesi.md) | 55 | AC-DY-E20-V22 | Yenileme arşivlenen satırı geri getirmemeli. Yeni kayıt oluşturulabilmeli. |
| [E20_Yemek_Cizelgesi](Dietitian/Screen/E20_Yemek_Cizelgesi.md) | 56 | AC-DY-E20-İşlev | Yeni öğün D01, Düzenle D06, Arşivle D07 açar. Arşiv sonrası son satır kaybolmalı, Yeni öğün görünmeye devam etmeli. Hata ve boş durumu ayır. |
| [E20_Yemek_Cizelgesi](Dietitian/Screen/E20_Yemek_Cizelgesi.md) | 57 | AC-DY-E20-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E21_Ilac_Plani](Dietitian/Screen/E21_Ilac_Plani.md) | 37 | AC-DY-E21-V16 | Düzenle, Arşivle ve Yeni plan olmamalı. |
| [E21_Ilac_Plani](Dietitian/Screen/E21_Ilac_Plani.md) | 38 | AC-DY-E21-İşlev | Düzenle, arşivle, alındı veya kaydet işlemi sunulmaz. Boş ve hata görünümleri E20 ile aynıdır. |
| [E21_Ilac_Plani](Dietitian/Screen/E21_Ilac_Plani.md) | 39 | AC-DY-E21-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E22_Onay_Istekleri](Dietitian/Screen/E22_Onay_Istekleri.md) | 45 | AC-DY-E22-V03 | Çift dokunuşta tek istek gönderilmeli. Başarıdan sonra 19 numaralı görünüm oluşmalı. |
| [E22_Onay_Istekleri](Dietitian/Screen/E22_Onay_Istekleri.md) | 46 | AC-DY-E22-V19 | Onayla düğmesi kalmamalı. Panel sekmesi açıldığında 20 numaralı duruma geçilmeli. |
| [E22_Onay_Istekleri](Dietitian/Screen/E22_Onay_Istekleri.md) | 47 | AC-DY-E22-İşlev | Aynı satıra hızlı çift dokunmada tek güncelleme bekle. Ana Sayfa'ya dönünce yeni danışan görünmeli. Yönetici uzman başvurusu akışını açma. |
| [E22_Onay_Istekleri](Dietitian/Screen/E22_Onay_Istekleri.md) | 48 | AC-DY-E22-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E23_Danisan_Karti](Dietitian/Screen/E23_Danisan_Karti.md) | 45 | AC-DY-E23-V01 | Zarf ve iki plan düğmesi aynı kişinin üç farklı görünümünü açmalı. |
| [E23_Danisan_Karti](Dietitian/Screen/E23_Danisan_Karti.md) | 46 | AC-DY-E23-V20 | İkinci kartın zarfı Yeni hasta konuşmasını açmalı. |
| [E23_Danisan_Karti](Dietitian/Screen/E23_Danisan_Karti.md) | 47 | AC-DY-E23-İşlev | Zarf E31, ilk düğme E20, ikinci E21 açar. “Deneme” için 170 cm, 65 kg ve 01.01.2000 görülmeli. “Yeni hasta” kartında eksik alanlar boş etiket üretmemeli. |
| [E23_Danisan_Karti](Dietitian/Screen/E23_Danisan_Karti.md) | 48 | AC-DY-E23-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E24_Mesajlar](Dietitian/Screen/E24_Mesajlar.md) | 37 | AC-DY-E24-V17 | Her iki satır da aynı Deneme konuşmasını açmalı. Tek konuşma iki ayrı kişi gibi sayılmamalı. |
| [E24_Mesajlar](Dietitian/Screen/E24_Mesajlar.md) | 38 | AC-DY-E24-İşlev | Satır ve Yanıtla aynı E31 konuşmasını açar. Gelen kayıt yoksa “Henüz mesaj yok.”. Yeni konuşma için üst kişi listesi erişilebilir kalır. |
| [E24_Mesajlar](Dietitian/Screen/E24_Mesajlar.md) | 39 | AC-DY-E24-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E31_Danisan_Sohbeti](Dietitian/Screen/E31_Danisan_Sohbeti.md) | 37 | AC-DY-E31-V18 | Yerel saat sırası 15:59 ve 16:00 olmalı. Cihazın 12 saat biçiminde 3:59 PM ve 4:00 PM karşılıklarını kullan. |
| [E31_Danisan_Sohbeti](Dietitian/Screen/E31_Danisan_Sohbeti.md) | 38 | AC-DY-E31-İşlev | Boş mesaj gönderme. Hata “Mesaj gönderilemedi. Tekrar dene.” taslağı korur. Açılan kişinin rozeti düşer. Geri aynı sekmeyi yeniler. |
| [E31_Danisan_Sohbeti](Dietitian/Screen/E31_Danisan_Sohbeti.md) | 39 | AC-DY-E31-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |

## Diyetisyen • Renk kontrolleri

| Kaynak | Satır | Görsel | X | Y | PNG ile eşleşen renk |
|---|---:|---|---:|---:|---|
| [D01_Yeni_Ogun](Dietitian/Screen/D01_Yeni_Ogun.md) | 31 | [06_Yeni_Ogun.png](Dietitian/Visual/06_Yeni_Ogun.png) | 12 | 15 | #14532D |
| [D01_Yeni_Ogun](Dietitian/Screen/D01_Yeni_Ogun.md) | 31 | [06_Yeni_Ogun.png](Dietitian/Visual/06_Yeni_Ogun.png) | 34 | 101 | #F4FBF8 |
| [D01_Yeni_Ogun](Dietitian/Screen/D01_Yeni_Ogun.md) | 39 | [11_Dolu_Form.png](Dietitian/Visual/11_Dolu_Form.png) | 12 | 15 | #14532D |
| [D01_Yeni_Ogun](Dietitian/Screen/D01_Yeni_Ogun.md) | 39 | [11_Dolu_Form.png](Dietitian/Visual/11_Dolu_Form.png) | 35 | 740 | #087D49 |
| [D02_Gun](Dietitian/Screen/D02_Gun.md) | 31 | [21_Gun.png](Dietitian/Visual/21_Gun.png) | 12 | 14 | #14532D |
| [D02_Gun](Dietitian/Screen/D02_Gun.md) | 31 | [21_Gun.png](Dietitian/Visual/21_Gun.png) | 318 | 163 | #D6DCDA |
| [D03_Ogun_Adi](Dietitian/Screen/D03_Ogun_Adi.md) | 31 | [08_Ogun_Adi.png](Dietitian/Visual/08_Ogun_Adi.png) | 12 | 14 | #14532D |
| [D03_Ogun_Adi](Dietitian/Screen/D03_Ogun_Adi.md) | 31 | [08_Ogun_Adi.png](Dietitian/Visual/08_Ogun_Adi.png) | 320 | 210 | #E9EFED |
| [D04_Porsiyon](Dietitian/Screen/D04_Porsiyon.md) | 31 | [09_Porsiyon.png](Dietitian/Visual/09_Porsiyon.png) | 12 | 14 | #14532D |
| [D04_Porsiyon](Dietitian/Screen/D04_Porsiyon.md) | 31 | [09_Porsiyon.png](Dietitian/Visual/09_Porsiyon.png) | 310 | 280 | #E9EFED |
| [D05_Saat_Araligi](Dietitian/Screen/D05_Saat_Araligi.md) | 31 | [10_Saat.png](Dietitian/Visual/10_Saat.png) | 12 | 14 | #14532D |
| [D05_Saat_Araligi](Dietitian/Screen/D05_Saat_Araligi.md) | 31 | [10_Saat.png](Dietitian/Visual/10_Saat.png) | 310 | 370 | #E9EFED |
| [D06_Ogun_Duzenle](Dietitian/Screen/D06_Ogun_Duzenle.md) | 31 | [13_Duzenle.png](Dietitian/Visual/13_Duzenle.png) | 12 | 14 | #14532D |
| [D06_Ogun_Duzenle](Dietitian/Screen/D06_Ogun_Duzenle.md) | 31 | [13_Duzenle.png](Dietitian/Visual/13_Duzenle.png) | 30 | 740 | #087D49 |
| [D07_Arsiv_Onayi](Dietitian/Screen/D07_Arsiv_Onayi.md) | 31 | [14_Arsivle.png](Dietitian/Visual/14_Arsivle.png) | 68 | 425 | #E3EAE7 |
| [D07_Arsiv_Onayi](Dietitian/Screen/D07_Arsiv_Onayi.md) | 31 | [14_Arsivle.png](Dietitian/Visual/14_Arsivle.png) | 14 | 350 | #A6AAA8 |
| [D07_Arsiv_Onayi](Dietitian/Screen/D07_Arsiv_Onayi.md) | 39 | [22_Arsiv_Sonrasi.png](Dietitian/Visual/22_Arsiv_Sonrasi.png) | 10 | 310 | #F4FBF8 |
| [D07_Arsiv_Onayi](Dietitian/Screen/D07_Arsiv_Onayi.md) | 39 | [22_Arsiv_Sonrasi.png](Dietitian/Visual/22_Arsiv_Sonrasi.png) | 280 | 70 | #006A61 |
| [D08_Form_Hatalari](Dietitian/Screen/D08_Form_Hatalari.md) | 31 | [07_Zorunlu_Alanlar.png](Dietitian/Visual/07_Zorunlu_Alanlar.png) | 12 | 14 | #14532D |
| [D08_Form_Hatalari](Dietitian/Screen/D08_Form_Hatalari.md) | 31 | [07_Zorunlu_Alanlar.png](Dietitian/Visual/07_Zorunlu_Alanlar.png) | 30 | 194 | #F4FBF8 |
| [D08_Form_Hatalari](Dietitian/Screen/D08_Form_Hatalari.md) | 39 | [23_Kalori_Hatasi.png](Dietitian/Visual/23_Kalori_Hatasi.png) | 12 | 14 | #14532D |
| [D08_Form_Hatalari](Dietitian/Screen/D08_Form_Hatalari.md) | 39 | [23_Kalori_Hatasi.png](Dietitian/Visual/23_Kalori_Hatasi.png) | 35 | 770 | #087D49 |
| [E06_Bildirimler](Dietitian/Screen/E06_Bildirimler.md) | 31 | [02_Bildirimler.png](Dietitian/Visual/02_Bildirimler.png) | 20 | 700 | #EFF5F2 |
| [E16A_Yemekler](Dietitian/Screen/E16A_Yemekler.md) | 31 | [04_Yemekler.png](Dietitian/Visual/04_Yemekler.png) | 12 | 14 | #14532D |
| [E16A_Yemekler](Dietitian/Screen/E16A_Yemekler.md) | 31 | [04_Yemekler.png](Dietitian/Visual/04_Yemekler.png) | 285 | 155 | #FFFFFF |
| [E16B_Ilaclar](Dietitian/Screen/E16B_Ilaclar.md) | 31 | [15_Ilaclar.png](Dietitian/Visual/15_Ilaclar.png) | 15 | 18 | #14532D |
| [E16B_Ilaclar](Dietitian/Screen/E16B_Ilaclar.md) | 31 | [15_Ilaclar.png](Dietitian/Visual/15_Ilaclar.png) | 285 | 155 | #FFFFFF |
| [E19_Panel](Dietitian/Screen/E19_Panel.md) | 31 | [01_Panel.png](Dietitian/Visual/01_Panel.png) | 12 | 12 | #14532D |
| [E19_Panel](Dietitian/Screen/E19_Panel.md) | 39 | [20_Onay_Sonrasi.png](Dietitian/Visual/20_Onay_Sonrasi.png) | 12 | 14 | #14532D |
| [E19A_Sayaclar](Dietitian/Screen/E19A_Sayaclar.md) | 31 | [01_Panel.png](Dietitian/Visual/01_Panel.png) | 12 | 12 | #14532D |
| [E20_Yemek_Cizelgesi](Dietitian/Screen/E20_Yemek_Cizelgesi.md) | 31 | [05_Bos_Cizelge.png](Dietitian/Visual/05_Bos_Cizelge.png) | 10 | 310 | #F4FBF8 |
| [E20_Yemek_Cizelgesi](Dietitian/Screen/E20_Yemek_Cizelgesi.md) | 31 | [05_Bos_Cizelge.png](Dietitian/Visual/05_Bos_Cizelge.png) | 280 | 70 | #006A61 |
| [E20_Yemek_Cizelgesi](Dietitian/Screen/E20_Yemek_Cizelgesi.md) | 39 | [12_Cizelge.png](Dietitian/Visual/12_Cizelge.png) | 10 | 330 | #F4FBF8 |
| [E20_Yemek_Cizelgesi](Dietitian/Screen/E20_Yemek_Cizelgesi.md) | 39 | [12_Cizelge.png](Dietitian/Visual/12_Cizelge.png) | 295 | 175 | #EFF5F2 |
| [E20_Yemek_Cizelgesi](Dietitian/Screen/E20_Yemek_Cizelgesi.md) | 47 | [22_Arsiv_Sonrasi.png](Dietitian/Visual/22_Arsiv_Sonrasi.png) | 10 | 310 | #F4FBF8 |
| [E20_Yemek_Cizelgesi](Dietitian/Screen/E20_Yemek_Cizelgesi.md) | 47 | [22_Arsiv_Sonrasi.png](Dietitian/Visual/22_Arsiv_Sonrasi.png) | 280 | 70 | #006A61 |
| [E21_Ilac_Plani](Dietitian/Screen/E21_Ilac_Plani.md) | 31 | [16_Ilac_Plani.png](Dietitian/Visual/16_Ilac_Plani.png) | 10 | 330 | #F4FBF8 |
| [E21_Ilac_Plani](Dietitian/Screen/E21_Ilac_Plani.md) | 31 | [16_Ilac_Plani.png](Dietitian/Visual/16_Ilac_Plani.png) | 315 | 143 | #EFF5F2 |
| [E22_Onay_Istekleri](Dietitian/Screen/E22_Onay_Istekleri.md) | 31 | [03_Onaylar.png](Dietitian/Visual/03_Onaylar.png) | 15 | 15 | #14532D |
| [E22_Onay_Istekleri](Dietitian/Screen/E22_Onay_Istekleri.md) | 31 | [03_Onaylar.png](Dietitian/Visual/03_Onaylar.png) | 22 | 164 | #FFFFFF |
| [E22_Onay_Istekleri](Dietitian/Screen/E22_Onay_Istekleri.md) | 39 | [19_Bos_Onaylar.png](Dietitian/Visual/19_Bos_Onaylar.png) | 12 | 18 | #14532D |
| [E22_Onay_Istekleri](Dietitian/Screen/E22_Onay_Istekleri.md) | 39 | [19_Bos_Onaylar.png](Dietitian/Visual/19_Bos_Onaylar.png) | 33 | 180 | #FFFFFF |
| [E23_Danisan_Karti](Dietitian/Screen/E23_Danisan_Karti.md) | 31 | [01_Panel.png](Dietitian/Visual/01_Panel.png) | 12 | 12 | #14532D |
| [E23_Danisan_Karti](Dietitian/Screen/E23_Danisan_Karti.md) | 39 | [20_Onay_Sonrasi.png](Dietitian/Visual/20_Onay_Sonrasi.png) | 12 | 14 | #14532D |
| [E24_Mesajlar](Dietitian/Screen/E24_Mesajlar.md) | 31 | [17_Mesajlar.png](Dietitian/Visual/17_Mesajlar.png) | 12 | 10 | #14532D |
| [E24_Mesajlar](Dietitian/Screen/E24_Mesajlar.md) | 31 | [17_Mesajlar.png](Dietitian/Visual/17_Mesajlar.png) | 285 | 164 | #FFFFFF |
| [E31_Danisan_Sohbeti](Dietitian/Screen/E31_Danisan_Sohbeti.md) | 31 | [18_Sohbet.png](Dietitian/Visual/18_Sohbet.png) | 155 | 15 | #1658AC |
| [E31_Danisan_Sohbeti](Dietitian/Screen/E31_Danisan_Sohbeti.md) | 31 | [18_Sohbet.png](Dietitian/Visual/18_Sohbet.png) | 25 | 310 | #EFF4FB |
| [E31_Danisan_Sohbeti](Dietitian/Screen/E31_Danisan_Sohbeti.md) | 31 | [18_Sohbet.png](Dietitian/Visual/18_Sohbet.png) | 10 | 820 | #FFFFFF |

## Doktor • Kabul kriterleri

| Kaynak | Satır | Kimlik | Beklenen sonuç |
|---|---:|---|---|
| [D01_Yeni_Ilac_Plani](Doctor/Screen/D01_Yeni_Ilac_Plani.md) | 45 | AC-DR-D01-V06 | Bitiş tarihi seç eylemi ve Kaydet görünmeli. Boş bırakılan bitiş bugüne dönüşmemeli. |
| [D01_Yeni_Ilac_Plani](Doctor/Screen/D01_Yeni_Ilac_Plani.md) | 46 | AC-DR-D01-V11 | Kaydet sonrasında tek Plan A kartı görünmeli. |
| [D01_Yeni_Ilac_Plani](Doctor/Screen/D01_Yeni_Ilac_Plani.md) | 47 | AC-DR-D01-İşlev | Kaydederken “Kaydediliyor…” ve kapalı düğme. Başarıda E17 yenilenir. Hata “Plan kaydedilemedi. Bağlantıyı ve hasta onayını kontrol edin.”. Değerler korunmalı. |
| [D01_Yeni_Ilac_Plani](Doctor/Screen/D01_Yeni_Ilac_Plani.md) | 48 | AC-DR-D01-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [D02_Gun](Doctor/Screen/D02_Gun.md) | 37 | AC-DR-D02-V08 | Menü kapanınca sadece seçilen gün değişmeli. Dışarı dokunmak ilk seçimi korumalı. |
| [D02_Gun](Doctor/Screen/D02_Gun.md) | 38 | AC-DR-D02-İşlev | Pazar seçilirse gün değeri 7. Menü dışına dokunmak gün ve diğer alanları değiştirmez. |
| [D02_Gun](Doctor/Screen/D02_Gun.md) | 39 | AC-DR-D02-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [D03_Saat](Doctor/Screen/D03_Saat.md) | 37 | AC-DR-D03-V09 | Onaylandığında formdaki saat 09:00 olmalı. İptal değeri korumalı. |
| [D03_Saat](Doctor/Screen/D03_Saat.md) | 38 | AC-DR-D03-İşlev | İptal önceki saati korur. Örnek 9:05 seçimi 09:05 görünmeli. Başka form alanına yazma. |
| [D03_Saat](Doctor/Screen/D03_Saat.md) | 39 | AC-DR-D03-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [D04_Baslangic](Doctor/Screen/D04_Baslangic.md) | 37 | AC-DR-D04-V10 | Seçim başlangıç alanına 31.12.2026 olarak dönmeli. Bitiş boş kalmalı. |
| [D04_Baslangic](Doctor/Screen/D04_Baslangic.md) | 38 | AC-DR-D04-İşlev | Seçim 31.12.2026 ise start_date 2026-12-31 olmalı. İptal tarihi değiştirmez. Tarih değişikliği mevcut bitişi otomatik silmez. |
| [D04_Baslangic](Doctor/Screen/D04_Baslangic.md) | 39 | AC-DR-D04-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [D05_Bitis](Doctor/Screen/D05_Bitis.md) | 37 | AC-DR-D05-V21 | 15 Aralık seçilip kaydedilince 23 numaralı hata durumu oluşmalı. |
| [D05_Bitis](Doctor/Screen/D05_Bitis.md) | 38 | AC-DR-D05-İşlev | Başlangıçla aynı gün kabul edilir. Daha erken tarih seçilebilse de kaydetme anında D08 görünür. İptal diğer alanları etkilemez. |
| [D05_Bitis](Doctor/Screen/D05_Bitis.md) | 39 | AC-DR-D05-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [D06_Ilac_Duzenle](Doctor/Screen/D06_Ilac_Duzenle.md) | 37 | AC-DR-D06-V13 | Bir alanı değiştirip kaydedince tek kart güncellenmeli. |
| [D06_Ilac_Duzenle](Doctor/Screen/D06_Ilac_Duzenle.md) | 38 | AC-DR-D06-İşlev | Kaydet aynı id için güncelleme yapmalı. E17'de ikinci kart oluşmamalı. Diğer doktorun planı için Düzenle sunulmaz. |
| [D06_Ilac_Duzenle](Doctor/Screen/D06_Ilac_Duzenle.md) | 39 | AC-DR-D06-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [D07_Arsiv](Doctor/Screen/D07_Arsiv.md) | 45 | AC-DR-D07-V14 | Vazgeç aynı kartı korumalı. Arşivle sonrası 22 numaralı görünüm açılmalı. |
| [D07_Arsiv](Doctor/Screen/D07_Arsiv.md) | 46 | AC-DR-D07-V22 | Yenileme arşivlenen satırı geri getirmemeli. Yeni kayıt oluşturulabilmeli. |
| [D07_Arsiv](Doctor/Screen/D07_Arsiv.md) | 47 | AC-DR-D07-İşlev | Onayda archived_at UTC damgası gönder. Plan aktif listeden kaybolur. Geçmiş kullanım kayıtları korunur. Son plan kalktıysa “Aktif plan yok.” görünür. |
| [D07_Arsiv](Doctor/Screen/D07_Arsiv.md) | 48 | AC-DR-D07-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [D08_Form_Hatalari](Doctor/Screen/D08_Form_Hatalari.md) | 45 | AC-DR-D08-V07 | Açıklama hata almamalı. Saat ve tarih korunmalı. |
| [D08_Form_Hatalari](Doctor/Screen/D08_Form_Hatalari.md) | 46 | AC-DR-D08-V23 | Yazma yapılmamalı. Bitişi temizlemek diğer alanları korumalı. |
| [D08_Form_Hatalari](Doctor/Screen/D08_Form_Hatalari.md) | 47 | AC-DR-D08-İşlev | Hatalı girişte repository çağrısı yapılmaz. Hatalı bitişi temizleyip kaydetmek mümkün olmalı. Yazılan ad, doz ve açıklama silinmemeli. |
| [D08_Form_Hatalari](Doctor/Screen/D08_Form_Hatalari.md) | 48 | AC-DR-D08-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E06_Bildirimler](Doctor/Screen/E06_Bildirimler.md) | 37 | AC-DR-E06-V02 | Satır konuşmayı açmalı. Boşluğa dokunmak yalnız paneli kapatmalı. |
| [E06_Bildirimler](Doctor/Screen/E06_Bildirimler.md) | 38 | AC-DR-E06-İşlev | Seçilen satır paneli kapatıp E31 açar. Paneli kapatmak mesajı okundu yapmaz. Bağlantı istekleri E22'ye aittir. |
| [E06_Bildirimler](Doctor/Screen/E06_Bildirimler.md) | 39 | AC-DR-E06-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E15_Panel](Doctor/Screen/E15_Panel.md) | 45 | AC-DR-E15-V01 | İlk listede tek kişi olmalı. İki sayaç kendi sekmelerini açmalı. Kartın zarfı Deneme konuşmasına gitmeli. |
| [E15_Panel](Doctor/Screen/E15_Panel.md) | 46 | AC-DR-E15-V20 | Kişi sayısı 2 olmalı. Yenilemede ikinci kart çoğalmamalı. Her zarf kendi kişisine ait konuşmayı açmalı. |
| [E15_Panel](Doctor/Screen/E15_Panel.md) | 47 | AC-DR-E15-İşlev | Onay Bekleyenler E22, Hasta Mesajları E24, zil E06 açar. Yenile sekmeyi değiştirmez. Onay sonrası 0 yeni istek ve 2 hasta görünür. Gelen kutusu okunsa da mesaj sayısı 1 kalabilir. |
| [E15_Panel](Doctor/Screen/E15_Panel.md) | 48 | AC-DR-E15-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E15A_Sayaclar](Doctor/Screen/E15A_Sayaclar.md) | 37 | AC-DR-E15A-V01 | Sol kart Onaylar, sağ kart Mesajlar sekmesini açmalı. |
| [E15A_Sayaclar](Doctor/Screen/E15A_Sayaclar.md) | 38 | AC-DR-E15A-İşlev | Kartın tamamına InkWell uygula. Sol tab 1, sağ tab 4 açar. Rozet sayısını toplam mesaj sayısı yerine kullanma. |
| [E15A_Sayaclar](Doctor/Screen/E15A_Sayaclar.md) | 39 | AC-DR-E15A-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E16A_Ilaclar](Doctor/Screen/E16A_Ilaclar.md) | 37 | AC-DR-E16A-V04 | Satır seçilen kişinin yönetilebilir planını açmalı. Geri dönüşte ilk plan sekmesi seçili kalmalı. |
| [E16A_Ilaclar](Doctor/Screen/E16A_Ilaclar.md) | 38 | AC-DR-E16A-İşlev | Deneme satırı E17 açar. Geri dönünce İlaçlar seçili kalır. Bekleyen kişi onaylanana kadar görünmemeli. |
| [E16A_Ilaclar](Doctor/Screen/E16A_Ilaclar.md) | 39 | AC-DR-E16A-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E16B_Yemekler](Doctor/Screen/E16B_Yemekler.md) | 37 | AC-DR-E16B-V15 | Deneme seçilince 16 numaralı ayrıntı açılmalı. Geri dönünce ikinci plan sekmesi korunmalı. |
| [E16B_Yemekler](Doctor/Screen/E16B_Yemekler.md) | 38 | AC-DR-E16B-İşlev | Hasta seçimi page 3 ile E18 açar. Geri dönünce Yemekler seçili kalır. |
| [E16B_Yemekler](Doctor/Screen/E16B_Yemekler.md) | 39 | AC-DR-E16B-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E17_Ilac_Yonetimi](Doctor/Screen/E17_Ilac_Yonetimi.md) | 53 | AC-DR-E17-V05 | Yeni kayıt formu açılmalı. İptal edilirse boş listeye tek dönüş yapılmalı. |
| [E17_Ilac_Yonetimi](Doctor/Screen/E17_Ilac_Yonetimi.md) | 54 | AC-DR-E17-V12 | Düzenle aynı kaydı açmalı. Arşivle penceresinde Plan A yazmalı. |
| [E17_Ilac_Yonetimi](Doctor/Screen/E17_Ilac_Yonetimi.md) | 55 | AC-DR-E17-V22 | Yenileme arşivlenen satırı geri getirmemeli. Yeni kayıt oluşturulabilmeli. |
| [E17_Ilac_Yonetimi](Doctor/Screen/E17_Ilac_Yonetimi.md) | 56 | AC-DR-E17-İşlev | Yeni plan D01, Düzenle D06, Arşivle D07 açar. Son kayıt arşivlenince ekleme düğmesi kalır. Hatada “Yüklenemedi. Tekrar dene” görünür. |
| [E17_Ilac_Yonetimi](Doctor/Screen/E17_Ilac_Yonetimi.md) | 57 | AC-DR-E17-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E18_Yemek_Plani](Doctor/Screen/E18_Yemek_Plani.md) | 37 | AC-DR-E18-V16 | Düzenle, Arşivle ve Yeni öğün görünmemeli. |
| [E18_Yemek_Plani](Doctor/Screen/E18_Yemek_Plani.md) | 38 | AC-DR-E18-İşlev | Ekleme, düzenleme, arşivleme ve tamamlanma kutusu yoktur. Güncelleme yalnız listeyi yeniden çeker. Boş liste ve erişim hatasını ayır. |
| [E18_Yemek_Plani](Doctor/Screen/E18_Yemek_Plani.md) | 39 | AC-DR-E18-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E22_Onay_Istekleri](Doctor/Screen/E22_Onay_Istekleri.md) | 45 | AC-DR-E22-V03 | Çift dokunuşta tek istek gönderilmeli. Başarıdan sonra 19 numaralı görünüm oluşmalı. |
| [E22_Onay_Istekleri](Doctor/Screen/E22_Onay_Istekleri.md) | 46 | AC-DR-E22-V19 | Onayla düğmesi kalmamalı. Panel sekmesi açıldığında 20 numaralı duruma geçilmeli. |
| [E22_Onay_Istekleri](Doctor/Screen/E22_Onay_Istekleri.md) | 47 | AC-DR-E22-İşlev | Aynı satıra hızlı çift dokunmada tek güncelleme bekle. Panele dönünce yeni hasta görünmeli. Yönetici uzman başvurusu akışını açma. |
| [E22_Onay_Istekleri](Doctor/Screen/E22_Onay_Istekleri.md) | 48 | AC-DR-E22-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E23_Hasta_Karti](Doctor/Screen/E23_Hasta_Karti.md) | 45 | AC-DR-E23-V01 | Zarf ve iki plan düğmesi aynı kişinin üç farklı görünümünü açmalı. |
| [E23_Hasta_Karti](Doctor/Screen/E23_Hasta_Karti.md) | 46 | AC-DR-E23-V20 | İkinci kartın zarfı Yeni hasta konuşmasını açmalı. |
| [E23_Hasta_Karti](Doctor/Screen/E23_Hasta_Karti.md) | 47 | AC-DR-E23-İşlev | Zarf E31, ilk düğme E17, ikinci E18 açar. “Deneme” için 170 cm, 65 kg ve 01.01.2000 görülmeli. “Yeni hasta” kartında eksik alanlar boş etiket üretmemeli. |
| [E23_Hasta_Karti](Doctor/Screen/E23_Hasta_Karti.md) | 48 | AC-DR-E23-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E24_Mesajlar](Doctor/Screen/E24_Mesajlar.md) | 37 | AC-DR-E24-V17 | Her iki satır da aynı Deneme konuşmasını açmalı. Tek konuşma iki ayrı kişi gibi sayılmamalı. |
| [E24_Mesajlar](Doctor/Screen/E24_Mesajlar.md) | 38 | AC-DR-E24-İşlev | Satır ve Yanıtla aynı E31 konuşmasını açar. Gelen kayıt yoksa “Henüz mesaj yok.”. Yeni konuşma için üst kişi listesi erişilebilir kalır. |
| [E24_Mesajlar](Doctor/Screen/E24_Mesajlar.md) | 39 | AC-DR-E24-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E31_Hasta_Sohbeti](Doctor/Screen/E31_Hasta_Sohbeti.md) | 37 | AC-DR-E31-V18 | Yerel saat sırası 15:59 ve 16:00 olmalı. Cihazın 12 saat biçiminde 3:59 PM ve 4:00 PM karşılıklarını kullan. |
| [E31_Hasta_Sohbeti](Doctor/Screen/E31_Hasta_Sohbeti.md) | 38 | AC-DR-E31-İşlev | Boş mesaj gönderme. Hata “Mesaj gönderilemedi. Tekrar dene.” taslağı korur. Açılan kişinin rozeti düşer. Geri aynı sekmeyi yeniler. |
| [E31_Hasta_Sohbeti](Doctor/Screen/E31_Hasta_Sohbeti.md) | 39 | AC-DR-E31-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |

## Doktor • Renk kontrolleri

| Kaynak | Satır | Görsel | X | Y | PNG ile eşleşen renk |
|---|---:|---|---:|---:|---|
| [D01_Yeni_Ilac_Plani](Doctor/Screen/D01_Yeni_Ilac_Plani.md) | 31 | [06_Yeni_Plan.png](Doctor/Visual/06_Yeni_Plan.png) | 10 | 340 | #F4FBF8 |
| [D01_Yeni_Ilac_Plani](Doctor/Screen/D01_Yeni_Ilac_Plani.md) | 31 | [06_Yeni_Plan.png](Doctor/Visual/06_Yeni_Plan.png) | 40 | 523 | #006A61 |
| [D01_Yeni_Ilac_Plani](Doctor/Screen/D01_Yeni_Ilac_Plani.md) | 39 | [11_Dolu_Form.png](Doctor/Visual/11_Dolu_Form.png) | 10 | 340 | #F4FBF8 |
| [D01_Yeni_Ilac_Plani](Doctor/Screen/D01_Yeni_Ilac_Plani.md) | 39 | [11_Dolu_Form.png](Doctor/Visual/11_Dolu_Form.png) | 40 | 523 | #006A61 |
| [D02_Gun](Doctor/Screen/D02_Gun.md) | 31 | [08_Gun.png](Doctor/Visual/08_Gun.png) | 290 | 355 | #F4FBF8 |
| [D03_Saat](Doctor/Screen/D03_Saat.md) | 31 | [09_Saat.png](Doctor/Visual/09_Saat.png) | 50 | 250 | #9EF2E6 |
| [D03_Saat](Doctor/Screen/D03_Saat.md) | 31 | [09_Saat.png](Doctor/Visual/09_Saat.png) | 20 | 230 | #E3EAE7 |
| [D04_Baslangic](Doctor/Screen/D04_Baslangic.md) | 31 | [10_Baslangic.png](Doctor/Visual/10_Baslangic.png) | 18 | 245 | #E3EAE7 |
| [D05_Bitis](Doctor/Screen/D05_Bitis.md) | 31 | [21_Bitis.png](Doctor/Visual/21_Bitis.png) | 18 | 245 | #E3EAE7 |
| [D06_Ilac_Duzenle](Doctor/Screen/D06_Ilac_Duzenle.md) | 31 | [13_Duzenle.png](Doctor/Visual/13_Duzenle.png) | 10 | 340 | #F4FBF8 |
| [D06_Ilac_Duzenle](Doctor/Screen/D06_Ilac_Duzenle.md) | 31 | [13_Duzenle.png](Doctor/Visual/13_Duzenle.png) | 40 | 523 | #006A61 |
| [D07_Arsiv](Doctor/Screen/D07_Arsiv.md) | 31 | [14_Arsivle.png](Doctor/Visual/14_Arsivle.png) | 68 | 425 | #E3EAE7 |
| [D07_Arsiv](Doctor/Screen/D07_Arsiv.md) | 31 | [14_Arsivle.png](Doctor/Visual/14_Arsivle.png) | 14 | 350 | #A6AAA8 |
| [D07_Arsiv](Doctor/Screen/D07_Arsiv.md) | 39 | [22_Arsiv_Sonrasi.png](Doctor/Visual/22_Arsiv_Sonrasi.png) | 10 | 310 | #F4FBF8 |
| [D07_Arsiv](Doctor/Screen/D07_Arsiv.md) | 39 | [22_Arsiv_Sonrasi.png](Doctor/Visual/22_Arsiv_Sonrasi.png) | 280 | 70 | #006A61 |
| [D08_Form_Hatalari](Doctor/Screen/D08_Form_Hatalari.md) | 31 | [07_Zorunlu.png](Doctor/Visual/07_Zorunlu.png) | 10 | 340 | #F4FBF8 |
| [D08_Form_Hatalari](Doctor/Screen/D08_Form_Hatalari.md) | 31 | [07_Zorunlu.png](Doctor/Visual/07_Zorunlu.png) | 40 | 562 | #006A61 |
| [D08_Form_Hatalari](Doctor/Screen/D08_Form_Hatalari.md) | 39 | [23_Tarih_Hatasi.png](Doctor/Visual/23_Tarih_Hatasi.png) | 10 | 340 | #F4FBF8 |
| [D08_Form_Hatalari](Doctor/Screen/D08_Form_Hatalari.md) | 39 | [23_Tarih_Hatasi.png](Doctor/Visual/23_Tarih_Hatasi.png) | 40 | 543 | #006A61 |
| [E06_Bildirimler](Doctor/Screen/E06_Bildirimler.md) | 31 | [02_Bildirimler.png](Doctor/Visual/02_Bildirimler.png) | 20 | 700 | #EFF5F2 |
| [E15_Panel](Doctor/Screen/E15_Panel.md) | 31 | [01_Panel.png](Doctor/Visual/01_Panel.png) | 12 | 12 | #10192C |
| [E15_Panel](Doctor/Screen/E15_Panel.md) | 39 | [20_Onay_Sonrasi.png](Doctor/Visual/20_Onay_Sonrasi.png) | 12 | 14 | #10192C |
| [E15A_Sayaclar](Doctor/Screen/E15A_Sayaclar.md) | 31 | [01_Panel.png](Doctor/Visual/01_Panel.png) | 12 | 12 | #10192C |
| [E16A_Ilaclar](Doctor/Screen/E16A_Ilaclar.md) | 31 | [04_Ilaclar.png](Doctor/Visual/04_Ilaclar.png) | 12 | 14 | #10192C |
| [E16A_Ilaclar](Doctor/Screen/E16A_Ilaclar.md) | 31 | [04_Ilaclar.png](Doctor/Visual/04_Ilaclar.png) | 285 | 155 | #FFFFFF |
| [E16B_Yemekler](Doctor/Screen/E16B_Yemekler.md) | 31 | [15_Yemekler.png](Doctor/Visual/15_Yemekler.png) | 15 | 18 | #10192C |
| [E16B_Yemekler](Doctor/Screen/E16B_Yemekler.md) | 31 | [15_Yemekler.png](Doctor/Visual/15_Yemekler.png) | 285 | 155 | #FFFFFF |
| [E17_Ilac_Yonetimi](Doctor/Screen/E17_Ilac_Yonetimi.md) | 31 | [05_Bos_Plan.png](Doctor/Visual/05_Bos_Plan.png) | 10 | 310 | #F4FBF8 |
| [E17_Ilac_Yonetimi](Doctor/Screen/E17_Ilac_Yonetimi.md) | 31 | [05_Bos_Plan.png](Doctor/Visual/05_Bos_Plan.png) | 280 | 70 | #006A61 |
| [E17_Ilac_Yonetimi](Doctor/Screen/E17_Ilac_Yonetimi.md) | 39 | [12_Plan.png](Doctor/Visual/12_Plan.png) | 10 | 330 | #F4FBF8 |
| [E17_Ilac_Yonetimi](Doctor/Screen/E17_Ilac_Yonetimi.md) | 39 | [12_Plan.png](Doctor/Visual/12_Plan.png) | 310 | 163 | #EFF5F2 |
| [E17_Ilac_Yonetimi](Doctor/Screen/E17_Ilac_Yonetimi.md) | 47 | [22_Arsiv_Sonrasi.png](Doctor/Visual/22_Arsiv_Sonrasi.png) | 10 | 310 | #F4FBF8 |
| [E17_Ilac_Yonetimi](Doctor/Screen/E17_Ilac_Yonetimi.md) | 47 | [22_Arsiv_Sonrasi.png](Doctor/Visual/22_Arsiv_Sonrasi.png) | 280 | 70 | #006A61 |
| [E18_Yemek_Plani](Doctor/Screen/E18_Yemek_Plani.md) | 31 | [16_Yemek_Plani.png](Doctor/Visual/16_Yemek_Plani.png) | 10 | 330 | #F4FBF8 |
| [E18_Yemek_Plani](Doctor/Screen/E18_Yemek_Plani.md) | 31 | [16_Yemek_Plani.png](Doctor/Visual/16_Yemek_Plani.png) | 316 | 160 | #EFF5F2 |
| [E22_Onay_Istekleri](Doctor/Screen/E22_Onay_Istekleri.md) | 31 | [03_Onaylar.png](Doctor/Visual/03_Onaylar.png) | 15 | 15 | #10192C |
| [E22_Onay_Istekleri](Doctor/Screen/E22_Onay_Istekleri.md) | 31 | [03_Onaylar.png](Doctor/Visual/03_Onaylar.png) | 22 | 164 | #FFFFFF |
| [E22_Onay_Istekleri](Doctor/Screen/E22_Onay_Istekleri.md) | 39 | [19_Bos_Onaylar.png](Doctor/Visual/19_Bos_Onaylar.png) | 12 | 18 | #10192C |
| [E22_Onay_Istekleri](Doctor/Screen/E22_Onay_Istekleri.md) | 39 | [19_Bos_Onaylar.png](Doctor/Visual/19_Bos_Onaylar.png) | 33 | 180 | #FFFFFF |
| [E23_Hasta_Karti](Doctor/Screen/E23_Hasta_Karti.md) | 31 | [01_Panel.png](Doctor/Visual/01_Panel.png) | 12 | 12 | #10192C |
| [E23_Hasta_Karti](Doctor/Screen/E23_Hasta_Karti.md) | 39 | [20_Onay_Sonrasi.png](Doctor/Visual/20_Onay_Sonrasi.png) | 12 | 14 | #10192C |
| [E24_Mesajlar](Doctor/Screen/E24_Mesajlar.md) | 31 | [17_Mesajlar.png](Doctor/Visual/17_Mesajlar.png) | 12 | 10 | #10192C |
| [E24_Mesajlar](Doctor/Screen/E24_Mesajlar.md) | 31 | [17_Mesajlar.png](Doctor/Visual/17_Mesajlar.png) | 285 | 164 | #FFFFFF |
| [E31_Hasta_Sohbeti](Doctor/Screen/E31_Hasta_Sohbeti.md) | 31 | [18_Sohbet.png](Doctor/Visual/18_Sohbet.png) | 155 | 15 | #1658AC |
| [E31_Hasta_Sohbeti](Doctor/Screen/E31_Hasta_Sohbeti.md) | 31 | [18_Sohbet.png](Doctor/Visual/18_Sohbet.png) | 25 | 310 | #EFF4FB |
| [E31_Hasta_Sohbeti](Doctor/Screen/E31_Hasta_Sohbeti.md) | 31 | [18_Sohbet.png](Doctor/Visual/18_Sohbet.png) | 10 | 820 | #FFFFFF |

## Hasta • Kabul kriterleri

| Kaynak | Satır | Kimlik | Beklenen sonuç |
|---|---:|---|---|
| [E04_Hasta_Profil_Karti](Patient/Screen/E04_Hasta_Profil_Karti.md) | 43 | AC-H-E04-V01 | Kart ve sağ simge aynı profil formunu açmalı. |
| [E04_Hasta_Profil_Karti](Patient/Screen/E04_Hasta_Profil_Karti.md) | 44 | AC-H-E04-İşlev | Kart ve ikonla ayrı ayrı dene. İkisi de aynı kişiyi düzenlemeli. İptal sonrası ad aynı, başarılı kayıttan sonra güncel olmalı.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma. |
| [E04_Hasta_Profil_Karti](Patient/Screen/E04_Hasta_Profil_Karti.md) | 45 | AC-H-E04-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E05_Hasta_Profili_Duzenle](Patient/Screen/E05_Hasta_Profili_Duzenle.md) | 43 | AC-H-E05-V02 | Kaydırma sırasında Değişiklikleri kaydet erişilebilir kalmalı. Boş isteğe bağlı alanlarda örnek veri uydurulmamalı. |
| [E05_Hasta_Profili_Duzenle](Patient/Screen/E05_Hasta_Profili_Duzenle.md) | 44 | AC-H-E05-İşlev | Çakışmada “Kullanıcı adı veya telefon zaten kayıtlı.” görünür. Girdiler kaybolmaz. Başarıda “Profil güncellendi.” görünür.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma. |
| [E05_Hasta_Profili_Duzenle](Patient/Screen/E05_Hasta_Profili_Duzenle.md) | 45 | AC-H-E05-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E06_Bildirimler_Alt_Paneli](Patient/Screen/E06_Bildirimler_Alt_Paneli.md) | 43 | AC-H-E06-V13 | Paneli dışarı dokunarak kapatınca rozet kalmalı. Satır Test A konuşmasını açmalı. |
| [E06_Bildirimler_Alt_Paneli](Patient/Screen/E06_Bildirimler_Alt_Paneli.md) | 44 | AC-H-E06-İşlev | İki farklı gönderende yalnız seçilen kişinin konuşması açılmalı. Paneli sürükleyip kapatmak mesajları okundu yapmamalı.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma. |
| [E06_Bildirimler_Alt_Paneli](Patient/Screen/E06_Bildirimler_Alt_Paneli.md) | 45 | AC-H-E06-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E07_Hasta_Portali](Patient/Screen/E07_Hasta_Portali.md) | 41 | AC-H-E07-V01 | İlaç özeti haftalık ilaçlara, öğün özeti haftalık menüye geçmeli. Bekleyen uzmana mesaj başlatılmamalı. |
| [E07_Hasta_Portali](Patient/Screen/E07_Hasta_Portali.md) | 42 | AC-H-E07-İşlev | “Özet yüklenemedi. Tekrar dene” ile yenile. Bir onaylı bir bekleyen uzmanla yalnız onaylı olana mesaj yazılabilir. E10 ve E11 mevcut sekmeler arasında değildir.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma. |
| [E07_Hasta_Portali](Patient/Screen/E07_Hasta_Portali.md) | 43 | AC-H-E07-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E08_Ilaclarim](Patient/Screen/E08_Ilaclarim.md) | 59 | AC-H-E08-V03 | 0 / 1 ilerlemesinde kutu boş olmalı. İşaretleyince 15 numaralı duruma geçmeli. |
| [E08_Ilaclarim](Patient/Screen/E08_Ilaclarim.md) | 60 | AC-H-E08-V15 | Plan A tek satır kalmalı. İşaret kaldırılınca 03 numaralı duruma dönmeli. |
| [E08_Ilaclarim](Patient/Screen/E08_Ilaclarim.md) | 61 | AC-H-E08-V16 | İşaret kutusu gizlenmeli. Bugün eylemi 31 Aralık tarihine dönmeli. |
| [E08_Ilaclarim](Patient/Screen/E08_Ilaclarim.md) | 62 | AC-H-E08-İşlev | Özette “Planlı ilaç yok.”. Tüm hafta boşsa “Doktorunuzun eklediği ilaçlar burada görünecek.”. Yalnız seçili gün boşsa “Planları görmek için noktalı bir gün seçin.”. Yazma hatasında önceki işareti koru.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma. |
| [E08_Ilaclarim](Patient/Screen/E08_Ilaclarim.md) | 63 | AC-H-E08-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E09_Yemek_Cizelgem](Patient/Screen/E09_Yemek_Cizelgem.md) | 43 | AC-H-E09-V04 | Yemekler sekmesi seçili kalmalı. Öğün değişince ilaç ilerlemesi etkilenmemeli. |
| [E09_Yemek_Cizelgem](Patient/Screen/E09_Yemek_Cizelgem.md) | 44 | AC-H-E09-İşlev | Özette “Planlı öğün yok.”. Boş haftada “Diyetisyeninizin eklediği öğünler burada görünecek.”. Bu pazartesi işaretini sonraki pazartesiye taşıma.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma. |
| [E09_Yemek_Cizelgem](Patient/Screen/E09_Yemek_Cizelgem.md) | 45 | AC-H-E09-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E12_Hasta_Mesaj_Listesi](Patient/Screen/E12_Hasta_Mesaj_Listesi.md) | 41 | AC-H-E12-V05 | Satıra dokunulduğunda Test A konuşması açılmalı. İkinci bir sohbet oluşmamalı. |
| [E12_Hasta_Mesaj_Listesi](Patient/Screen/E12_Hasta_Mesaj_Listesi.md) | 42 | AC-H-E12-İşlev | Doktor onaylı, diyetisyen beklemede iken tek kart vardır. Onay değişip yenilenince ikinci kişi görünür. Gelen mesaj doğru rozeti artırır.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma. |
| [E12_Hasta_Mesaj_Listesi](Patient/Screen/E12_Hasta_Mesaj_Listesi.md) | 43 | AC-H-E12-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E13_Oyun_Lobisi](Patient/Screen/E13_Oyun_Lobisi.md) | 37 | AC-H-E13-V07 | Boş kodda hata alanı görünmeli. Tek başıma çiz bağlantı beklemeden kelime seçimini açmalı. |
| [E13_Oyun_Lobisi](Patient/Screen/E13_Oyun_Lobisi.md) | 38 | AC-H-E13-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E14_Tur_Gecmisi](Patient/Screen/E14_Tur_Gecmisi.md) | 35 | AC-H-E14-V11 | Bir satır ve +10 puan görünmeli. Paneli kapatınca ikinci tur korunmalı. |
| [E14_Tur_Gecmisi](Patient/Screen/E14_Tur_Gecmisi.md) | 36 | AC-H-E14-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E30_Eposta_Degistir](Patient/Screen/E30_Eposta_Degistir.md) | 43 | AC-H-E30-V09 | Vazgeç profil taslağını değiştirmeden pencereyi kapatmalı. Aynı adrese doğrulama başlatılmamalı. |
| [E30_Eposta_Degistir](Patient/Screen/E30_Eposta_Degistir.md) | 44 | AC-H-E30-İşlev | Vazgeç ağ isteği oluşturmaz. Başarısız işlemde “E-posta değişikliği başlatılamadı. Tekrar deneyin.” mesajı görünür.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma. |
| [E30_Eposta_Degistir](Patient/Screen/E30_Eposta_Degistir.md) | 45 | AC-H-E30-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E31_Uzmanla_Konusma](Patient/Screen/E31_Uzmanla_Konusma.md) | 43 | AC-H-E31-V14 | Gönderim sonrası son mesaj altta kalmalı. Diğer uzmanların mesajları bu listede görünmemeli. |
| [E31_Uzmanla_Konusma](Patient/Screen/E31_Uzmanla_Konusma.md) | 44 | AC-H-E31-İşlev | “Henüz mesaj yok.” ve “Mesajlar alınamadı. Tekrar dene” farklıdır. Okuma yalnız görünür konuşmada gerçekleşir. Tekrar deneme ikinci balon üretmez.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma. |
| [E31_Uzmanla_Konusma](Patient/Screen/E31_Uzmanla_Konusma.md) | 45 | AC-H-E31-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E32_GokturkAI](Patient/Screen/E32_GokturkAI.md) | 43 | AC-H-E32-V06 | Sohbetler arşivi açmalı. Klavye açıldığında soru alanı ve gönderme düğmesi birlikte görünmeli. |
| [E32_GokturkAI](Patient/Screen/E32_GokturkAI.md) | 44 | AC-H-E32-İşlev | 300 karakteri aşınca “Sorunu 300 karaktere kısalt.”. Bağlantı hatası taslağı korur. Yeni sohbet eski kaydı silmez. Sohbetler E33 açar.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma. |
| [E32_GokturkAI](Patient/Screen/E32_GokturkAI.md) | 45 | AC-H-E32-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E33_GokturkAI_Arsiv](Patient/Screen/E33_GokturkAI_Arsiv.md) | 43 | AC-H-E33-V10 | Arşiv boşken favori grubu açılmamalı. Dolu arşivde sonuçsuz arama ayrı mesaj vermeli. |
| [E33_GokturkAI_Arsiv](Patient/Screen/E33_GokturkAI_Arsiv.md) | 44 | AC-H-E33-İşlev | Boş arşiv “Henüz kaydedilmiş sohbet yok.”. Eşleşmeyen arama “Eşleşen sohbet yok.”. Silmeyi iptal etmek konuşmayı korur.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma. |
| [E33_GokturkAI_Arsiv](Patient/Screen/E33_GokturkAI_Arsiv.md) | 45 | AC-H-E33-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E34_Oyun_Davet](Patient/Screen/E34_Oyun_Davet.md) | 37 | AC-H-E34-V17 | Yalnız Ada başlatabilmeli. Katılım kendiliğinden oyunu başlatmamalı. QR ile kopyalanan bağlantı aynı odaya gitmeli. |
| [E34_Oyun_Davet](Patient/Screen/E34_Oyun_Davet.md) | 38 | AC-H-E34-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E35_Oyun_Kelime_Secimi](Patient/Screen/E35_Oyun_Kelime_Secimi.md) | 35 | AC-H-E35-V08 | İlk seçenek vurgulu olmalı. Seçimden önce süre azalmamalı. FIRÇA seçilince 12 numaralı durum açılmalı. |
| [E35_Oyun_Kelime_Secimi](Patient/Screen/E35_Oyun_Kelime_Secimi.md) | 36 | AC-H-E35-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E36_Oyun_Tuval](Patient/Screen/E36_Oyun_Tuval.md) | 37 | AC-H-E36-V12 | Çizerin tahmin kutusu olmamalı. Temizle eylemi tur süresini başa almamalı. |
| [E36_Oyun_Tuval](Patient/Screen/E36_Oyun_Tuval.md) | 38 | AC-H-E36-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |
| [E37_Oyun_Sonuc](Patient/Screen/E37_Oyun_Sonuc.md) | 35 | AC-H-E37-V18 | 6 tur • 50 takım puanı görünmeli. Yedinci tur başlamamalı. Ana menü lobiye dönmeli. |
| [E37_Oyun_Sonuc](Patient/Screen/E37_Oyun_Sonuc.md) | 36 | AC-H-E37-Ölçü | Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı. |

## Hasta • Renk kontrolleri

| Kaynak | Satır | Görsel | X | Y | PNG ile eşleşen renk |
|---|---:|---|---:|---:|---|
| [E04_Hasta_Profil_Karti](Patient/Screen/E04_Hasta_Profil_Karti.md) | 37 | [01_Hasta_Portali.png](Patient/Visual/01_Hasta_Portali.png) | 32 | 90 | #FFFFFF |
| [E04_Hasta_Profil_Karti](Patient/Screen/E04_Hasta_Profil_Karti.md) | 37 | [01_Hasta_Portali.png](Patient/Visual/01_Hasta_Portali.png) | 80 | 220 | #E5EFFF |
| [E04_Hasta_Profil_Karti](Patient/Screen/E04_Hasta_Profil_Karti.md) | 37 | [01_Hasta_Portali.png](Patient/Visual/01_Hasta_Portali.png) | 240 | 210 | #DFF9E9 |
| [E05_Hasta_Profili_Duzenle](Patient/Screen/E05_Hasta_Profili_Duzenle.md) | 37 | [02_Profil.png](Patient/Visual/02_Profil.png) | 6 | 20 | #10534F |
| [E05_Hasta_Profili_Duzenle](Patient/Screen/E05_Hasta_Profili_Duzenle.md) | 37 | [02_Profil.png](Patient/Visual/02_Profil.png) | 24 | 145 | #FFFFFF |
| [E06_Bildirimler_Alt_Paneli](Patient/Screen/E06_Bildirimler_Alt_Paneli.md) | 37 | [13_Bildirimler.png](Patient/Visual/13_Bildirimler.png) | 25 | 690 | #EFF5F2 |
| [E06_Bildirimler_Alt_Paneli](Patient/Screen/E06_Bildirimler_Alt_Paneli.md) | 37 | [13_Bildirimler.png](Patient/Visual/13_Bildirimler.png) | 15 | 220 | #A2AAA8 |
| [E07_Hasta_Portali](Patient/Screen/E07_Hasta_Portali.md) | 35 | [01_Hasta_Portali.png](Patient/Visual/01_Hasta_Portali.png) | 32 | 90 | #FFFFFF |
| [E07_Hasta_Portali](Patient/Screen/E07_Hasta_Portali.md) | 35 | [01_Hasta_Portali.png](Patient/Visual/01_Hasta_Portali.png) | 80 | 220 | #E5EFFF |
| [E07_Hasta_Portali](Patient/Screen/E07_Hasta_Portali.md) | 35 | [01_Hasta_Portali.png](Patient/Visual/01_Hasta_Portali.png) | 240 | 210 | #DFF9E9 |
| [E08_Ilaclarim](Patient/Screen/E08_Ilaclarim.md) | 37 | [03_Ilaclarim.png](Patient/Visual/03_Ilaclarim.png) | 21 | 95 | #FFFFFF |
| [E08_Ilaclarim](Patient/Screen/E08_Ilaclarim.md) | 37 | [03_Ilaclarim.png](Patient/Visual/03_Ilaclarim.png) | 20 | 395 | #FFFFFF |
| [E08_Ilaclarim](Patient/Screen/E08_Ilaclarim.md) | 45 | [15_Isaretli.png](Patient/Visual/15_Isaretli.png) | 20 | 395 | #FFFFFF |
| [E08_Ilaclarim](Patient/Screen/E08_Ilaclarim.md) | 45 | [15_Isaretli.png](Patient/Visual/15_Isaretli.png) | 195 | 317 | #1665A7 |
| [E08_Ilaclarim](Patient/Screen/E08_Ilaclarim.md) | 53 | [16_Diger_Gun.png](Patient/Visual/16_Diger_Gun.png) | 20 | 92 | #FFFFFF |
| [E08_Ilaclarim](Patient/Screen/E08_Ilaclarim.md) | 53 | [16_Diger_Gun.png](Patient/Visual/16_Diger_Gun.png) | 20 | 470 | #EFFBF8 |
| [E09_Yemek_Cizelgem](Patient/Screen/E09_Yemek_Cizelgem.md) | 37 | [04_Yemekler.png](Patient/Visual/04_Yemekler.png) | 20 | 92 | #FFFFFF |
| [E09_Yemek_Cizelgem](Patient/Screen/E09_Yemek_Cizelgem.md) | 37 | [04_Yemekler.png](Patient/Visual/04_Yemekler.png) | 28 | 385 | #FFFFFF |
| [E12_Hasta_Mesaj_Listesi](Patient/Screen/E12_Hasta_Mesaj_Listesi.md) | 35 | [05_Mesajlar.png](Patient/Visual/05_Mesajlar.png) | 28 | 133 | #FFFFFF |
| [E12_Hasta_Mesaj_Listesi](Patient/Screen/E12_Hasta_Mesaj_Listesi.md) | 35 | [05_Mesajlar.png](Patient/Visual/05_Mesajlar.png) | 20 | 300 | #EFFBF8 |
| [E13_Oyun_Lobisi](Patient/Screen/E13_Oyun_Lobisi.md) | 31 | [07_Oyun.png](Patient/Visual/07_Oyun.png) | 16 | 150 | #16192F |
| [E14_Tur_Gecmisi](Patient/Screen/E14_Tur_Gecmisi.md) | 29 | [11_Gecmis.png](Patient/Visual/11_Gecmis.png) | 25 | 695 | #242B4A |
| [E14_Tur_Gecmisi](Patient/Screen/E14_Tur_Gecmisi.md) | 29 | [11_Gecmis.png](Patient/Visual/11_Gecmis.png) | 15 | 220 | #0F1120 |
| [E30_Eposta_Degistir](Patient/Screen/E30_Eposta_Degistir.md) | 37 | [09_Eposta.png](Patient/Visual/09_Eposta.png) | 82 | 330 | #E3EAE7 |
| [E30_Eposta_Degistir](Patient/Screen/E30_Eposta_Degistir.md) | 37 | [09_Eposta.png](Patient/Visual/09_Eposta.png) | 10 | 300 | #A4A8A7 |
| [E31_Uzmanla_Konusma](Patient/Screen/E31_Uzmanla_Konusma.md) | 37 | [14_Konusma.png](Patient/Visual/14_Konusma.png) | 170 | 20 | #1658AC |
| [E31_Uzmanla_Konusma](Patient/Screen/E31_Uzmanla_Konusma.md) | 37 | [14_Konusma.png](Patient/Visual/14_Konusma.png) | 45 | 330 | #EFF4FB |
| [E31_Uzmanla_Konusma](Patient/Screen/E31_Uzmanla_Konusma.md) | 37 | [14_Konusma.png](Patient/Visual/14_Konusma.png) | 10 | 820 | #FFFFFF |
| [E32_GokturkAI](Patient/Screen/E32_GokturkAI.md) | 37 | [06_GokturkAI.png](Patient/Visual/06_GokturkAI.png) | 15 | 240 | #0E1414 |
| [E33_GokturkAI_Arsiv](Patient/Screen/E33_GokturkAI_Arsiv.md) | 37 | [10_Arsiv.png](Patient/Visual/10_Arsiv.png) | 15 | 235 | #0E1414 |
| [E33_GokturkAI_Arsiv](Patient/Screen/E33_GokturkAI_Arsiv.md) | 37 | [10_Arsiv.png](Patient/Visual/10_Arsiv.png) | 118 | 92 | #1B2626 |
| [E34_Oyun_Davet](Patient/Screen/E34_Oyun_Davet.md) | 31 | [17_Davet.png](Patient/Visual/17_Davet.png) | 47 | 370 | #202640 |
| [E35_Oyun_Kelime_Secimi](Patient/Screen/E35_Oyun_Kelime_Secimi.md) | 29 | [08_Kelime.png](Patient/Visual/08_Kelime.png) | 20 | 150 | #16192F |
| [E36_Oyun_Tuval](Patient/Screen/E36_Oyun_Tuval.md) | 31 | [12_Tuval.png](Patient/Visual/12_Tuval.png) | 195 | 300 | #FFFFFF |
| [E36_Oyun_Tuval](Patient/Screen/E36_Oyun_Tuval.md) | 31 | [12_Tuval.png](Patient/Visual/12_Tuval.png) | 13 | 270 | #16192F |
| [E37_Oyun_Sonuc](Patient/Screen/E37_Oyun_Sonuc.md) | 29 | [18_Sonuc.png](Patient/Visual/18_Sonuc.png) | 12 | 280 | #16192F |
