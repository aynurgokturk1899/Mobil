import 'package:material_ui/material_ui.dart';
import '../../models/meal_model.dart';

class AssignMealScreen extends StatefulWidget {
  final String patientName;
  final List<MealModel> meals;

  const AssignMealScreen({
    super.key,
    required this.patientName,
    required this.meals,
  });

  @override
  State<AssignMealScreen> createState() => _AssignMealScreenState();
}

class _AssignMealScreenState extends State<AssignMealScreen> {
  final _formKey = GlobalKey<FormState>();
  String _selectedMealType = 'Kahvaltı';
  final _descController = TextEditingController();
  final _calorieController = TextEditingController();
  final _timeRangeController = TextEditingController(text: '08:30 - 09:30');

  final List<String> _mealTypes = ['Kahvaltı', 'Öğle Yemeği', 'Ara Öğün', 'Akşam Yemeği'];

  @override
  void dispose() {
    _descController.dispose();
    _calorieController.dispose();
    _timeRangeController.dispose();
    super.dispose();
  }

  void _addMeal() {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      widget.meals.add(
        MealModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          mealType: _selectedMealType,
          description: _descController.text.trim(),
          calories: int.tryParse(_calorieController.text.trim()) ?? 0,
          timeRange: _timeRangeController.text.trim(),
        ),
      );
      _descController.clear();
      _calorieController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Öğün hastanın diyet listesine eklendi.'),
        backgroundColor: Colors.orange,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.patientName} - Diyet Planı')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Yeni Öğün Tanımla',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedMealType,
                      decoration: const InputDecoration(
                        labelText: 'Öğün Türü',
                        border: OutlineInputBorder(),
                      ),
                      items: _mealTypes
                          .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                          .toList(),
                      onChanged: (val) => setState(() => _selectedMealType = val!),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _descController,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: 'Öğün İçeriği / Besinler',
                        border: OutlineInputBorder(),
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty) ? 'İçerik zorunlu' : null,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _calorieController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Kalori (kcal)',
                              border: OutlineInputBorder(),
                            ),
                            validator: (v) => (v == null || int.tryParse(v) == null) ? 'Sayı girin' : null,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextFormField(
                            controller: _timeRangeController,
                            decoration: const InputDecoration(
                              labelText: 'Saat Aralığı',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: _addMeal,
                      icon: const Icon(Icons.restaurant_menu),
                      label: const Text('Diyet Listesine Ekle'),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Tanımlı Öğünler (${widget.meals.length})',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ...widget.meals.map(
            (meal) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.local_dining)),
                title: Text('${meal.mealType} (${meal.calories} kcal)', style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${meal.timeRange}\n${meal.description}'),
                isThreeLine: true,
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                  onPressed: () => setState(() => widget.meals.remove(meal)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}