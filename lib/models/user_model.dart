enum UserRole {
  hasta('Hasta', 'PATIENT'),
  doktor('Doktor', 'DOCTOR'),
  diyetisyen('Diyetisyen', 'DIETITIAN'),
  yonetici('Yönetici', 'ADMIN');

  const UserRole(this.label, this.code);
  final String label;
  final String code;
}

class UserModel {
  final int id;
  final String fullName;
  final String email;
  final UserRole role;
  final UserRole? pendingRole;
  final bool rejected;
  final String? specializationOrNote;
  const UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.role,
    this.specializationOrNote,
    this.pendingRole,
    this.rejected = false,
  });

  factory UserModel.fromProfile(
    Map<String, dynamic> row,
    String email, {
    Object? requestedRole,
    bool rejected = false,
  }) {
    final role = UserRole.values.singleWhere((r) => r.code == row['role']);
    return UserModel(
      id: row['id'] as int,
      fullName: row['username'] as String,
      email: email,
      role: role,
      rejected: rejected,
      pendingRole: role != UserRole.hasta
          ? null
          : switch (requestedRole) {
              'DOCTOR' => UserRole.doktor,
              'DIETITIAN' => UserRole.diyetisyen,
              _ => null,
            },
      specializationOrNote:
          row[role == UserRole.hasta ? 'health_info' : 'hospital'] as String?,
    );
  }
}
