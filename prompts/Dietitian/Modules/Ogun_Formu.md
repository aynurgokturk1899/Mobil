# MealPlanForm • Ekleme ve düzenleme

Aynı formu yeni kayıt ve seçili satır için kullan. Beş TextEditingController ve ayrı gün seçimi tut. Öğün adı, Porsiyon, Saat aralığı (isteğe bağlı), Yemek listesi ve Kalori (isteğe bağlı) sırasını koru. Önerileri D03, D04 ve D05 ekranlarından al. Seçenekler yazmayı engellemez. Liste seçiminde yalnız ilgili alanı değiştir. Hata metinleri form doğrulandığında hesaplanır. Hatalı gönderimden sonra kullanıcı yazarken eski hata yeniden doğrulamaya kadar kalabilir.

Kalori sayısal klavye, yemek listesi en az dört satırlı çok satır giriş, kalanlar tek satırlı. Kaydetme sırasında tekrar gönderimi engelle. Başarıda formu kapat ve listeyi yenile. Hata halinde değerleri ve seçili günü koru.

## Uygulama ayrıntıları

Yeni öğün ve Öğünü düzenle durumlarını aynı formda yönet. Düzenleme sırasında gün, öğün, porsiyon, saat aralığı, açıklama ve kalori alanlarını kayıtla doldur. Zorunlu seçim boşsa “Bu alan gerekli” göster. Kalori boş bırakılabilir. Doluysa 0–2147483647 arasında tam sayı kabul et. İşlem sırasında düğmeyi “Kaydediliyor…” yap.
