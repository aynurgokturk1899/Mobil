# E24 · Mesajlar

**Amaç** — Diyetisyen · Mesajlar görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Mesajlar.md)

## Promptlar

### P-DY-E24.1 · Giriş ve kapsam

`lib/screens/expert/clinician_panel.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. Son sekme veya Hasta Mesajları sayacı.

### P-DY-E24.2 · Yerleşim ve görsel hiyerarşi

“Mesaj gönder” başlığı, yeşil çizgi ve onaylı kişi sayısı. Altta danışan seçimi. y228'de turuncu çizgi ve “Gelen Mesajlar” sayısı. Gönderim listesi ile gelen listesini ayrı tut.

### P-DY-E24.3 · Etkileşim ve durum değişimi

Gelen kartında avatar, ad, içerik ve yerel tarih. Alt metin en fazla üç satır ve üç nokta. Sağda Yanıtla simgesi ve kişi rozeti. Sadece onaylı danışanla eşleşen satırı aç.

Gelen Mesajlar bölümünde kişi adını, mesaj önizlemesini, yerel tarihi ve okunmamış sayısını ayır. “Yanıtla” yalnız ilgili kişinin konuşmasını açsın. Liste boşsa “Henüz mesaj yok.” göster.

### P-DY-E24.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DY-E24-V17 · Mesajlar sekmesi

Mesaj gönder alanında Deneme kişi satırını, Gelen Mesajlar alanında Örnek mesaj, tarih, saat, yanıt oku ve kırmızı 1 rozetini göster.

Renk kontrolü — (12, 10) → #14532D · (285, 164) → #FFFFFF

![Mesajlar sekmesi](../Visual/17_Mesajlar.png)

## Kabul kriterleri

- [ ] **AC-DY-E24-V17** Her iki satır da aynı Deneme konuşmasını açmalı. Tek konuşma iki ayrı kişi gibi sayılmamalı.
- [ ] **AC-DY-E24-İşlev** Satır ve Yanıtla aynı E31 konuşmasını açar. Gelen kayıt yoksa “Henüz mesaj yok.”. Yeni konuşma için üst kişi listesi erişilebilir kalır.
- [ ] **AC-DY-E24-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/clinician_panel.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
