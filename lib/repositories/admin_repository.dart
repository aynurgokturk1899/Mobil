import 'package:supabase_flutter/supabase_flutter.dart';

class Application {
  const Application(
    this.id,
    this.name,
    this.email,
    this.role,
    this.institution,
    this.status,
    this.date,
  );
  final int id;
  final String name, email, role, institution, status;
  final DateTime date;
  String get title => role == 'DOCTOR' ? 'Doktor' : 'Diyetisyen';
  factory Application.fromRow(Map<String, dynamic> row) => Application(
    row['applicant'] as int,
    row['username'],
    row['email'] ?? '',
    row['requested_role'],
    row['institution'] ?? 'Kurum belirtilmedi',
    row['status'],
    DateTime.parse(row['reviewed_at'] ?? row['submitted_at']).toLocal(),
  );
}

class AdminRepository {
  const AdminRepository();
  Future<List<Map<String, dynamic>>> patients() async {
    final db = Supabase.instance.client;
    final all = <Map<String, dynamic>>[];
    while (true) {
      final rows = await db
          .rpc('admin_patients')
          .order('patient_name')
          .range(all.length, all.length + 199);
      all.addAll((rows as List).cast<Map<String, dynamic>>());
      if (rows.length < 200) return all;
    }
  }

  Future<List<Application>> list() async {
    final rows = await Supabase.instance.client.rpc('admin_applications');
    return (rows as List).map((row) => Application.fromRow(row)).toList();
  }

  Future<void> review(int id, bool approve) async {
    await Supabase.instance.client.rpc(
      'review_expert',
      params: {'p_applicant': id, 'p_approve': approve},
    );
  }
}
