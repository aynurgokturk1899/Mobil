# E13 · Oyun odası

**Amaç** — Hasta · Oyun odası görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Cizim_Oyunu.md) · [Oda](../Layers/Oyun.md) · [Misafir](../Security/Oyun.md) · [Oyun testleri](../Quality/03_Oyun.md)

## Promptlar

### P-H-E13.1 · Giriş ve kapsam

Portalın Oyun sekmesinden veya bağımsız web davetinden aç.

### P-H-E13.2 · Yerleşim ve görsel hiyerarşi

Hasta portalında Oyun sekmesinden aç. Web misafiri doğrudan bu görünüme gelir. Koyu zeminde çizim simgesi, degrade ÇİZELİM!, alt başlık ve en fazla 16 karakterli isteğe bağlı takma ad alanını sırala. Normal girişte Oda oluştur, kod alanı, Kodla katıl, Oyun geçmişi ve Tek başıma çiz eylemlerini koru. Tek kişilik seçim doğrudan E35 açar.

Davet adresindeki oda parametresini kırp ve büyük harfe çevir. Tam 10 karakter kabul et. I, O, 0 ve 1 geçersizdir. ABCDE23456 için kodu ve Odaya katıl eylemini göster. Kullanıcı dokunana kadar odaya bağlanma. Geçersiz bağlantıda elle girişe izin ver. ABC234 ile “10 karakterli oda kodunu gir.” hatasını doğrula.

### P-H-E13.3 · Etkileşim ve durum değişimi

Zemin #16192F, kart #242B4A, ana vurgu #FFD34D, turuncu #FF733D ve ikincil metin #C2CBE5 olsun. Üst başlığı 18 sp kalın yap. İçeriği 440 dp ile sınırla. Kart köşeleri 24 dp, iç boşluk 18 dp olsun. Düğmeler en az 54 dp yüksekliğinde, köşeleri 16 dp ve etiketleri 16 sp kalın olsun. Birincil düğmede #FF733D ile #FFA248 arasında yatay geçiş kullan. Başlığın üstünde eğik kâğıt, dalgalı çizgi ve sarı kalem çiz.

### P-H-E13.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### H-E13-V07 · Oyun girişi

Davet parametresi olmadan aç. Takma ad alanının altında oluşturma, kodla katılım, oyun geçmişi, alıştırma ve gizlilik uyarısını sırala.

Renk kontrolü — (16, 150) → #16192F

![Oyun girişi](../Visual/07_Oyun.png)

## Kabul kriterleri

- [ ] **AC-H-E13-V07** Boş kodda hata alanı görünmeli. Tek başıma çiz bağlantı beklemeden kelime seçimini açmalı.
- [ ] **AC-H-E13-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Mevcut oyun rotasındaki durumu koru. Sağlık verilerini davet veya oda olaylarına ekleme.

## Çıktılar

‘lib/screens/patient/game_room_screen.dart’, ‘lib/screens/patient/sketch_game.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
