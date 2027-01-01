# Görsel ve işlevsel kabul

[Kabul ve renk dizini](../../00_Kabul_ve_Renk_Dizini.md) · [Görseller](../../Ekran_Dizini.md)

Kaynak PNG dosyalarını koru. Aynı veriyi, cihaz boyutunu ve tema ayarını kullanarak yeni görüntüleri ayrı klasöre al. Flutter testinde animasyonlar durunca ekranı yakala. Önce birebir piksel farkına, sonra yazı tipine ve yerleşime bak. Ana bileşen sınırlarında 2 dp üzerinde sapmayı raporla. Sistem alanlarını iki tarafta da aynı biçimde hariç tut.

Her görselde aşağıdaki beş kontrolü geçti, kaldı veya çalıştırılmadı olarak kaydet.

1. Başlıklar, Türkçe metinler ve veriler aynı sırada.
2. Kart, alan, menü ve çubuk konumları tolerans içinde.
3. Renkler, simgeler ve seçili durumlar eşleşiyor.
4. Eylem doğru rotayı veya beklenen durumu açıyor.
5. Geri dönüş, hata ve rol kısıtları korunuyor.

23 görsel × 5 kontrol = 115 kontrol. Başarı sayısını 115'e böl. Bu değerlendirme gözlemlenen uyumu ölçer. Yetkisiz yazma varsa sonucu reddet. Ayrıca 320 dp ve 1,3 yazı ölçeğiyle taşmayı kontrol et. Mevcut projede flutter test test/doctor_panel_test.dart --plain-name "Dar ekranda doktor" komutuyla onay, mesajlaşma ve yemek planının salt okunur olmasını sına. Sunucu yetkisini widget testinden bağımsız doğrula.
