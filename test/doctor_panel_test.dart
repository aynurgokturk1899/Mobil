import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_application_1/screens/expert/clinician_panel.dart';
import 'package:flutter_application_1/models/user_model.dart';
import 'package:flutter_application_1/repositories/clinician_repository.dart';

class PanelFixture extends ClinicianRepository {
  PanelFixture({bool diet = false}) : super(10, dietitian: diet);
  bool approved = false;
  String? reply;
  @override
  Future<ClinicianData> load() async => (
    patients: [
      {
        'id': 1,
        'username': 'Deneme',
        'height': 170,
        'weight': 65,
        'birth_date': '2000-01-01',
      },
      if (approved) {'id': 2, 'username': 'Yeni hasta'},
    ],
    requests: [
      if (!approved)
        {
          'id': 2,
          'username': 'Yeni hasta',
          'requested_at': '2026-12-12T12:30:00Z',
        },
    ],
    incoming: [
      {
        'sender_id': 1,
        'sent_at': '2026-12-12T13:00:00Z',
        'content': 'Örnek mesaj',
      },
    ],
  );
  @override
  Future<void> approve(int patient) async {
    expect(patient, 2);
    approved = true;
  }

  @override
  Future<List<RecordData>> plans(int patient, bool medication) async => [];
  @override
  Future<List<RecordData>> conversation(int patient) async => [];
  @override
  Future<void> send(int patient, String content, String key) async {
    expect(patient, 1);
    reply = content;
  }
}

class DietFixture extends PanelFixture {
  DietFixture() : super(diet: true);
  RecordData? meal;
  @override
  Future<List<RecordData>> plans(int patient, bool medication) async {
    if (medication) {
      return [
        {
          'doctor_id': 33,
          'medication_name': 'Test plan',
          'period': '10:00:00',
          'dosage': 'Test',
          'start_date': '2026-01-01',
          'day': 0,
        },
      ];
    }
    return [if (meal != null && meal!['archived_at'] == null) meal!];
  }

  @override
  Future<void> save(int patient, RecordData values, int? id) async {
    expect(patient, 1);
    expect(ownerColumn, 'dietitian_id');
    expect(planTable, 'meal_schedule');
    meal = {...?meal, ...values, 'id': 5, 'dietitian_id': clinician};
  }
}

void main() {
  testWidgets(
    'Diyetisyen öğün ekler, düzenler, arşivler ve ilaçları yalnız okur',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(360, 780));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final repo = DietFixture();
      await tester.pumpWidget(
        MaterialApp(
          home: ClinicianPanel(
            user: const UserModel(
              id: 10,
              fullName: 'Test',
              email: '',
              role: UserRole.diyetisyen,
            ),
            logout: () {},
            repository: repo,
          ),
        ),
      );
      await tester.pumpAndSettle();
      Future<void> press(String label) async {
        final target = find.text(label).last;
        await tester.ensureVisible(target);
        await tester.pumpAndSettle();
        await tester.tap(target);
        await tester.pumpAndSettle();
      }

      expect(find.text('Aktif Danışanlarım'), findsOneWidget);
      await press('Yemekler');
      await press('Deneme');
      await press('Yeni öğün');
      await press('Kaydet');
      expect(find.text('Bu alan gerekli'), findsNWidgets(2));
      await tester.ensureVisible(find.byTooltip('Öğün adı seç'));
      await tester.tap(find.byTooltip('Öğün adı seç'));
      await tester.pumpAndSettle();
      await press('Kahvaltı');
      await tester.enterText(
        find.byType(TextFormField).at(3),
        '1 yumurta\n1 dilim ekmek',
      );
      await tester.enterText(find.byType(TextFormField).at(1), 'Bir porsiyon');
      await press('Kaydet');
      expect(find.text('Kahvaltı'), findsOneWidget);
      await press('Düzenle');
      expect(find.text('1 yumurta\n1 dilim ekmek'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField).first, 'Ara öğün');
      await press('Kaydet');
      expect(find.text('Ara öğün'), findsOneWidget);
      await press('Arşivle');
      await press('Arşivle');
      expect(find.text('Aktif plan yok.'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      await press('İlaçlar');
      await press('Deneme');
      expect(find.text('Test plan'), findsOneWidget);
      expect(find.text('Yeni plan'), findsNothing);
      expect(find.text('Düzenle'), findsNothing);
      expect(find.text('Arşivle'), findsNothing);
    },
  );

  testWidgets('Dar ekranda doktor paneli, onay ve mesaj', (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 780));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final repo = PanelFixture();
    await tester.pumpWidget(
      MaterialApp(
        home: ClinicianPanel(
          user: const UserModel(
            id: 10,
            fullName: 'Test',
            email: '',
            role: UserRole.doktor,
          ),
          logout: () {},
          repository: repo,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('170 cm'), findsOneWidget);
    await tester.tap(find.text('1 yeni istek'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Onayla'));
    await tester.pumpAndSettle();
    expect(repo.approved, isTrue);
    expect(find.text('Bekleyen bağlantı isteği yok.'), findsOneWidget);
    await tester.tap(find.text('Yemekler'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Deneme'));
    await tester.pumpAndSettle();
    expect(find.text('Yeni plan'), findsNothing);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('İlaçlar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Yeni hasta'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Yeni plan'));
    await tester.pumpAndSettle();
    expect(find.text('İlaç adı'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mesajlar'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Yanıtla'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Yanıt');
    await tester.tap(find.byTooltip('Gönder'));
    await tester.pumpAndSettle();
    expect(repo.reply, 'Yanıt');
  });
}
