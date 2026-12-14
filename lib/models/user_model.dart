enum UserRole {
  hasta('Hasta'),
  doktor('Doktor'),
  diyetisyen('Diyetisyen');

  final String label;
  const UserRole(this.label);
}

class UserModel {
  final String fullName;
  final String email;
  final String password;
  final UserRole role;
  final String? specializationOrNote; // Uzmanlık alanı veya hasta sağlık notu
  final bool isApproved; // Uzman hesapları için onay durumu (approval_list karşılığı)

  UserModel({
    required this.fullName,
    required this.email,
    required this.password,
    required this.role,
    this.specializationOrNote,
    this.isApproved = true,
  });
}