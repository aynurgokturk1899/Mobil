# Hasta verisi • PatientRepository

Profil, bağlantı, ilaç ve öğün listeleri ile iki günlük kayıt listesini birlikte al. Bağlı uzmanların id, ad, rol ve hastane bilgisini expert_directory üzerinden eşleştir. İlaçlar period, öğünler time_range sırasındadır. Tarihleri UTC'ye çevirmeden YYYY-MM-DD olarak gönder. Aynı plan ve günde güncelle, satır yoksa ekle, eşzamanlı benzersizlik hatasında tekrar güncelle. Profil yazımında 23505 çakışmasını kullanıcıya açık form hatası yap.

Mevcut repository varsa aynısını kullan. Tasarım denemesinde bu sözleşmeyi bellekteki sabit veriye uygula. Üretim veritabanını değiştirme.


### Flutter referansı · patient_repository.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
class ProfileConflict implements Exception {
  const ProfileConflict();
}

class PatientRepository {
  final int patient;
  PatientRepository(this.patient);
  SupabaseClient get db => Supabase.instance.client;

  Future<void> saveProfile(RecordData values) async {
    const fields = {
      'username',
      'phone',
      'birth_date',
      'height',
      'weight',
      'health_info',
    };
    try {
      final rows = await db
          .from('users')
          .update({
            for (final key in fields)
              if (values.containsKey(key)) key: values[key],
          })
          .eq('id', patient)
          .eq('role', 'PATIENT')
          .select('id');
      if (rows.length != 1) throw StateError('Profil güncellenemedi');
    } on PostgrestException catch (e) {
      if (e.code == '23505') throw const ProfileConflict();
      rethrow;
    }
  }

  Future<void> requestEmail(String email) async {
    await db.auth.updateUser(UserAttributes(email: email));
  }

  Future<PatientData> load(DateTime day) async {
    final stamp = localDay(day);
    final rows = await Future.wait<List<RecordData>>([
      db
          .from('patient_connection')
          .select('clinician_id,approved')
          .eq('patient_id', patient),
      db
          .from('medication_schedule')
          .select()
          .eq('patient_id', patient)
          .isFilter('archived_at', null)
          .order('period'),
      db
          .from('meal_schedule')
          .select()
          .eq('patient_id', patient)
          .isFilter('archived_at', null)
          .order('time_range'),
      db
          .from('medication_logs')
          .select('schedule_id')
          .eq('local_date', stamp)
          .eq('taken', true),
      db
          .from('meal_logs')
          .select('schedule_id')
          .eq('local_date', stamp)
          .eq('completed', true),
      db
          .from('users')
          .select('username,phone,birth_date,height,weight,health_info')
          .eq('id', patient),
    ]);
    final ids = rows.first.map((e) => e['clinician_id'] as int).toList();
    final experts = ids.isEmpty
        ? <RecordData>[]
        : await db
              .from('expert_directory')
              .select('id,username,role,hospital')
              .inFilter('id', ids);
    final team = [
      for (final e in experts)
        {
          ...e,
          'approved': rows.first.firstWhere(
            (c) => c['clinician_id'] == e['id'],
          )['approved'],
        },
    ];
    return PatientData(team, rows[1], rows[2], {
      for (final r in rows[3]) PatientData.key(true, r['schedule_id'], day),
      for (final r in rows[4]) PatientData.key(false, r['schedule_id'], day),
    }, rows[5].single);
  }

  Future<void> mark(bool medication, int id, DateTime day, bool value) async {
    final table = medication ? 'medication_logs' : 'meal_logs';
    final field = medication ? 'taken' : 'completed';
    final date = localDay(day);
    // Only the status column may be updated by the patient.
    Future<List<RecordData>> update() async => db
        .from(table)
        .update({field: value})
        .eq('schedule_id', id)
        .eq('local_date', date)
        .select('id');
    if ((await update()).isNotEmpty) return;
    try {
      await db.from(table).insert({
        'schedule_id': id,
        'local_date': date,
        field: value,
      });
    } on PostgrestException catch (e) {
      if (e.code != '23505' || (await update()).isEmpty) {
        rethrow;
      }
    }
  }
}
```
