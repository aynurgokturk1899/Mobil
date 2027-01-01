# Yerel sohbet ve arşiv

Hasta kimliğiyle ayrılan güvenli cihaz deposunda gokturk.v1.{patientId} anahtarını kullan. Yeni sohbet açarken önceki konuşmaları koru. Kullanıcının yazdığı soru ve yalnız son üç soru-yanıt çifti yerel servise gider. Ağ hatasında yanıt uydurma. Kullanıcının sorusunu yeniden deneyebilmesi için koru. Favori, silme ve arşiv yükleme hatalarını ayrı ele al. Cihazda kaydetme başarısızsa “Değişiklik cihaza kaydedilemedi.” göster.

Örnek görsel üretiminde ask bağımlılığı yerine sabit test yanıtı ver. Gerçek servise soru gönderme.

## Uygulama ayrıntıları

Boş soru veya devam eden işlem varsa gönderme. 300 karakter aşılırsa “Sorunu 300 karaktere kısalt.” göster. Son üç konuşma çiftini eskiden yeniye sırala ve her önceki yanıtın en çok 1000 karakterini aktar. Başarıda soru ve yanıtı birlikte kaydet, konuşma tarihini güncelle ve en üste taşı. Hatada soru girişe geri gelsin ve “Yanıt alınamadı. GöktürkAI bağlantısını kontrol edip tekrar dene.” görünsün.

[Eğitim ve telefon bağlantısı](GokturkAI_Egitim.md)
