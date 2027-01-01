# Hasta Portalı • Sabit görünüm

Flutter Material 3, açık ColorScheme.fromSeed, seedColor #0D9488, debug banner kapalı. Mevcut pubspec.lock ve material_ui paketini koru. Sıfırdan bir görünüm örneği üretirken MaterialApp ile başla. Tasarım referansı 390 × 844 mantıksal piksel, piksel oranı 1, yazı ölçeği 1, sistem çubukları hariç. Android Roboto, yalnız selamlama serif. Sistem çubuğu bulunan cihazda SafeArea payını bir kere uygula. Yerleşim ölçüleri dp, yazı sp. Material ikonları kullan.

## Paylaşılan çerçeve
Hasta Portalı yalnız dört içerik sekmesinde sabittir. Yüksekliği 56 olan AppBar #10534F, beyaz başlık solda x=16, sağda notifications_none_rounded, auto_awesome, logout. Alt çubuk aynı renkte y=774–844, yükseklik 70. Beş eşit hedefin merkezleri x=39,117,195,273,351. Simgeler home_outlined, medication_outlined, restaurant, chat_outlined, sports_esports_outlined. Beyaz 11 sp etiketler sürekli görünür. Seçili kapsül #327570. Zil ve mesaj simgesi aynı okunmamış toplamını taşır.

SafeArea → FutureBuilder → RefreshIndicator → üst orta Align → en fazla 780 dp genişlik → ListView. Dört yönde 16 dp. Zemin #EFFBF8. İçerik genişliği 358 dp. Listede her zaman kaydırma ve aşağı çekerek yenileme sağla. Sekme anahtarı tab. Açık profile, sohbete, oyuna ve GöktürkAI'a portal çubuklarını taşıma.

## Görsel öncelik
Bu alt pakette ekranın özel ölçüsü ortak varsayımdan önce gelir. Uygulamadaki değişken veriyi sabitleme. Referans görselleri kaplama olarak kullanma. Her öğe gerçek, etkileşimli widget olmalı. Material'ın varsayılan rengini, köşesini veya satır yüksekliğini kodunda ayrıca ayarlamayan widget'a yeni stil ekleme. Test görüntüsündeki sistem yazı tipi farklarını metni bozarak taklit etme.

## Uygulama ayrıntıları

Alt gezinme çubuğunu 70 dp yüksekliğinde tut. Etiketler 11 sp olsun. Dar ekranda bütün sekmeler ulaşılabilir kalmalı. Seçili sekmenin rengini ve başlığını birlikte güncelle.
