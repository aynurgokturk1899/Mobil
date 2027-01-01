# _PlanForm • Doktorun ilaç formu

Yeni plan ve düzenleme aynı widget'ı kullanır. Satır yoksa medication_name, dosage ve instruction boş, day 0, period 09:00, start_date cihazın yerel günü ve end_date null. Düzenlemede var olan değerleri getir. Saatin ilk beş karakterini göster. Alan değiştiğinde metni kırp. Form doğrulanmadan repository çağırma.

Takvimde 01.01.1900 ile 01.01.2200 arasında seçim yapılabilir. İlk tarih seçiminde start, bitişte varsa end yoksa start açılır. Bitişin erken olması takvimi bloke etmez. Kaydet sırasında hatayı göster. Bitiş yanındaki temizle simgesi end değerini null yapar. İki kez dokunulsa da busy süresince yeni kayıt oluşturma. Başarıda Navigator.pop(context,true). Hata halinde taslak ve seçili hasta korunur.


### Flutter referansı · clinician_patient_page.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
class _PlanForm extends StatefulWidget {
  final ClinicianRepository repo;
  final RecordData patient;
  final RecordData? row;
  const _PlanForm({required this.repo, required this.patient, this.row});
  @override
  State<_PlanForm> createState() => _PlanFormState();
}

class _PlanFormState extends State<_PlanForm> {
  final form = GlobalKey<FormState>();
  late final values = <String, dynamic>{
    for (final k in ['medication_name', 'dosage', 'instruction'])
      k: widget.row?[k] ?? '',
  };
  late int day = widget.row?['day'] ?? 0;
  late String time =
      widget.row?['period']?.toString().substring(0, 5) ?? '09:00';
  late String start =
      widget.row?['start_date'] ??
      DateTime.now().toIso8601String().split('T').first;
  late String? end = widget.row?['end_date'];
  bool busy = false;
  String? error;
  Future<void> pick(bool first) async {
    final selected = await showDatePicker(
      context: context,
      initialDate: DateTime.parse(first ? start : end ?? start),
      firstDate: DateTime(1900),
      lastDate: DateTime(2200),
    );
    if (selected == null || !mounted) return;
    final value = selected.toIso8601String().split('T').first;
    setState(() {
      if (first) {
        start = value;
      } else {
        end = value;
      }
    });
  }

  Future<void> save() async {
    if (busy || !form.currentState!.validate()) return;
    if (end != null && end!.compareTo(start) < 0) {
      setState(() => error = 'Bitiş tarihi başlangıçtan önce olamaz.');
      return;
    }
    setState(() => busy = true);
    try {
      await widget.repo.save(widget.patient['id'], {
        ...values,
        'day': day,
        'period': time,
        'start_date': start,
        'end_date': end,
      }, widget.row?['id']);
      if (mounted) Navigator.pop(context, true);
    } catch (_) {
      if (mounted) {
        setState(() {
          busy = false;
          error =
              'Plan kaydedilemedi. Bağlantıyı ve hasta onayını kontrol edin.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.patient['username'])),
    body: Form(
      key: form,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('İlaç planı', style: Theme.of(context).textTheme.headlineSmall),
          for (final item in {
            'medication_name': 'İlaç adı',
            'dosage': 'Doz',
            'instruction': 'Açıklama (isteğe bağlı)',
          }.entries)
            TextFormField(
              initialValue: values[item.key],
              decoration: InputDecoration(labelText: item.value),
              onChanged: (v) => values[item.key] = v.trim(),
              validator: (v) =>
                  item.key != 'instruction' && (v ?? '').trim().isEmpty
                  ? 'Bu alan gerekli'
                  : null,
            ),
          DropdownButtonFormField<int>(
            initialValue: day,
            decoration: const InputDecoration(labelText: 'Gün'),
            items: [
              for (int i = 0; i < planDays.length; i++)
                DropdownMenuItem(value: i, child: Text(planDays[i])),
            ],
            onChanged: (v) => day = v ?? 0,
          ),
          ListTile(
            title: const Text('Saat'),
            trailing: Text(time),
            onTap: () async {
              final t = await showTimePicker(
                context: context,
                initialTime: TimeOfDay(
                  hour: int.parse(time.substring(0, 2)),
                  minute: int.parse(time.substring(3)),
                ),
              );
              if (t != null && mounted) {
                setState(
                  () => time =
                      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}',
                );
              }
            },
          ),
          ListTile(
            title: const Text('Başlangıç'),
            trailing: Text(dateLabel(start)),
            onTap: () => pick(true),
          ),
          ListTile(
            title: Text(
              end == null ? 'Bitiş tarihi seç' : 'Bitiş: ${dateLabel(end!)}',
            ),
            onTap: () => pick(false),
            trailing: end == null
                ? null
                : IconButton(
                    onPressed: () => setState(() => end = null),
                    icon: const Icon(Icons.clear),
                  ),
          ),
          if (error != null)
            Text(
              error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          FilledButton(
            onPressed: busy ? null : save,
            child: Text(busy ? 'Kaydediliyor…' : 'Kaydet'),
          ),
        ],
      ),
    ),
  );
}
```
