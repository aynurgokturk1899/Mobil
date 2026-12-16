import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_application_1/repositories/auth_repository.dart';

void main() {
  test('Profil kaydı kimlik eşleştirmesinden sonra yalnız profil alanlarını gönderir', () async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));
    final requests = <String>[];
    final user = {
      'id': 'demo',
      'aud': 'authenticated',
      'email': 'demo@example.org',
      'created_at': '2026-01-01T00:00:00Z',
      'app_metadata': {},
      'user_metadata': {},
    };
    final payload = base64Url
        .encode(
          utf8.encode(
            jsonEncode({
              'exp': DateTime.now().millisecondsSinceEpoch ~/ 1000 + 3600,
              'sub': 'demo',
            }),
          ),
        )
        .replaceAll('=', '');
    server.listen((req) async {
      final body = await utf8.decoder.bind(req).join();
      final path = req.uri.path;
      requests.add('${req.method} $path');
      final res = req.response;
      res.headers.contentType = ContentType.json;
      if (path == '/auth/v1/token') {
        res.write(
          jsonEncode({
            'access_token': 'e30.$payload.test',
            'token_type': 'bearer',
            'refresh_token': 'fake',
            'expires_in': 3600,
            'user': user,
          }),
        );
      } else if (path == '/functions/v1/identity-login') {
        expect(jsonDecode(body)['action'], 'bind');
        res.write('{"ok":true}');
      } else if (path == '/rest/v1/users' && req.method == 'GET') {
        res.write('[]');
      } else if (path == '/rest/v1/users' && req.method == 'POST') {
        expect(jsonDecode(body), {'username': 'demo'});
        res.statusCode = 201;
      } else {
        res.statusCode = 404;
      }
      await res.close();
    });
    final client = SupabaseClient('http://127.0.0.1:${server.port}', 'example');
    addTearDown(client.dispose);
    final repo = SupabaseAuthRepository(client);
    await repo.login('demo@example.org', 'sample');
    await repo.complete(
      'demo',
      {'username': 'demo'},
      [],
      List.filled(11, '1').join(),
    );
    expect(requests.last, 'POST /rest/v1/users');
  });
  test('Kimlik yanıtı metin olarak gelse de işlenir', () {
    expect(parseIdentityReply('{"ok":true}')['ok'], isTrue);
    expect(() => parseIdentityReply([]), throwsA(isA<IdentityFailure>()));
  });
}
