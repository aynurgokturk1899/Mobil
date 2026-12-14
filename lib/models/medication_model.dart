class MedicationModel {
  final String id;
  final String name;
  final String dosage;
  final String time;
  final String instruction; // Örn: Tok karnına
  bool isTaken;

  MedicationModel({
    required this.id,
    required this.name,
    required this.dosage,
    required this.time,
    required this.instruction,
    this.isTaken = false,
  });
}