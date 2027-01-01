# Hasta verisi • PatientRepository

[Kabul ve renk dizini](../../00_Kabul_ve_Renk_Dizini.md) · [Görseller](../../Ekran_Dizini.md)

Profil, bağlantı, ilaç ve öğün listeleri ile iki günlük kayıt listesini birlikte al. Bağlı uzmanların id, ad, rol ve hastane bilgisini expert_directory üzerinden eşleştir. İlaçlar period, öğünler time_range sırasındadır. Tarihleri UTC'ye çevirmeden YYYY-MM-DD olarak gönder. Aynı plan ve günde güncelle, satır yoksa ekle, eşzamanlı benzersizlik hatasında tekrar güncelle. Profil yazımında 23505 çakışmasını kullanıcıya açık form hatası yap.

Mevcut repository varsa aynısını kullan. Tasarım denemesinde bu sözleşmeyi bellekteki sabit veriye uygula. Üretim veritabanını değiştirme.

## Uygulama ayrıntıları

Veri sorgularını oturum sahibinin kimliğiyle sınırla. Arşivlenmiş planları etkin listeden çıkar. İlaç ve öğün sorgularını ayrı tut. Boş sorgu sonucu ile bağlantı hatasını ayırt et. Ekranı yenilerken başka kullanıcıya ait önbelleği gösterme.
