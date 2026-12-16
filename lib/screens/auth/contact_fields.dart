import 'package:material_ui/material_ui.dart';

class ContactFields extends StatelessWidget {
  const ContactFields({
    super.key,
    required this.phone,
    required this.birth,
    required this.date,
    required this.onDate,
  });
  final TextEditingController phone, birth;
  final DateTime? date;
  final ValueChanged<DateTime?> onDate;

  static String display(DateTime? d) => d == null
      ? ''
      : '${d.day.toString().padLeft(2, "0")}.${d.month.toString().padLeft(2, "0")}.${d.year}';

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(borderRadius: BorderRadius.circular(12));
    return Column(
      children: [
        TextFormField(
          controller: phone,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(
            labelText: 'Telefon No (isteğe bağlı)',
            prefixIcon: const Icon(Icons.phone_outlined),
            border: border,
          ),
          validator: (s) =>
              s == null ||
                  s.trim().isEmpty ||
                  RegExp(r'^\+?[0-9]{10,15}$').hasMatch(s.trim())
              ? null
              : '10–15 rakam girin',
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: birth,
          readOnly: true,
          decoration: InputDecoration(
            labelText: 'Doğum Tarihi (isteğe bağlı)',
            prefixIcon: const Icon(Icons.calendar_month),
            border: border,
            suffixIcon: date == null
                ? null
                : IconButton(
                    tooltip: 'Tarihi temizle',
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      birth.clear();
                      onDate(null);
                    },
                  ),
          ),
          onTap: () async {
            final d = await showDatePicker(
              context: context,
              firstDate: DateTime(1900),
              lastDate: DateTime.now(),
              initialDate: date ?? DateTime(2000),
              helpText: 'Doğum tarihi seçin',
              cancelText: 'İptal',
              confirmText: 'Seç',
            );
            if (context.mounted && d != null) {
              birth.text = display(d);
              onDate(d);
            }
          },
        ),
      ],
    );
  }
}
