class MealModel {
  final String id;
  final String mealType; // Kahvaltı, Öğle, Ara Öğün, Akşam
  final String description;
  final int calories;
  final String timeRange;
  bool isCompleted;

  MealModel({
    required this.id,
    required this.mealType,
    required this.description,
    required this.calories,
    required this.timeRange,
    this.isCompleted = false,
  });
}