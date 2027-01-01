# 239 ekran kabul kriteri

Her madde kaynak ekran belgesinden alınmıştır. Denenmeyen maddeleri boş bırak. Görsel puanı ayrı hesapla.

## Giriş ve kayıt

### [A01_Giris](Auth/Screen/A01_Giris.md)

- [ ] AC-AU-01.1 · Başarılı oturum doğru role yönlenir.

- [ ] AC-AU-01.2 · Kayıttan dönen e-posta ilk alana gelir ve şifre temizlenir.

### [A02_Giris_Hatalari](Auth/Screen/A02_Giris_Hatalari.md)

- [ ] AC-AU-02.1 · Boş gönderimde iki uyarı birlikte görünür.

- [ ] AC-AU-02.2 · Hatalı oturumda hiçbir rol paneli açılmaz.

### [A03_Kayit](Auth/Screen/A03_Kayit.md)

- [ ] AC-AU-03.1 · Hasta formunda kurum seçimi yoktur.

- [ ] AC-AU-03.2 · Kaydırırken yazılan değerler korunur.

### [A04_Rol](Auth/Screen/A04_Rol.md)

- [ ] AC-AU-04.1 · Yönetici seçeneklerde yoktur.

- [ ] AC-AU-04.2 · Doktor ve diyetisyen aynı kurumsal alanları kullanır.

### [A05_Kurum](Auth/Screen/A05_Kurum.md)

- [ ] AC-AU-05.1 · Seçilen kurum ilgili adayın başvurusuna bağlanır.

- [ ] AC-AU-05.2 · Kurum listesini yenilemek hesap kaydetmez.

### [A06_Dogrulama](Auth/Screen/A06_Dogrulama.md)

- [ ] AC-AU-06.1 · Geçersiz kayıtta servis çağrılmaz.

- [ ] AC-AU-06.2 · Başarısız denemede geçerli alanlar silinmez.

### [A07_Profil](Auth/Screen/A07_Profil.md)

- [ ] AC-AU-07.1 · Uzman seçmeyen hasta profilini tamamlayabilir.

- [ ] AC-AU-07.2 · Uzman seçimi onaylı bağlantı oluşturmaz.

## Hasta

### [E04_Hasta_Profil_Karti](Patient/Screen/E04_Hasta_Profil_Karti.md)

- [ ] **AC-H-E04-V01** Kart ve sağ simge aynı profil formunu açmalı.

- [ ] **AC-H-E04-İşlev** Kart ve ikonla ayrı ayrı dene. İkisi de aynı kişiyi düzenlemeli. İptal sonrası ad aynı, başarılı kayıttan sonra güncel olmalı.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

- [ ] **AC-H-E04-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E05_Hasta_Profili_Duzenle](Patient/Screen/E05_Hasta_Profili_Duzenle.md)

- [ ] **AC-H-E05-V02** Kaydırma sırasında Değişiklikleri kaydet erişilebilir kalmalı. Boş isteğe bağlı alanlarda örnek veri uydurulmamalı.

- [ ] **AC-H-E05-İşlev** Çakışmada “Kullanıcı adı veya telefon zaten kayıtlı.” görünür. Girdiler kaybolmaz. Başarıda “Profil güncellendi.” görünür.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

- [ ] **AC-H-E05-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E06_Bildirimler_Alt_Paneli](Patient/Screen/E06_Bildirimler_Alt_Paneli.md)

- [ ] **AC-H-E06-V13** Paneli dışarı dokunarak kapatınca rozet kalmalı. Satır Test A konuşmasını açmalı.

- [ ] **AC-H-E06-İşlev** İki farklı gönderende yalnız seçilen kişinin konuşması açılmalı. Paneli sürükleyip kapatmak mesajları okundu yapmamalı.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

- [ ] **AC-H-E06-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E07_Hasta_Portali](Patient/Screen/E07_Hasta_Portali.md)

- [ ] **AC-H-E07-V01** İlaç özeti haftalık ilaçlara, öğün özeti haftalık menüye geçmeli. Bekleyen uzmana mesaj başlatılmamalı.

- [ ] **AC-H-E07-İşlev** “Özet yüklenemedi. Tekrar dene” ile yenile. Bir onaylı bir bekleyen uzmanla yalnız onaylı olana mesaj yazılabilir. E10 ve E11 mevcut sekmeler arasında değildir.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

- [ ] **AC-H-E07-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E08_Ilaclarim](Patient/Screen/E08_Ilaclarim.md)

- [ ] **AC-H-E08-V03** 0 / 1 ilerlemesinde kutu boş olmalı. İşaretleyince 15 numaralı duruma geçmeli.

- [ ] **AC-H-E08-V15** Plan A tek satır kalmalı. İşaret kaldırılınca 03 numaralı duruma dönmeli.

- [ ] **AC-H-E08-V16** İşaret kutusu gizlenmeli. Bugün eylemi 31 Aralık tarihine dönmeli.

- [ ] **AC-H-E08-İşlev** Özette “Planlı ilaç yok.”. Tüm hafta boşsa “Doktorunuzun eklediği ilaçlar burada görünecek.”. Yalnız seçili gün boşsa “Planları görmek için noktalı bir gün seçin.”. Yazma hatasında önceki işareti koru.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

- [ ] **AC-H-E08-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E09_Yemek_Cizelgem](Patient/Screen/E09_Yemek_Cizelgem.md)

- [ ] **AC-H-E09-V04** Yemekler sekmesi seçili kalmalı. Öğün değişince ilaç ilerlemesi etkilenmemeli.

- [ ] **AC-H-E09-İşlev** Özette “Planlı öğün yok.”. Boş haftada “Diyetisyeninizin eklediği öğünler burada görünecek.”. Bu pazartesi işaretini sonraki pazartesiye taşıma.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

- [ ] **AC-H-E09-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E12_Hasta_Mesaj_Listesi](Patient/Screen/E12_Hasta_Mesaj_Listesi.md)

- [ ] **AC-H-E12-V05** Satıra dokunulduğunda Test A konuşması açılmalı. İkinci bir sohbet oluşmamalı.

- [ ] **AC-H-E12-İşlev** Doktor onaylı, diyetisyen beklemede iken tek kart vardır. Onay değişip yenilenince ikinci kişi görünür. Gelen mesaj doğru rozeti artırır.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

- [ ] **AC-H-E12-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E13_Oyun_Lobisi](Patient/Screen/E13_Oyun_Lobisi.md)

- [ ] **AC-H-E13-V07** Boş kodda hata alanı görünmeli. Tek başıma çiz bağlantı beklemeden kelime seçimini açmalı.

- [ ] **AC-H-E13-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E14_Tur_Gecmisi](Patient/Screen/E14_Tur_Gecmisi.md)

- [ ] **AC-H-E14-V11** Son oyun açık olmalı. Son tur en üstte, FIRÇA en altta görünmeli. Paneli kapatınca sonuç ekranı korunmalı.

- [ ] **AC-H-E14-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E30_Eposta_Degistir](Patient/Screen/E30_Eposta_Degistir.md)

- [ ] **AC-H-E30-V09** Vazgeç profil taslağını değiştirmeden pencereyi kapatmalı. Aynı adrese doğrulama başlatılmamalı.

- [ ] **AC-H-E30-İşlev** Vazgeç ağ isteği oluşturmaz. Başarısız işlemde “E-posta değişikliği başlatılamadı. Tekrar deneyin.” mesajı görünür.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

- [ ] **AC-H-E30-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E31_Uzmanla_Konusma](Patient/Screen/E31_Uzmanla_Konusma.md)

- [ ] **AC-H-E31-V14** Gönderim sonrası son mesaj altta kalmalı. Diğer uzmanların mesajları bu listede görünmemeli.

- [ ] **AC-H-E31-İşlev** “Henüz mesaj yok.” ve “Mesajlar alınamadı. Tekrar dene” farklıdır. Okuma yalnız görünür konuşmada gerçekleşir. Tekrar deneme ikinci balon üretmez.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

- [ ] **AC-H-E31-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E32_GokturkAI](Patient/Screen/E32_GokturkAI.md)

- [ ] **AC-H-E32-V06** Sohbetler arşivi açmalı. Klavye açıldığında soru alanı ve gönderme düğmesi birlikte görünmeli.

- [ ] **AC-H-E32-İşlev** 300 karakteri aşınca “Sorunu 300 karaktere kısalt.”. Bağlantı hatası taslağı korur. Yeni sohbet eski kaydı silmez. Sohbetler E33 açar.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

- [ ] **AC-H-E32-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E33_GokturkAI_Arsiv](Patient/Screen/E33_GokturkAI_Arsiv.md)

- [ ] **AC-H-E33-V10** Arşiv boşken favori grubu açılmamalı. Dolu arşivde sonuçsuz arama ayrı mesaj vermeli.

- [ ] **AC-H-E33-İşlev** Boş arşiv “Henüz kaydedilmiş sohbet yok.”. Eşleşmeyen arama “Eşleşen sohbet yok.”. Silmeyi iptal etmek konuşmayı korur.  390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

- [ ] **AC-H-E33-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E34_Oyun_Davet](Patient/Screen/E34_Oyun_Davet.md)

- [ ] **AC-H-E34-V17** Yalnız Ada başlatabilmeli. Katılım kendiliğinden oyunu başlatmamalı. QR ile kopyalanan bağlantı aynı odaya gitmeli.

- [ ] **AC-H-E34-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E35_Oyun_Kelime_Secimi](Patient/Screen/E35_Oyun_Kelime_Secimi.md)

- [ ] **AC-H-E35-V08** İlk seçenek vurgulu olmalı. Seçimden önce süre azalmamalı. FIRÇA seçilince 12 numaralı durum açılmalı.

- [ ] **AC-H-E35-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E36_Oyun_Tuval](Patient/Screen/E36_Oyun_Tuval.md)

- [ ] **AC-H-E36-V12** Çizerin tahmin kutusu olmamalı. Temizle eylemi tur süresini başa almamalı.

- [ ] **AC-H-E36-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E37_Oyun_Sonuc](Patient/Screen/E37_Oyun_Sonuc.md)

- [ ] **AC-H-E37-V18** 6 tur • Senin puanın: 30 görünmeli. Sıralama Ada 30, Can 25, Ece 20 olmalı. Yedinci tur başlamamalı. Ana menü lobiye dönmeli.

- [ ] **AC-H-E37-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E38_Bos_Gecmis](Patient/Screen/E38_Bos_Gecmis.md)

- [ ] AC-H-E38.1 · Referanstaki oyun durumu, görünür metinler ve kontrol sırası aynı olmalıdır.

- [ ] AC-H-E38.2 · Bu görünümü açmak skoru değiştirmemeli, turu yinelememeli veya aktif cevabı ifşa etmemelidir.

### [E39_Bekleme](Patient/Screen/E39_Bekleme.md)

- [ ] AC-H-E39.1 · Referanstaki oyun durumu, görünür metinler ve kontrol sırası aynı olmalıdır.

- [ ] AC-H-E39.2 · Bu görünümü açmak skoru değiştirmemeli, turu yinelememeli veya aktif cevabı ifşa etmemelidir.

### [E40_Tahmin](Patient/Screen/E40_Tahmin.md)

- [ ] AC-H-E40.1 · Referanstaki oyun durumu, görünür metinler ve kontrol sırası aynı olmalıdır.

- [ ] AC-H-E40.2 · Bu görünümü açmak skoru değiştirmemeli, turu yinelememeli veya aktif cevabı ifşa etmemelidir.

## Doktor

### [D01_Yeni_Ilac_Plani](Doctor/Screen/D01_Yeni_Ilac_Plani.md)

- [ ] **AC-DR-D01-V06** Bitiş tarihi seç eylemi ve Kaydet görünmeli. Boş bırakılan bitiş bugüne dönüşmemeli.

- [ ] **AC-DR-D01-V11** Kaydet sonrasında tek Plan A kartı görünmeli.

- [ ] **AC-DR-D01-İşlev** Kaydederken “Kaydediliyor…” ve kapalı düğme. Başarıda E17 yenilenir. Hata “Plan kaydedilemedi. Bağlantıyı ve hasta onayını kontrol edin.”. Değerler korunmalı.

- [ ] **AC-DR-D01-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [D02_Gun](Doctor/Screen/D02_Gun.md)

- [ ] **AC-DR-D02-V08** Menü kapanınca sadece seçilen gün değişmeli. Dışarı dokunmak ilk seçimi korumalı.

- [ ] **AC-DR-D02-İşlev** Pazar seçilirse gün değeri 7. Menü dışına dokunmak gün ve diğer alanları değiştirmez.

- [ ] **AC-DR-D02-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [D03_Saat](Doctor/Screen/D03_Saat.md)

- [ ] **AC-DR-D03-V09** Onaylandığında formdaki saat 09:00 olmalı. İptal değeri korumalı.

- [ ] **AC-DR-D03-İşlev** İptal önceki saati korur. Örnek 9:05 seçimi 09:05 görünmeli. Başka form alanına yazma.

- [ ] **AC-DR-D03-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [D04_Baslangic](Doctor/Screen/D04_Baslangic.md)

- [ ] **AC-DR-D04-V10** Seçim başlangıç alanına 31.12.2026 olarak dönmeli. Bitiş boş kalmalı.

- [ ] **AC-DR-D04-İşlev** Seçim 31.12.2026 ise start_date 2026-12-31 olmalı. İptal tarihi değiştirmez. Tarih değişikliği mevcut bitişi otomatik silmez.

- [ ] **AC-DR-D04-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [D05_Bitis](Doctor/Screen/D05_Bitis.md)

- [ ] **AC-DR-D05-V21** 15 Aralık seçilip kaydedilince 23 numaralı hata durumu oluşmalı.

- [ ] **AC-DR-D05-İşlev** Başlangıçla aynı gün kabul edilir. Daha erken tarih seçilebilse de kaydetme anında D08 görünür. İptal diğer alanları etkilemez.

- [ ] **AC-DR-D05-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [D06_Ilac_Duzenle](Doctor/Screen/D06_Ilac_Duzenle.md)

- [ ] **AC-DR-D06-V13** Bir alanı değiştirip kaydedince tek kart güncellenmeli.

- [ ] **AC-DR-D06-İşlev** Kaydet aynı id için güncelleme yapmalı. E17'de ikinci kart oluşmamalı. Diğer doktorun planı için Düzenle sunulmaz.

- [ ] **AC-DR-D06-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [D07_Arsiv](Doctor/Screen/D07_Arsiv.md)

- [ ] **AC-DR-D07-V14** Vazgeç aynı kartı korumalı. Arşivle sonrası 22 numaralı görünüm açılmalı.

- [ ] **AC-DR-D07-V22** Yenileme arşivlenen satırı geri getirmemeli. Yeni kayıt oluşturulabilmeli.

- [ ] **AC-DR-D07-İşlev** Onayda archived_at UTC damgası gönder. Plan aktif listeden kaybolur. Geçmiş kullanım kayıtları korunur. Son plan kalktıysa “Aktif plan yok.” görünür.

- [ ] **AC-DR-D07-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [D08_Form_Hatalari](Doctor/Screen/D08_Form_Hatalari.md)

- [ ] **AC-DR-D08-V07** Açıklama hata almamalı. Saat ve tarih korunmalı.

- [ ] **AC-DR-D08-V23** Yazma yapılmamalı. Bitişi temizlemek diğer alanları korumalı.

- [ ] **AC-DR-D08-İşlev** Hatalı girişte repository çağrısı yapılmaz. Hatalı bitişi temizleyip kaydetmek mümkün olmalı. Yazılan ad, doz ve açıklama silinmemeli.

- [ ] **AC-DR-D08-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E06_Bildirimler](Doctor/Screen/E06_Bildirimler.md)

- [ ] **AC-DR-E06-V02** Satır konuşmayı açmalı. Boşluğa dokunmak yalnız paneli kapatmalı.

- [ ] **AC-DR-E06-İşlev** Seçilen satır paneli kapatıp E31 açar. Paneli kapatmak mesajı okundu yapmaz. Bağlantı istekleri E22'ye aittir.

- [ ] **AC-DR-E06-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E15_Panel](Doctor/Screen/E15_Panel.md)

- [ ] **AC-DR-E15-V01** İlk listede tek kişi olmalı. İki sayaç kendi sekmelerini açmalı. Kartın zarfı Deneme konuşmasına gitmeli.

- [ ] **AC-DR-E15-V20** Kişi sayısı 2 olmalı. Yenilemede ikinci kart çoğalmamalı. Her zarf kendi kişisine ait konuşmayı açmalı.

- [ ] **AC-DR-E15-İşlev** Onay Bekleyenler E22, Hasta Mesajları E24, zil E06 açar. Yenile sekmeyi değiştirmez. Onay sonrası 0 yeni istek ve 2 hasta görünür. Gelen kutusu okunsa da mesaj sayısı 1 kalabilir.

- [ ] **AC-DR-E15-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E15A_Sayaclar](Doctor/Screen/E15A_Sayaclar.md)

- [ ] **AC-DR-E15A-V01** Sol kart Onaylar, sağ kart Mesajlar sekmesini açmalı.

- [ ] **AC-DR-E15A-İşlev** Kartın tamamına InkWell uygula. Sol tab 1, sağ tab 4 açar. Rozet sayısını toplam mesaj sayısı yerine kullanma.

- [ ] **AC-DR-E15A-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E16A_Ilaclar](Doctor/Screen/E16A_Ilaclar.md)

- [ ] **AC-DR-E16A-V04** Satır seçilen kişinin yönetilebilir planını açmalı. Geri dönüşte ilk plan sekmesi seçili kalmalı.

- [ ] **AC-DR-E16A-İşlev** Deneme satırı E17 açar. Geri dönünce İlaçlar seçili kalır. Bekleyen kişi onaylanana kadar görünmemeli.

- [ ] **AC-DR-E16A-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E16B_Yemekler](Doctor/Screen/E16B_Yemekler.md)

- [ ] **AC-DR-E16B-V15** Deneme seçilince 16 numaralı ayrıntı açılmalı. Geri dönünce ikinci plan sekmesi korunmalı.

- [ ] **AC-DR-E16B-İşlev** Hasta seçimi page 3 ile E18 açar. Geri dönünce Yemekler seçili kalır.

- [ ] **AC-DR-E16B-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E17_Ilac_Yonetimi](Doctor/Screen/E17_Ilac_Yonetimi.md)

- [ ] **AC-DR-E17-V05** Yeni kayıt formu açılmalı. İptal edilirse boş listeye tek dönüş yapılmalı.

- [ ] **AC-DR-E17-V12** Düzenle aynı kaydı açmalı. Arşivle penceresinde Plan A yazmalı.

- [ ] **AC-DR-E17-V22** Yenileme arşivlenen satırı geri getirmemeli. Yeni kayıt oluşturulabilmeli.

- [ ] **AC-DR-E17-İşlev** Yeni plan D01, Düzenle D06, Arşivle D07 açar. Son kayıt arşivlenince ekleme düğmesi kalır. Hatada “Yüklenemedi. Tekrar dene” görünür.

- [ ] **AC-DR-E17-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E18_Yemek_Plani](Doctor/Screen/E18_Yemek_Plani.md)

- [ ] **AC-DR-E18-V16** Düzenle, Arşivle ve Yeni öğün görünmemeli.

- [ ] **AC-DR-E18-İşlev** Ekleme, düzenleme, arşivleme ve tamamlanma kutusu yoktur. Güncelleme yalnız listeyi yeniden çeker. Boş liste ve erişim hatasını ayır.

- [ ] **AC-DR-E18-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E22_Onay_Istekleri](Doctor/Screen/E22_Onay_Istekleri.md)

- [ ] **AC-DR-E22-V03** Çift dokunuşta tek istek gönderilmeli. Başarıdan sonra 19 numaralı görünüm oluşmalı.

- [ ] **AC-DR-E22-V19** Onayla düğmesi kalmamalı. Panel sekmesi açıldığında 20 numaralı duruma geçilmeli.

- [ ] **AC-DR-E22-İşlev** Aynı satıra hızlı çift dokunmada tek güncelleme bekle. Panele dönünce yeni hasta görünmeli. Yönetici uzman başvurusu akışını açma.

- [ ] **AC-DR-E22-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E23_Hasta_Karti](Doctor/Screen/E23_Hasta_Karti.md)

- [ ] **AC-DR-E23-V01** Zarf ve iki plan düğmesi aynı kişinin üç farklı görünümünü açmalı.

- [ ] **AC-DR-E23-V20** İkinci kartın zarfı Yeni hasta konuşmasını açmalı.

- [ ] **AC-DR-E23-İşlev** Zarf E31, ilk düğme E17, ikinci E18 açar. “Deneme” için 170 cm, 65 kg ve 01.01.2000 görülmeli. “Yeni hasta” kartında eksik alanlar boş etiket üretmemeli.

- [ ] **AC-DR-E23-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E24_Mesajlar](Doctor/Screen/E24_Mesajlar.md)

- [ ] **AC-DR-E24-V17** Doğrudan kişi ve Yanıtla aynı özel konuşmayı açmalı. Ortak hasta kartı ayrı bir uzman konuşmasını açmalı.

- [ ] **AC-DR-E24-İşlev** Satır ve Yanıtla aynı E31 konuşmasını açar. Gelen kayıt yoksa “Henüz mesaj yok.”. Yeni konuşma için üst kişi listesi erişilebilir kalır.

- [ ] **AC-DR-E24-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E31_Hasta_Sohbeti](Doctor/Screen/E31_Hasta_Sohbeti.md)

- [ ] **AC-DR-E31-V18** Yerel saat sırası 15:59 ve 16:00 olmalı. Cihazın 12 saat biçiminde 3:59 PM ve 4:00 PM karşılıklarını kullan.

- [ ] **AC-DR-E31-İşlev** Boş mesaj gönderme. Hata “Mesaj gönderilemedi. Tekrar dene.” taslağı korur. Açılan kişinin rozeti düşer. Geri aynı sekmeyi yeniler.

- [ ] **AC-DR-E31-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Diyetisyen

### [D01_Yeni_Ogun](Dietitian/Screen/D01_Yeni_Ogun.md)

- [ ] **AC-DY-D01-V06** Her gün seçili olmalı. Öneri metni kayıt değeri sayılmamalı.

- [ ] **AC-DY-D01-V11** Kaydet tek öğün oluşturmalı. 12 numaralı görünümde her iki satır görünmeli.

- [ ] **AC-DY-D01-İşlev** Kaydederken “Kaydediliyor…” ve kilitli form. Başarıda E20'ye dön. Hata metni “Öğün kaydedilemedi. Bağlantınızı ve danışan onayını kontrol edin.”. Örnek yiyecek ipuçlarını gerçek kayıt olarak gönderme.

- [ ] **AC-DY-D01-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [D02_Gun](Dietitian/Screen/D02_Gun.md)

- [ ] **AC-DY-D02-V21** Pazar sekizinci satır olmalı. Menü kapandığında alttaki girişler kaybolmamalı.

- [ ] **AC-DY-D02-İşlev** Pazar seçiminde kayıt alanı gün değeri 7 olmalı. Dışarı dokunup kapatmak önceki seçimi ve metinleri korur.

- [ ] **AC-DY-D02-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [D03_Ogun_Adi](Dietitian/Screen/D03_Ogun_Adi.md)

- [ ] **AC-DY-D03-V08** Seçim yalnız öğün adını değiştirmeli. Porsiyon boş kalmalı.

- [ ] **AC-DY-D03-İşlev** Kahvaltı seçimi diğer alanları doldurmaz. Elle yazılabilmeli. Boş veya sadece boşlukla Kaydet işlemi D08 sonucunu verir.

- [ ] **AC-DY-D03-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [D04_Porsiyon](Dietitian/Screen/D04_Porsiyon.md)

- [ ] **AC-DY-D04-V09** 1 porsiyon seçildiğinde Kahvaltı korunmalı ve menü kapanmalı.

- [ ] **AC-DY-D04-İşlev** 1 porsiyon seç. Ardından elle değiştir. Kaydedilen değer son yazılan metin olmalı. Boş porsiyon kabul edilmez.

- [ ] **AC-DY-D04-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [D05_Saat_Araligi](Dietitian/Screen/D05_Saat_Araligi.md)

- [ ] **AC-DY-D05-V10** 07:00 – 09:00 seçimi diğer alanları değiştirmemeli. Alan temizlenebilmelidir.

- [ ] **AC-DY-D05-İşlev** Öneri veya yazılmış metin gönderilebilir. Boş bırakılırsa null yazılır ve E20'de saat satırı oluşmaz.

- [ ] **AC-DY-D05-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [D06_Ogun_Duzenle](Dietitian/Screen/D06_Ogun_Duzenle.md)

- [ ] **AC-DY-D06-V13** Değişiklik aynı öğüne yazılmalı. Listeye dönünce tek kart olmalı.

- [ ] **AC-DY-D06-İşlev** Kaydet aynı id üzerinde güncelleme yapar. E20'de ikinci kart oluşmaz. Başkasının kaydında bu eylem sunulmaz.

- [ ] **AC-DY-D06-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [D07_Arsiv_Onayi](Dietitian/Screen/D07_Arsiv_Onayi.md)

- [ ] **AC-DY-D07-V14** Vazgeç aynı kartı korumalı. Arşivle sonrası 22 numaralı görünüm açılmalı.

- [ ] **AC-DY-D07-V22** Yenileme arşivlenen satırı geri getirmemeli. Yeni kayıt oluşturulabilmeli.

- [ ] **AC-DY-D07-İşlev** Onayda UTC archived_at gönder, geçmişi silme. Son aktif kayıt arşivlenince “Aktif plan yok.” görünür.

- [ ] **AC-DY-D07-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [D08_Form_Hatalari](Dietitian/Screen/D08_Form_Hatalari.md)

- [ ] **AC-DY-D08-V07** İsteğe bağlı saat ve kalori hata almamalı. Alanların altındaki içerik aşağı kaymalı.

- [ ] **AC-DY-D08-V23** Kaydetme engellenmeli. 0 girip tekrar denendiğinde kalori hatası kalkmalı.

- [ ] **AC-DY-D08-İşlev** −1 ile sunucu çağrısı olmamalı. 0 veya boş değer geçerli. Hatalı form kaydırılabilmeli, klavyede Kaydet erişilebilir olmalı.

- [ ] **AC-DY-D08-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E06_Bildirimler](Dietitian/Screen/E06_Bildirimler.md)

- [ ] **AC-DY-E06-V02** Satır konuşmayı açmalı. Boşluğa dokunmak yalnız paneli kapatmalı.

- [ ] **AC-DY-E06-İşlev** Seçilen satır paneli kapatıp E31 açar. Paneli kapatmak mesajı okundu yapmaz. Bağlantı istekleri E22'ye aittir.

- [ ] **AC-DY-E06-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E16A_Yemekler](Dietitian/Screen/E16A_Yemekler.md)

- [ ] **AC-DY-E16A-V04** Satır seçilen kişinin yönetilebilir planını açmalı. Geri dönüşte ilk plan sekmesi seçili kalmalı.

- [ ] **AC-DY-E16A-İşlev** Deneme satırına dokununca E20 açılır. Geri dönünce aynı sekme seçili kalır ve liste yenilenir.

- [ ] **AC-DY-E16A-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E16B_Ilaclar](Dietitian/Screen/E16B_Ilaclar.md)

- [ ] **AC-DY-E16B-V15** Deneme seçilince 16 numaralı ayrıntı açılmalı. Geri dönünce ikinci plan sekmesi korunmalı.

- [ ] **AC-DY-E16B-İşlev** Satır page 3 olarak E21 açar. Yemek formuna geçmez. Geri dönünce İlaçlar seçili kalır.

- [ ] **AC-DY-E16B-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E19_Panel](Dietitian/Screen/E19_Panel.md)

- [ ] **AC-DY-E19-V01** İlk listede tek kişi olmalı. İki sayaç kendi sekmelerini açmalı. Kartın zarfı Deneme konuşmasına gitmeli.

- [ ] **AC-DY-E19-V20** Kişi sayısı 2 olmalı. Yenilemede ikinci kart çoğalmamalı. Her zarf kendi kişisine ait konuşmayı açmalı.

- [ ] **AC-DY-E19-İşlev** Onay Bekleyenler E22, Hasta Mesajları E24, zil E06 açar. Yenile sekmeyi değiştirmez. Onay sonrası 0 yeni istek ve 2 danışan görünür. Gelen kutusu okunsa da mesaj sayısı 1 kalabilir.

- [ ] **AC-DY-E19-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E19A_Sayaclar](Dietitian/Screen/E19A_Sayaclar.md)

- [ ] **AC-DY-E19A-V01** Sol kart Onaylar, sağ kart Mesajlar sekmesini açmalı.

- [ ] **AC-DY-E19A-İşlev** Kartın tamamına InkWell uygula. Sol tab 1, sağ tab 4 açar. Rozet sayısını toplam mesaj sayısı yerine kullanma.

- [ ] **AC-DY-E19A-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E20_Yemek_Cizelgesi](Dietitian/Screen/E20_Yemek_Cizelgesi.md)

- [ ] **AC-DY-E20-V05** Yeni kayıt formu açılmalı. İptal edilirse boş listeye tek dönüş yapılmalı.

- [ ] **AC-DY-E20-V12** Düzenle dolu formu açmalı. Arşivle onayı Kahvaltı adını taşımalı.

- [ ] **AC-DY-E20-V22** Yenileme arşivlenen satırı geri getirmemeli. Yeni kayıt oluşturulabilmeli.

- [ ] **AC-DY-E20-İşlev** Yeni öğün D01, Düzenle D06, Arşivle D07 açar. Arşiv sonrası son satır kaybolmalı, Yeni öğün görünmeye devam etmeli. Hata ve boş durumu ayır.

- [ ] **AC-DY-E20-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E21_Ilac_Plani](Dietitian/Screen/E21_Ilac_Plani.md)

- [ ] **AC-DY-E21-V16** Düzenle, Arşivle ve Yeni plan olmamalı.

- [ ] **AC-DY-E21-İşlev** Düzenle, arşivle, alındı veya kaydet işlemi sunulmaz. Boş ve hata görünümleri E20 ile aynıdır.

- [ ] **AC-DY-E21-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E22_Onay_Istekleri](Dietitian/Screen/E22_Onay_Istekleri.md)

- [ ] **AC-DY-E22-V03** Çift dokunuşta tek istek gönderilmeli. Başarıdan sonra 19 numaralı görünüm oluşmalı.

- [ ] **AC-DY-E22-V19** Onayla düğmesi kalmamalı. Panel sekmesi açıldığında 20 numaralı duruma geçilmeli.

- [ ] **AC-DY-E22-İşlev** Aynı satıra hızlı çift dokunmada tek güncelleme bekle. Ana Sayfa'ya dönünce yeni danışan görünmeli. Yönetici uzman başvurusu akışını açma.

- [ ] **AC-DY-E22-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E23_Danisan_Karti](Dietitian/Screen/E23_Danisan_Karti.md)

- [ ] **AC-DY-E23-V01** Zarf ve iki plan düğmesi aynı kişinin üç farklı görünümünü açmalı.

- [ ] **AC-DY-E23-V20** İkinci kartın zarfı Yeni hasta konuşmasını açmalı.

- [ ] **AC-DY-E23-İşlev** Zarf E31, ilk düğme E20, ikinci E21 açar. “Deneme” için 170 cm, 65 kg ve 01.01.2000 görülmeli. “Yeni hasta” kartında eksik alanlar boş etiket üretmemeli.

- [ ] **AC-DY-E23-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E24_Mesajlar](Dietitian/Screen/E24_Mesajlar.md)

- [ ] **AC-DY-E24-V17** Doğrudan kişi ve Yanıtla aynı özel konuşmayı açmalı. Ortak hasta kartı ayrı bir uzman konuşmasını açmalı.

- [ ] **AC-DY-E24-İşlev** Satır ve Yanıtla aynı E31 konuşmasını açar. Gelen kayıt yoksa “Henüz mesaj yok.”. Yeni konuşma için üst kişi listesi erişilebilir kalır.

- [ ] **AC-DY-E24-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

### [E31_Danisan_Sohbeti](Dietitian/Screen/E31_Danisan_Sohbeti.md)

- [ ] **AC-DY-E31-V18** Yerel saat sırası 15:59 ve 16:00 olmalı. Cihazın 12 saat biçiminde 3:59 PM ve 4:00 PM karşılıklarını kullan.

- [ ] **AC-DY-E31-İşlev** Boş mesaj gönderme. Hata “Mesaj gönderilemedi. Tekrar dene.” taslağı korur. Açılan kişinin rozeti düşer. Geri aynı sekmeyi yeniler.

- [ ] **AC-DY-E31-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Yönetici

### [D01_Reddet](Admin/Screen/D01_Reddet.md)

- [ ] AC-AD-D01.1 · Vazgeç sonrasında bekleyen sayı değişmez.

- [ ] AC-AD-D01.2 · Ret sonrasında uzman rolü verilmez.

- [ ] AC-AD-D01.3 · Geçmişte Reddedildi görünür.

### [D02_Onayla](Admin/Screen/D02_Onayla.md)

- [ ] AC-AD-D02.1 · Aday bilgileri dokunulan kartla aynıdır.

- [ ] AC-AD-D02.2 · Geri veya Vazgeç isteği değiştirmez.

- [ ] AC-AD-D02.3 · Başarılı onay otomatik hasta bağlantısı üretmez.

### [D03_Karar_Sonucu](Admin/Screen/D03_Karar_Sonucu.md)

- [ ] AC-AD-D03.1 · Çift dokunuş tek karar çağrısı üretir.

- [ ] AC-AD-D03.2 · Hata mesajıyla birlikte yanlış başarı mesajı çıkmaz.

- [ ] AC-AD-D03.3 · Güncellenen sayaç yeni listeyle uyumludur.

### [E25_Panel](Admin/Screen/E25_Panel.md)

- [ ] AC-AD-E25.1 · İlk açılışta yalnız bekleyen kayıtlar görünür.

- [ ] AC-AD-E25.2 · Hasta listesinden geri dönünce önceki sekme korunur.

- [ ] AC-AD-E25.3 · Karar kaydedilirken yenileme ve çıkış devre dışıdır.

### [E25A_Sayaclar](Admin/Screen/E25A_Sayaclar.md)

- [ ] AC-AD-E25A.1 · Deniz beklerken doktor sayısı 1 olur.

- [ ] AC-AD-E25A.2 · Reddedilen Ece diyetisyen sayısını artırmaz.

- [ ] AC-AD-E25A.3 · Son bekleyen başvuru karara bağlanınca iki değer de sıfır olur.

### [E25B_Basvuru_Karti](Admin/Screen/E25B_Basvuru_Karti.md)

- [ ] AC-AD-E25B.1 · Kurum bilgisi yoksa Kurum belirtilmedi yazılır.

- [ ] AC-AD-E25B.2 · Tarih 1.1.2027 biçiminde görünür.

- [ ] AC-AD-E25B.3 · İlk dokunuş veritabanını değiştirmez.

### [E25C_Bos_Liste](Admin/Screen/E25C_Bos_Liste.md)

- [ ] AC-AD-E25C.1 · Boş bekleyen listesinde işlem düğmesi yoktur.

- [ ] AC-AD-E25C.2 · Geçmiş boşken bekleyen sayaçlar sıfırlanmaz.

- [ ] AC-AD-E25C.3 · Yenileme yeni gelen başvuruyu görünür kılar.

### [E25D_Gecmis](Admin/Screen/E25D_Gecmis.md)

- [ ] AC-AD-E25D.1 · Onaylanan Deniz ve reddedilen Ece farklı etiket alır.

- [ ] AC-AD-E25D.2 · Geçmişte karar düğmesi bulunmaz.

- [ ] AC-AD-E25D.3 · Bekleyen kayıt geçmişte tekrarlanmaz.

### [E25E_Panel_Hatasi](Admin/Screen/E25E_Panel_Hatasi.md)

- [ ] AC-AD-E25E.1 · İstek sürerken eski karar düğmeleri kullanılamaz.

- [ ] AC-AD-E25E.2 · Hata görünümünde boş liste metni yer almaz.

- [ ] AC-AD-E25E.3 · İkinci sorgu başarılıysa hata alanı kalkar.

### [E26A_Uzman_Baglantilari](Admin/Screen/E26A_Uzman_Baglantilari.md)

- [ ] AC-AD-E26A.1 · İpek için Deniz onaylı, Ada beklemededir.

- [ ] AC-AD-E26A.2 · Can için her iki alanda Atanmamış görünür.

- [ ] AC-AD-E26A.3 · Birden çok doktor varsa hiçbiri kaybolmaz.

### [E26B_Arama](Admin/Screen/E26B_Arama.md)

- [ ] AC-AD-E26B.1 · ipek sorgusu İpek sonucunu verir.

- [ ] AC-AD-E26B.2 · Boşluklardan oluşan sorgu tüm listeyi döndürür.

- [ ] AC-AD-E26B.3 · Yenilemeden sonra Can filtre dışı kalır.

### [E26C_Sonuc_Yok](Admin/Screen/E26C_Sonuc_Yok.md)

- [ ] AC-AD-E26C.1 · xyz ile hiçbir hasta satırı kalmaz.

- [ ] AC-AD-E26C.2 · Arama alanı düzenlenebilir kalır.

- [ ] AC-AD-E26C.3 · Sorgu silinince Can ve İpek yeniden görünür.

### [E26D_Dizin_Hatasi](Admin/Screen/E26D_Dizin_Hatasi.md)

- [ ] AC-AD-E26D.1 · Başarısız istek Hasta bulunamadı yazısına dönüşmez.

- [ ] AC-AD-E26D.2 · Yenileme Flutter durum hatası üretmez.

- [ ] AC-AD-E26D.3 · Yetkisiz istek hasta satırı döndürmez.

### [Kayitli_Hastalar](Admin/Screen/Kayitli_Hastalar.md)

- [ ] AC-AD-E26.1 · Uzmanı olmayan Can da listelenir.

- [ ] AC-AD-E26.2 · Yenile arama metnini ve filtreyi korur.

- [ ] AC-AD-E26.3 · Özel mesajlar ve sağlık notu görünmez.
