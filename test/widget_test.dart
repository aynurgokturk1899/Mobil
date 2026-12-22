import 'package:flutter_application_1/screens/auth/profile_setup.dart';

import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';
import 'package:flutter_application_1/models/user_model.dart';
import 'package:flutter_application_1/repositories/auth_repository.dart';
import 'package:flutter_application_1/screens/auth/login_screen.dart';
import 'package:flutter_application_1/screens/patient/patient_dashboard.dart';
import 'package:flutter_application_1/screens/expert/expert_dashboard.dart.dart';

class FakeAuth implements AuthRepository {
  @override
  Future<List<String>> hospitals() async => ['Örnek Hastane'];
  @override
  Future<List<Expert>> directory() async => [];
  @override
  Future<void> complete(
    String id,
    Map<String, dynamic> fields,
    List<int> clinicians,
    String identity,
  ) async {}
  final changes = StreamController<String?>.broadcast();
  @override
  String? currentId;
  @override
  Stream<String?> get sessions => changes.stream;
  UserRole role = UserRole.hasta;
  String? requestedRole;
  @override
  Future<void> login(String email, String password) async {
    changes.add(currentId = 'test');
  }

  @override
  Future<void> logout() async {
    currentId = null;
    changes.add(null);
  }

  @override
  Future<bool> register(
    String name,
    String email,
    String password,
    UserRole requestedRole, {
    required String identity,
    required String phone,
    required DateTime? birth,
    String? hospital,
  }) async => true;
  @override
  Future<UserModel> profile(String id, {String? username}) async =>
      UserModel.fromProfile(
        {'id': 1, 'username': 'Test', 'role': role.code},
        'test@example.com',
        requestedRole: requestedRole,
      );
}

void main() {
  for (final role in [UserRole.doktor, UserRole.diyetisyen]) {
    testWidgets('${role.label} başvurusu onaydan önce hiçbir panel açmaz', (
      tester,
    ) async {
      final auth = FakeAuth()
        ..currentId = 'test'
        ..requestedRole = role.code;
      addTearDown(auth.changes.close);
      await tester.pumpWidget(SaglikTakipApp(auth: auth));
      await tester.pumpAndSettle();
      expect(find.byType(PatientDashboard), findsNothing);
      expect(find.byType(ExpertDashboard), findsNothing);
      expect(find.text('${role.label} başvurusu'), findsOneWidget);
      auth.role = role;
      await tester.tap(find.text('Onayı kontrol et'));
      await tester.pumpAndSettle();
      expect(find.text('${role.label} Paneli'), findsOneWidget);
    });
  }

  testWidgets('Doğum tarihi ve telefon doğrulamadan sonra korunur', (
    tester,
  ) async {
    final auth = FakeAuth();
    addTearDown(auth.changes.close);
    await tester.pumpWidget(
      MaterialApp(
        home: ProfileSetup(
          setup: SetupRequired(
            'test',
            'demo',
            false,
            initialPhone: '05000000000',
            initialBirth: DateTime(2001, 5, 4),
          ),
          auth: auth,
          onSaved: () {},
          logout: () {},
        ),
      ),
    );
    expect(find.text('05000000000'), findsOneWidget);
    expect(find.text('04.05.2001'), findsOneWidget);
  });

  testWidgets('Doğrulama dönüşünde numara yeniden yazılmaz', (tester) async {
    final auth = FakeAuth();
    addTearDown(auth.changes.close);
    var saved = false;
    await tester.pumpWidget(
      MaterialApp(
        home: ProfileSetup(
          setup: SetupRequired(
            'test',
            'demo',
            false,
            initialIdentity: List.filled(11, '1').join(),
          ),
          auth: auth,
          onSaved: () {
            saved = true;
          },
          logout: () {},
        ),
      ),
    );
    await tester.tap(find.text('Kaydı Tamamla'));
    await tester.pumpAndSettle();
    expect(saved, isTrue);
  });

  testWidgets('T.C. kaydı maskelenir ve eksik numara gönderilmez', (
    tester,
  ) async {
    final auth = FakeAuth();
    addTearDown(auth.changes.close);
    var saved = false;
    await tester.pumpWidget(
      MaterialApp(
        home: ProfileSetup(
          setup: const SetupRequired('test', 'demo', false),
          auth: auth,
          onSaved: () {
            saved = true;
          },
          logout: () {},
        ),
      ),
    );
    final field = find.byType(TextFormField).at(1);
    expect(
      tester
          .widget<TextField>(
            find.descendant(of: field, matching: find.byType(TextField)),
          )
          .obscureText,
      isTrue,
    );
    await tester.enterText(field, '123');
    await tester.tap(find.text('Kaydı Tamamla'));
    await tester.pumpAndSettle();
    expect(saved, isFalse);
    expect(find.textContaining('11 hane girin'), findsOneWidget);
    await tester.enterText(field, List.filled(11, '1').join());
    await tester.tap(find.text('Kaydı Tamamla'));
    await tester.pumpAndSettle();
    expect(saved, isTrue);
  });

  test('T.C. alanı 11 hane ister, kullanıcı adıyla karışmaz', () {
    final sample = List.filled(11, '1').join();
    expect(validateIdentity(sample), isNull);
    expect(validateIdentity('0${sample.substring(1)}'), isNotNull);
    expect(validateIdentity(sample.substring(1)), isNotNull);
    expect(validateIdentity('${sample}1'), isNotNull);
    expect(validateIdentity('abcdefghijk'), isNotNull);
    expect(validateName(sample), isNotNull);
    expect(validateName('ayse'), isNull);
  });

  testWidgets('Uzmanlar aynı kurum alanını kullanır', (tester) async {
    final auth = FakeAuth();
    addTearDown(auth.changes.close);
    await tester.pumpWidget(SaglikTakipApp(auth: auth));
    await tester.tap(find.text('Kayıt Ol'));
    await tester.pumpAndSettle();
    expect(find.text('T.C. Kimlik No'), findsOneWidget);
    expect(find.text('Telefon No (isteğe bağlı)'), findsOneWidget);
    expect(find.text('Doğum Tarihi (isteğe bağlı)'), findsOneWidget);
    final hospital = find.text('Çalıştığınız Hastane / Kurum');
    expect(hospital, findsNothing);
    expect(find.text('Yönetici'), findsNothing);
    for (final role in ['Doktor', 'Diyetisyen']) {
      await tester.tap(find.byType(DropdownButtonFormField<UserRole>));
      await tester.pumpAndSettle();
      await tester.tap(find.text(role).last);
      await tester.pumpAndSettle();
      expect(hospital, findsOneWidget);
      final field = find.byType(DropdownButtonFormField<String>);
      await tester.ensureVisible(field);
      await tester.pumpAndSettle();
      await tester.tap(field);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Örnek Hastane').last);
      await tester.pumpAndSettle();
      expect(
        tester.state<FormFieldState<String>>(field).value,
        'Örnek Hastane',
      );
      await tester.ensureVisible(
        find.byType(DropdownButtonFormField<UserRole>),
      );
      await tester.pumpAndSettle();
      expect(find.text('T.C. Kimlik No'), findsOneWidget);
      expect(find.text('Telefon No (isteğe bağlı)'), findsOneWidget);
      expect(find.text('Doğum Tarihi (isteğe bağlı)'), findsOneWidget);
      expect(
        find.text('Klinik Bağlantıları ve Fiziksel Veriler'),
        findsNothing,
      );
    }
  });

  testWidgets('Kayıt doğrulama beklerken panel açılmaz', (tester) async {
    final auth = FakeAuth();
    addTearDown(auth.changes.close);
    await tester.pumpWidget(SaglikTakipApp(auth: auth));
    await tester.tap(find.text('Kayıt Ol'));
    await tester.pumpAndSettle();
    final fields = find.byType(TextFormField);
    for (final (index, text) in [
      'Test',
      List.filled(11, '1').join(),
      'test@example.com',
      'Test123456!',
      'Test123456!',
    ].indexed) {
      await tester.enterText(fields.at(index < 3 ? index : index + 2), text);
    }
    final submit = find.text('Kaydı Tamamla');
    await tester.ensureVisible(submit);
    await tester.pumpAndSettle();
    await tester.tap(submit);
    await tester.pumpAndSettle();
    expect(find.text('E-postanı kontrol et'), findsOneWidget);
    await tester.tap(find.text('Girişe dön'));
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);
  });

  testWidgets('Oturum değişimi ve çıkış', (tester) async {
    final auth = FakeAuth();
    addTearDown(auth.changes.close);
    await tester.pumpWidget(SaglikTakipApp(auth: auth));
    expect(find.byType(LoginScreen), findsOneWidget);
    await auth.login('', '');
    await tester.pumpAndSettle();
    expect(find.byType(PatientDashboard), findsOneWidget);
    tester.widget<PatientDashboard>(find.byType(PatientDashboard)).onLogout();
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);
  });
  for (final role in [UserRole.doktor, UserRole.diyetisyen]) {
    testWidgets('Kayıtlı oturum: ${role.label}', (tester) async {
      final auth = FakeAuth()
        ..currentId = 'test'
        ..role = role;
      addTearDown(auth.changes.close);
      await tester.pumpWidget(SaglikTakipApp(auth: auth));
      await tester.pumpAndSettle();
      expect(
        tester.widget<ExpertDashboard>(find.byType(ExpertDashboard)).user.role,
        role,
      );
    });
  }
  test('Bilinmeyen rol reddedilir', () {
    expect(
      () => UserModel.fromProfile({'role': 'OTHER'}, ''),
      throwsStateError,
    );
  });
}
