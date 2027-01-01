# Danışan erişimi

Her okuma ve yazmada oturumun diyetisyen rolünü ve aktif bağlantıyı sunucuda doğrula. Arayüzdeki buton görünürlüğü tek başına izin vermez.

| Kaynak | İzin | Sınama |
|---|---|---|
| Bekleyen bağlantı | Kendi listesinde ad, tarih ve onay | Başka uzmanın isteği değişmez |
| Onaylı danışan | Panelde gösterilen profil alanları | Bağlantı kalkınca ayrıntılar temizlenir |
| Öğün | Bağlı kişide aktif planları oku, kendi satırını oluştur, düzenle ve arşivle | Başka sahibin satırında eylem yok |
| İlaç | Bağlı danışanın aktif planlarını oku | Ekleme, düzenleme, arşivleme ve alındı işareti yok |
| Mesaj | Yalnız iki tarafın konuşması | Üçüncü hesaba içerik dönmez |

RLS ve mevcut Supabase politikalarını koru. Yetki kaybında eski detayları kapat ve listeyi yenile. Denemeleri izole hesaplarla yap. Canlı veriyi değiştirme.

## Ortak hastanın uzmanları

Sunucuda hasta rolünü, iki bağımsız onayı, doktor ve diyetisyen rollerini ve oturumun konuşmanın tarafı olduğunu denetle. Gönderen oturum sahibi olmalıdır. Bağlantı kaldırılınca okuma ve yazmayı kes. Hasta, yönetici ve üçüncü uzman bu yazışmayı göremez. Aynı role veya bekleyen bağlantıya gönderim denemesini reddet.
