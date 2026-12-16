import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_application_1/repositories/admin_repository.dart';
import 'package:flutter_application_1/screens/admin/admin_panel.dart';

class ReviewFixture extends AdminRepository {
  String status = 'PENDING';
  @override
  Future<List<Application>> list() async => [
    Application(
      7,
      'Test',
      'test@example.org',
      'DOCTOR',
      'Kurum',
      status,
      DateTime(2026),
    ),
  ];
  @override
  Future<void> review(int id, bool approve) async {
    expect(id, 7);
    status = approve ? 'APPROVED' : 'REJECTED';
  }
}

void main() {
  for (final approve in [true, false]) {
    final action = approve ? 'Onayla' : 'Reddet';
    testWidgets('Yönetici kararı: $action', (tester) async {
      await tester.binding.setSurfaceSize(const Size(360, 780));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final repo = ReviewFixture();
      await tester.pumpWidget(
        MaterialApp(
          home: AdminPanel(logout: () {}, repository: repo),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(action));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Vazgeç'));
      await tester.pumpAndSettle();
      expect(repo.status, 'PENDING');
      await tester.tap(find.text(action));
      await tester.pumpAndSettle();
      await tester.tap(find.text(action).last);
      await tester.pumpAndSettle();
      expect(find.text('Bekleyen başvuru yok.'), findsOneWidget);
      await tester.tap(find.text('Geçmiş'));
      await tester.pumpAndSettle();
      expect(find.text(approve ? 'Onaylandı' : 'Reddedildi'), findsOneWidget);
    });
  }
}
