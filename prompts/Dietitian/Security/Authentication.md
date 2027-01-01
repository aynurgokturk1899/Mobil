# Diyetisyen oturumu

Giriş sonrası kullanıcı profilini sunucudan yükle. Profil yüklenirken rol paneli çizme. Yalnız onaylanmış UserRole.diyetisyen için ExpertDashboard üzerinden oturum sahibine bağlı diyetisyen veri katmanını ve ClinicianPanel oluştur. Ret veya bekleme halinde mevcut başvuru durumunda kal. İstemci formunda seçilmiş rol yetki sağlamaz.

Çıkış simgesinde üst bileşenden gelen logout işlevini çağır. Paneli, açık konuşmayı, dinleyicileri ve ilgili hesap durumunu kapat. Çıkıştan sonra geri işlemiyle danışan bilgisi görünmemeli. Parola, anahtar ve sağlık verisini loglama.

Kontrol için doğrulanmış kullanıcı, bekleyen başvuru ve hesap değişimini ayrı çalıştır. Kimlik ekranlarını bu görevde yeniden tasarlama.

## Uygulama ayrıntıları

Oturum sahibinin kimliğini doğrulanmış profilden al. Paneli ve veri erişimini aynı kullanıcıyla başlat. Hesap değiştiğinde önceki kullanıcının açık ekranlarını ve bekleyen verilerini yeni oturuma taşıma.
