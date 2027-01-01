# Modül gereksinimleri

G iş kuralı, E ekran, P prompt, T test kimliğidir. Tüm maddeler hedef davranışı tanımlar.

## G01 • Hesap ve profil

Auth ile kayıt, giriş, parola yenileme ve çıkış sağla. Kayıt sonrası doğrulama gerekiyorsa bekleme ekranını göster. Profilden yalnız izin verilen alanları güncelle.

E1, E2, E3, E4, E5 · [P01 geliştirme talimatı](prompts/06_hesap_ve_profil.md) · T01A ve T01B

## G02 • Uzman bağlantıları ve paneller

Hasta kayıt sırasında isteğe bağlı bir doktor ve bir diyetisyen seçer. Oturum açılınca seçimi doğrula. Uzman kendi bekleyen listesinden onaylar. Hasta panelinde bugünkü planlar, uzman panelinde bekleyen sayı ve onaylı hastalar gösterilir.

E2, E7, E15, E16, E19, E22, E23 · [P02 geliştirme talimatı](prompts/07_uzman_baglantilari_ve_paneller.md) · T02A ve T02B

## G03 • İlaç takibi

Doktor hasta seçip ad, doz, saat, gün ve tarih aralığıyla plan oluşturur, düzenler veya arşivler. Hasta haftalık listede bugün için alındı işaretini değiştirir. Diyetisyen salt okunur takvimi görür.

E8, E17, E21 · [P03 geliştirme talimatı](prompts/08_ilac_takibi.md) · T03A ve T03B

## G04 • Beslenme takibi

Diyetisyen hasta ve gün seçip öğün ile porsiyonu kaydeder, düzenler veya arşivler. Hasta günlük tamamlanma durumunu değiştirir. Doktor planı okur.

E9, E18, E20 · [P04 geliştirme talimatı](prompts/09_beslenme_takibi.md) · T04A ve T04B

## G05 • Mesajlaşma

Onaylı hasta ve uzman arasında alıcı seçimi, zaman sıralı geçmiş ve canlı gönderim sağla. Göndereni oturumdan türet. Bağlantı kesilince aynı client_id ile yeniden dene.

E12, E24 · [P05 geliştirme talimatı](prompts/10_mesajlasma.md) · T05A ve T05B

## G06 • Sağlık ölçümleri

Hasta ölçüm türü, değer, birim ve zaman girer. Kendi ölçümlerini listeler, düzeltir veya siler. Aynı tür ve birimdeki kayıtları zamana göre göster.

E10 · [P06 geliştirme talimatı](prompts/11_saglik_olcumleri.md) · T06A ve T06B

## G07 • Su takibi

Hasta pozitif tam sayı olarak mililitre girer. Kendi kayıtlarını listeler, düzeltir veya siler. Her işlemden sonra yerel gün toplamını yeniden hesapla.

E11 · [P07 geliştirme talimatı](prompts/12_su_takibi.md) · T07A ve T07B

## G08 • Bildirimler

Uzman bağlantıyı onayladığında sunucu hastaya uygulama içi bildirim üretir. Hasta bildirimi okundu olarak işaretler. İlgili ekranı açarken yetkiyi tekrar doğrula.

E6 · [P08 geliştirme talimatı](prompts/13_bildirimler.md) · T08A ve T08B

## G09 • Çizim oyunu

Hasta veya web misafiri kodla katılır. Oda sahibi 2–5 kişide başlatır. Herkes iki kez çizer. 60 saniyede ilk doğru tahmin takıma 10 puan getirir. Finalde toplam puan ve tur sonuçları görünür.

E13, E14, E34–E37 · [P09 geliştirme talimatı](prompts/14_cizim_oyunu.md) · T09A ve T09B


## G10 • Uzman onayı

E25 yöneticisi doğrulanmış e-posta ve tamamlanmış profille gelen başvurunun rolünü, kurumunu ve kimliğini kontrol eder. Onay uzman panelini açar. Ret durumunda uzman yetkisi verilmez. Kullanıcı durumunu yenileyebilir. [P10](prompts/15_yonetici_paneli.md) ve T10A–T10D.
