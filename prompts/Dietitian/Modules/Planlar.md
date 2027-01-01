# Ortak plan ayrıntısı

[Kabul ve renk dizini](../../00_Kabul_ve_Renk_Dizini.md) · [Görseller](../../Ekran_Dizini.md) · [E20_Yemek_Cizelgesi](../Screen/E20_Yemek_Cizelgesi.md) · [E21_Ilac_Plani](../Screen/E21_Ilac_Plani.md)

ClinicianPatientPage içinde danışan ve sayfa numarasını birlikte taşı. Sayfa 2 düzenlenebilir öğün, sayfa 3 salt okunur ilaç. Liste üstünde kişi adı, geri, yenile ve plan türü yer alır. Yüklemede ilerleme, hatada “Yüklenemedi. Tekrar dene”, boşta “Aktif plan yok.”. Liste payı 12 dp. Eylemleri yalnız düzenlenebilir sayfada ve sahip kimliği eşitse üret.

Yalnız açık arşiv onayında kaydı değiştir. Vazgeçildiğinde veya pencere kapatıldığında işlem yapma. Aynı kaydı iki kez yazma. İstek hatasında “İşlem tamamlanamadı. Bağlantıyı kontrol edip yeniden deneyin.” göster.

## Uygulama ayrıntıları

Arşiv onayında seçilen planın adını göster. Onay sonrası arşiv zamanını yalnız seçilen kayda yaz. İşlem bitene kadar aynı satırın eylemlerini devre dışı bırak. Listeye döndüğünde arşivlenen plan görünmemeli. İlaçta gün, doz, saat, tarih aralığı ve açıklamayı, öğünde gün, porsiyon, saat aralığı, yemek listesi ve kaloriyi göster. Boş isteğe bağlı alanlar için fazladan ayraç bırakma.
