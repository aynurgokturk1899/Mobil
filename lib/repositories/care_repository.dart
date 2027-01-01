import 'message_repository.dart';

class CareRepository extends MessageRepository {
  CareRepository(super.sender, this.patient);
  final int patient;
  @override
  Future<List<RecordData>> conversation(int recipient) async => db
      .from('care_messages')
      .select('id,content,sent_at,sender_id')
      .eq('patient_id', patient)
      .or(
        'and(sender_id.eq.$sender,recipient_id.eq.$recipient),and(sender_id.eq.$recipient,recipient_id.eq.$sender)',
      )
      .order('id', ascending: false);

  @override
  Future<void> send(int recipient, String content, String key) async {
    await insertMessage(
      'care_messages',
      recipient,
      content,
      key,
      patient: patient,
    );
  }
}
