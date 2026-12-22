import 'dart:convert';
import 'dart:async';
import 'dart:math';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/user_model.dart';

typedef Expert = ({int id, String label, UserRole role});

class SetupRequired implements Exception {
  final String id, name;
  final bool patient;
  final String? initialIdentity, initialPhone;
  final DateTime? initialBirth;
  const SetupRequired(
    this.id,
    this.name,
    this.patient, {
    this.initialIdentity,
    this.initialPhone,
    this.initialBirth,
  });
}

String? validateIdentity(String? value) =>
    RegExp(r'^[1-9][0-9]{10}$').hasMatch(value ?? '')
    ? null
    : 'İlk rakamı sıfır olmayan 11 hane girin';

String? validateName(String? value) {
  final s = value?.trim() ?? '';
  if (s.length < 3 || s.length > 100) return '3–100 karakter girin';
  if (s.contains('@') || RegExp(r'^[0-9]{11}$').hasMatch(s)) {
    return 'E-posta veya T.C. yerine kullanıcı adı girin';
  }
  return null;
}

class IdentityFailure implements Exception {
  final String message;
  const IdentityFailure(this.message);
}

abstract interface class AuthRepository {
  Future<List<String>> hospitals();
  Future<List<Expert>> directory();
  Future<void> complete(
    String id,
    Map<String, dynamic> fields,
    List<int> clinicians,
    String identity,
  );

  String? get currentId;
  Stream<String?> get sessions;
  Future<void> login(String email, String password);
  Future<bool> register(
    String name,
    String email,
    String password,
    UserRole requestedRole, {
    required String identity,
    required String phone,
    required DateTime? birth,
    String? hospital,
  });
  Future<UserModel> profile(String id, {String? username});
  Future<void> logout();
}

class NameRequired implements Exception {}

class SupabaseAuthRepository implements AuthRepository {
  SupabaseAuthRepository(this.client);
  final SupabaseClient client;
  @override
  Future<List<String>> hospitals() async {
    final rows = await client
        .from('hospitals')
        .select('name')
        .eq('active', true)
        .order('name');
    return rows.map((row) => row['name'] as String).toList();
  }

  // Keep identity and contact details out of Auth metadata.
  ({String tag, String identity, String phone, DateTime? birth})? _draft;
  Timer? _expiry;
  void _clearDraft() {
    _expiry?.cancel();
    _draft = null;
  }

  @override
  String? get currentId => client.auth.currentSession?.user.id;
  @override
  Stream<String?> get sessions =>
      client.auth.onAuthStateChange.map((s) => s.session?.user.id).distinct();

  @override
  Future<void> login(String email, String password) async {
    if (email.contains('@')) {
      await client.auth.signInWithPassword(email: email, password: password);
      return;
    }
    final data = await _identity({
      'action': 'login',
      'identifier': email,
      'password': password,
    });
    await client.auth.setSession(data['refresh_token'] as String);
  }

  Future<Map<String, dynamic>> _identity(Map<String, dynamic> body) async {
    try {
      final result = await client.functions.invoke(
        'identity-login',
        body: body,
      );
      return parseIdentityReply(result.data);
    } on FunctionException catch (e) {
      throw IdentityFailure(switch (e.status) {
        401 =>
          body['action'] == 'login'
              ? 'Giriş bilgileri hatalı veya deneme sınırına ulaşıldı.'
              : 'Oturumunu yenileyip tekrar dene.',
        409 => 'Bu numara hesapla eşleştirilemedi. Bilgilerini kontrol et.',
        429 => 'Çok fazla deneme yapıldı. Daha sonra tekrar dene.',
        400 => 'Bilgilerini kontrol et.',
        _ => 'Kimlik hizmetine ulaşılamadı. Sunucu kurulumunu kontrol et.',
      });
    }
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
  }) async {
    if (requestedRole == UserRole.yonetici) {
      throw const IdentityFailure('Yönetici kaydı kapalı.');
    }
    if (validateIdentity(identity) != null) {
      throw const IdentityFailure('11 hane girin.');
    }
    if (requestedRole != UserRole.hasta &&
        (hospital == null || hospital.trim().isEmpty)) {
      throw const IdentityFailure('Hastane seçin.');
    }
    final random = Random.secure();
    final tag = List.generate(
      16,
      (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
    _clearDraft();
    _draft = (tag: tag, identity: identity, phone: phone, birth: birth);
    _expiry = Timer(const Duration(minutes: 30), _clearDraft);
    try {
      final result = await client.auth.signUp(
        email: email,
        password: password,
        data: {
          'username': name,
          'requested_role': requestedRole.code,
          'setup_version': 2,
          'registration_tag': tag,
          if (requestedRole != UserRole.hasta) 'requested_hospital': hospital,
        },
      );
      return result.session == null;
    } catch (_) {
      if (_draft?.tag == tag) {
        _clearDraft();
      }
      rethrow;
    }
  }

  @override
  Future<void> logout() {
    _clearDraft();
    return client.auth.signOut(scope: SignOutScope.local);
  }

  @override
  Future<List<Expert>> directory() async {
    final rows = await client
        .from('expert_directory')
        .select('id,username,hospital,role')
        .order('username');
    return [
      for (final row in rows)
        (
          id: row['id'] as int,
          label: [
            row['username'],
            row['hospital'],
          ].whereType<String>().where((v) => v.isNotEmpty).join(' • '),
          role: UserRole.values.singleWhere((r) => r.code == row['role']),
        ),
    ];
  }

  @override
  Future<void> complete(
    String id,
    Map<String, dynamic> fields,
    List<int> clinicians,
    String identity,
  ) async {
    if (currentId != id) throw StateError('Oturum değişti');
    if (validateIdentity(identity) != null) {
      throw const IdentityFailure('T.C. numarası geçersiz.');
    }
    final binding = await _identity({'action': 'bind', 'identifier': identity});
    if (binding['ok'] != true || currentId != id) {
      throw const IdentityFailure('Eşleştirme tamamlanamadı.');
    }
    final existing = await client
        .from('users')
        .select('id')
        .eq('auth_id', id)
        .maybeSingle();
    if (currentId != id) throw StateError('Oturum değişti');
    if (existing == null) {
      await client.from('users').insert(fields);
    } else {
      await client.from('users').update(fields).eq('auth_id', id);
    }
    if (clinicians.isEmpty) return;
    final patient = await client
        .from('users')
        .select('id')
        .eq('auth_id', id)
        .single();
    final sent = await client
        .from('patient_connection')
        .select('clinician_id')
        .eq('patient_id', patient['id']);
    final pending = [
      for (final c in clinicians)
        if (!sent.any((r) => r['clinician_id'] == c))
          {'patient_id': patient['id'], 'clinician_id': c},
    ];
    if (pending.isNotEmpty) {
      await client.from('patient_connection').insert(pending);
    }
  }

  @override
  Future<UserModel> profile(String id, {String? username}) async {
    final user = client.auth.currentUser;
    if (user == null || user.id != id) throw StateError('Oturum değişti');
    Future<Map<String, dynamic>?> read() async {
      final rows = await client
          .from('users')
          .select('id,username,role,health_info,hospital')
          .eq('auth_id', id);
      return rows.isEmpty ? null : rows.single;
    }
    var row = await read();
    if (currentId != id) {
      throw StateError('Oturum değişti');
    }
    final draft = _draft;
    _clearDraft();
    if (row == null) {
      final name = username ?? user.userMetadata?['username'];
      if (user.userMetadata?['setup_version'] == 2) {
        final role = user.userMetadata?['requested_role'];
        final matching =
            draft != null && draft.tag == user.userMetadata?['registration_tag']
            ? draft
            : null;
        throw SetupRequired(
          id,
          name is String ? name : '',
          role != 'DOCTOR' && role != 'DIETITIAN',
          initialIdentity: matching?.identity,
          initialPhone: matching?.phone,
          initialBirth: matching?.birth,
        );
      }
      if (name is! String || name.trim().length < 3) throw NameRequired();
      if (currentId != id) throw StateError('Oturum değişti');
      // auth_id and PATIENT are database defaults. Never trust metadata for permissions.
      try {
        await client.from('users').insert({'username': name.trim()});
      } on PostgrestException catch (e) {
        if (e.code != '23505') rethrow;
      }
      row = await read();
      if (row == null) throw NameRequired();
    }
    Object? requested = user.userMetadata?['requested_role'];
    bool rejected = false;
    if (row['role'] == 'PATIENT') {
      try {
        // A patient without an expert application gets an empty result set.
        final applications = await client
            .rpc<List<Map<String, dynamic>>>('my_expert_application');
        final application = applications.isEmpty ? null : applications.single;
        requested = application?['requested_role'];
        rejected = application?['status'] == 'REJECTED';
      } on PostgrestException catch (e) {
        // Keep the existing waiting screen until the migration is deployed.
        if (e.code != 'PGRST202' && e.code != '42883') {
          rethrow;
        }
      }
    }
    if (currentId != id) {
      throw StateError('Oturum değişti');
    }
    return UserModel.fromProfile(
      row,
      user.email ?? '',
      requestedRole: requested,
      rejected: rejected,
    );
  }
}

Map<String, dynamic> parseIdentityReply(Object? data) {
  final value = data is String ? jsonDecode(data) : data;
  if (value is Map<String, dynamic>) return value;
  throw const IdentityFailure('Kimlik hizmeti beklenmeyen bir yanıt verdi.');
}

String authMessage(Object e) {
  if (e is IdentityFailure) return e.message;
  if (e is PostgrestException) {
    return e.code == '23505'
        ? 'Kullanıcı adı veya telefon zaten kayıtlı.'
        : 'Profil veya bağlantılar kaydedilemedi. Bilgileri kontrol edip tekrar deneyin.';
  }
  if (e is AuthException) {
    return switch (e.code) {
      'invalid_credentials' => 'E-posta veya şifre hatalı.',
      'email_not_confirmed' => 'Önce e-postandaki doğrulama bağlantısını aç.',
      'weak_password' => 'Daha güçlü bir şifre seç.',
      'email_address_invalid' => 'Geçerli bir e-posta adresi gir.',
      'over_email_send_rate_limit' || 'over_request_rate_limit' =>
        'Çok fazla deneme yapıldı. Biraz sonra tekrar dene.',
      'user_already_exists' ||
      'email_exists' => 'Bu adresle giriş yapmayı dene.',
      _ => 'İşlem tamamlanamadı. Bilgilerini ve bağlantını kontrol et.',
    };
  }
  if (e is StateError) return 'Oturum değişti. E-posta ile tekrar giriş yap.';
  if (e is TimeoutException) return 'İstek zaman aşımına uğradı. Tekrar dene.';
  if (e is FormatException) {
    return 'Sunucu yanıtı okunamadı. Kimlik hizmetini kontrol et.';
  }
  return 'İşlem tamamlanamadı (${e.runtimeType}). Bilgilerin bu ekranda korunuyor.';
}
