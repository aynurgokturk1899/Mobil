import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_application_1/screens/patient/game_room_screen.dart';
import 'package:flutter_application_1/screens/patient/sketch_game.dart';

void main() {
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
