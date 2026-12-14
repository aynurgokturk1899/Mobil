import 'package:material_ui/material_ui.dart';
import 'models/user_model.dart';
import 'screens/auth/LoginScreen.dart';
import 'screens/patient/patient_dashboard.dart';
import 'screens/expert/expert_dashboard.dart.dart';

void main() {
  runApp(const SaglikTakipApp());
}

class SaglikTakipApp extends StatelessWidget {
  const SaglikTakipApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sağlık Takip Mobil',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0D9488),
          brightness: Brightness.light,
        ),
      ),
      home: const AuthWrapper(),
    );
  }
}

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  UserModel? _currentUser;

  void _logout() {
    setState(() => _currentUser = null);
  }

  @override
  Widget build(BuildContext context) {
    if (_currentUser == null) {
      return LoginScreen(
        onLoginSuccess: (user) => setState(() => _currentUser = user),
      );
    }

    if (_currentUser!.role == UserRole.hasta) {
      return PatientDashboard(
        user: _currentUser!,
        onLogout: _logout,
      );
    }

    // Doktor ve Diyetisyen rolleri için ortak uzman paneli
    return ExpertDashboard(
      user: _currentUser!,
      onLogout: _logout,
    );
  }
}