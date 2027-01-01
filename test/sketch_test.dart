import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_application_1/screens/patient/game_room_screen.dart';
import 'package:flutter_application_1/screens/patient/sketch_game.dart';

void main() {
  test('Kelime havuzu benzersiz', () {
    expect(words.map(canonical).toSet().length, words.length);
    expect(words.length, greaterThan(250));
  });
  for (var n = 2; n <= 5; n++) {
    test('$n kişilik lobi, sıra ve final', () {
      final games = [
        for (var i = 0; i < n; i++) SketchGame('ABCDEFGH23', i == 0),
      ];
      final h = games.first;
      final people = [
        for (final g in games) {'id': g.id, 'host': g.host, 'nickname': ''},
      ];
      h.syncRoom([people.first]);
      h.launch();
      expect(h.started, isFalse);
      for (final g in games) {
        g.syncRoom(people);
      }
      h.launch();
      for (final g in games.skip(1)) {
        g.receive({
          'from': h.id,
          'action': 'launch',
          'data': h.roster,
          'round': 0,
        });
      }
      expect(h.total, n * 2);
      final seen = <String>{};
      for (var i = 0; i < n * 2; i++) {
        final d = games.singleWhere((g) => g.drawer);
        expect(d, games[i % n]);
        for (final w in d.options) {
          expect(seen.add(w), isTrue);
        }
        final w = d.options.first;
        final choices = d.options;
        d.begin(w);
        for (final g in games.where((g) => g != d)) {
          g.receive({
            'from': d.id,
            'action': 'start',
            'data': d.letters,
            'round': i,
          });
          expect(g.playing, isTrue);
          g.receive({
            'from': d.id,
            'action': 'end',
            'data': {'answer': w, 'won': true, 'options': choices},
            'round': i,
          });
        }
        d.finish(true);
      }
      for (final g in games) {
        expect(g.ended, isTrue);
        expect(g.options, isEmpty);
        expect(g.score, 20 * n);
        g.dispose();
      }
    });
  }
  test('Altıncı oyuncu ve geç katılım', () {
    final h = SketchGame('ABCDEFGH23', true);
    final people = [
      {'id': h.id, 'host': true},
      for (var i = 0; i < 5; i++) {'id': roomCode(), 'host': false},
    ];
    h.syncRoom(people);
    expect(h.players.length, 5);
    expect(h.players.containsKey(people.last['id']), isFalse);
    h.launch();
    h.syncRoom([
      ...people,
      {'id': roomCode(), 'host': false},
    ]);
    expect(h.players.length, 5);
    h.dispose();
  });
  test('Davet yalnızca geçerli oda kodunu taşır', () {
    final link = gameInvite(' abcdef2345 ');
    expect(link.scheme, 'https');
    expect(link.queryParameters, {'oda': 'ABCDEF2345'});
    expect(link.fragment, isEmpty);
    expect(validRoomCode(null), isNull);
    expect(validRoomCode('ABCDEF2340'), isNull);
    expect(() => gameInvite('ABCDEF2345&x=1'), throwsArgumentError);
  });
  testWidgets('Dar ekranda lobi, kod kontrolü, çizim ve sonuç', (t) async {
    await t.binding.setSurfaceSize(const Size(340, 690));
    addTearDown(() => t.binding.setSurfaceSize(null));
    await t.pumpWidget(const MaterialApp(home: GameRoomScreen()));
    await t.tap(find.text('Kodla katıl'));
    await t.pumpAndSettle();
    expect(find.text('10 karakterli oda kodunu gir.'), findsOneWidget);
    await t.ensureVisible(find.text('Tek başıma çiz'));
    await t.pumpAndSettle();
    await t.tap(find.text('Tek başıma çiz'));
    await t.pumpAndSettle();
    final choice = find.byWidgetPredicate(
      (w) => w is Text && words.contains(w.data),
    );
    expect(choice, findsNWidgets(3));
    await t.tap(choice.first);
    await t.pumpAndSettle();
    await t.dragFrom(const Offset(130, 210), const Offset(35, 42));
    await t.pump();
    await t.tap(find.byTooltip('Temizle'));
    await t.pump();
    await t.tap(find.text('Bitir'));
    await t.pumpAndSettle();
    expect(find.textContaining('1. tur'), findsOneWidget);
  });
  test('Türkçe tahmin ve süre', () {
    expect(canonical('  Su  şişesi '), canonical('SU ŞİŞESİ'));
    final g = SketchGame('', true);
    g.begin(g.options.first);
    g.finish(false);
    g.finish(false);
    expect(g.round, 1);
    g.dispose();
  });
}
