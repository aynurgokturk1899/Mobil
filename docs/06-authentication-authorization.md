# Kimlik ve erişim tasarımı

Supabase Auth oturumu users.auth_id ile eşleşir. Parola yalnız Auth işlemine verilir. Flutter UserModel.password, örnek parolalar ve yönetici onayı metni entegrasyonda kaldırılacak. Çıkışta korumalı gezinme geçmişi silinir.

Yeni kullanıcı PATIENT olur. DOCTOR ve DIETITIAN rollerini güvenilir sunucu süreci atar. Test uzmanlarını proje sorumlusu hazırlar. Gerçek uzman doğrulama yöntemi açık karardır. Bağlantı onayı rolü değiştirmez.

C oluşturma, R okuma, U güncelleme, D silme. Belirtilmeyen işlemler kapalıdır.

| Kaynak | Hasta | Doktor | Diyetisyen |
|---|---|---|---|
| Profil | Kendi R,U | Kendi R,U ve bağlı hasta R | Kendi R,U ve bağlı hasta R |
| Bağlantı | Kendi C,R,D | Gelen R ve onay U | Gelen R ve onay U |
| İlaç planı | Kendi R | Bağlı hasta R, kendi planı C,U,arşiv | Bağlı hasta R |
| Öğün planı | Kendi R | Bağlı hasta R | Bağlı hasta R, kendi planı C,U,arşiv |
| Plan kayıtları | Kendi CRUD | Bağlı hasta ilaç R | Bağlı hasta öğün R |
| Ölçüm ve su | Kendi CRUD | Kapalı | Kapalı |
| Mesaj | Taraf C,R | Taraf C,R | Taraf C,R |
| Bildirim | Kendi bildirimini R, okundu U | Aynı | Aynı |
| Oyun | Lobi R, üyelikle oyun ve kendi oda geçmişi R | Kapalı | Kapalı |

## Sunucu kontrolleri

- Her tabloda RLS aç. Mevcut satırı ve yazılacak değerleri denetle. Rol, auth_id, onay ve sahiplik için kolon izinleri veya sınırlı sunucu işlemleri kullan.
- Uzman seçiminde yalnız uzman kimliği, görünen ad, rol ve kurum döndür. Bekleyen uzman yalnız istek sahibinin görünen adını ve istek bilgisini alır.
- Hasta approved değerini belirleyemez. Plan ve mesaj işlemlerinde uzman bağlantısını her işlemde doğrula. Bağlantı kaldırılınca uzman erişimi kesilir. Hastanın kendi plan geçmişi korunur.
- Oyun kelimeleri ve gizli oda alanlarını doğrudan açma. Puan ve bildirim yazımını sunucuya ayır. İstemciye yönetici anahtarı koyma. Parola, token ve sağlık içeriğini loglama.


## 15 Aralık 2026 • Ek giriş seçenekleri

İlk oturum için e-posta ve şifre gerekir. Hasta, doktor ve diyetisyen için ilk kayıt ekranında 11 haneli T.C. girilir. Doğrulamadan sonra profil tamamlama adımında eşleştirilir. Telefon, boy ve kilo gibi alanlardan ayrı iletilir. İlk hane sıfır olamaz. Bu bir biçim denetimidir. E-posta doğrulaması kimlik sahipliğini kanıtlamaz. Gerçek kişi verisiyle kullanıma geçmeden önce sahiplik doğrulaması ve hesap kurtarma süreci tasarlanmalıdır.

Sunucu fonksiyonu gizli anahtarla HMAC-SHA-256 üretir. Özel şemadaki login_ids hesap ve özet için tekillik uygular. Aynı eşleşme yinelenebilir. Başka hesaba bağlama veya numarayı değiştirme reddedilir. Profil kaydından önce eşleştirme gerçekleşir. Sonraki adım hata verirse aynı numarayla yeniden dene. Kullanıcı adı büyük/küçük harfe duyarlıdır. Mevcut hesaplarda yalnız eşleştirilmiş numaralar kullanılabilir. Uzman yetkisi users.role üzerinden belirlenir.

[Kurulum ve sınamalar](../supabase/identity.md)

## Yönetici • G10

ADMIN için ayrı ve doğrulanmış bir Auth hesabı gerekir. Açık kayıt listesi hasta, doktor ve diyetisyenle sınırlı kalır. Yönetici paneli yalnız başvuru sahibinin kullanıcı adı, e-postası, talep ettiği rol, kurum, tarih ve kararını gösterir. Genel hasta listesine erişim verilmez. Yönetici uzman kimliğini ve kurumu uygulama dışında doğrular. E-posta onayı tek başına meslek doğrulaması sayılmaz.

Profil oluştuktan sonra talep özel tabloda sabitlenir. Kullanıcı kendi kararını okuyabilir. Yönetici bir kez onay veya ret verebilir. Onayda rol ve kurum güncellenir. Ret halinde uzman ayrıcalığı verilmez. Başvuru sonucu ve karar veren yönetici kaydedilir. Hasta bağlantılarını uzmanlar eskisi gibi ayrı onaylar. Mevcut 15 public tablo korunur.
