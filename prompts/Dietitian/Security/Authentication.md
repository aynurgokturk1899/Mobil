# Diyetisyen oturumu

Giriş sonrası kullanıcı profilini sunucudan yükle. Profil yüklenirken rol paneli çizme. Yalnız onaylanmış UserRole.diyetisyen için ExpertDashboard üzerinden ClinicianRepository(user.id, dietitian: true) ve ClinicianPanel oluştur. Ret veya bekleme halinde mevcut başvuru durumunda kal. İstemci formunda seçilmiş rol yetki sağlamaz.

Çıkış simgesinde üst bileşenden gelen logout işlevini çağır. Paneli, açık konuşmayı, dinleyicileri ve ilgili hesap durumunu kapat. Çıkıştan sonra geri işlemiyle danışan bilgisi görünmemeli. Parola, anahtar ve sağlık verisini loglama.

Kontrol için doğrulanmış kullanıcı, bekleyen başvuru ve hesap değişimini ayrı çalıştır. Kimlik ekranlarını bu görevde yeniden tasarlama.


### Flutter referansı · expert_dashboard.dart.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
import '../../repositories/clinician_repository.dart';
import 'clinician_panel.dart';

import 'package:material_ui/material_ui.dart';

import '../../models/user_model.dart';

class ExpertDashboard extends StatefulWidget {
  final UserModel user;
  final VoidCallback onLogout;

  const ExpertDashboard({
    super.key,
    required this.user,
    required this.onLogout,
  });

  @override
  State<ExpertDashboard> createState() => _ExpertDashboardState();
}

class _ExpertDashboardState extends State<ExpertDashboard> {
  late final repository = ClinicianRepository(
    widget.user.id,
    dietitian: widget.user.role == UserRole.diyetisyen,
  );
  @override
  Widget build(BuildContext context) => ClinicianPanel(
    user: widget.user,
    logout: widget.onLogout,
    repository: repository,
  );
}
```
