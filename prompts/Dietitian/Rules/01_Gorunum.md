# Diyetisyen • Görsel sözleşme

Mevcut Flutter uygulamasında Material 3 açık tema, #0D9488 tabanlı renk paleti, material_ui ve kilit dosyasındaki sürümleri kullan. Türkçe karakterleri ve düğme yazılarını koru. 390 × 844 dp, 1.0 yazı ölçeği ve piksel oranı 1 ile karşılaştır. Testte sistem çubuğu payı sıfır. Cihazda SafeArea payını bir kez uygula. Genel yazı Roboto. Yalnız karşılama adı serif. Simgeler Material Icons. Kendi logonu, profil fotoğrafını, yeni sekme veya kayan düğme ekleme.

## Panel çerçevesi
Zemin #F4FBF6. Üst çubuk y0–56, alt çubuk y774–844, ikisi de #14532D. Solda x16, beyaz 19 sp kalın başlık. Sağda 48 dp merkez aralığıyla Bildirimler, Yenile, Çıkış yap. Zil notifications_none_rounded, diğerleri refresh, logout. Zilde ve Mesajlar hedefinde toplam okunmamış sayısını aynı kaynaktan al. Sıfırsa rozeti kaldır.

Alt çubuk yüksekliği 70 dp. Beş eşit hedefin orta noktaları x39,117,195,273,351. Etiketler 11 sp. Seçili simge ve yazı beyaz, diğerleri white70. Seçili kapsül #16834A. Sekme başlığı ve alt etiket farklı olabilir.

| Sıra | Alt etiket | Üst başlık | Simge |
|---|---|---|---|
| 0 | Ana Sayfa | Diyetisyen Paneli | home_outlined |
| 1 | Onaylar | Onay İstekleri | how_to_reg_outlined |
| 2 | Yemekler | Yemek Çizelgesi | restaurant_outlined |
| 3 | İlaçlar | İlaç Planları | medication_outlined |
| 4 | Mesajlar | Mesajlar | mail_outline |

Sekmelerde liste üst ortalı, maksimum 760 dp. Dış pay sol 16, üst 20, sağ 16, alt 30. Tek sütun. AlwaysScrollableScrollPhysics, RefreshIndicator ve sekmeye özgü anahtar kullan. Ayrıntıya geçişte panel çubuklarını kaldır. Alt sayfalarda AppBar varsayılan açık yüzey, öğün formunda koyu yeşil, konuşmada mavi olsun. Düzen genişliğe uyarlansın. Örnek koordinatları sabit konumlandırma için kullanma.

## Uygulama ayrıntıları

Alt gezinme çubuğunu 70 dp yüksekliğinde tut. Etiketler 11 sp olsun. Dar ekranda bütün sekmeler ulaşılabilir kalmalı. Seçili sekmenin rengini ve başlığını birlikte güncelle.
