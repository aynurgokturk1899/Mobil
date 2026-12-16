List<Object?> medicationDetails(Map<String, dynamic> p) => [
  p['dosage'],
  p['period'].toString().substring(0, 5),
  p['instruction'],
];
