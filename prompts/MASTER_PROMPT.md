# Sağlık Takip Mobil · Ana üretim talimatı

Bu klasörü alan Flutter geliştiricisi olarak Türkçe Sağlık Takip Mobil uygulamasını üret. Önce bu dosyayı, ardından aşağıdaki belgeleri sırayla oku. Ekranları yeniden tasarlama. Görünür metinleri, bileşen sırasını, renkleri, eylemleri ve yetki sınırlarını koru. Uygulamanın gerçek çalışma durumuyla örnek veriyi ayrı tut.

## 1. Başlangıç ve öncelik

- Dart 3.14 uyumlu Flutter, Material 3, Roboto, Türkçe arayüz ve İngilizce kod adları kullan. Mevcut depoda pubspec ve kilit dosyasını koru. Boş projede ekran, veri deposu, model ve ortak bileşenleri ayır. Durumu Flutter widget yaşam döngüsüyle yönet. Kimlik ve veri için Supabase, cihaz arşivi için güvenli depolama kullan.
- Bu doküman dizininde görsel PNG’ler özgün örneklerdir. Her ekran için ilgili Screen metnini ve görselini birlikte yükle. PNG’yi ekran arka planı yapma. Gerçek metin, alan, liste, çizim ve düğme üret.
- Yetkide Security, işleyişte Modules ve Layers, görünümde ilgili rolün Screen ve Visual dosyaları önceliklidir. Genel Screen dizini eski kısa özetleri içerir. E10 ve E11 bu sürümde bağımsız navigasyon hedefleri değildir. Kodda hasta bugün için ilaç ve öğün işaretleyebilir. Öğünü diyetisyen, ilacı doktor yönetir. SRS’deki geleceğe dönük yetki değişikliklerini bu sürüme karıştırma.
- Proje yoksa önce [görünüm sözleşmesini](Gorsel_Olculer.md) ve rol rehberlerini oku. Sunucu, model veya kayıtlı anahtar eksikse örnek depo ile arayüzü çalıştır. Hangi bağlantıların beklediğini açıkla. Eksik servisler için gerçek başarı sonucu üretme.

## 2. Üretim sırası

| Adım | Okunacak kaynak | Çıktı ve geçiş kontrolü |
|---|---|---|
| 1 | [Oturum](Auth/README.md) | Giriş, kayıt, profil tamamlama, oturum geri yükleme ve dört rolün yönlendirmesi |
| 2 | [Hasta](Patient/README.md) | Günlük özet, takvimler, profil, bildirimler ve özel konuşmalar |
| 3 | [Doktor](Doctor/README.md) | Onay, hasta seçimi, ilaç yönetimi ve salt okunur yemek planı |
| 4 | [Diyetisyen](Dietitian/README.md) | Danışan, öğün yönetimi ve salt okunur ilaç görünümü |
| 5 | [Doktor mesajları](Doctor/Screen/E24_Mesajlar.md) ve [diyetisyen mesajları](Dietitian/Screen/E24_Mesajlar.md) | Aynı iki uzmana bağlı iki hastanın konuşmalarını ayır |
| 6 | [Yönetici](Admin/README.md) | Başvuru kararı ve hasta dizini. Özel mesajları açma |
| 7 | [GöktürkAI](Patient/Modules/GokturkAI_Egitim.md) | Mobil sohbet, yerel köprü, arşiv ve bağlantı hatası |
| 8 | [Çizelim](Patient/Modules/Cizim_Oyunu.md) ve [puan örneği](Patient/Quality/04_Puan_ve_Arsiv.md) | Davet, çizim, tahmin, puan, geçmiş ve tek kişilik çalışma |
| 9 | [Görsel dizin](Gorsel_Olculer.md) | Ekran eşleşmesi ve test raporu |

Her rol içinde Rules, Security, Layers, Modules, Screen ve Quality sırasını izle. Kapsam sınırlıysa bir rolü tamamlayıp dosya yollarını, geçen testleri, eksikleri ve sonraki ekran kimliğini kaydet. Aynı ekranı farklı kimliklerle ikinci kez oluşturma.

## 3. Veri ve güvenlik

Rol ile hesap kimliğini sunucudan çöz. patient_connection üzerinde hasta ve uzman çifti benzersizdir. İki uzmanın aynı hastaya ayrı ayrı onay vermesi gerekir. Özel messages akışını care_messages ile birleştirme. care_contacts her uzman ve hasta çifti için peer_id, peer_name, patient_id, patient_name, last_message ve last_time döndürür. Konuşmayı hasta ve iki katılımcı kimliğiyle filtrele. Yazarken oturum sahibini, iki onayı ve karşılıklı doktor ve diyetisyen rollerini denetle. Bağlantı kalkarsa sonraki erişimi reddet. Yöneticiye yalnız admin_patients ile ad ve ilişki durumu ver. Yetkiyi sadece arayüzde denetleme.

## 4. Teslim ve ölçüm

Her adımdan sonra statik analiz ve ilgili testleri çalıştır. Sonunda flutter analyze ve flutter test sonuçlarını, eksik servisleri ve ekran bazında sapmaları raporla. Çalıştırmadığın testi “denenmedi” olarak işaretle. Görsel değerlendirmede [karşılaştırma çizelgesini](Karsilastirma.csv) doldur. Dört rol ve ortak oturum için 85 farklı görüntü, görüntü başına beş kontrol ve toplam 425 ölçüt vardır. Yüzde 85’i aşmak için en az 362 başarılı kontrol gerekir. Bu oran işlevsel doğruluğu tek başına kanıtlamaz. Yetki ihlali, yanlış hasta kaydı veya veri kaybı varsa ayrı bir engel olarak bildir.

## 5. Karşılaştırma çizelgesini doldurma

Önce [ölçü belgesindeki](Gorsel_Olculer.md) cihaz ayarlarını uygula. Her satırda aynı örnek veriyi ve ekran durumunu kur. Animasyonların bitmesini bekle. Kanıt sütununa üretilen ekran görüntüsünün yolunu ve ilgili test adını yaz.

| Sütun | 1 puan için gereken sonuç |
|---|---|
| Yerleşim | Başlık, kartlar, alanlar ve gezinme çubuğu aynı sırada. Görünür ana bileşenlerin kenarları referanstan en fazla 2 dp sapıyor. |
| Yazı | Belirtilen yazı ailesi, boyutu ve kalınlığı uygulanmış. Satır kırılımları ve hizalama eşleşiyor. |
| Renk | [Renk dizininde](00_Kabul_ve_Renk_Dizini.md) bu görsele ait her x ve y koordinatında RGB değeri eşleşiyor. |
| İçerik | Türkçe etiketler, simgeler, sayaçlar, seçili durumlar ve role açık eylemler örnekle aynı. |
| Etkileşim | Ekran belgesindeki eylemler beklenen durumu açıyor ve yasaklı eylemler engelleniyor. Bekleme ekranında olay sonrası geçişi dene. |

Başarısız ölçüte 0 yaz. Denenmeyeni boş bırak. Tüm hücreler dolduğunda toplam puanı 425’e bölüp 100 ile çarp. Yüzde 95’i aşmak için en az 404 puan gerekir. Bu puanı piksel benzerliği olarak sunma. [İşlevsel kabul kriterlerini](00_Kabul_Kriterleri.md) ayrıca raporla.
