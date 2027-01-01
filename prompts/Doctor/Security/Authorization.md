# Hasta erişimi

Her okuma ve yazmada oturumun doktor rolünü ve aktif bağlantıyı sunucuda doğrula. Arayüzdeki buton görünürlüğü tek başına izin vermez.

| Kaynak | İzin | Sınama |
|---|---|---|
| Bekleyen bağlantı | Kendi listesinde ad, tarih ve onay | Başka uzmanın isteği değişmez |
| Onaylı hasta | Panelde gösterilen profil alanları | Bağlantı kalkınca ayrıntılar temizlenir |
| İlaç | Bağlı kişide aktif planları oku, kendi satırını oluştur, düzenle ve arşivle | Başka sahibin satırında eylem yok |
| Öğün | Bağlı hastanın aktif planlarını oku | Ekleme, düzenleme, arşivleme ve tamamlandı işareti yok |
| Mesaj | Yalnız iki tarafın konuşması | Üçüncü hesaba içerik dönmez |

RLS ve mevcut Supabase politikalarını koru. Yetki kaybında eski detayları kapat ve listeyi yenile. Denemeleri izole hesaplarla yap. Canlı veriyi değiştirme.
