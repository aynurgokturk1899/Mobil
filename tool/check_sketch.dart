import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_application_1/screens/patient/sketch_game.dart';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('two clients', () async {
    final config = File('lib/main.dart').readAsStringSync();
    final values = RegExp("defaultValue: '([^']+)'")
        .allMatches(config)
        .map((m) => m[1]!)
        .toList();
    final clients = List.generate(
      2,
      (_) => SupabaseClient(values[0], values[1]),
    );
    final code = roomCode();
    final a = SketchGame(code, true, client: clients.first);
    final b = SketchGame(code, false, client: clients.last);
    var step = 0;
    Future<void> waitFor(bool Function() ok) async {
      step++;
      for (var i = 0; i < 180; i++) {
        if (ok()) return;
        if (a.issue != null || b.issue != null) break;
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
      throw StateError(
        'Failed at $step ${a.issue} ${b.issue} ${a.round} ${b.round}',
      );
    }

    try {
      a.connect();
      await waitFor(() => a.ready);
      b.connect();
      await waitFor(() => a.peer != null && b.peer != null);
      for (final pair in [
        [a, b],
        [b, a],
      ]) {
        final d = pair.first, g = pair.last;
        d.begin(d.options.first);
        await waitFor(() => g.letters > 0);
        if (g.word != null) throw StateError('Word exposed');
        d.draw([500, 500, 750, 750, 1, 5]);
        await waitFor(() => g.lines.isNotEmpty);
        d.clear();
        await waitFor(() => g.lines.isEmpty);
        final n = d.round;
        g.guess(d.word!);
        await waitFor(() => d.round == n + 1 && g.round == n + 1);
      }
      expect(a.score, 20);
      expect(b.score, 20);
    } finally {
      a.dispose();
      b.dispose();
      for (final c in clients) {
        await c.dispose();
      }
    }
  }, timeout: const Timeout(Duration(minutes: 2)));
}
