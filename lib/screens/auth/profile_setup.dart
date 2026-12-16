import 'contact_fields.dart';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../models/user_model.dart';
import '../../repositories/auth_repository.dart';

class ProfileSetup extends StatefulWidget {
  const ProfileSetup({
    super.key,
    required this.setup,
    required this.auth,
    required this.onSaved,
    required this.logout,
  });
  final SetupRequired setup;
  final AuthRepository auth;
  final VoidCallback onSaved, logout;
  @override
  State<ProfileSetup> createState() => _ProfileSetupState();
}

class _ProfileSetupState extends State<ProfileSetup> {
  final form = GlobalKey<FormState>();
  late final identity = TextEditingController(
    text: widget.setup.initialIdentity,
  );
  late final phone = TextEditingController(text: widget.setup.initialPhone);
  late final birth = TextEditingController(
    text: ContactFields.display(widget.setup.initialBirth),
  );
  final height = TextEditingController(), weight = TextEditingController();
  late final name = TextEditingController(text: widget.setup.name);
  final choices = <UserRole, int>{};
  late Future<List<Expert>> experts = widget.auth.directory();
  bool busy = false;
  String? error;
  late DateTime? date = widget.setup.initialBirth;
  @override
  void dispose() {
    for (final c in [name, identity, phone, birth, height, weight]) {
      c.dispose();
    }
    super.dispose();
  }

  double? number(TextEditingController c) =>
      double.tryParse(c.text.trim().replaceAll(',', '.'));
  Widget measurement(String label, TextEditingController c) => TextFormField(
    controller: c,
    keyboardType: const TextInputType.numberWithOptions(decimal: true),
    decoration: InputDecoration(labelText: label),
    validator: (_) {
      final n = number(c);
      return c.text.isEmpty || (n != null && n.isFinite && n > 0)
          ? null
          : 'Pozitif bir sayı girin';
    },
  );
  Widget picker(UserRole role, List<Expert> all) {
    final list = all.where((e) => e.role == role).toList();
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: DropdownButtonFormField<int>(
        isExpanded: true,
        initialValue: choices[role] ?? 0,
        decoration: InputDecoration(labelText: role.label),
        items: [
          DropdownMenuItem(
            value: 0,
            child: Text(list.isEmpty ? 'Kayıtlı uzman yok' : 'Şimdilik seçme'),
          ),
          for (final e in list)
            DropdownMenuItem(
              value: e.id,
              child: Text(e.label, overflow: TextOverflow.ellipsis),
            ),
        ],
        onChanged: list.isEmpty
            ? null
            : (id) {
                if (id == null || id == 0) {
                  choices.remove(role);
                } else {
                  choices[role] = id;
                }
              },
      ),
    );
  }

  Future<void> save() async {
    if (busy || !form.currentState!.validate()) return;
    setState(() {
      busy = true;
      error = null;
    });
    try {
      await widget.auth.complete(
        widget.setup.id,
        {
          'username': name.text.trim(),
          if (phone.text.trim().isNotEmpty) 'phone': phone.text.trim(),
          if (date != null)
            'birth_date': date!.toIso8601String().split('T').first,
          if (height.text.isNotEmpty) 'height': number(height),
          if (weight.text.isNotEmpty) 'weight': number(weight),
        },
        choices.values.toList(),
        identity.text,
      );
      if (mounted) widget.onSaved();
    } catch (e) {
      if (mounted) setState(() => error = authMessage(e));
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.titleMedium
        ?.copyWith(color: const Color(0xff107651), fontWeight: FontWeight.bold);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kaydı tamamla'),
        actions: [
          IconButton(
            onPressed: busy ? null : widget.logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Form(
                key: form,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('Temel Bilgiler', style: style),
                    TextFormField(
                      controller: name,
                      decoration: const InputDecoration(
                        labelText: 'Kullanıcı adı',
                      ),
                      validator: validateName,
                    ),
                    TextFormField(
                      controller: identity,
                      obscureText: true,
                      enableSuggestions: false,
                      autocorrect: false,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(11),
                      ],
                      decoration: const InputDecoration(
                        labelText: 'T.C. Kimlik No',
                        helperText: '11 hane • Hesabınıza bir kez bağlanır.',
                      ),
                      validator: validateIdentity,
                    ),
                    const SizedBox(height: 16),
                    ContactFields(
                      phone: phone,
                      birth: birth,
                      date: date,
                      onDate: (v) => setState(() => date = v),
                    ),
                    if (widget.setup.patient) ...[
                      const SizedBox(height: 24),
                      Text('Klinik Bağlantıları (isteğe bağlı)', style: style),
                      const Text(
                        'Seçtiğiniz uzmanlara bağlantı isteği gönderilir.',
                      ),
                      FutureBuilder<List<Expert>>(
                        future: experts,
                        builder: (context, s) {
                          if (s.hasError) {
                            return TextButton(
                              onPressed: () => setState(
                                () => experts = widget.auth.directory(),
                              ),
                              child: const Text(
                                'Uzmanlar yüklenemedi. Tekrar dene',
                              ),
                            );
                          }
                          if (!s.hasData) {
                            return const LinearProgressIndicator();
                          }
                          return Column(
                            children: [
                              picker(UserRole.doktor, s.requireData),
                              picker(UserRole.diyetisyen, s.requireData),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 24),
                      Text('Fiziksel Veriler (isteğe bağlı)', style: style),
                      measurement('Boy (cm)', height),
                      measurement('Kilo (kg)', weight),
                    ],
                    if (error != null)
                      Text(
                        error!,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: busy ? null : save,
                      child: Text(busy ? 'Kaydediliyor…' : 'Kaydı Tamamla'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
