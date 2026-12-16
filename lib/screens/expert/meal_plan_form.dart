import 'package:material_ui/material_ui.dart';

import '../../repositories/clinician_repository.dart';

class MealPlanForm extends StatefulWidget {
  const MealPlanForm({
    super.key,
    required this.patient,
    required this.repo,
    this.row,
  });
  final RecordData patient;
  final ClinicianRepository repo;
  final RecordData? row;
  @override
  State<MealPlanForm> createState() => _MealPlanFormState();
}

class _MealPlanFormState extends State<MealPlanForm> {
  final form = GlobalKey<FormState>();
  static const fields = {
    'meal_name': 'Öğün adı',
    'portion': 'Porsiyon',
    'time_range': 'Saat aralığı (isteğe bağlı)',
    'calories': 'Kalori (isteğe bağlı)',
    'description': 'Açıklama (isteğe bağlı)',
  };
  late final values = {
    for (final key in fields.keys) key: widget.row?[key]?.toString() ?? '',
  };
  late int day = widget.row?['day'] ?? 0;
  bool busy = false;
  String? error;

  String? validate(String key, String? value) {
    final text = value?.trim() ?? '';
    if ((key == 'meal_name' || key == 'portion') && text.isEmpty) {
      return 'Bu alan gerekli';
    }
    if (key == 'calories' && text.isNotEmpty) {
      final number = int.tryParse(text, radix: 10);
      if (number == null || number < 0 || number > 2147483647) {
        return 'Sıfır veya pozitif tam sayı girin';
      }
    }
    return null;
  }

  Future<void> save() async {
    if (busy || !form.currentState!.validate()) return;
    setState(() {
      busy = true;
      error = null;
    });
    try {
      await widget.repo.save(widget.patient['id'], {
        'day': day,
        for (final e in values.entries)
          e.key: e.value.isEmpty
              ? null
              : e.key == 'calories'
              ? int.parse(e.value)
              : e.value,
      }, widget.row?['id']);
      if (mounted) Navigator.pop(context, true);
    } catch (_) {
      if (mounted) {
        setState(() {
          busy = false;
          error = 'Öğün kaydedilemedi. Bağlantınızı ve danışan onayını kontrol edin.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(widget.row == null ? 'Yeni öğün' : 'Öğünü düzenle'),
      backgroundColor: const Color(0xff14532d),
      foregroundColor: Colors.white,
    ),
    body: SafeArea(
      child: Form(
        key: form,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              widget.patient['username'],
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<int>(
              initialValue: day,
              decoration: const InputDecoration(
                labelText: 'Gün',
                border: OutlineInputBorder(),
              ),
              items: [
                for (final e in planDays.indexed)
                  DropdownMenuItem(value: e.$1, child: Text(e.$2)),
              ],
              onChanged: busy ? null : (v) => day = v ?? 0,
            ),
            for (final e in fields.entries)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: TextFormField(
                  enabled: !busy,
                  initialValue: values[e.key],
                  decoration: InputDecoration(
                    labelText: e.value,
                    border: const OutlineInputBorder(),
                  ),
                  maxLines: e.key == 'description' ? 3 : 1,
                  keyboardType: e.key == 'calories'
                      ? TextInputType.number
                      : null,
                  validator: (v) => validate(e.key, v),
                  onChanged: (v) => values[e.key] = v.trim(),
                ),
              ),
            if (error != null)
              Text(
                error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: busy ? null : save,
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xff087d49),
              ),
              child: Text(busy ? 'Kaydediliyor…' : 'Kaydet'),
            ),
          ],
        ),
      ),
    ),
  );
}
