# _PlanForm • Doktorun ilaç formu

Yeni plan ve düzenleme aynı widget'ı kullanır. Satır yoksa medication_name, dosage ve instruction boş, day 0, period 09:00, start_date cihazın yerel günü ve end_date null. Düzenlemede var olan değerleri getir. Saatin ilk beş karakterini göster. Alan değiştiğinde metni kırp. Form doğrulanmadan repository çağırma.

Takvimde 01.01.1900 ile 01.01.2200 arasında seçim yapılabilir. İlk tarih seçiminde start, bitişte varsa end yoksa start açılır. Bitişin erken olması takvimi bloke etmez. Kaydet sırasında hatayı göster. Bitiş yanındaki temizle simgesi end değerini null yapar. İki kez dokunulsa da busy süresince yeni kayıt oluşturma. Başarıda formu kapat ve listeyi yenile. Hata halinde taslak ve seçili hasta korunur.

## Uygulama ayrıntıları

Yeni kayıtta saat 09:00 ve başlangıç bugün olsun. Düzenlerken kayıtlı gün, saat, ad, doz, açıklama ve tarihleri yükle. Tarih seçiminde 1900–2200 aralığını kullan. Aynı gün başlangıç ve bitiş geçerlidir. Bitiş daha erkense “Bitiş tarihi başlangıçtan önce olamaz.” uyarısı ver. Hata halinde kullanıcının diğer seçimlerini koru.
