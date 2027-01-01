# D07 · Arşivleme onayı

[Doktor dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_patient_page.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. E17 → Arşivle. Arkada aynı hasta ve kart kalır.

## Yerleşim
Karartılmış ekran üzerinde x55 y328 yaklaşık 280 × 188 dp Material AlertDialog. Başlık “Plan arşivlensin mi?”. Altına seçili ilacın adını yaz. Örnekte Plan A.

## İçerik ve durum
Sağ altta Vazgeç metin düğmesi ve Arşivle dolgulu kapsül. Dışarı dokunma, geri ve vazgeçme yazma üretmez.

## Kabul
Onayda archived_at UTC damgası gönder. Plan aktif listeden kaybolur. Geçmiş kullanım kayıtları korunur. Son plan kalktıysa “Aktif plan yok.” görünür.

## Görsel referans

![14_Arsivle](../Visual/14_Arsivle.png)

![22_Arsiv_Sonrasi](../Visual/22_Arsiv_Sonrasi.png)

## Uygulama ayrıntıları

“Plan arşivlensin mi?” sorusunun altında seçilen kaydın adını göster. Vazgeç, geri ve dışarı dokunma işlemleri veriyi değiştirmesin. Yalnız Arşivle onayında arşiv tarihini kaydet.
