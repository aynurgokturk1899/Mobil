# Hasta oturumu

Supabase Auth oturumunu lib/main.dart içindeki AuthWrapper üzerinden izle. Oturum yoksa giriş ekranını göster. Profil yüklenirken hasta verisi gösterme. Eksik profilde ProfileSetup akışını sürdür. Yükleme başarısız olursa yeniden deneme ve çıkış sun.

Yönetici ve uzman başvuru durumlarını mevcut sırayla değerlendir. Bekleyen veya reddedilmiş uzman başvurusunu hasta paneline yönlendirme. Yalnız sunucudan doğrulanmış UserRole.hasta için PatientDashboard aç. PatientRepository ve gelen kutusunda oturumun UserModel.id değerini kullan. Kimlik ekranlarını yeniden tasarlama.

Çıkış simgesiyle onLogout çağır. Çıkışta veya hesap değiştiğinde korumalı rotaları temizle, eski zamanlayıcıları ve abonelikleri kapat. Önceki oturuma ait gecikmiş yanıtları yok say. Parola, kimlik numarası, anahtar ve sağlık içeriğini loglama.

## Kabul kontrolleri

- Oturum yokken ve profil yüklenirken hasta paneli görünmemeli.
- Hasta A bir konuşmadan çıktıktan sonra oturumu kapatıp geri tuşuna basınca panel açılmamalı.
- Hasta B giriş yaptığında A'nın adı, planları, mesaj rozetleri ve sohbet arşivi görünmemeli.
- Diğer rollerin erişimini [yetki tablosuna](Authorization.md) göre sınırla.

### Flutter referansı · patient_dashboard.dart

Aşağıdaki kesit hasta kimliğinin veri katmanına nasıl aktarıldığını gösterir.

```dart
class PatientDashboard extends StatefulWidget {
  const PatientDashboard({
    super.key,
    required this.user,
    required this.onLogout,
    this.repository,
  });
  final UserModel user;
  final VoidCallback onLogout;
  final PatientRepository? repository;
  @override
  State<PatientDashboard> createState() => _PatientDashboardState();
}

class _PatientDashboardState extends State<PatientDashboard>
    with WidgetsBindingObserver, VisibleRefresh<PatientDashboard> {
  late final repo = widget.repository ?? PatientRepository(widget.user.id);
}
```


## Web misafiri

[Çizelim oturum kurallarını](Oyun.md) uygula. Misafir erişimini yalnız oyunla sınırla.
