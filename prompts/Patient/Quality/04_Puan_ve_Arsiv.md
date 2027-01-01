# Çizelim · Tur, sıra ve arşiv

[Oyun modülü](../Modules/Cizim_Oyunu.md) · [Oda](../Layers/Oyun.md) · [Görsel ölçüler](../../Gorsel_Olculer.md)

## P-H-G09.1 · Aynı maçla karşılaştır

Kurucu Ada, sonra Ece ve Can katılır. Aşağıdaki her satırdaki değerler tur sonu birikimli puanlardır. Testte kelime sırasını sabitle. Üretimde seçim havuzu rastgele kalır.

|Tur|Çizen|Kelime|İlk bilen|Ada|Ece|Can|
|---|---|---|---|---:|---:|---:|
|1|Ada|FIRÇA|Ece|5|10|0|
|2|Ece|KİTAP|Ada|15|15|0|
|3|Can|ELMA|Ada|25|15|5|
|4|Ada|KALEM|Can|30|15|15|
|5|Ece|GÜNEŞ|Can|30|20|25|
|6|Can|BULUT|Pas|30|20|25|

## P-H-G09.2 · Ara ekranlar

- [Boş geçmiş](../Visual/19_Bos_Gecmis.png) açıldığında “Henüz tamamlanan tur yok.” göster. Boş oyun üretme.
- [Bekleme](../Visual/20_Bekleme.png) sırasında Ece kelime seçer. Ada önceki sonucu ve sıralamayı görür. Süre başlamaz.
- [Tahmin](../Visual/21_Tahmin.png) sırasında yalnız 5 harf, Ece çiziyor, 60 sn, beyaz tuval ve tahmin alanı görünür. Çizer araçlarını gizle.
- [Sonuç](../Visual/18_Sonuc.png) ve [geçmiş](../Visual/11_Gecmis.png) aynı puanları kullanır. Finalde sonuçlar kronolojik, arşivde en yeni tur önce gelir.

## P-H-G09.3 · Kalıcılık

Her biten turda aynı oyun kimliğinin eski özetini kaldır ve güncellenen kaydı başa ekle. Tarihi gün.ay.yıl ve saat:dakika olarak yaz. Başlık, sıralama ve son 50 tur sonucunu sakla. Hesap başına en fazla 50 oyun tut. Cihazın güvenli deposunda cizelim.history.v1.{patientId} anahtarını kullan. Yazmaları sıraya koy. Okuma başarısızsa önceki arşivin üzerine yazma. Misafir cihaz deposuna yazmaz.

## Kabul

Aynı kimlikle ikinci tur ilk kaydı günceller. Çıkıp aynı cihazda aynı hesaba dönünce arşiv yüklenir. Başka hasta hiçbir satır görmez. 51. farklı oyun en eski oyunu çıkarır. İki kişi dört tur boyunca doğru bildiğinde iki oyuncu da 30 puan ve aynı sırayı alır.
