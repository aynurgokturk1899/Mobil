import 'screens/admin/admin_panel.dart';
import 'screens/auth/profile_setup.dart';

import 'dart:async';

import 'repositories/auth_repository.dart';

import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase, PostgrestException, AuthException;
import 'package:material_ui/material_ui.dart';

import 'models/user_model.dart';
import 'screens/auth/login_screen.dart';
import 'screens/patient/patient_dashboard.dart';
import 'screens/expert/expert_dashboard.dart.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  const url = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://exyfmypybfdvruveewzq.supabase.co',
  );
  const key = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
    defaultValue: 'sb_publishable_TWI-81cO9BT95TjG8p9Clw_z7RsWdaF',
  );
  if (!url.startsWith('https://') || !key.startsWith('sb_publishable_')) {
    throw StateError('Supabase bağlantı bilgilerini kontrol et.');
  }
  await Supabase.initialize(url: url, publishableKey: key);
  runApp(
    SaglikTakipApp(auth: SupabaseAuthRepository(Supabase.instance.client)),
  );
}

class SaglikTakipApp extends StatelessWidget {
  final AuthRepository auth;
  const SaglikTakipApp({super.key, required this.auth});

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
      home: AuthWrapper(auth: auth),
    );
  }
}

class AuthWrapper extends StatefulWidget {
  final AuthRepository auth;
  const AuthWrapper({super.key, required this.auth});
  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  late final StreamSubscription<String?> subscription;
  String? id;
  Future<UserModel>? profile;
  @override
  void initState() {
    super.initState();
    id = widget.auth.currentId;
    if (id != null) profile = widget.auth.profile(id!);
    subscription = widget.auth.sessions.listen(
      (next) {
        if (!mounted || next == id) return;
        Navigator.of(context).popUntil((route) => route.isFirst);
        setState(() {
          id = next;
          profile = next == null ? null : widget.auth.profile(next);
        });
      },
      onError: (Object error) {
        if (mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(authMessage(error))));
        }
      },
    );
  }

  @override
  void dispose() {
    subscription.cancel();
    super.dispose();
  }

  void reloadProfile({String? username}) {
    final account = id;
    if (account == null) return;
    final next = widget.auth.profile(account, username: username);
    setState(() {
      profile = next;
    });
  }

  Future<void> logout() async {
    try {
      await widget.auth.logout();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(authMessage(e))));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (id == null) return LoginScreen(auth: widget.auth);
    return FutureBuilder<UserModel>(
      key: ValueKey(id),
      future: profile,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.error case final SetupRequired setup) {
          return ProfileSetup(
            auth: widget.auth,
            setup: setup,
            logout: logout,
            onSaved: () => reloadProfile(),
          );
        }
        if (snapshot.hasError) {
          return Scaffold(
            body: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      if (snapshot.error is NameRequired) ...[
                        const Text(
                          'Kullanıcı adı eksik veya kullanımda. En az 3 karakterli başka bir ad gir.',
                        ),
                        TextField(
                          decoration: const InputDecoration(
                            labelText: 'Kullanıcı adı',
                          ),
                          textInputAction: TextInputAction.done,
                          onSubmitted: (value) =>
                              reloadProfile(username: value.trim()),
                        ),
                      ] else ...[
                        const Text('Profil yüklenemedi.'),
                        if (kDebugMode)
                          Text(switch (snapshot.error) {
                            PostgrestException e => 'Veritabanı hatası: ${e.code}',
                            AuthException e => 'Oturum hatası: ${e.code ?? e.statusCode}',
                            final error => 'Hata türü: ${error.runtimeType}',
                          }),
                        FilledButton(
                          onPressed: () => reloadProfile(),
                          child: const Text('Tekrar dene'),
                        ),
                      ],
                      TextButton(
                        onPressed: logout,
                        child: const Text('Çıkış yap'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }
        final user = snapshot.requireData;
        if (user.role == UserRole.yonetici) {
          return AdminPanel(logout: logout);
        }
        if (user.pendingRole case final UserRole pending) {
          return Scaffold(
            body: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        user.rejected
                            ? Icons.cancel_outlined
                            : Icons.pending_actions_outlined,
                        size: 56,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(height: 18),
                      Text(
                        '${pending.label} başvurusu',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        user.rejected
                            ? 'Başvurunuz reddedildi. Ayrıntılar için proje yöneticisine ulaşın.'
                            : 'Başvurunuz yönetici onayını bekliyor. Yönetici, Uzman başvuruları ekranından karar verdiğinde onayı kontrol edin.',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      FilledButton.icon(
                        onPressed: () => reloadProfile(),
                        icon: const Icon(Icons.refresh),
                        label: const Text('Onayı kontrol et'),
                      ),
                      TextButton(
                        onPressed: logout,
                        child: const Text('Çıkış yap'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }
        return user.role == UserRole.hasta
            ? PatientDashboard(user: user, onLogout: logout)
            : ExpertDashboard(user: user, onLogout: logout);
      },
    );
  }
}
