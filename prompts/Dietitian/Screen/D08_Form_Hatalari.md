# D08 · Alan doğrulama durumları

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/meal_plan_form.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. Yeni öğünde boş gönderim veya düzenlemede geçersiz kalori.

## Yerleşim
Hatalı alanın sınırı ve etiketi kırmızı olur. Altına bir hata satırı açılır. Boş Öğün adı ve Porsiyon için ayrı “Bu alan gerekli” yaz. İki hatada Kaydet başlangıcı y760'a iner.

## İçerik ve durum
Negatif, kesirli veya sınır üstü kaloriyi “Sıfır veya pozitif tam sayı girin” ile reddet. Diğer alanları silme. Doğrulama Kaydet sırasında yapılır, eski hatalar yeniden doğrulamaya kadar kalabilir.

## Kabul
−1 ile sunucu çağrısı olmamalı. 0 veya boş değer geçerli. Hatalı form kaydırılabilmeli, klavyede Kaydet erişilebilir olmalı.

## Görsel referans

![07_Zorunlu_Alanlar](../Visual/07_Zorunlu_Alanlar.png)

![23_Kalori_Hatasi](../Visual/23_Kalori_Hatasi.png)

## Uygulama ayrıntıları

İlk hatalı denemede veritabanına yazma. Geçerli alanları ve seçilen günü koru. Hatalı değeri düzelttikten sonra yeniden gönderildiğinde yalnız bir plan oluşmalı.
