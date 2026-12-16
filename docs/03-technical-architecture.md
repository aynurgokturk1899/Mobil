# Hedef mimari

Flutter ve Dart → ekran → modül denetleyicisi → soyut repository → Supabase istemcisi → PostgreSQL. Auth oturumu kimliği sağlar. RLS her veri isteğinde geçerlidir. Realtime değişiklikleri ekranı yeniler. Bu katmanlar geliştirme hedefidir.

- lib/core altında yapılandırma, oturum geçidi ve hata eşlemesi yer alır. Ekranlarda SQL ve doğrudan ağ çağrısı bulunmaz.
- lib/models altında değişmez alan modelleri ve dönüşümler, lib/repositories altında veri erişim sözleşmeleri, lib/services altında uzak istemci ve abonelikler bulunur. Modül durumunu lib/providers, ortak bileşenleri lib/widgets yönetir.
- Örnek akışta hasta ilacı işaretler. Denetleyici yinelenen dokunuşu engeller. Repository kullanıcı oturumuyla kayıt oluşturur veya günceller. Başarıda sunucu kaydı gösterilir. Ağ hatasında önceki durum korunur ve yeniden deneme sunulur.
- Çok adımlı onay ve puan işlemlerini tek veritabanı işlemi içinde doğrula. Zamanları UTC sakla, günlük kayıtları cihazın saat dilimine göre hesapla. Liste sırası zaman ve kimlikle kararlı olsun.
- Bağlantı geri gelince son durumu tekrar sorgula. Olayları birincil anahtarla birleştir. Hesap değişince abonelikleri kapat ve önbelleği temizle. Çevrimdışı yazma kuyruğu ilk sürümde yok.
- Jakarta oyun protokolünü davranış referansı olarak kullan. Flutter için özel oda kanalı ve sunucuda tur yönetimi önerilir. Çizimler geçici olaydır. Kalıcı sonuçlar PostgreSQL'e yazılır.
- Dart dosyaları snake_case, tipler UpperCamelCase olsun. Mevcut dosyaları yeniden adlandırırken tüm importları aynı değişiklikte güncelle. Biçimlendirme, analiz ve test sonuçlarını kaydet. SQL değişikliklerini sürümlü migration ve geri dönüş planıyla sun.
