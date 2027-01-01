# E15 · Doktor Paneli

**Amaç** — Doktor · Doktor Paneli görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md)

## Promptlar

### P-DR-E15.1 · Giriş ve kapsam

`lib/screens/expert/clinician_panel.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. Onaylı doktor oturumu veya Panel sekmesi. Başlangıç tab 0.

### P-DR-E15.2 · Yerleşim ve görsel hiyerarşi

İlk satırda #087CAA, 16 dp köşeli ve 12 dp iç paylı kare içinde beyaz medical_services_outlined. 12 dp sonra “Hoş geldiniz” #51637C, altına 25 sp serif kalın #10192C “Dr. Test”. Baştaki Dr veya Dyt unvanını kaldırıp Dr. önekini yalnız bir kez yaz. Varsa uzmanlık notunu ekle. Durum satırı ekleme.

### P-DR-E15.3 · Etkileşim ve durum değişimi

Karşılama satırının ardından y152 konumunda iki sayaç. Ardından y293 konumunda Kayıtlı Hastalarım ve sayı, E23 kartları, turuncu Gelen Mesajlar başlığı ve E24 satırları. 390 dp testinde ilk kart x16 y327, genişlik 358. Başlangıçta bir hasta ve bir istek vardır.

Karşılama adını 25 sp serif yazıyla göster. Onay Bekleyenler ile mesaj sayacını farklı veri kaynaklarından hesapla. Bir sayaca dokunup geri döndüğünde kişi listesini yenile. Yenileme sırasında aynı isteğin iki kez onaylanmasına izin verme.

### P-DR-E15.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DR-E15-V01 · İlk açılış

Karşılama altında solda bir bekleyen istek, sağda bir mesaj göster. Deneme kartında baş harfi, sağlık notu yedeği, 170 cm, 65 kg ve 01.01.2000 yer alsın.

Renk kontrolü — (12, 12) → #10192C

![İlk açılış](../Visual/01_Panel.png)

#### DR-E15-V20 · Onay sonrası panel

İstek sayısını sıfıra indir. Deneme ve Yeni hasta kartlarını alt alta, baş harfleri D ve Y olacak şekilde göster. Gelen Mesajlar bölümünü aşağı taşı.

Renk kontrolü — (12, 14) → #10192C

![Onay sonrası panel](../Visual/20_Onay_Sonrasi.png)

## Kabul kriterleri

- [ ] **AC-DR-E15-V01** İlk listede tek kişi olmalı. İki sayaç kendi sekmelerini açmalı. Kartın zarfı Deneme konuşmasına gitmeli.
- [ ] **AC-DR-E15-V20** Kişi sayısı 2 olmalı. Yenilemede ikinci kart çoğalmamalı. Her zarf kendi kişisine ait konuşmayı açmalı.
- [ ] **AC-DR-E15-İşlev** Onay Bekleyenler E22, Hasta Mesajları E24, zil E06 açar. Yenile sekmeyi değiştirmez. Onay sonrası 0 yeni istek ve 2 hasta görünür. Gelen kutusu okunsa da mesaj sayısı 1 kalabilir.
- [ ] **AC-DR-E15-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/clinician_panel.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
