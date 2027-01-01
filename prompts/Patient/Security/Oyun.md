# Oyun oturumu ve eylem yetkileri

Hasta portalında mevcut oturumu koru. Bağımsız web girişinde yalnız yayımlanabilir anahtarlı SupabaseClient kullan. Misafire hasta rotası, profil veya sağlık kaydı gösterme. Davet URL'sine yalnız oda kodunu koy. Takma adı bağlantıya yazma.

| Durum | İzin verilen eylem |
|---|---|
| Kurucu | Bekleme listesi yönetimi, 2–5 kişide başlatma |
| Misafir | Davetle katılma, lobiyi görme, ayrılma |
| Sıradaki çizer | Seçim, çizim, temizleme, pas ve turu sonuçlandırma |
| Diğer katılımcılar | Harf sayısı, çizim, tahmin ve tamamlanan sonuçlar |

Yerel kimlik, oyuncu listesi, tur ve gönderen kontrollerini koru. Oda kodunu bilenler katılmayı deneyebilir. Presence ve Broadcast üzerindeki istemci kontrolleri sunucuda doğrulanmış kimlik veya hile önleme garantisi sağlamaz. Sağlık verisini kanala gönderme.
