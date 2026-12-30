import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_application_1/screens/patient/patient_dashboard.dart';
import 'package:flutter_application_1/screens/patient/patient_schedule.dart';
import 'package:flutter_application_1/repositories/patient_repository.dart';
import 'package:flutter_application_1/models/user_model.dart';

class PatientFixture extends PatientRepository {
  PatientFixture() : super(3);
  bool? marked;
  int loads = 0;
  Map<String, dynamic> profile = {};
  @override
  Future<void> saveProfile(Map<String, dynamic> values) async {
    profile = values;
  }

  @override
  Future<PatientData> load(DateTime day) async {
    loads++;
    return PatientData(
      [
        {
          'id': 1,
          'username': 'Test A',
          'role': 'DOCTOR',
          'approved': true,
          'hospital': 'Test kurumu',
        },
        {'id': 2, 'username': 'Test B', 'role': 'DIETITIAN', 'approved': false},
      ],
      [
        {
          'id': 1,
          'medication_name': 'Plan A',
          'day': 0,
          'period': '09:00:00',
          'dosage': 'Test',
        },
      ],
      [
        {'id': 2, 'day': 0, 'meal_name': 'Plan B', 'portion': 'Test'},
      ],
      {},
      profile,
    );
  }

  @override
  Future<void> mark(bool medication, int id, DateTime day, bool value) async {
    marked = value;
  }
}

void main() {
  testWidgets('Boş haftada tek açıklama gösterilir', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PatientSchedule(
            medication: true,
            summary: false,
            today: DateTime(2026, 12, 22),
            data: PatientData([], [], [], {}, {}),
            expand: () {},
            onMark: (_, _, _) {},
            saving: false,
          ),
        ),
      ),
    );
    expect(find.text('Bu hafta için planlı ilaç yok'), findsOneWidget);
    await tester.tap(find.text('Pzt'));
    await tester.pumpAndSettle();
    expect(find.text('21 Aralık 2026'), findsOneWidget);
  });
  test('Planlar güne, tarihe ve arşive göre süzülür', () {
    final monday = DateTime(2026, 12, 14);
    final plan = {
      'day': 1,
      'start_date': '2026-12-14',
      'end_date': '2026-12-14',
    };
    expect(scheduledOn(plan, monday), isTrue);
    expect(scheduledOn({...plan, 'day': 2}, monday), isFalse);
    expect(scheduledOn({...plan, 'day': 0}, DateTime(2026, 12, 15)), isFalse);
    expect(
      scheduledOn({...plan, 'archived_at': '2026-12-14'}, monday),
      isFalse,
    );
  });
  testWidgets('Hasta özeti, günlük kayıt, haftalık plan ve uzman onayı', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final repo = PatientFixture();
    await tester.pumpWidget(
      MaterialApp(
        home: PatientDashboard(
          user: const UserModel(
            id: 3,
            fullName: 'Test',
            email: '',
            role: UserRole.hasta,
          ),
          onLogout: () {},
          repository: repo,
        ),
      ),
    );
    await tester.pumpAndSettle();
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    final before = repo.loads;
    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle();
    expect(repo.loads, before + 1);
    await tester.tap(find.text('Merhaba, Test'));
    await tester.pumpAndSettle();
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.first, 'Deniz');
    await tester.enterText(fields.at(3), '-1');
    await tester.tap(find.text('Değişiklikleri kaydet'));
    await tester.pumpAndSettle();
    expect(find.text('Pozitif sayı girin'), findsOneWidget);
    expect(repo.profile, isEmpty);
    await tester.enterText(fields.at(3), '170,5');
    await tester.tap(find.text('Değişiklikleri kaydet'));
    await tester.pumpAndSettle();
    expect(repo.profile['height'], 170.5);
    expect(find.text('Merhaba, Deniz'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(find.text('Dr. Test A'), findsOneWidget);
    expect(find.text('Onay bekliyor'), findsOneWidget);
    expect(find.text('Mesaj yaz'), findsOneWidget);
    await tester.ensureVisible(find.text('Plan A'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Plan A'));
    await tester.pumpAndSettle();
    expect(repo.marked, isTrue);
    await tester.tap(find.text('Yemekler'));
    await tester.pumpAndSettle();
    expect(find.text('Yemek Çizelgem'), findsOneWidget);
    expect(find.text('Plan B'), findsOneWidget);
    expect(find.byType(CheckboxListTile), findsOneWidget);
    await tester.tap(find.text(DateTime.now().weekday == 1 ? 'Sal' : 'Pzt'));
    await tester.pumpAndSettle();
    expect(find.byType(CheckboxListTile), findsNothing);
    await tester.tap(find.text('Bugün'));
    await tester.pumpAndSettle();
    expect(find.byType(CheckboxListTile), findsOneWidget);
    await tester.tap(find.text('Mesajlar'));
    await tester.pumpAndSettle();
    expect(find.text('Test A'), findsOneWidget);
    expect(find.text('Test B'), findsNothing);
  });
}
