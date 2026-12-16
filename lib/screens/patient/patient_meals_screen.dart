List<Object?> mealDetails(Map<String, dynamic> p) => [
  p['portion'],
  p['time_range'],
  p['description'],
  if (p['calories'] != null) "${p['calories']} kcal",
];
