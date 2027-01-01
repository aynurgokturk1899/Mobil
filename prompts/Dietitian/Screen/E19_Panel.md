# E19 · Diyetisyen Paneli

**Amaç** — Diyetisyen · Diyetisyen Paneli görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md)

## Promptlar

### P-DY-E19.1 · Giriş ve kapsam

`lib/screens/expert/clinician_panel.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. Onaylı diyetisyen oturumu veya Ana Sayfa sekmesi. Başlangıç tab 0.

### P-DY-E19.2 · Yerleşim ve görsel hiyerarşi

İlk satırda #14964B, 16 dp köşeli ve 12 dp iç paylı kare içinde beyaz spa_outlined. 12 dp sonra “Hoş geldiniz” #51637C, altına 25 sp serif kalın #10192C “Dyt. Test”. Baştaki Dr veya Dyt unvanını kaldırıp Dyt. önekini yalnız bir kez yaz. Varsa uzmanlık notunu ekle. 14 dp sonra 16 dp #13803E onay simgesi, 7 dp aralık ve #14633C w600 “Danışan listesi güncellendi”.

### P-DY-E19.3 · Etkileşim ve durum değişimi

20 dp sonra y186'da iki sayaç. Ardından y327'de Aktif Danışanlarım ve sayı, E23 kartları, turuncu Gelen Mesajlar başlığı ve E24 satırları. 390 dp testinde ilk kart x16 y361, genişlik 358. Başlangıçta bir danışan ve bir istek vardır.

Karşılama adını 25 sp serif yazıyla göster. Onay Bekleyenler ile mesaj sayacını farklı veri kaynaklarından hesapla. Bir sayaca dokunup geri döndüğünde kişi listesini yenile. Yenileme sırasında aynı isteğin iki kez onaylanmasına izin verme.

### P-DY-E19.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DY-E19-V01 · İlk açılış

Karşılama altında solda bir bekleyen istek, sağda bir mesaj göster. Deneme kartında baş harfi, sağlık notu yedeği, 170 cm, 65 kg ve 01.01.2000 yer alsın.

Renk kontrolü — (12, 12) → #14532D

![İlk açılış](../Visual/01_Panel.png)

#### DY-E19-V20 · Onay sonrası panel

İstek sayısını sıfıra indir. Deneme ve Yeni hasta kartlarını alt alta, baş harfleri D ve Y olacak şekilde göster. Gelen Mesajlar bölümünü aşağı taşı.

Renk kontrolü — (12, 14) → #14532D

![Onay sonrası panel](../Visual/20_Onay_Sonrasi.png)

## Kabul kriterleri

- [ ] **AC-DY-E19-V01** İlk listede tek kişi olmalı. İki sayaç kendi sekmelerini açmalı. Kartın zarfı Deneme konuşmasına gitmeli.
- [ ] **AC-DY-E19-V20** Kişi sayısı 2 olmalı. Yenilemede ikinci kart çoğalmamalı. Her zarf kendi kişisine ait konuşmayı açmalı.
- [ ] **AC-DY-E19-İşlev** Onay Bekleyenler E22, Hasta Mesajları E24, zil E06 açar. Yenile sekmeyi değiştirmez. Onay sonrası 0 yeni istek ve 2 danışan görünür. Gelen kutusu okunsa da mesaj sayısı 1 kalabilir.
- [ ] **AC-DY-E19-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/clinician_panel.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
