# Diyetisyen paneli • Flutter uygulama promptları

**[177 kabul kriteri ve 131 renk kaydını dosya ve satırlarıyla aç](../00_Kabul_ve_Renk_Dizini.md)**

[Görsel durum dizini](../Ekran_Dizini.md) · [Üretim ve kabul sırası](../README.md)


Bu klasörü görselleriyle birlikte paylaş. Paket onaylı diyetisyen oturumundan başlar. Ana sayfa, danışanlar, istekler, yemek çizelgesi, ilaçlar ve mesajlaşmayı kapsar.

## Yapay zekâya verilecek komut

> Önce Rules, Security ve Layers belgelerini oku. Modules altındaki ortak işlemleri tek kez uygula. Screen dosyalarını aşağıdaki sırada ve her birinin bağlantılı PNG görselleriyle birlikte incele. Mevcut Flutter projesinde yalnız diyetisyen rolünü tamamla. Paylaşılan bileşenlerde doktor ve hasta davranışlarını koru. Kart, sekme ve açılır menülere gereksiz yeni rota ekleme. Diyetisyenin öğün düzenleme yetkisini koru. Görselleri uygulamaya arka plan olarak gömme. Sabit verileri yalnız testte kullan. Quality adımlarını çalıştır ve görsel farkları, başarısız kontrolleri ve çalıştırılamayan testleri raporla.

## Ortak görevler

- [Diyetisyen • Görsel sözleşme](Rules/01_Gorunum.md)
- [Diyetisyen oturumu](Security/Authentication.md)
- [Danışan erişimi](Security/Authorization.md)
- [İş kuralları ve gezinme](Layers/Domain.md)
- [Veri erişimi](Layers/Persistence.md)
- [Ortak bileşenler](Layers/Presentation.md)
- [Gelen kutusu ve konuşma](Modules/Mesajlar.md)
- [MealPlanForm • Ekleme ve düzenleme](Modules/Ogun_Formu.md)
- [Ortak plan ayrıntısı](Modules/Planlar.md)
- [Ortak test verisi](Quality/01_Ornek_Veriler.md)
- [Görsel ve işlevsel kabul](Quality/02_Karsilastirma.md)

## Ekran ve bileşen sırası

| Görev | Kaynak | Görsel numaraları |
|---|---|---|
| [E19 · Diyetisyen Paneli](Screen/E19_Panel.md) | clinician_panel.dart | 1,20 |
| [E19A · Onay ve mesaj sayaçları](Screen/E19A_Sayaclar.md) | clinician_panel.dart | 1 |
| [E23 · Aktif Danışanlarım kartı](Screen/E23_Danisan_Karti.md) | clinician_panel.dart | 1,20 |
| [E22 · Onay İstekleri](Screen/E22_Onay_Istekleri.md) | clinician_panel.dart | 3,19 |
| [E16A · Yemekler sekmesi](Screen/E16A_Yemekler.md) | clinician_panel.dart | 4 |
| [E20 · Danışanın yemek çizelgesi](Screen/E20_Yemek_Cizelgesi.md) | clinician_patient_page.dart | 5,12,22 |
| [D01 · Yeni öğün](Screen/D01_Yeni_Ogun.md) | meal_plan_form.dart | 6,11 |
| [D02 · Gün seçimi](Screen/D02_Gun.md) | meal_plan_form.dart | 21 |
| [D03 · Öğün adı önerileri](Screen/D03_Ogun_Adi.md) | meal_plan_form.dart | 8 |
| [D04 · Porsiyon önerileri](Screen/D04_Porsiyon.md) | meal_plan_form.dart | 9 |
| [D05 · Saat aralığı önerileri](Screen/D05_Saat_Araligi.md) | meal_plan_form.dart | 10 |
| [D06 · Öğünü düzenle](Screen/D06_Ogun_Duzenle.md) | meal_plan_form.dart | 13 |
| [D07 · Plan arşivlensin mi?](Screen/D07_Arsiv_Onayi.md) | clinician_patient_page.dart | 14,22 |
| [D08 · Alan doğrulama durumları](Screen/D08_Form_Hatalari.md) | meal_plan_form.dart | 7,23 |
| [E16B · İlaçlar sekmesi](Screen/E16B_Ilaclar.md) | clinician_panel.dart | 15 |
| [E21 · Danışanın ilaç planları](Screen/E21_Ilac_Plani.md) | clinician_patient_page.dart | 16 |
| [E24 · Mesajlar](Screen/E24_Mesajlar.md) | clinician_panel.dart | 17 |
| [E06 · Bildirimler](Screen/E06_Bildirimler.md) | message_inbox.dart | 2 |
| [E31 · Danışanla konuşma](Screen/E31_Danisan_Sohbeti.md) | patient_messages_screen.dart | 18 |

PNG'ler Flutter widget testinde kurgu kayıtlarla oluşturuldu. Roboto ve Material Icons yüklendi. Serif örneği için Times Bold kullanıldı. Gerçek cihazın yazı tipi ve sistem çubukları küçük farklar yaratabilir. Görsel numaraları kayıt sırasını belirtir. Örneğin formun gün menüsü 21 numaralı görseldir.
