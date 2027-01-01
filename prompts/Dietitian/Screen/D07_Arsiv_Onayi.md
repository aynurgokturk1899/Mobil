# D07 · Plan arşivlensin mi?

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_patient_page.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. E20 Arşivle eylemi. Arkadaki liste yerinde kalır.

## Yerleşim
Ortada Material AlertDialog. 390 dp referansta x55 y328, genişlik 280, yükseklik 188. Arka katmanı karart. “Plan arşivlensin mi?” başlığı, altında seçili ad Kahvaltı.

## İçerik ve durum
Alt sağda Vazgeç metin düğmesi, yanında Arşivle dolgulu düğme. Vazgeç, geri ve dışarı dokunma yazma üretmez.

## Kabul
Onayda UTC archived_at gönder, geçmişi silme. Son aktif kayıt arşivlenince “Aktif plan yok.” görünür.

## Görsel referans

![14_Arsivle](../Visual/14_Arsivle.png)

![22_Arsiv_Sonrasi](../Visual/22_Arsiv_Sonrasi.png)

## Uygulama ayrıntıları

“Plan arşivlensin mi?” sorusunun altında seçilen kaydın adını göster. Vazgeç, geri ve dışarı dokunma işlemleri veriyi değiştirmesin. Yalnız Arşivle onayında arşiv tarihini kaydet.
