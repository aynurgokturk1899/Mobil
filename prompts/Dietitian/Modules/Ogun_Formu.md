# MealPlanForm • Ekleme ve düzenleme

Aynı formu yeni kayıt ve seçili satır için kullan. Beş TextEditingController ve ayrı gün seçimi tut. Aşağıdaki fields sırası ve choices değerleri birebir korunmalı. Seçenekler yazmayı engellemez. Liste seçiminde yalnız ilgili alanı değiştir. Hata metinleri form doğrulandığında hesaplanır. Hatalı gönderimden sonra kullanıcı yazarken eski hata yeniden doğrulamaya kadar kalabilir.

Kalori sayısal klavye, yemek listesi en az dört satırlı çok satır giriş, kalanlar tek satırlı. Kaydetme sırasında tekrar gönderimi engelle. Başarıda Navigator.pop(context,true). Hata halinde değerleri ve seçili günü koru.


### Flutter referansı · meal_plan_form.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
class _MealPlanFormState extends State<MealPlanForm> {
  final form = GlobalKey<FormState>();
  static const fields = {
    'meal_name': 'Öğün adı',
    'portion': 'Porsiyon',
    'time_range': 'Saat aralığı (isteğe bağlı)',
    'description': 'Yemek listesi',
    'calories': 'Kalori (isteğe bağlı)',
  };
  static const choices = {
    'meal_name': [
      'Kahvaltı',
      'Sabah ara öğünü',
      'Öğle yemeği',
      'İkindi ara öğünü',
      'Akşam yemeği',
      'Gece ara öğünü',
    ],
    'portion': [
      '½ porsiyon',
      '1 porsiyon',
      '1,5 porsiyon',
      '2 porsiyon',
      '1 kase',
      '1 tabak',
      '1 adet',
      '1 dilim',
    ],
    'time_range': [
      '07:00 – 09:00',
      '10:00 – 11:00',
      '12:00 – 14:00',
      '15:00 – 16:00',
      '18:00 – 20:00',
      '21:00 – 22:00',
    ],
  };
  late final inputs = {
    for (final key in fields.keys)
      key: TextEditingController(text: widget.row?[key]?.toString() ?? ''),
  };
  @override
  void dispose() {
    for (final input in inputs.values) {
      input.dispose();
    }
    super.dispose();
  }

  Widget input(String key, String label) {
    final options = choices[key];
    final list = key == 'description';
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: TextFormField(
        controller: inputs[key],
        enabled: !busy,
        minLines: list ? 4 : 1,
        maxLines: list ? null : 1,
        keyboardType: list
            ? TextInputType.multiline
            : key == 'calories'
            ? TextInputType.number
            : TextInputType.text,
        validator: (v) => validate(key, v),
        decoration: InputDecoration(
          labelText: label,
          alignLabelWithHint: list,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          hintText: list
              ? '1 haşlanmış yumurta\n1 dilim tam buğday ekmeği\nDomates ve salatalık'
              : options != null
              ? 'Seçin veya yazın'
              : 'Örn. 350',
          helperText: list
              ? 'Her yiyeceği miktarıyla ayrı satıra yazın. Hasta bu listeyi öğün kartında görecek.'
              : null,
          helperMaxLines: 4,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
          suffixIcon: options == null
              ? null
              : PopupMenuButton<String>(
                  enabled: !busy,
                  tooltip: '$label seç',
                  icon: const Icon(Icons.expand_more, color: Color(0xff14532d)),
                  onSelected: (value) => inputs[key]!.text = value,
                  itemBuilder: (_) => [
                    for (final option in options)
                      PopupMenuItem(value: option, child: Text(option)),
                  ],
                ),
        ),
      ),
    );
  }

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
      final values = inputs.map(
        (key, input) => MapEntry(key, input.text.trim()),
      );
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

```
