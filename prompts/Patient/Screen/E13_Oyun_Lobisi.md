# E13 · Oyun odası

[Oyun kuralları](../Modules/Cizim_Oyunu.md) · [Doğrulama](../Quality/03_Oyun.md)

## Uygulama görevi

Hasta portalında Oyun sekmesinden aç. Web misafiri doğrudan bu görünüme gelir. Koyu zeminde çizim simgesi, degrade ÇİZELİM!, alt başlık ve en fazla 16 karakterli isteğe bağlı takma ad alanını sırala. Normal girişte Oda oluştur, kod alanı, Kodla katıl ve Tek başıma çiz eylemlerini koru. Tek kişilik seçim doğrudan E35 açar.

Davet adresindeki oda parametresini kırp ve büyük harfe çevir. Tam 10 karakter kabul et. I, O, 0 ve 1 geçersizdir. ABCDE23456 için kodu ve Odaya katıl eylemini göster. Kullanıcı dokunana kadar odaya bağlanma. Geçersiz bağlantıda elle girişe izin ver. ABC234 ile “10 karakterli oda kodunu gir.” hatasını doğrula.

## Flutter görünümü

390 × 844 dp, DPR 1 ve metin ölçeği 1 ile karşılaştır. E13 içindeki tema ve ortak bileşenleri kullan. Küçük ekranda içeriği kaydırılabilir tut.

![Oyun odası](../Visual/07_Oyun.png)

## Uygulama ayrıntıları

Zemin #16192F, kart #242B4A, ana vurgu #FFD34D, turuncu #FF733D ve ikincil metin #C2CBE5 olsun. Üst başlığı 18 sp kalın yap. İçeriği 440 dp ile sınırla. Kart köşeleri 24 dp, iç boşluk 18 dp olsun. Düğmeler en az 54 dp yüksekliğinde, köşeleri 16 dp ve etiketleri 16 sp kalın olsun. Birincil düğmede #FF733D ile #FFA248 arasında yatay geçiş kullan. Başlığın üstünde eğik kâğıt, dalgalı çizgi ve sarı kalem çiz.
