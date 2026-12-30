import '../visible_refresh.dart';
import 'meal_plan_form.dart';

import 'package:material_ui/material_ui.dart';

import '../../repositories/clinician_repository.dart';

String dateLabel(String value) {
  final dt = DateTime.parse(value).toLocal();
  String pad(int n) => n.toString().padLeft(2, '0');
  return '${pad(dt.day)}.${pad(dt.month)}.${dt.year}${value.length > 10 ? ' · ${pad(dt.hour)}:${pad(dt.minute)}' : ''}';
}

class ClinicianPatientPage extends StatefulWidget {
  final RecordData patient;
  final ClinicianRepository repository;
  final int page;
  const ClinicianPatientPage({
    super.key,
    required this.patient,
    required this.repository,
    required this.page,
  });
  @override
  State<ClinicianPatientPage> createState() => _ClinicianPatientPageState();
}

class _ClinicianPatientPageState extends State<ClinicianPatientPage>
    with VisibleRefresh<ClinicianPatientPage> {
  @override
  void initState() {
    super.initState();
    poll(() => chat && !busy, fetch, (value) => data = Future.value(value));
  }

  int get id => widget.patient['id'];
  bool get chat => widget.page == 4;
  bool get diet => widget.repository.dietitian;
  bool get medication => widget.page == (diet ? 3 : 2);
  bool get editable => widget.page == 2;
  final input = TextEditingController();
  bool busy = false;
  String? key;
  late Future<List<RecordData>> data = fetch();
  Future<List<RecordData>> fetch() => chat
      ? widget.repository.conversation(id)
      : widget.repository.plans(id, medication);
  void refresh() {
    invalidateRefresh();
    setState(() {
      data = fetch();
    });
  }

  @override
  void dispose() {
    input.dispose();
    super.dispose();
  }

  Future<void> submit(Future<void> Function() task) async {
    if (busy) return;
    setState(() => busy = true);
    try {
      await task();
      if (mounted) refresh();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'İşlem tamamlanamadı. Bağlantıyı kontrol edip yeniden deneyin.',
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> send() async {
    final text = input.text.trim();
    if (text.isEmpty) return;
    key ??= widget.repository.messageId();
    await widget.repository.send(id, text, key!);
    if (mounted) {
      input.clear();
      key = null;
    }
  }

  Future<void> archive(RecordData row) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Plan arşivlensin mi?'),
        content: Text(row[medication ? 'medication_name' : 'meal_name']),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Arşivle'),
          ),
        ],
      ),
    );
    if (yes == true && mounted) {
      await submit(
        () => widget.repository.save(id, {
          'archived_at': DateTime.now().toUtc().toIso8601String(),
        }, row['id']),
      );
    }
  }

  Future<void> edit([RecordData? row]) async {
    final changed = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => diet
            ? MealPlanForm(
                patient: widget.patient,
                repo: widget.repository,
                row: row,
              )
            : _PlanForm(
                patient: widget.patient,
                repo: widget.repository,
                row: row,
              ),
      ),
    );
    if (mounted && changed == true) refresh();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(widget.patient['username']),
      actions: [
        IconButton(
          onPressed: refresh,
          tooltip: 'Yenile',
          icon: const Icon(Icons.refresh),
        ),
      ],
    ),
    body: SafeArea(
      child: Column(
        children: [
          ListTile(
            title: Text(
              chat
                  ? 'Mesajlar'
                  : medication
                  ? (diet ? 'İlaç Planları' : 'İlaç Yönetimi')
                  : (diet ? 'Yemek Çizelgesi' : 'Yemek Planı'),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: editable
                ? FilledButton.icon(
                    onPressed: () => edit(),
                    icon: const Icon(Icons.add),
                    label: Text(diet ? 'Yeni öğün' : 'Yeni plan'),
                  )
                : null,
          ),
          Expanded(
            child: FutureBuilder<List<RecordData>>(
              future: data,
              builder: (context, s) {
                if (!s.hasData && s.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!s.hasData) {
                  return Center(
                    child: TextButton(
                      onPressed: refresh,
                      child: const Text('Yüklenemedi. Tekrar dene'),
                    ),
                  );
                }
                if (s.requireData.isEmpty) {
                  return Center(
                    child: Text(chat ? 'Henüz mesaj yok.' : 'Aktif plan yok.'),
                  );
                }
                return ListView.builder(
                  reverse: chat,
                  padding: const EdgeInsets.all(12),
                  itemCount: s.requireData.length,
                  itemBuilder: (context, i) {
                    final row = s.requireData[i];
                    if (chat) {
                      final mine =
                          row['sender_id'] == widget.repository.clinician;
                      return Align(
                        alignment: mine
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(14),
                          constraints: BoxConstraints(
                            maxWidth: MediaQuery.sizeOf(context).width * .76,
                          ),
                          decoration: BoxDecoration(
                            color: mine
                                ? const Color(0xffcef4ed)
                                : const Color(0xffe9eff9),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(row['content']),
                              Text(
                                dateLabel(row['sent_at']),
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                    final day = planDays[row['day']];
                    final details = medication
                        ? [
                            "${row['dosage']} · $day · ${row['period'].toString().substring(0, 5)}",
                            dateLabel(row['start_date']) +
                                (row['end_date'] == null
                                    ? ' itibarıyla'
                                    : ' – ${dateLabel(row['end_date'])}'),
                            if (row['instruction'] != null) row['instruction'],
                          ]
                        : [
                            "$day · ${row['portion']}",
                            if (row['time_range'] != null) row['time_range'],
                            if (row['description'] != null) row['description'],
                            if (row['calories'] != null)
                              "${row['calories']} kcal",
                          ];
                    return Card(
                      child: Column(
                        children: [
                          ListTile(
                            title: Text(
                              row[medication ? 'medication_name' : 'meal_name'],
                            ),
                            subtitle: Text(details.join('\n')),
                          ),
                          if (editable &&
                              row[widget.repository.ownerColumn] ==
                                  widget.repository.clinician)
                            Wrap(
                              children: [
                                TextButton(
                                  onPressed: busy ? null : () => edit(row),
                                  child: const Text('Düzenle'),
                                ),
                                TextButton(
                                  onPressed: busy ? null : () => archive(row),
                                  child: const Text('Arşivle'),
                                ),
                              ],
                            ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
          if (chat)
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      enabled: !busy,
                      controller: input,
                      onChanged: (_) => key = null,
                      maxLines: 3,
                      minLines: 1,
                      decoration: const InputDecoration(
                        hintText: 'Mesaj yazın',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Gönder',
                    onPressed: busy ? null : () => submit(send),
                    icon: const Icon(Icons.send),
                  ),
                ],
              ),
            ),
        ],
      ),
    ),
  );
}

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
