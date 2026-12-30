import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_application_1/screens/patient/gokturk_chat.dart';

void main() {
  setUp(() => FlutterSecureStorage.setMockInitialValues({}));
  testWidgets('GöktürkAI son üç konuşmayı iletir ve hatada taslağı korur', (
    tester,
  ) async {
    final calls = <List<List<String>>>[];
    await tester.pumpWidget(
      MaterialApp(
        home: GokturkChat(
          patientId: 1,
          ask: (q, h) async {
            calls.add(h);
            if (q == 'hata') throw Exception();
            return 'Yanıt $q';
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    for (final q in ['1', '2', '3', '4', 'hata']) {
      await tester.enterText(find.byType(TextField), q);
      await tester.tap(find.byTooltip('Gönder'));
      await tester.pumpAndSettle();
    }
    expect(calls.last, [
      ['2', 'Yanıt 2'],
      ['3', 'Yanıt 3'],
      ['4', 'Yanıt 4'],
    ]);
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      'hata',
    );
  });
  testWidgets('Sohbetler cihazda hasta hesabına göre ayrılır', (tester) async {
    await tester.binding.setSurfaceSize(const Size(340, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    Future<void> show(int id) async {
      await tester.pumpWidget(
        MaterialApp(
          home: GokturkChat(
            key: ValueKey(id),
            patientId: id,
            ask: (q, h) async => 'Kayıtlı yanıt',
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    await show(1);
    await tester.enterText(find.byType(TextField), 'Deneme');
    await tester.tap(find.byTooltip('Gönder'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Favori'));
    await tester.pumpAndSettle();
    await show(2);
    expect(find.text('Kayıtlı yanıt'), findsNothing);
    await show(1);
    expect(find.text('Kayıtlı yanıt'), findsOneWidget);
    await tester.tap(find.text('Yeni sohbet'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sohbetler'));
    await tester.pumpAndSettle();
    expect(find.text('Favoriler'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'yanıt');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Deneme'));
    await tester.pumpAndSettle();
    expect(find.text('Kayıtlı yanıt'), findsOneWidget);
    await tester.tap(find.byTooltip('Sohbeti sil'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sil'));
    await tester.pumpAndSettle();
    await show(2);
    await show(1);
    expect(find.text('Kayıtlı yanıt'), findsNothing);
  });
}
