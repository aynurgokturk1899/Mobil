# Ortak plan ayrıntısı

ClinicianPatientPage içinde danışan ve sayfa numarasını birlikte taşı. Sayfa 2 düzenlenebilir öğün, sayfa 3 salt okunur ilaç. Liste üstünde kişi adı, geri, yenile ve plan türü yer alır. Yüklemede ilerleme, hatada “Yüklenemedi. Tekrar dene”, boşta “Aktif plan yok.”. Liste payı 12 dp. Eylemleri yalnız düzenlenebilir sayfada ve sahip kimliği eşitse üret.

Arşiv kararını true, false ve kapatıldı olarak ayır. Yalnız true yazma başlatır. Aynı kaydı iki kez yazma. İstek hatasında “İşlem tamamlanamadı. Bağlantıyı kontrol edip yeniden deneyin.” göster.


### Flutter referansı · clinician_patient_page.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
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
```

### Flutter referansı · clinician_patient_page.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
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
```

### Flutter referansı · clinician_patient_page.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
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
```
