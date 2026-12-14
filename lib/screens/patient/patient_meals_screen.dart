import 'package:material_ui/material_ui.dart';
import '../../models/meal_model.dart';

class PatientMealsScreen extends StatefulWidget {
  final List<MealModel> meals;
  final VoidCallback onUpdate;

  const PatientMealsScreen({
    super.key,
    required this.meals,
    required this.onUpdate,
  });

  @override
  State<PatientMealsScreen> createState() => _PatientMealsScreenState();
}

class _PatientMealsScreenState extends State<PatientMealsScreen> {
  @override
  Widget build(BuildContext context) {
    final int totalCalories = widget.meals.fold(0, (sum, m) => sum + m.calories);
    final int consumedCalories = widget.meals
        .where((m) => m.isCompleted)
        .fold(0, (sum, m) => sum + m.calories);

    return Scaffold(
      appBar: AppBar(title: const Text('Diyet ve Öğün Planım')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: Colors.orange.shade50,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      const Text('Alınan Kalori', style: TextStyle(fontSize: 13)),
                      const SizedBox(height: 4),
                      Text(
                        '$consumedCalories kcal',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepOrange,
                        ),
                      ),
                    ],
                  ),
                  Container(width: 1, height: 36, color: Colors.orange.shade200),
                  Column(
                    children: [
                      const Text('Günlük Hedef', style: TextStyle(fontSize: 13)),
                      const SizedBox(height: 4),
                      Text(
                        '$totalCalories kcal',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ...widget.meals.map(
            (meal) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: CheckboxListTile(
                value: meal.isCompleted,
                onChanged: (val) {
                  setState(() => meal.isCompleted = val ?? false);
                  widget.onUpdate();
                },
                secondary: CircleAvatar(
                  backgroundColor: Colors.orange.withValues(alpha: 0.15),
                  child: const Icon(Icons.restaurant_menu, color: Colors.deepOrange),
                ),
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      meal.mealType,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        decoration: meal.isCompleted ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    Chip(
                      label: Text('${meal.calories} kcal', style: const TextStyle(fontSize: 12)),
                      visualDensity: VisualDensity.compact,
                    ),
                  ],
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text('${meal.timeRange}\n${meal.description}'),
                ),
                isThreeLine: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}