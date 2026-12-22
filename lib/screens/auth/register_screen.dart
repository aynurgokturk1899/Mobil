import 'contact_fields.dart';

import 'package:flutter/services.dart';

import '../../repositories/auth_repository.dart';

import 'package:material_ui/material_ui.dart';

import '../../models/user_model.dart';

class RegisterScreen extends StatefulWidget {
  final AuthRepository auth;

  const RegisterScreen({super.key, required this.auth});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final phone = TextEditingController(), birth = TextEditingController();
  DateTime? date;
  final _identity = TextEditingController();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  String? hospital;
  Future<List<String>>? hospitalList;

  void loadHospitals() {
    hospital = null;
    hospitalList = widget.auth.hospitals();
  }

  bool busy = false;

  UserRole _selectedRole = UserRole.hasta;
  bool _obscurePassword = true;

  @override
  void dispose() {
    phone.dispose();
    birth.dispose();
    _identity.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();

    super.dispose();
  }

  Future<void> _submitRegister() async {
    if (busy || !_formKey.currentState!.validate()) return;
    if (_selectedRole != UserRole.hasta && hospital == null) return;
    setState(() => busy = true);
    final email = _emailController.text.trim();
    try {
      final confirm = await widget.auth.register(
        _nameController.text.trim(),
        email,
        _passwordController.text,
        _selectedRole,
        identity: _identity.text,
        phone: phone.text.trim(),
        birth: date,
        hospital: _selectedRole == UserRole.hasta ? null : hospital,
      );
      if (!mounted || !confirm) return;
      _identity.clear();
      _passwordController.clear();
      _confirmPasswordController.clear();
      setState(() => busy = false);
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('E-postanı kontrol et'),
          content: Text(
            'Yeni hesap için $email adresine gelen bağlantıyı aç. Ardından uygulamaya dönüp giriş yap. Hesabın zaten varsa giriş ekranını kullan.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Girişe dön'),
            ),
          ],
        ),
      );
      if (mounted && ModalRoute.of(context)!.isCurrent) {
        Navigator.pop(context, email);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(authMessage(e))));
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final heading = Theme.of(context).textTheme.titleLarge
        ?.copyWith(color: const Color(0xff107651), fontWeight: FontWeight.bold);
    final isExpert = _selectedRole != UserRole.hasta;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Yeni Hesap'),
        backgroundColor: const Color(0xff148354),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: const LinearGradient(
                      colors: [Color(0xff168451), Color(0xff08997e)],
                    ),
                  ),
                  child: const Column(
                    children: [
                      Icon(
                        Icons.person_add_alt_1,
                        color: Colors.white,
                        size: 36,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Sağlık Takip Sistemine Katılın',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                DropdownButtonFormField<UserRole>(
                  initialValue: _selectedRole,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Kayıt Olacağınız Rol',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.badge_outlined),
                  ),
                  items: [
                    for (final r in const [
                      UserRole.hasta,
                      UserRole.doktor,
                      UserRole.diyetisyen,
                    ])
                      DropdownMenuItem(value: r, child: Text(r.label)),
                  ],
                  onChanged: busy
                      ? null
                      : (role) {
                          if (role != null) {
                            setState(() {
                              _selectedRole = role;
                              hospital = null;
                              if (role != UserRole.hasta) loadHospitals();
                            });
                          }
                        },
                ),
                const SizedBox(height: 22),
                Text('Temel Bilgiler', style: heading),

                const SizedBox(height: 14),
                TextFormField(
                  controller: _nameController,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: 'Kullanıcı Adı',
                    prefixIcon: const Icon(Icons.badge_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: validateName,
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: _identity,
                  obscureText: true,
                  autocorrect: false,
                  enableSuggestions: false,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(11),
                  ],
                  decoration: InputDecoration(
                    labelText: 'T.C. Kimlik No',
                    hintText: '11 hane',
                    prefixIcon: const Icon(Icons.credit_card_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: validateIdentity,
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
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (val) {
                    if (val == null || !val.contains('@')) {
                      return 'Geçerli bir e-posta adresi girin';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                ContactFields(
                  phone: phone,
                  birth: birth,
                  date: date,
                  onDate: (v) => setState(() => date = v),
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
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: () =>
                          setState(() => _obscurePassword = !_obscurePassword),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (val) => (val == null || val.length < 6)
                      ? 'Şifre en az 6 karakter olmalı'
                      : null,
                ),
                const SizedBox(height: 16),

                // Şifre Tekrar
                TextFormField(
                  controller: _confirmPasswordController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    labelText: 'Şifre Tekrar',
                    prefixIcon: const Icon(Icons.lock_reset),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (val) => val != _passwordController.text
                      ? 'Şifreler eşleşmiyor'
                      : null,
                ),

                const SizedBox(height: 20),
                if (!isExpert) ...[
                  Text(
                    'Klinik Bağlantıları ve Fiziksel Veriler',
                    style: heading,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Giriş yaptıktan sonra doktor ve diyetisyen seçebilir, boy ve kilonuzu ekleyebilirsiniz.',
                  ),
                ],
                if (isExpert) ...[
                  Text('Kurumsal Bilgiler', style: heading),
                  const SizedBox(height: 12),
                  FutureBuilder<List<String>>(
                    future: hospitalList,
                    builder: (context, snapshot) {
                      final loading =
                          snapshot.connectionState != ConnectionState.done;
                      final names = loading
                          ? <String>[]
                          : snapshot.data ?? <String>[];
                      return Column(
                        children: [
                          DropdownButtonFormField<String>(
                            key: ObjectKey(hospitalList),
                            isExpanded: true,
                            initialValue: hospital,
                            decoration: const InputDecoration(
                              labelText: 'Çalıştığınız Hastane / Kurum',
                              prefixIcon: Icon(Icons.local_hospital_outlined),
                              border: OutlineInputBorder(),
                            ),
                            items: [
                              for (final name in names)
                                DropdownMenuItem(
                                  value: name,
                                  child: Text(
                                    name,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                            ],
                            onChanged: busy || names.isEmpty
                                ? null
                                : (value) => setState(() => hospital = value),
                            validator: (value) =>
                                value == null ? 'Lütfen hastane seçin' : null,
                          ),
                          if (loading)
                            const LinearProgressIndicator()
                          else ...[
                            if (names.isEmpty)
                              Text(
                                snapshot.hasError
                                    ? 'Hastaneler yüklenemedi.'
                                    : 'Henüz aktif hastane yok.',
                              ),
                            TextButton(
                              onPressed: busy
                                  ? null
                                  : () => setState(loadHospitals),
                              child: const Text('Hastaneleri yenile'),
                            ),
                          ],
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colors.secondaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: colors.onSecondaryContainer,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Profiliniz tamamlandığında başvurunuz yöneticiye iletilir. Onaydan sonra uzman paneliniz açılır.',
                            style: TextStyle(
                              fontSize: 13,
                              color: colors.onSecondaryContainer,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 24),
                FilledButton(
                  onPressed: busy ? null : _submitRegister,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: busy
                      ? const CircularProgressIndicator()
                      : const Text(
                          'Kaydı Tamamla',
                          style: TextStyle(fontSize: 16),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
