import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'sketch_game.dart';

class GameArchive {
  GameArchive(this.patientId);
  final int? patientId;
  final matches = <Map<String, dynamic>>[];
  static const storage = FlutterSecureStorage();
  static Future<void> _writes = Future.value();
  String get key => 'cizelim.history.v1.$patientId';
  bool failed = false;

  Future<void> load() async {
    if (patientId == null) return;
    try {
      await _writes;
      final saved = await storage.read(key: key);
      if (saved != null) {
        matches.addAll(
          (jsonDecode(saved) as List).cast<Map<String, dynamic>>(),
        );
      }
    } catch (_) {
      failed = true;
    }
  }

  Future<void> record(SketchGame g) {
    final now = DateTime.now();
    String two(int i) => i.toString().padLeft(2, '0');
    matches.removeWhere((m) => m['id'] == g.id);
    matches.insert(0, {
      'id': g.id,
      'date':
          '${two(now.day)}.${two(now.month)}.${now.year}  ${two(now.hour)}:${two(now.minute)}',
      'title': g.solo
          ? 'Alıştırma · ${g.round} tur'
          : '${g.round}/${g.total} tur · ${g.score} puan',
      'ranking': g.ranking,
      'results': g.results.take(50).toList(),
    });
    if (matches.length > 50) matches.removeLast();
    if (patientId == null || failed) return Future.value();
    final value = jsonEncode(matches);
    return _writes = _writes.then((_) async {
      try {
        await storage.write(key: key, value: value);
      } catch (_) {
        failed = true;
      }
    });
  }
}
