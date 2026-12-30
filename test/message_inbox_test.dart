import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_application_1/screens/message_inbox.dart';
import 'package:flutter_application_1/screens/patient/patient_messages_screen.dart';
import 'package:flutter_application_1/repositories/message_repository.dart';

class Mail extends MessageRepository {
  Mail() : super(1);
  final items = <RecordData>[];
  void add(int id, int sender) {
    items.insert(0, {
      'id': id,
      'sender_id': sender,
      'content': 'Mesaj $id',
      'sent_at': '2026-12-31T02:00:00Z',
      'person': {'username': 'Uzman $sender'},
    });
  }

  @override
  Future<List<RecordData>> received() async => items.toList();
  @override
  Future<List<RecordData>> conversation(int recipient) async =>
      items.where((m) => m['sender_id'] == recipient).toList();
}

class Monitor extends Inbox {
  Monitor(super.repo);
  final calls = <String>[];
  @override
  Future<bool> native(String method) async {
    calls.add(method);
    return true;
  }
}

void main() {
  setUp(() => FlutterSecureStorage.setMockInitialValues({}));
  testWidgets('Bildirimden açılan konuşma sadece o kişinin rozetini siler', (
    tester,
  ) async {
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    final repo = Mail();
    final inbox = Monitor(repo);
    await inbox.fetch();
    repo.add(1, 2);
    repo.add(2, 3);
    repo.add(3, 2);
    await inbox.fetch();
    await inbox.fetch();
    expect(inbox.calls.where((m) => m == 'show').length, 1);
    expect(inbox.count(), 3);
    expect(inbox.threads.length, 2);
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (c) => Scaffold(
            body: TextButton(
              onPressed: () => showInbox(
                c,
                inbox,
                (p) => Navigator.push(
                  c,
                  MaterialPageRoute(
                    builder: (_) => PatientMessagesScreen(
                      expert: p,
                      messages: repo,
                      inbox: inbox,
                    ),
                  ),
                ),
              ),
              child: const Text('Zil'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Zil'));
    await tester.pumpAndSettle();
    expect(find.text('2 okunmamış mesaj'), findsOneWidget);
    await tester.tap(find.text('Uzman 2'));
    await tester.pumpAndSettle();
    expect(find.text('Mesaj 3'), findsOneWidget);
    expect(inbox.count(2), 0);
    expect(inbox.count(3), 1);
    repo.add(4, 2);
    await inbox.fetch();
    await tester.pumpAndSettle();
    expect(find.text('Mesaj 4'), findsOneWidget);
    expect(inbox.calls.where((m) => m == 'show').length, 1);
    expect(inbox.count(), 1);
    await tester.pageBack();
    await tester.pumpAndSettle();
    inbox.read(3, 2);
    expect(inbox.count(), 0);
    expect(inbox.calls.last, 'clear');
    await inbox.writes;
    inbox.dispose();
  });
}
