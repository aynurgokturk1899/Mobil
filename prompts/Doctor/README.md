# Doktor paneli • Flutter uygulama promptları

**[177 kabul kriteri ve 131 renk kaydını dosya ve satırlarıyla aç](../00_Kabul_ve_Renk_Dizini.md)**

[Görsel durum dizini](../Ekran_Dizini.md) · [Üretim ve kabul sırası](../README.md)


Bu klasörü görselleriyle birlikte paylaş. Paket onaylı doktor oturumundan başlar. Ana sayfa, hastalar, istekler, ilaç yönetimi, yemek planları ve mesajlaşmayı kapsar.

## Yapay zekâya verilecek komut

> Önce Rules, Security ve Layers belgelerini oku. Modules altındaki ortak işlemleri tek kez uygula. Screen dosyalarını aşağıdaki sırada ve her birinin bağlantılı PNG görselleriyle birlikte incele. Mevcut Flutter projesinde yalnız doktor rolünü tamamla. Paylaşılan bileşenlerde diyetisyen ve hasta davranışlarını koru. Kart, sekme ve açılır menülere gereksiz yeni rota ekleme. Doktorun ilaç planı düzenleme yetkisini koru. Görselleri uygulamaya arka plan olarak gömme. Sabit verileri yalnız testte kullan. Quality adımlarını çalıştır ve görsel farkları, başarısız kontrolleri ve çalıştırılamayan testleri raporla.

## Ortak görevler

- [Doktor • Görsel sözleşme](Rules/01_Gorunum.md)
- [Doktor oturumu](Security/Authentication.md)
- [Hasta erişimi](Security/Authorization.md)
- [İş kuralları ve gezinme](Layers/Domain.md)
- [Veri erişimi](Layers/Persistence.md)
- [Ortak bileşenler](Layers/Presentation.md)
- [_PlanForm • Doktorun ilaç formu](Modules/Ilac_Formu.md)
- [Gelen kutusu ve konuşma](Modules/Mesajlar.md)
- [Ortak plan ayrıntısı](Modules/Planlar.md)
- [Ortak test verisi](Quality/01_Ornek_Veriler.md)
- [Görsel ve işlevsel kabul](Quality/02_Karsilastirma.md)

## Ekran ve bileşen sırası

| Görev | Kaynak | Görsel numaraları |
|---|---|---|
| [E15 · Doktor Paneli](Screen/E15_Panel.md) | clinician_panel.dart | 1,20 |
| [E15A · Onay ve mesaj sayaçları](Screen/E15A_Sayaclar.md) | clinician_panel.dart | 1 |
| [E23 · Kayıtlı Hastalarım kartı](Screen/E23_Hasta_Karti.md) | clinician_panel.dart | 1,20 |
| [E22 · Onay İstekleri](Screen/E22_Onay_Istekleri.md) | clinician_panel.dart | 3,19 |
| [E16A · İlaçlar sekmesi](Screen/E16A_Ilaclar.md) | clinician_panel.dart | 4 |
| [E17 · Hastanın ilaç yönetimi](Screen/E17_Ilac_Yonetimi.md) | clinician_patient_page.dart | 5,12,22 |
| [D01 · Yeni ilaç planı](Screen/D01_Yeni_Ilac_Plani.md) | clinician_patient_page.dart | 6,11 |
| [D02 · Gün seçimi](Screen/D02_Gun.md) | clinician_patient_page.dart | 8 |
| [D03 · Saat seçimi](Screen/D03_Saat.md) | clinician_patient_page.dart | 9 |
| [D04 · Başlangıç tarihi](Screen/D04_Baslangic.md) | clinician_patient_page.dart | 10 |
| [D05 · Bitiş tarihi ve temizleme](Screen/D05_Bitis.md) | clinician_patient_page.dart | 21 |
| [D06 · Plan düzenleme](Screen/D06_Ilac_Duzenle.md) | clinician_patient_page.dart | 13 |
| [D07 · Arşivleme onayı](Screen/D07_Arsiv.md) | clinician_patient_page.dart | 14,22 |
| [D08 · Zorunlu alan ve tarih hataları](Screen/D08_Form_Hatalari.md) | clinician_patient_page.dart | 7,23 |
| [E16B · Yemekler sekmesi](Screen/E16B_Yemekler.md) | clinician_panel.dart | 15 |
| [E18 · Hastanın yemek planı](Screen/E18_Yemek_Plani.md) | clinician_patient_page.dart | 16 |
| [E24 · Mesajlar](Screen/E24_Mesajlar.md) | clinician_panel.dart | 17 |
| [E06 · Bildirimler](Screen/E06_Bildirimler.md) | message_inbox.dart | 2 |
| [E31 · Hastala konuşma](Screen/E31_Hasta_Sohbeti.md) | patient_messages_screen.dart | 18 |

PNG'ler Flutter widget testinde kurgu kayıtlarla oluşturuldu. Roboto ve Material Icons yüklendi. Serif örneği için Times Bold kullanıldı. Gerçek cihazın yazı tipi ve sistem çubukları küçük farklar yaratabilir. Görsel numaraları kayıt sırasını belirtir. Örneğin formun gün menüsü 08 numaralı görseldir.
