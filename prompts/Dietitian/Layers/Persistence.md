# Veri erişimi

ClinicianRepository üzerinden patient_connection, pending_requests ve messages sorgularını birlikte al. Onaylı danışanları kullanıcı adına göre, bekleyenleri eskiden yeniye, gelen mesajları sent_at ve id azalan sırada getir. Aktif planlar archived_at boş satırlardır. Gün, ardından id artan sıralama kullan.

Diyetisyen yazma hedefi yalnız meal_schedule. Yeni satıra patient_id ve oturumdan dietitian_id ekle. Güncelleme koşulları sahip, danışan ve plan kimliğini birlikte içerir. Arşivlerken yalnız archived_at alanına UTC zaman damgası yaz. medication_schedule salt okunur. Şema veya kimlik doğrulama altyapısını değiştirme.

Sunucu bağlantısı yoksa testte aynı arayüzü uygulayan sahte repository kullan. Gerçek yöntemi çalıştırmadıysan sonucu belirt.


### Flutter referansı · clinician_repository.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
import 'message_repository.dart';
export 'message_repository.dart' show RecordData;

const planDays = [
  'Her gün',
  'Pazartesi',
  'Salı',
  'Çarşamba',
  'Perşembe',
  'Cuma',
  'Cumartesi',
  'Pazar',
];

typedef ClinicianData = ({
  List<RecordData> patients,
  List<RecordData> requests,
  List<RecordData> incoming,
});

class ClinicianRepository extends MessageRepository {
  int get clinician => sender;
  final bool dietitian;
  ClinicianRepository(super.sender, {this.dietitian = false});
  String get ownerColumn => dietitian ? 'dietitian_id' : 'doctor_id';
  String get planTable => dietitian ? 'meal_schedule' : 'medication_schedule';

  Future<ClinicianData> load() async {
    final results = await Future.wait<List<RecordData>>([
      db
          .from('patient_connection')
          .select(
            'patient:users!patient_connection_patient_id_fkey(id,username,email,birth_date,gender,health_info,height,weight)',
          )
          .eq('clinician_id', clinician)
          .eq('approved', true),
      db
          .from('pending_requests')
          .select('id,username,requested_at')
          .order('requested_at'),
      db
          .from('messages')
          .select('sender_id,content,sent_at')
          .eq('recipient_id', clinician)
          .order('sent_at', ascending: false)
          .order('id', ascending: false),
    ]);
    final patients =
        results.first.map((r) => r['patient']).whereType<RecordData>().toList()
          ..sort((a, b) => a['username'].toString().compareTo(b['username']));
    return (patients: patients, requests: results[1], incoming: results[2]);
  }

  Future<void> approve(int patient) async {
    await db
        .from('patient_connection')
        .update({'approved': true})
        .eq('clinician_id', clinician)
        .eq('patient_id', patient)
        .eq('approved', false)
        .select('patient_id')
        .single();
  }

  Future<List<RecordData>> plans(int patient, bool medication) async {
    final table = medication ? 'medication_schedule' : 'meal_schedule';
    return db
        .from(table)
        .select()
        .eq('patient_id', patient)
        .isFilter('archived_at', null)
        .order('day')
        .order('id');
  }

  Future<void> save(int patient, RecordData values, int? id) async {
    if (id == null) {
      await db.from(planTable).insert({
        ...values,
        'patient_id': patient,
        ownerColumn: clinician,
      });
    } else {
      await db
          .from(planTable)
          .update(values)
          .eq(ownerColumn, clinician)
          .eq('patient_id', patient)
          .eq('id', id)
          .select('id')
          .single();
    }
  }
}
```
