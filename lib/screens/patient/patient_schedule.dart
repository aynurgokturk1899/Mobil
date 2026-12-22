import 'patient_medications_screen.dart';
import 'patient_meals_screen.dart';

import 'package:material_ui/material_ui.dart';

import '../../repositories/clinician_repository.dart';
import '../../repositories/patient_repository.dart';

class PatientSchedule extends StatelessWidget {
  final bool medication, summary;
  final PatientData data;
  final DateTime today;
  final VoidCallback expand;
  final void Function(bool, int, bool) onMark;
  final bool saving;
  const PatientSchedule({
    super.key,
    required this.medication,
    required this.data,
    required this.today,
    required this.summary,
    required this.expand,
    required this.onMark,
    required this.saving,
  });
  @override
  Widget build(BuildContext context) {
    final color = medication
        ? const Color(0xff1665a7)
        : const Color(0xff107841);
    final plans = medication ? data.meds : data.meals;
    if (!summary) {
      return _Week(
        key: ValueKey((medication, localDay(today))),
        schedule: this,
        color: color,
      );
    }
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(top: 14),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(
                  medication ? Icons.schedule : Icons.eco_outlined,
                  color: color,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    medication
                        ? 'Bugünkü İlaçlarınız'
                        : 'Bugünkü Beslenme Planı',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                      color: Color(0xff104f4b),
                    ),
                  ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: expand,
                child: Text(medication ? 'Tüm Çizelge →' : 'Haftalık Menü →'),
              ),
            ),
            if (!plans.any((p) => scheduledOn(p, today)))
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  medication ? 'Planlı ilaç yok.' : 'Planlı öğün yok.',
                ),
              ),
            for (final p in plans.where((p) => scheduledOn(p, today)))
              item(p, today, color),
          ],
        ),
      ),
    );
  }

  Widget item(RecordData p, DateTime date, Color color) {
    final id = p['id'] as int;
    final done = data.completed.contains(PatientData.key(medication, id, date));
    final details = medication ? medicationDetails(p) : mealDetails(p);
    final title = Text(
      p[medication ? 'medication_name' : 'meal_name'],
      style: const TextStyle(fontWeight: FontWeight.w600),
    );
    final time = details[1]?.toString() ?? '';
    final subtitle = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (time.isNotEmpty)
          Text(
            time,
            style: TextStyle(color: color, fontWeight: FontWeight.bold),
          ),
        if (details.first != null)
          Text('${medication ? "Doz" : "Porsiyon"}: ${details.first}'),
        if (!medication &&
            (p['description']?.toString().trim().isNotEmpty ?? false))
          Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 3),
            child: Text(
              'Yemek listesi',
              style: TextStyle(fontWeight: FontWeight.bold, color: color),
            ),
          ),
        for (final note in details.skip(2).whereType<String>())
          if (note.trim().isNotEmpty) Text(note),
      ],
    );
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 6),

      color: summary ? color.withValues(alpha: .055) : Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: DateUtils.isSameDay(today, date)
          ? CheckboxListTile(
              value: done,
              activeColor: color,
              title: title,
              subtitle: subtitle,
              onChanged: saving
                  ? null
                  : (v) => onMark(medication, id, v == true),
            )
          : ListTile(title: title, subtitle: subtitle),
    );
  }
}

class _Week extends StatefulWidget {
  const _Week({super.key, required this.schedule, required this.color});
  final PatientSchedule schedule;
  final Color color;
  @override
  State<_Week> createState() => _WeekState();
}

class _WeekState extends State<_Week> {
  static const labels = ['Pzt', 'Sal', 'Çar', 'Per', 'Cum', 'Cmt', 'Paz'];
  static const months = [
    'Ocak',
    'Şubat',
    'Mart',
    'Nisan',
    'Mayıs',
    'Haziran',
    'Temmuz',
    'Ağustos',
    'Eylül',
    'Ekim',
    'Kasım',
    'Aralık',
  ];
  late int selected = widget.schedule.today.weekday - 1;
  @override
  Widget build(BuildContext context) {
    final schedule = widget.schedule;
    final med = schedule.medication;
    final color = widget.color;
    final today = schedule.today;
    final days = List.generate(
      7,
      (i) =>
          DateTime(today.year, today.month, today.day - today.weekday + 1 + i),
    );
    final plans = med ? schedule.data.meds : schedule.data.meals;
    final week = [
      for (final day in days) plans.where((p) => scheduledOn(p, day)).toList(),
    ];
    final day = days[selected];
    final current = DateUtils.isSameDay(today, day);
    final entries = week[selected];
    final done = entries
        .where(
          (p) => schedule.data.completed.contains(
            PatientData.key(med, p['id'], day),
          ),
        )
        .length;
    final icon = med ? Icons.medication_outlined : Icons.restaurant;
    final noun = med ? 'ilaç' : 'öğün';
    final emptyWeek = week.every((list) => list.isEmpty);
    final tint = Color.alphaBlend(color.withValues(alpha: .09), Colors.white);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(10, 16, 10, 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: tint,
                    foregroundColor: color,
                    child: Icon(icon),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          med ? 'İlaçlarım' : 'Yemek Çizelgem',
                          style: const TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff104f4b),
                          ),
                        ),
                        Text(
                          '${day.day} ${months[day.month - 1]} ${day.year}',
                          style: const TextStyle(color: Color(0xff526865)),
                        ),
                      ],
                    ),
                  ),
                  if (!current)
                    TextButton(
                      onPressed: () =>
                          setState(() => selected = today.weekday - 1),
                      child: const Text('Bugün'),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              LayoutBuilder(
                builder: (context, box) {
                  final width = (box.maxWidth / 7)
                      .clamp(38.0, 100.0)
                      .toDouble();
                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (int i = 0; i < 7; i++)
                          SizedBox(
                            width: width,
                            child: Semantics(
                              button: true,
                              selected: selected == i,
                              label:
                                  '${planDays[i + 1]}, ${days[i].day} ${months[days[i].month - 1]}, ${week[i].length} $noun',
                              child: InkWell(
                                onTap: () => setState(() => selected = i),
                                child: ExcludeSemantics(
                                  child: Container(
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 1,
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 9,
                                    ),
                                    decoration: BoxDecoration(
                                      color: selected == i
                                          ? color
                                          : i == today.weekday - 1
                                          ? tint
                                          : Colors.white,
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: DefaultTextStyle(
                                      style: TextStyle(
                                        color: selected == i
                                            ? Colors.white
                                            : const Color(0xff274743),
                                      ),
                                      child: Column(
                                        children: [
                                          Text(
                                            labels[i],
                                            style: const TextStyle(
                                              fontSize: 12,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            '${days[i].day}',
                                            style: const TextStyle(
                                              fontSize: 17,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                          CircleAvatar(
                                            radius: 3,
                                            backgroundColor: week[i].isEmpty
                                                ? Colors.transparent
                                                : selected == i
                                                ? Colors.white
                                                : color,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
              if (!emptyWeek)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    '●  Plan olan günler',
                    style: TextStyle(color: color, fontSize: 12),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        if (entries.isEmpty)
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 32),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: tint,
                  child: Icon(icon, size: 32, color: color),
                ),
                const SizedBox(height: 16),
                Text(
                  '${emptyWeek
                      ? "Bu hafta"
                      : current
                      ? "Bugün"
                      : planDays[day.weekday]} için planlı $noun yok',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                    color: Color(0xff104f4b),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  emptyWeek
                      ? (med
                            ? 'Doktorunuzun eklediği ilaçlar burada görünecek.'
                            : 'Diyetisyeninizin eklediği öğünler burada görünecek.')
                      : 'Planları görmek için noktalı bir gün seçin.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xff526865),
                    height: 1.45,
                  ),
                ),
              ],
            ),
          )
        else ...[
          Text(
            current
                ? 'Bugün · $done / ${entries.length} tamamlandı'
                : '${planDays[day.weekday]} · ${entries.length} $noun',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 17,
              color: color,
            ),
          ),
          if (current) ...[
            const SizedBox(height: 10),
            LinearProgressIndicator(
              value: done / entries.length,
              color: color,
              backgroundColor: tint,
              minHeight: 7,
              borderRadius: BorderRadius.circular(8),
            ),
            const SizedBox(height: 10),
            Text(
              med
                  ? 'Aldığınız ilaçları işaretleyin.'
                  : 'Tamamladığınız öğünleri işaretleyin.',
            ),
          ],
          const SizedBox(height: 12),
          for (final p in entries) schedule.item(p, day, color),
        ],
      ],
    );
  }
}
