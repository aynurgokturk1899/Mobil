# Hasta Portalı • Flutter arayüz promptları

**[239 kabul kriteri ve 371 renk kaydını dosya ve satırlarıyla aç](../00_Kabul_ve_Renk_Dizini.md)**

[Görsel durum dizini](../Ekran_Dizini.md) · [Üretim ve kabul sırası](../README.md)


Bu klasörü görsellerle birlikte ver. Hasta paneli oturum gerektirir. Çizelim web misafirleri doğrudan E13 ile başlar. Kodda bağlı olmayan ölçüm ve su sayfalarını, uzman ve yönetici panellerini ekleme. E04–E14 mevcut kimlikleri korur. E30–E37 hasta panelinin ek görünümleridir.

## Yapay zekâya gönderilecek komut

> Hasta Portalı'nı Flutter ile yeniden üret. Önce Rules ve Security belgelerini oku. Layers içindeki Domain, Persistence ve Presentation görevlerini uygula. Modules dosyalarındaki paylaşılan bileşenleri bir kez oluştur. Aşağıdaki ekranları sırayla uygula. Her ekranın kendi Markdown talimatını ve bağlantılı PNG dosyalarını birlikte incele. Ekran başına ayrı rota varsayma. Uygulamadaki kartları, sekmeleri ve alt pencereleri koru. Görsellerdeki örnek kayıtları yalnız testte kullan. Widget ağacını gerçek kontrollerle oluştur. Sunucu yoksa aynı arayüzü test verisiyle çalıştır ve bu durumu belirt. Ekranlara yeni özellik, metin, sekme, ikon veya süsleme ekleme. Sonunda Quality kontrollerini çalıştır ve farkları raporla.

## Katmanlar ve ortak görevler

- [Hasta Portalı • Sabit görünüm](Rules/01_Gorunum.md)
- [Hasta oturumu](Security/Authentication.md)
- [Hasta erişimi](Security/Authorization.md)
- [Hasta paneli • durum ve iş kuralları](Layers/Domain.md)
- [Hasta verisi • PatientRepository](Layers/Persistence.md)
- [Sunum katmanı • Dosya ve bileşen ayrımı](Layers/Presentation.md)
- [Oyun katmanları](Layers/Oyun.md) · [Misafir ve yetkiler](Security/Oyun.md) · [Oyun testleri](Quality/03_Oyun.md)
- [Oyun durumları ve çizim](Modules/Cizim_Oyunu.md)
- [Yerel sohbet ve arşiv](Modules/GokturkAI.md)
- [Bugünkü plan kartları](Modules/Gunluk_Ozet.md)
- [Gelen kutusu ve konuşma](Modules/Mesajlar.md)
- [Uzman kartları](Modules/Uzman_Kartlari.md)
- [Görsel kontrol verisi](Quality/01_Ornek_Veriler.md)
- [Görsel doğrulama](Quality/02_Gorsel_Kontrol.md)

## Ekranlar ve durumlar

| Dosya | Görünüm | PNG |
|---|---|---|
| [E07 · Hasta Portalı](Screen/E07_Hasta_Portali.md) | PatientDashboard | 1 |
| [E04 · Hasta profil kartı](Screen/E04_Hasta_Profil_Karti.md) | PatientDashboard | 1 |
| [E05 · Profilimi düzenle](Screen/E05_Hasta_Profili_Duzenle.md) | _PatientProfile | 1 |
| [E30 · E-postayı değiştir](Screen/E30_Eposta_Degistir.md) | AlertDialog | 1 |
| [E08 · İlaçlarım](Screen/E08_Ilaclarim.md) | PatientSchedule | 3 |
| [E09 · Yemek Çizelgem](Screen/E09_Yemek_Cizelgem.md) | PatientSchedule | 1 |
| [E12 · Mesajlarım](Screen/E12_Hasta_Mesaj_Listesi.md) | PatientDashboard | 1 |
| [E06 · Bildirimler](Screen/E06_Bildirimler_Alt_Paneli.md) | showInbox | 1 |
| [E31 · Uzmanla konuşma](Screen/E31_Uzmanla_Konusma.md) | PatientMessagesScreen | 1 |
| [E32 · GöktürkAI](Screen/E32_GokturkAI.md) | GokturkChat | 1 |
| [E33 · Sohbetler](Screen/E33_GokturkAI_Arsiv.md) | _Archive | 1 |
| [E13 · Oyun odası](Screen/E13_Oyun_Lobisi.md) | GameRoomScreen | 1 |
| [E34 · Davet](Screen/E34_Oyun_Davet.md) | bekleme odası | 1 |
| [E35 · Kelime seçimi](Screen/E35_Oyun_Kelime_Secimi.md) | alıştırma ve grup oyunu | 1 |
| [E36 · Çizim ve tahmin](Screen/E36_Oyun_Tuval.md) | board | 1 |
| [E37 · Oyun sonu](Screen/E37_Oyun_Sonuc.md) | bireysel sıralama | 1 |
| [E14 · Oyun geçmişi](Screen/E14_Tur_Gecmisi.md) | showResults | 1 |

PNG dosyaları Flutter widget testinde örnek verilerle oluşturuldu. Test kopyasında Roboto ve sembol fontları yüklendi, serif için Times Bold kullanıldı. Davet durumunda ağ yerine örnek oda, mesajlarda sahte veri kaynağı kullanıldı. Android ekran görüntüsüne göre sistem alanları ve yazı tipleri değişebilir. Ölçüleri ve davranışları her ekranın kendi talimatından al.

- [Boş oyun geçmişi](Screen/E38_Bos_Gecmis.md)

- [Kelime seçimini bekleme](Screen/E39_Bekleme.md)

- [Tahmin gönderme](Screen/E40_Tahmin.md)
