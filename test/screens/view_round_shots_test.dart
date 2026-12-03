// Pictures of the view round of 2026-12-01 (evening) for the owner and the
// agent to look at, written only when RUBY_SHOTS names a folder: faces
// whole with a green or red outline, letters on black discs, the cards in
// the panel in both views, a player's cross beside the game's, the
// numbers round the grid, and the solved card with its one button. At
// phone size (360 by 780, three pixels to one).
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';

import '../support/fonts.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

Future<void> _save(WidgetTester tester, String dir, String name) async {
  await tester.runAsync(() async {
    final boundary =
        _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 3);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    File('$dir/view_round/$name.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

Future<void> _select(WidgetTester tester, CaseDef c, int p) async {
  final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
  await tester.ensureVisible(card);
  await tester.pumpAndSettle();
  await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
  await tester.pump();
}

void main() {
  testWidgets('pictures of the view round, when RUBY_SHOTS is set', (
    WidgetTester tester,
  ) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    Progress.init(MemoryStore());

    Widget app(Widget home, String key) => RepaintBoundary(
      key: _boundary,
      child: MaterialApp(
        key: ValueKey<String>(key),
        theme: themeFor(),
        home: home,
      ),
    );

    final pack = casePacks['easy']!;
    final index = pack.indexWhere((String t) {
      final c = parseCase(t);
      return c.grids.length == 1 && c.grids.first.cols == 6;
    });
    final c = parseCase(pack[index]);
    final answer = c.solution!;
    for (final mode in <Mode>[Mode.detective, Mode.cat, Mode.christmas]) {
      final shown = mode == Mode.christmas ? christmasPacks['easy']! : pack;
      final at = mode == Mode.christmas ? 0 : index;
      final cc = parseCase(shown[at]);
      final right = cc.solution!;
      Progress.setMode(mode);
      for (final heads in <bool>[true, false]) {
        Progress.setHeads(value: heads);
        final name = '${mode.name}_${heads ? 'faces' : 'letters'}';
        await tester.pumpWidget(app(CaseScreen(pack: shown, index: at), name));
        await tester.pumpAndSettle();
        // Two right, then one wrong: on a square of nobody's.
        for (var p = 0; p < 2; p++) {
          await _select(tester, cc, p);
          await tapSquare(tester, cc, right[p]);
        }
        final wrong = cc.cells
            .map((Cell x) => x.index)
            .firstWhere((int x) => cc.canOccupy(x) && !right.contains(x));
        await _select(tester, cc, 2);
        await tapSquare(tester, cc, wrong);
        // The player's own cross on a free square.
        final spare = cc.cells
            .map((Cell x) => x.index)
            .lastWhere((int x) => cc.canOccupy(x) && !right.contains(x));
        await tester.longPressAt(squareCentre(tester, cc, spare));
        await tester.pumpAndSettle();
        await tester.drag(find.byType(Scrollable).last, const Offset(0, 900));
        await tester.pumpAndSettle();
        await _save(tester, dir, name);
        // The cards of those not placed yet, further down.
        await tester.drag(find.byType(Scrollable).last, const Offset(0, -600));
        await tester.pumpAndSettle();
        await _save(tester, dir, '${name}_cards');
      }
    }

    // The solved card, in the cat story with faces.
    Progress.setMode(Mode.cat);
    Progress.setHeads(value: true);
    await tester.pumpWidget(
      app(CaseScreen(pack: pack, index: index), 'solved'),
    );
    await tester.pumpAndSettle();
    for (var p = 0; p < c.people.length; p++) {
      await _select(tester, c, p);
      await tapSquare(tester, c, answer[p]);
    }
    await tester.pump(const Duration(seconds: 2));
    await _save(tester, dir, 'cat_solved');
    Progress.setMode(Mode.detective);
  });
}
