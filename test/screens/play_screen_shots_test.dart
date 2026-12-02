// Pictures of the play screen round of 2026-12-02 (owner's list, B1), at
// phone size, written only when RUBY_SHOTS names a folder:
//
//   RUBY_SHOTS=output/shots/play_screen flutter test \
//       test/screens/play_screen_shots_test.dart
//
// The bar ([back][start again] title [undo][hint][menu]) with the undo
// arrow off and on (APP-UX-012, APP-GAM-005); a stroke of crosses
// (APP-GAM-017); a farm case of ten by ten with every tab see-through
// (APP-UX-008); a necklace waiting and placed without a white halo
// (APP-UX-014); a solved case in cat mode with no card cut under the
// solved card.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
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
import 'package:ruby/widgets/ui_art.dart';

import '../support/fonts.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

void main() {
  testWidgets('pictures of the play screen round, when RUBY_SHOTS is set', (
    WidgetTester tester,
  ) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    tester.view.physicalSize = const Size(1233, 2742);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    addTearDown(() => Art.loaded.value = null);

    Future<void> save(String name) async {
      await tester.runAsync(() async {
        final boundary =
            _boundary.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        final image = await boundary.toImage(pixelRatio: 3);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        File('$dir/$name.png')
          ..createSync(recursive: true)
          ..writeAsBytesSync(bytes!.buffer.asUint8List());
      });
    }

    var shown = 0;
    Future<void> open(List<String> pack, int index, Mode mode) async {
      Progress.init(MemoryStore());
      Progress.setMode(mode);
      await tester.pumpWidget(
        RepaintBoundary(
          key: _boundary,
          child: MaterialApp(
            key: ValueKey<String>('shot-${shown++}'),
            debugShowCheckedModeBanner: false,
            theme: themeFor(lookFor(mode, Art.loaded.value)),
            home: const Scaffold(),
          ),
        ),
      );
      tester
          .state<NavigatorState>(find.byType(Navigator))
          .push(
            MaterialPageRoute<void>(
              builder: (_) => CaseScreen(pack: pack, index: index),
            ),
          );
      await tester.pumpAndSettle();
    }

    Future<void> placeAt(CaseDef c, int p, int cell) async {
      final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
      await tester.ensureVisible(card);
      await tester.pumpAndSettle();
      await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
      await tester.pumpAndSettle();
      await tapSquare(tester, c, cell);
      await tester.pumpAndSettle();
    }

    // The farm case of ten by ten with a necklace to find, as in the
    // owner's picture (problem 35).
    // (The packs were made again since: a farm case of one grid and nine
    // columns or more, with a necklace when there is one.)
    var farm = (<String>[], -1);
    for (final necklace in <bool>[true, false]) {
      for (final tier in <String>['huge', 'expert', 'hard', 'normal']) {
        final pack = casePacks[tier]!;
        final i = pack.indexWhere((String t) {
          final c = parseCase(t);
          return c.setting == 'farm' &&
              c.grids.length == 1 &&
              c.grids.first.cols >= 9 &&
              (!necklace || findOf(c).key == 'necklace');
        });
        if (i >= 0 && farm.$2 < 0) farm = (pack, i);
      }
    }
    expect(farm.$2, greaterThanOrEqualTo(0), reason: 'no farm case');
    final c = parseCase(farm.$1[farm.$2]);
    await open(farm.$1, farm.$2, Mode.detective);
    await save('1_bar_undo_off_farm_tabs');
    // The necklace's card, waiting.
    final victim = c.silent;
    await tester.ensureVisible(
      find.byKey(ValueKey<String>('person-${c.people[victim].id}')),
    );
    await tester.pumpAndSettle();
    await save('2_necklace_card_waiting');
    // The necklace placed on its square, and one person.
    await placeAt(c, 0, c.solution![0]);
    await placeAt(c, victim, c.solution![victim]);
    await save('3_necklace_placed_undo_on');

    // A stroke of crosses along a row, then one that erases two.
    final grid = c.grids.first;
    final row = <int>[];
    for (var r = grid.rows - 1; r >= 0 && row.length < 5; r--) {
      row.clear();
      for (var k = 0; k < grid.cols; k++) {
        final x = grid.cellAt[r][k];
        if (x >= 0 && c.canOccupy(x) && !c.solution!.contains(x)) row.add(x);
      }
    }
    Future<void> stroke(int from, List<int> over) async {
      final finger = await tester.startGesture(squareCentre(tester, c, from));
      await tester.pump(kLongPressTimeout + const Duration(milliseconds: 100));
      for (final cell in over) {
        await finger.moveTo(squareCentre(tester, c, cell));
        await tester.pump();
      }
      await finger.up();
      await tester.pumpAndSettle();
    }

    await stroke(row.first, row.sublist(1));
    await save('4_stroke_of_crosses');
    await stroke(row[1], <int>[row[2]]);
    await save('5_stroke_erased_two');
    await tester.tap(find.byTooltip(words.undoButton));
    await tester.pumpAndSettle();
    await save('6_after_undo');

    // A necklace, waiting on its card and placed on the grid.
    for (final tier in <String>['easy', 'normal', 'hard']) {
      final pack = casePacks[tier]!;
      final i = pack.indexWhere((String t) {
        final x = parseCase(t);
        return x.grids.length == 1 && findOf(x).key == 'necklace';
      });
      if (i < 0) continue;
      final n = parseCase(pack[i]);
      await open(pack, i, Mode.detective);
      final card = find.byKey(
        ValueKey<String>('person-${n.people[n.silent].id}'),
      );
      await tester.ensureVisible(card);
      await tester.pumpAndSettle();
      await save('8_necklace_waiting');
      await placeAt(n, n.silent, n.solution![n.silent]);
      await save('9_necklace_placed');
      // And on a wrong square.
      await tapSquare(tester, n, n.solution![n.silent]);
      await tester.pumpAndSettle();
      final wrong = n.cells
          .map((Cell x) => x.index)
          .firstWhere((int x) => n.canOccupy(x) && !n.solution!.contains(x));
      await tapSquare(tester, n, wrong);
      await tester.pumpAndSettle();
      await save('10_necklace_wrong');
      break;
    }

    // A solved case in cat mode at the size of the owner's phone.
    final pack = casePacks['easy']!;
    final small = pack.indexWhere((String t) {
      final x = parseCase(t);
      return x.grids.length == 1 && x.grids.first.cols <= 5;
    });
    final s = parseCase(pack[small]);
    await open(pack, small, Mode.cat);
    for (var p = 0; p < s.people.length; p++) {
      await placeAt(s, p, s.solution![p]);
    }
    expect(find.byType(SolvedStamp), findsOneWidget);
    await save('7_cat_solved');
  });
}
