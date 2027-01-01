# Sunum katmanı • Dosya ve bileşen ayrımı

PatientDashboard ekranı portal iskeleti, sekmeler ve kartları yönetir. patient_profile.dart ana dosyanın part parçasıdır. PatientSchedule hem küçük özeti hem _Week görünümünü üretir. İlaç ve yemek satırları aynı yerleşimi paylaşır. Konuşma önizlemesi ve bildirim paneli message_inbox.dart içindedir.

## Haftalık şerit
Beyaz kart 20 dp köşe, sol/üst/sağ/alt iç pay 10/16/10/14. Renkli simge dairesi ile metin arasında 10 dp. Başlık 19 sp kalın #104F4B, tarih #526865. Sağdaki Bugün yalnız başka gün seçildiğinde görünür. 16 dp boşluk, yatay kaydırılan Pzt Sal Çar Per Cum Cmt Paz. Her kutu genişliği (iç genişlik / 7) değerini 38–100 dp arasında sınırla. Yatay marj 1, dikey iç boşluk 9, köşe 14. Gün 12 sp, 4 dp boşluk, sayı 17 sp, 5 dp boşluk, 3 dp yarıçaplı işaret. Plan yoksa saydam. Seçili hücre renkli ve beyaz yazılı. Seçili olmayan bugün beyaz üzerine vurgu %9. Diğerleri beyaz ve #274743 yazı. 12 dp sonra açıklama 12 sp.

Karttan 20 dp sonra durum 17 sp kalın. Bugünde 10 dp boşluk, 7 dp kalınlık ve 8 dp köşeli ilerleme, 10 dp sonra açıklama. 12 dp sonra kayıtlar. Gün boşsa ilerleme yerine 18 yatay ve 32 dikey boşluklu beyaz kart. Aktif günün satırında işaret sağda. Başka günlerde saat ve detaylar görünür, kutucuk yoktur.

## Uygulama ayrıntıları

Aynı satırı iki farklı sekmede gösterirken ortak bileşeni kullan. Başlık uzun olduğunda simgelerin ve eylemlerin yerini koru. Yükleniyor, boş liste, hata ve dolu liste durumlarını ayrı ayrı doğrula.
