# Görsel doğrulama

[Kabul ve renk dizini](../../00_Kabul_ve_Renk_Dizini.md) · [Görseller](../../Ekran_Dizini.md)

Her PNG için aynı veri ve görünüm boyutuyla yeni bir görüntü al. Animasyonları bitir. Saat ve rastgele seçimleri sabitle. Alt panellerin arkasındaki ekran dahil tam kareyi karşılaştır. Her görselin dosya adını, beklenen ve gözlenen farkı, ekran görüntüsünün yolunu, cihazı ve Flutter sürümünü raporla.

1. Flutter widget testinde MediaQuery boyutu 390 × 844, DPR 1, sistem iç boşlukları sıfır, metin ölçeği 1.0. MaterialIcons ve Roboto yükle. Farklı cihazlarda serif ve sembol fontları birkaç piksel değişebilir.
2. Referansı değiştirmeden yeni çıktıyı ayrı klasöre al. Aynı ortamda matchesGoldenFile ile karşılaştır. Fark çıkarsa önce üst ve alt çubuk, ardından kart kenarları, satır yükseklikleri, metin ve renkleri denetle. Referansı yeni görüntüyle otomatik ezme.
3. 18 karenin her birinde doğru metin ve sıra, doğru renk, ana sınırların ±2 dp içinde olması, doğru simgeler ve doğru etkileşim için ayrı geçti/kaldı kaydı tut. 90 kontrolün tamamı hedeftir. Çalıştırılmayanı geçti sayma. Bu oran kullanıcı arayüzü kontrol sonucudur.
4. E34 için üç kişilik lobi, E37 için altı tur sonunda Ada 30, Can 25, Ece 20 kullan. [Oyun senaryolarını](03_Oyun.md) ayrıca çalıştır.
