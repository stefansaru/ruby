// Pictures of the round of 2026-12-05 (GEN-071, GEN-072), written only
// when RUBY_SHOTS names a folder:
//
//   RUBY_SHOTS=output/round_1205 flutter test test/screens/rules_1205_shots_test.dart
//
// Christmas cases with a reindeer rule and a Frosty rule (the lines under
// the statements, and a hint that says a rule), and cafes with their
// furniture groups.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';

import '../support/fonts.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

void main() {
  testWidgets('pictures of the Christmas rules and the furniture groups, '
      'when RUBY_SHOTS is set', (WidgetTester tester) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    Progress.init(MemoryStore());

    Future<void> save(String name) async {
      await tester.runAsync(() async {
        final boundary =
            _boundary.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        final image = await boundary.toImage(pixelRatio: 2);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        File('$dir/$name.png')
          ..createSync(recursive: true)
          ..writeAsBytesSync(bytes!.buffer.asUint8List());
      });
    }

    Future<void> open(List<String> pack, int index) async {
      const size = Size(411, 914);
      tester.view.physicalSize = size * 2;
      tester.view.devicePixelRatio = 2;
      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(
        RepaintBoundary(
          key: _boundary,
          child: MaterialApp(
            key: UniqueKey(),
            debugShowCheckedModeBanner: false,
            theme: themeFor(),
            home: CaseScreen(pack: pack, index: index),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    // Christmas: a case with both rules, one with the reindeer's only, and
    // a wrong placement of a reindeer in a room barred to it, hinted.
    Progress.setMode(Mode.christmas);
    const pack = christmasPackCases;
    int first(bool Function(CaseDef c) want) {
      for (var i = 0; i < pack.length; i++) {
        if (want(parseCase(pack[i]))) return i;
      }
      return -1;
    }

    final both = first(
      (CaseDef c) =>
          c.grids.length == 1 &&
          c.barred.length == 2 &&
          c.id.contains('-easy-'),
    );
    final reindeer = first(
      (CaseDef c) =>
          c.grids.length == 1 &&
          c.barred.length == 1 &&
          c.barred.single.rule == BarredRule.animals &&
          c.id.contains('-normal-'),
    );
    for (final index in <int>[both, reindeer]) {
      if (index < 0) continue;
      final c = parseCase(pack[index]);
      await open(pack, index);
      await save('christmas_${c.id}');
      await tester.scrollUntilVisible(
        find.textContaining('Reindeer stay out'),
        200,
      );
      await tester.pumpAndSettle();
      await save('christmas_${c.id}_rules');
    }
    // A reindeer on a square of a barred room where its own statements
    // hold: the rule is the reason the hint gives.
    var hinted = -1;
    var p = -1;
    var wrongAt = -1;
    for (var i = 0; i < pack.length && hinted < 0; i++) {
      final c = parseCase(pack[i]);
      if (c.grids.length != 1 || c.liar) continue;
      for (final rule in c.barred) {
        for (final q in rule.people) {
          for (final x in c.cells) {
            if (!rule.areas.contains(x.area) ||
                !c.canOccupy(x.index) ||
                c.solution!.contains(x.index) ||
                !c.clues.every(
                  (Clue k) =>
                      k.subject != q || (k is Is && k.test.test(c, x.index)),
                )) {
              continue;
            }
            hinted = i;
            p = q;
            wrongAt = x.index;
            break;
          }
          if (hinted >= 0) break;
        }
        if (hinted >= 0) break;
      }
    }
    if (hinted >= 0) {
      final both = hinted;
      final c = parseCase(pack[both]);
      final wrong = c.cells[wrongAt];
      await open(pack, both);
      final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
      await tester.ensureVisible(card);
      await tester.pumpAndSettle();
      await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
      await tester.pump();
      await tester.scrollUntilVisible(
        find.byKey(const ValueKey<String>('grid-0')),
        -200,
      );
      await tester.pumpAndSettle();
      await tapSquare(tester, c, wrong.index);
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Hint'));
      await tester.pumpAndSettle();
      var step = 1;
      while (step < 6) {
        await save('christmas_${c.id}_hint_$step');
        final next = find.byKey(const ValueKey<String>('hint-next'));
        if (next.evaluate().isEmpty) break;
        await tester.tap(next);
        await tester.pumpAndSettle();
        step++;
      }
    }

    // Cafes with their tables and chairs.
    Progress.setMode(Mode.detective);
    var cafes = 0;
    for (final tier in <String>['normal', 'expert', 'huge']) {
      final p = casePacks[tier]!;
      for (var i = 0; i < p.length && cafes < 3; i++) {
        final c = parseCase(p[i]);
        // A cafe with a table in it, and so its chair or stool.
        if (c.grids.length != 1 ||
            !c.cells.any(
              (Cell x) =>
                  x.kind >= 0 &&
                  c.areas[x.area].name == 'Cafe' &&
                  c.kinds[x.kind].name.contains('small table'),
            )) {
          continue;
        }
        await open(p, i);
        await save('cafe_${c.id}');
        cafes++;
      }
    }
  });
}
