# G09 • Çizelim kabul testleri

Önce test/sketch_test.dart dosyasındaki Flutter testlerini çalıştır. Aşağıdaki cihaz senaryolarını ayrıca dene. Her satıra cihaz, beklenen, gözlenen ve geçti/kaldı/denenmedi bilgisi ekle.

| Senaryo | Beklenen |
|---|---|
| E13 bağlantı | ?oda=ABCDE23456 doğrudan davet sunar. Odaya katıl öncesi kullanıcı yayımlanmaz. |
| E34 kapasite | Kurucu tekken başlatamaz. İkinci kişiyle düğme çıkar. Beş kişiyle altıncı reddedilir. Başlatmadan ayrılanın yeri açılır. |
| E34 paylaşım | QR ve kopya URL aynı odaya gider. Başlamış maça yeni kişi giremez. |
| E35 sıra | Ada, Ece, Can sırası iki kez tekrarlanır. Çizer dışındakiler seçenek görmez. |
| E36 tahmin | İki doğru tahminden yalnız ilkine 10, çizene bir defa 5 puan verilir. Pas ve süre aşımı puan eklemez. |
| E36 bağlantı | Oyuncu ayrıldığında diğerleri hata görür. Yeni oda kurulabilir. |
| E37 final | 2/3/4/5 kişiyle 4/6/8/10 turda durur. Üç oyuncu, beş doğru ve bir pas için puanların toplamı 75 olur. |
| E14 geçmiş | Yeni sonuç en üsttedir. Kapatıp açınca satır tekrarlanmaz. |
| Solo | İnternetsiz seçim ve çizim yapılabilir. Bitir sonraki seçimi açar. |

Görsel test için 390 × 844 dp, DPR 1, ölçek 1 kullan. Üç kişilik ABCDE23456 odasında ilk seçenekler FIRÇA, ARABA ve KAPLUMBAĞA olsun. Sonraki cevaplar KİTAP, ELMA, KALEM, GÜNEŞ, BULUT olsun. İlk beş turu Ece, Ada, Ada, Can, Can bilir. BULUT turunu pas geç. Görsel örnekleri üretim verisine ekleme.
