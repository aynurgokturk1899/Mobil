part of 'patient_dashboard.dart';

class _PatientProfile extends StatefulWidget {
  const _PatientProfile(this.repo, this.user, this.row);
  final PatientRepository repo;
  final UserModel user;
  final RecordData row;
  @override
  State<_PatientProfile> createState() => _PatientProfileState();
}

class _PatientProfileState extends State<_PatientProfile> {
  final form = GlobalKey<FormState>();
  late DateTime? date = DateTime.tryParse(
    widget.row['birth_date']?.toString() ?? '',
  );
  late final phone = TextEditingController(text: widget.row['phone']);
  late final birth = TextEditingController(text: ContactFields.display(date));
  final values = <String, dynamic>{};
  bool saving = false;
  String? error;

  @override
  void dispose() {
    phone.dispose();
    birth.dispose();
    super.dispose();
  }

  Future<void> save() async {
    if (saving || !form.currentState!.validate()) return;
    form.currentState!.save();
    setState(() {
      saving = true;
      error = null;
    });
    try {
      await widget.repo.saveProfile({
        ...values,
        'phone': phone.text.trim().isEmpty ? null : phone.text.trim(),
        'birth_date': date == null ? null : localDay(date!),
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          saving = false;
          error = e is ProfileConflict
              ? 'Kullanıcı adı veya telefon zaten kayıtlı.'
              : 'Kaydedilemedi. Bilgilerinizi kontrol edip tekrar deneyin.';
        });
      }
      return;
    }
    if (mounted) Navigator.pop(context, true);
  }

  Future<void> changeEmail() async {
    String email = '';
    final key = GlobalKey<FormState>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('E-postayı değiştir'),
        content: Form(
          key: key,
          child: TextFormField(
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'Yeni e-posta'),
            onChanged: (v) => email = v.trim(),
            validator: (_) =>
                !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email) ||
                    email.toLowerCase() == widget.user.email.toLowerCase()
                ? 'Farklı ve geçerli bir adres girin'
                : null,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            onPressed: () {
              if (key.currentState!.validate()) Navigator.pop(ctx, true);
            },
            child: const Text('Doğrulama iste'),
          ),
        ],
      ),
    );
    if (!mounted || confirmed != true) return;
    setState(() => saving = true);
    var message =
        'Değişiklik istendi. Mevcut ve yeni adresinize gelen doğrulama bağlantılarını kontrol edin.';
    try {
      await widget.repo.requestEmail(email);
    } catch (_) {
      message = 'E-posta değişikliği başlatılamadı. Tekrar deneyin.';
    }
    if (!mounted) return;
    setState(() => saving = false);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Widget field(
    String key,
    String label,
    IconData icon, {
    bool measurement = false,
  }) {
    double? number(String s) => double.tryParse(s.replaceAll(',', '.'));
    return TextFormField(
      initialValue:
          widget.row[key]?.toString() ??
          (key == 'username' ? widget.user.fullName : ''),
      maxLines: key == 'health_info' ? 3 : 1,
      keyboardType: measurement
          ? const TextInputType.numberWithOptions(decimal: true)
          : null,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      validator: (input) {
        final s = input!.trim();
        if (key == 'username' && s.length < 3) return 'En az 3 karakter girin';
        if (measurement && s.isNotEmpty) {
          final n = number(s);
          if (n == null || !n.isFinite || n <= 0) return 'Pozitif sayı girin';
        }
        return null;
      },
      onSaved: (input) {
        final s = input!.trim();
        values[key] = s.isEmpty
            ? null
            : measurement
            ? number(s)
            : s;
      },
    );
  }

  Widget section(
    String title,
    IconData icon,
    Color color,
    List<Widget> children,
  ) => Container(
    margin: const EdgeInsets.only(bottom: 16),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      border: Border(left: BorderSide(color: color, width: 3)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: color,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        for (final child in children)
          Padding(padding: const EdgeInsets.only(top: 16), child: child),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !saving,
    child: Scaffold(
      backgroundColor: const Color(0xfff1f8f6),
      appBar: AppBar(
        title: const Text('Profilimi düzenle'),
        backgroundColor: _teal,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: AbsorbPointer(
          absorbing: saving,
          child: Form(
            key: form,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  section('Kişisel bilgiler', Icons.person_outline, _teal, [
                    field('username', 'Kullanıcı adı', Icons.badge_outlined),
                    ContactFields(
                      phone: phone,
                      birth: birth,
                      date: date,
                      onDate: (d) => setState(() => date = d),
                    ),
                  ]),
                  section(
                    'Sağlık bilgileri',
                    Icons.favorite_border,
                    const Color(0xff15703b),
                    [
                      LayoutBuilder(
                        builder: (_, box) {
                          final width = box.maxWidth < 280
                              ? box.maxWidth
                              : (box.maxWidth - 12) / 2;
                          return Wrap(
                            spacing: 12,
                            runSpacing: 16,
                            children: [
                              SizedBox(
                                width: width,
                                child: field(
                                  'height',
                                  'Boy (cm)',
                                  Icons.height,
                                  measurement: true,
                                ),
                              ),
                              SizedBox(
                                width: width,
                                child: field(
                                  'weight',
                                  'Kilo (kg)',
                                  Icons.monitor_weight_outlined,
                                  measurement: true,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      field('health_info', 'Sağlık notu', Icons.notes),
                    ],
                  ),
                  section(
                    'Giriş e-postası',
                    Icons.mail_outline,
                    const Color(0xff1d55af),
                    [
                      Text(widget.user.email),
                      OutlinedButton(
                        onPressed: changeEmail,
                        child: const Text('E-postayı değiştir'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (error != null)
                Text(
                  error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                  backgroundColor: _teal,
                ),
                onPressed: saving ? null : save,
                icon: const Icon(Icons.check),
                label: Text(saving ? 'İşleniyor…' : 'Değişiklikleri kaydet'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
