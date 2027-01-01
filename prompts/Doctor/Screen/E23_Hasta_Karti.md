# E23 · Kayıtlı Hastalarım kartı

[Doktor dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_panel.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. E15 içinde her onaylı hasta için bir kart. Ayrı detay sayfası oluşturma.

## Yerleşim
Ortak beyaz kart içine 14 dp pay. Sol üst baş harf avatarı, 12 dp sonra 17 sp kalın kullanıcı adı, sağda #2256AC zarf ve “Mesaj gönder” açıklaması. 8 dp altında sağlık notu #A52943, null ise blueGrey “Sağlık notu girilmemiş”. E-posta yalnız doluysa görünür.

## İçerik ve durum
Boy cm, kilo kg, cinsiyet ve doğum tarihi sırasıyla kompakt Chip. Arka plan #EEF7FA, kenarlıksız, Wrap aralığı 8, satır aralığı 4. Divider altında medication_outlined simgeli “İlaç Yönetimi” ve restaurant simgeli “Yemek Planı”.

## Kabul
Zarf E31, ilk düğme E17, ikinci E18 açar. “Deneme” için 170 cm, 65 kg ve 01.01.2000 görülmeli. “Yeni hasta” kartında eksik alanlar boş etiket üretmemeli.

## Görsel referans

![01_Panel](../Visual/01_Panel.png)

![20_Onay_Sonrasi](../Visual/20_Onay_Sonrasi.png)

## Uygulama ayrıntıları

Kişinin adını ve Mesaj gönder eylemini üstte tut. Sağlık bilgisi boşsa “Sağlık notu girilmemiş” yaz. E-posta, boy, kilo, cinsiyet ve doğum tarihini aynı kişiye bağla. İlaç ve yemek eylemlerinin doğru kişiyi açtığını iki ayrı kayıtla doğrula.
