import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_application_1/repositories/admin_repository.dart';
import 'package:flutter_application_1/repositories/clinician_repository.dart';
import 'package:flutter_application_1/screens/admin/patient_directory.dart';
import 'package:flutter_application_1/screens/expert/care_contacts.dart';

class DirectoryFixture extends AdminRepository {
  @override
  Future<List<RecordData>> patients() async => [
    {
      'patient_name': 'İpek',
      'experts': [
        {'name': 'Ali', 'role': 'DOCTOR', 'approved': true},
        {'name': 'Ece', 'role': 'DIETITIAN', 'approved': false},
      ],
    },
    {'patient_name': 'Can', 'experts': []},
  ];
}

class ContactsFixture extends ClinicianRepository {
  ContactsFixture(bool diet) : super(1, dietitian: diet);
  @override
  Future<List<RecordData>> contacts() async => [
    for (final name in ['Can', 'İpek'])
      {
        'peer_id': 2,
        'peer_name': 'Uzman',
        'patient_name': name,
        'patient_id': name == 'Can' ? 3 : 4,
        'last_message': name == 'Can' ? 'Merhaba' : null,
      },
  ];
}

void main() {
  testWidgets('Yönetici hasta, bekleme ve atanmamış durumlarını arar', (
    t,
  ) async {
    await t.pumpWidget(MaterialApp(home: PatientDirectory(DirectoryFixture())));
    await t.pumpAndSettle();
    expect(find.textContaining('Ali · Onaylı'), findsOneWidget);
    expect(find.textContaining('Ece · Onay bekliyor'), findsOneWidget);
    expect(find.textContaining('Atanmamış'), findsOneWidget);
    await t.enterText(find.byType(TextField), 'ipek');
    await t.pumpAndSettle();
    await t.tap(find.byTooltip('Yenile'));
    await t.pumpAndSettle();
    expect(t.takeException(), isNull);
    expect(find.text('İpek'), findsOneWidget);
    expect(find.text('Can'), findsNothing);
  });
  for (final diet in [true, false]) {
    testWidgets('Ortak hasta satırları ayrılır, diyetisyen rolü $diet', (
      t,
    ) async {
      await t.pumpWidget(
        MaterialApp(home: Scaffold(body: CareContacts(ContactsFixture(diet)))),
      );
      await t.pumpAndSettle();
      expect(
        find.textContaining(diet ? 'doktorları' : 'diyetisyenleri'),
        findsOneWidget,
      );
      expect(find.text('Uzman'), findsNWidgets(2));
      expect(find.text('Hasta: Can'), findsOneWidget);
      expect(find.text('Hasta: İpek'), findsOneWidget);
      expect(find.text('Gelen: Merhaba'), findsOneWidget);
    });
  }
}
