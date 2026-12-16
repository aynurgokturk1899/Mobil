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
    final monday = DateTime(
      today.year,
      today.month,
      today.day - today.weekday + 1,
    );
    final color = medication
        ? const Color(0xff1665a7)
        : const Color(0xff107841);
    final plans = medication ? data.meds : data.meals;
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
                        ? (summary ? 'Bugünkü İlaçlarınız' : 'İlaçlarım')
                        : (summary
                              ? 'Bugünkü Beslenme Planı'
                              : 'Yemek Çizelgem'),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                      color: Color(0xff104f4b),
                    ),
                  ),
                ),
              ],
            ),
            if (summary)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: expand,
                  child: Text(medication ? 'Tüm Çizelge →' : 'Haftalık Menü →'),
                ),
              ),
            for (final day
                in summary
                    ? [today]
                    : List.generate(
                        7,
                        (i) =>
                            DateTime(monday.year, monday.month, monday.day + i),
                      )) ...[
              if (!summary)
                Padding(
                  padding: const EdgeInsets.only(top: 16, bottom: 6),
                  child: Text(
                    '${planDays[day.weekday]} · ${day.day}.${day.month}',
                    style: TextStyle(color: color, fontWeight: FontWeight.bold),
                  ),
                ),
              if (!plans.any((p) => scheduledOn(p, day)))
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(
                    medication ? 'Planlı ilaç yok.' : 'Planlı öğün yok.',
                  ),
                ),
              for (final p in plans.where((p) => scheduledOn(p, day)))
                item(p, day, color),
            ],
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
    final subtitle = Text(
      details.whereType<String>().where((v) => v.isNotEmpty).join(' · '),
    );
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 6),

      color: color.withValues(alpha: .055),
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
