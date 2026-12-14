import 'package:material_ui/material_ui.dart';
import '../../models/user_model.dart';

class RegisterScreen extends StatefulWidget {
  final Function(UserModel) onRegisterSuccess;

  const RegisterScreen({super.key, required this.onRegisterSuccess});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _extraInfoController = TextEditingController();

  UserRole _selectedRole = UserRole.hasta;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _extraInfoController.dispose();
    super.dispose();
  }

  void _submitRegister() {
    if (!_formKey.currentState!.validate()) return;

    final isExpert = _selectedRole != UserRole.hasta;
    final newUser = UserModel(
      fullName: _nameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text,
      role: _selectedRole,
      specializationOrNote: _extraInfoController.text.trim().isEmpty
          ? null
          : _extraInfoController.text.trim(),
      isApproved: !isExpert, // Uzmanlar yönetici onayına düşer
    );

    widget.onRegisterSuccess(newUser);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isExpert
              ? 'Kayıt alındı. Uzman hesabınız yönetici onayından sonra aktifleşecektir.'
              : 'Kayıt başarılı! Giriş yapabilirsiniz.',
        ),
        backgroundColor: Colors.teal,
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isExpert = _selectedRole != UserRole.hasta;

    return Scaffold(
      appBar: AppBar(title: const Text('Yeni Hesap Oluştur')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Kayıt Bilgileri',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Rolünüzü seçerek sisteme kaydolun.',
                  style: TextStyle(color: colors.onSurfaceVariant),
                ),
                const SizedBox(height: 20),

                // Rol Seçimi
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
                  onSelectionChanged: (selection) {
                    setState(() {
                      _selectedRole = selection.first;
                      _extraInfoController.clear();
                    });
                  },
                ),
                const SizedBox(height: 20),

                // Ad Soyad
                TextFormField(
                  controller: _nameController,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: 'Ad Soyad',
                    prefixIcon: const Icon(Icons.badge_outlined),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  validator: (val) =>
                      (val == null || val.trim().length < 3) ? 'En az 3 karakter girin' : null,
                ),
                const SizedBox(height: 16),

                // E-posta
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: 'E-posta Adresi',
                    prefixIcon: const Icon(Icons.email_outlined),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  validator: (val) {
                    if (val == null || !val.contains('@')) {
                      return 'Geçerli bir e-posta adresi girin';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Role Göre Dinamik Ek Bilgi Alanı
                TextFormField(
                  controller: _extraInfoController,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: isExpert
                        ? (_selectedRole == UserRole.doktor
                            ? 'Uzmanlık Alanı (Örn: Dahiliye)'
                            : 'Uzmanlık / Kurum Bilgisi')
                        : 'Kronik Rahatsızlık / Alerji Notu (Opsiyonel)',
                    prefixIcon: Icon(isExpert ? Icons.work_outline : Icons.note_alt_outlined),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  validator: (val) {
                    if (isExpert && (val == null || val.trim().isEmpty)) {
                      return 'Uzman kayıtları için bu alan zorunludur';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Şifre
                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  textInputAction: TextInputAction.next,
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
                      (val == null || val.length < 6) ? 'Şifre en az 6 karakter olmalı' : null,
                ),
                const SizedBox(height: 16),

                // Şifre Tekrar
                TextFormField(
                  controller: _confirmPasswordController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    labelText: 'Şifre Tekrar',
                    prefixIcon: const Icon(Icons.lock_reset),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  validator: (val) =>
                      val != _passwordController.text ? 'Şifreler eşleşmiyor' : null,
                ),

                if (isExpert) ...[
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colors.secondaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.info_outline, color: colors.onSecondaryContainer),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Doktor ve diyetisyen hesapları yönetici onay listesine düşer.',
                            style: TextStyle(fontSize: 13, color: colors.onSecondaryContainer),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 24),
                FilledButton(
                  onPressed: _submitRegister,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Kaydı Tamamla', style: TextStyle(fontSize: 16)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}