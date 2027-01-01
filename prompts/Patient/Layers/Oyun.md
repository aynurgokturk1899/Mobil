# Çizelim • Durum, iletişim ve sunum

- Domain katmanında SketchGame durumunu ChangeNotifier ile yönet. ready bağlantıyı, started başlatılmış maçı, playing çizim süresini, ended finali belirtir. Solo modda kanal açma.
- Supabase Realtime üzerinde kanal adını oluşturmak için cizelim-v2- önekinin sonuna oda kodunu ekle. Presence kaydına id, host ve nickname ekle. 15 saniyede hazır olmayan bağlantıda hata göster. Oda sahibi listeyi sıralı [id, ad] çiftleri olarak yayınlar. Ad yoksa Misafir ve kimliğin ilk dört karakterini kullan.
- move olayında action, from, round ve data gönder. hello ve lobby ile listeyi eşitle. launch ile sırayı sabitle. reject mesajını yalnız hedef oyuncu uygular. Oyun sırasında oyuncu ayrılırsa cancel ile maçı sonlandır. Kurucu ayrıldığında misafirleri uyar.
- start yalnız harf sayısını taşır. ink çizgilerini 120 ms gruplarla aktar. clear tuvali temizler. guess tahmin taşır. end cevabı, ilk bilenin kimliğini (pas durumunda boş) ve seçenekleri iletir. Geçmiş turdan gelen eylemleri yok say. Ekrandan ayrılırken zamanlayıcıları ve kanalı kapat.
- Çizimi bellekte tut. Her tur bitiminde hasta kimliğine göre cihaz arşivini güncelle. Misafir geçmişi oturumla sınırlıdır. Kalıcı game_* tablolarını bu akış için zorunlu kılma. E13–E37 arasındaki oyun durumlarını tek rota içinde göster. E14 alt paneldir.

## Web girişi

Bağımsız web sürümünü lib/game_main.dart girişinden derle. Flutter web kaynaklarını dış dağıtım ağına başvurmadan paketle. Varsayılan davet adresi https://cizelim-oda-33112.cheekyhedge2048.chatgpt.site/ olur. Farklı alan adında her iki istemcide GAME_URL tanımını eşleştir. QR için qr_flutter, paylaşım için share_plus kullan.

## Uygulama ayrıntıları

Web uygulamasını Çizelim! başlığıyla aç. Adres çubuğundaki daveti oyun ekranına aktar. Yeni bir misafir bağlantısı başlat. Sağlık uygulamasının kayıtlı oturumunu okuma. Geliştirme şeridini gizle.

## Çizgi aktarımı

Her parçada başlangıç ve bitiş koordinatları, renk sırası ve kalınlık olmak üzere altı tam sayı taşı. Koordinatları 0–1000, rengi 0–7, kalınlığı 0–40 aralığında doğrula. Paket başına en fazla 500 parça, tuval başına 12.000 parça kabul et. Kalınlığı ve koordinatları alıcının tuval genişliğine göre ölçekle.
