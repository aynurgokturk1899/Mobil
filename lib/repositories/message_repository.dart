import 'dart:math';

import 'package:supabase_flutter/supabase_flutter.dart';

typedef RecordData = Map<String, dynamic>;

class MessageRepository {
  final int sender;
  MessageRepository(this.sender);
  SupabaseClient get db => Supabase.instance.client;
  Future<List<RecordData>> conversation(int recipient) async {
    return db
        .from('messages')
        .select('id,content,sent_at,sender_id')
        .or(
          'and(sender_id.eq.$sender,recipient_id.eq.$recipient),and(sender_id.eq.$recipient,recipient_id.eq.$sender)',
        )
        .order('sent_at', ascending: false)
        .order('id', ascending: false);
  }

  Future<List<RecordData>> received() async => db
      .from('messages')
      .select(
        'id,sender_id,content,sent_at,person:users!messages_sender_id_fkey(username)',
      )
      .eq('recipient_id', sender)
      .order('id', ascending: false)
      .limit(200);

  String messageId() {
    final random = Random.secure();
    return List.generate(
      16,
      (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
  }

  Future<void> send(int recipient, String content, String key) async {
    await insertMessage('messages', recipient, content, key);
  }

  Future<void> insertMessage(
    String table,
    int recipient,
    String content,
    String key, {
    int? patient,
  }) async {
    try {
      await db.from(table).insert({
        'patient_id': ?patient,
        'sender_id': sender,
        'recipient_id': recipient,
        'content': content,
        'client_id': key,
      });
    } on PostgrestException catch (e) {
      if (e.code != '23505') {
        rethrow;
      }
    }
  }
}
