# Sağlık Takip Mobil • Prompt dizini

**[Yalnızca 177 kabul kriterini liste halinde aç](00_Kabul_Kriterleri.md)**

**[177 kabul kriteri ve 131 renk kaydını dosya ve satırlarıyla aç](00_Kabul_ve_Renk_Dizini.md)**

**Doktor paneli** için [ayrıntılı ekran promptları ve görseller](Doctor/README.md) önceliklidir.

**Diyetisyen paneli** için [ayrıntılı ekran promptları ve görseller](Dietitian/README.md) önceliklidir.

**Hasta paneli** için [ayrıntılı ekran promptları ve görseller](Patient/README.md) önceliklidir.

## Uygulama sözleşmesi

[64 görselin karşılık geldiği ekranları aç](Ekran_Dizini.md). Hasta panelinde 17, doktor ve diyetisyen panellerinde ayrı ayrı 19 ekran belgesi bulunur. Aynı ekranın farklı durumları için yeni bir rota oluşturma. Hasta kodları H, doktor kodları DR, diyetisyen kodları DY ile başlar.

### Yapay zekâya verilecek görev

> Mevcut flutter_application_1 projesinde seçilen rolün arayüzünü üret. İlgili rolün README dosyasındaki sırayı izle. Her ekranın dört promptunu sırayla uygula. Görseldeki yerleşimi gerçek Flutter bileşenleriyle kur. Gezinmeyi, etiketleri, renkleri ve erişim sınırlarını koru. Durumlar arasında gerçek eylemlerle geç. Aynı kartı kullanan iki görünüm için ortak bileşeni yeniden kullan. Sonunda kabul maddelerini kimlikleriyle raporla. Çalıştırılmayan kontrolleri açıkça belirt.

### P-01 · Bağlamı hazırla

Projeyi, prompts ve docs klasörlerini birlikte aç. İstenen rolün Rules, Security ve Layers dosyalarını oku. Kimlik doğrulama ve yetkiyi Security, iş kurallarını Domain, veri erişimini Persistence, ortak bileşenleri Presentation belirler. Görselde bir eylemin görünmesi kullanıcıya yazma yetkisi vermez.

### P-02 · Özelliği üret

Modules içinden özelliğin davranışını al. Screen içinde giriş, yerleşim, etkileşim ve görsel doğrulama adımlarını uygula. Ortak etiket ve boyutlar için Rules belgesine, ekrana özgü ölçüler için ilgili Screen belgesine başvur. Visual içindeki PNG dosyalarını arka plan olarak kullanma. Boş, dolu ve hata durumlarını aynı bileşenin verisiyle üret.

### P-03 · Görünümü ve davranışı doğrula

Quality altındaki örnek verileri kullan. Tarih, saat, kullanıcı, yazı tipi ve ekran boyutunu eşleştir. Her görselde ilgili rolün Quality belgesindeki beş kontrolü ayrı değerlendir. 64 görsel için toplam 320 kontrol vardır. Bir görsel birden fazla bileşene bağlıysa yalnız bir kez say. Geçen kontrol sayısını 320'ye böl. %85 üzeri için en az 273 kontrol geçmelidir. Bu oran test kapsamındaki uyumu gösterir. Yetkisiz erişim veya yanlış kayda yazma varsa sonuç puanından bağımsız olarak hatayı raporla.

Örnek akışta doktorun D02 belgesini ve 08_Gun görselini aç. Yeni ilaç planında Gün alanından Pazar seç. Kayıt değerinin 7 olduğunu ve formdaki diğer değerlerin değişmediğini doğrula. Sonucu AC-DR-D02-V08 ve işlev maddesiyle ilişkilendir.

| Rol ve durum | Kabul maddesi | Beklenen | Gözlenen | Sonuç | Kanıt |
|---|---|---|---|---|---|
| Doktor D02 | AC-DR-D02-V08 | Gün seçimi diğer alanları korur | Henüz ölçülmedi | Denenmedi | — |

## Çizelim • G09

[Modül ve kelime havuzu](Patient/Modules/Cizim_Oyunu.md) · [İletişim](Patient/Layers/Oyun.md) · [Yetki](Patient/Security/Oyun.md) · [Test](Patient/Quality/03_Oyun.md)

E13 lobi, E34 davet, E35 seçim, E36 tuval, E37 sonuç ve E14 geçmiş durumlarını birlikte uygula. İki giriş yolu için aynı oyun kodunu kullan.

## Ortak belgeler

[Proje](../docs/01-project-overview.md) · [G01–G10 gereksinimleri](../docs/02-functional-requirements.md) · [Mimari](../docs/03-technical-architecture.md) · [Katman ve özellik promptları](../docs/prompts/README.md)
