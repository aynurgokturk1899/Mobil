import 'package:material_ui/material_ui.dart';
import '../../models/user_model.dart';
import 'RegisterScreen.dart';

class LoginScreen extends StatefulWidget {
  final Function(UserModel) onLoginSuccess;

  const LoginScreen({super.key, required this.onLoginSuccess});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(text: 'aynur@saglik.com');
  final _passwordController = TextEditingController(text: '123456');

  bool _obscurePassword = true;
  UserRole _selectedRole = UserRole.hasta;

  // Test ve yeni kayıt olan kullanıcıları tutan geçici bellek listesi
  final List<UserModel> _registeredUsers = [
    UserModel(
      fullName: 'Aynur Göktürk',
      email: 'aynur@saglik.com',
      password: '123456',
      role: UserRole.hasta,
    ),
    UserModel(
      fullName: 'Dr. Ahmet Yılmaz',
      email: 'doktor@saglik.com',
      password: '123456',
      role: UserRole.doktor,
      specializationOrNote: 'Dahiliye',
    ),
    UserModel(
      fullName: 'Dyt. Elif Kaya',
      email: 'diyet@saglik.com',
      password: '123456',
      role: UserRole.diyetisyen,
      specializationOrNote: 'Klinik Beslenme',
    ),
  ];

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleRoleQuickFill(UserRole role) {
    setState(() {
      _selectedRole = role;
      if (role == UserRole.hasta) {
        _emailController.text = 'aynur@saglik.com';
      } else if (role == UserRole.doktor) {
        _emailController.text = 'doktor@saglik.com';
      } else {
        _emailController.text = 'diyet@saglik.com';
      }
      _passwordController.text = '123456';
    });
  }

  void _submitLogin() {
    if (!_formKey.currentState!.validate()) return;

    final email = _emailController.text.trim();
    final pass = _passwordController.text;

    final matchedUser = _registeredUsers.where(
      (u) => u.email.toLowerCase() == email.toLowerCase() && u.password == pass,
    ).firstOrNull;

    if (matchedUser == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('E-posta veya şifre hatalı!'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    if (!matchedUser.isApproved) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Uzman hesabınız henüz yönetici tarafından onaylanmadı.'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    widget.onLoginSuccess(matchedUser);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(Icons.health_and_safety_rounded, size: 72, color: colors.primary),
                  const SizedBox(height: 16),
                  Text(
                    'Sağlık Takip Sistemi',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Hesabınıza giriş yapın veya yeni kayıt oluşturun',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: colors.onSurfaceVariant),
                  ),
                  const SizedBox(height: 28),

                  // Hızlı Rol Test Seçici
                  SegmentedButton<UserRole>(
                    segments: const [
                      ButtonSegment(
                        value: UserRole.hasta,
                        label: Text('Hasta'),
                        icon: Icon(Icons.person_outline),
                      ),
                      ButtonSegment(
                        value: UserRole.doktor,
                        label: Text('Doktor'),
                        icon: Icon(Icons.medical_services_outlined),
                      ),
                      ButtonSegment(
                        value: UserRole.diyetisyen,
                        label: Text('Diyetisyen'),
                        icon: Icon(Icons.restaurant_menu),
                      ),
                    ],
                    selected: {_selectedRole},
                    onSelectionChanged: (sel) => _handleRoleQuickFill(sel.first),
                  ),
                  const SizedBox(height: 24),

                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: 'E-posta Adresi',
                      prefixIcon: const Icon(Icons.email_outlined),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    validator: (val) =>
                        (val == null || !val.contains('@')) ? 'Geçerli e-posta girin' : null,
                  ),
                  const SizedBox(height: 16),

                  TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
                      labelText: 'Şifre',
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility),
                        onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                      ),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    validator: (val) =>
                        (val == null || val.isEmpty) ? 'Şifre boş bırakılamaz' : null,
                  ),
                  const SizedBox(height: 24),

                  FilledButton.icon(
                    onPressed: _submitLogin,
                    icon: const Icon(Icons.login),
                    label: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 14),
                      child: Text('Giriş Yap', style: TextStyle(fontSize: 16)),
                    ),
                    style: FilledButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                  const SizedBox(height: 16),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Hesabınız yok mu?'),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => RegisterScreen(
                                onRegisterSuccess: (newUser) {
                                  setState(() {
                                    _registeredUsers.add(newUser);
                                    _emailController.text = newUser.email;
                                    _passwordController.text = newUser.password;
                                    _selectedRole = newUser.role;
                                  });
                                },
                              ),
                            ),
                          );
                        },
                        child: const Text(
                          'Kayıt Ol',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}