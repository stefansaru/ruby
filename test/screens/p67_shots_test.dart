// Pictures of the round of 2026-12-04 (problems 67, 68, 69), written only
// when RUBY_SHOTS names a folder:
//
//   RUBY_SHOTS=output/shots/p67 flutter test test/screens/p67_shots_test.dart
//
// The hint walk of the Pier case (the shape of problem 69) at 360 by 780
// and 411 by 914, Close in its corner; an object's card with its objects
// ringed; the glass arriving over the find of a solved board.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/clue_text.dart';

import '../engine/hint_why_test.dart' show pier;
import '../support/fonts.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

void main() {
  testWidgets('pictures of problems 67 to 69, when RUBY_SHOTS is set', (
    WidgetTester tester,
  ) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    Progress.init(MemoryStore());
    Progress.setMode(Mode.detective);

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

    Future<void> open(List<String> pack, int index, Size size) async {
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

    Future<void> place(CaseDef c, int p) async {
      final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
      await tester.ensureVisible(card);
      await tester.pumpAndSettle();
      await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
      await tester.pump();
      await tapSquare(tester, c, c.solution![p]);
      await tester.pumpAndSettle();
    }

    // 69 and the X: the walk for Anna with Bea, Dana and Faye placed.
    final c = parseCase(pier);
    for (final size in <Size>[const Size(360, 780), const Size(411, 914)]) {
      final tag = '${size.width.toInt()}x${size.height.toInt()}';
      await open(<String>[pier], 0, size);
      for (final name in <String>['Bea', 'Dana', 'Faye']) {
        await place(c, c.people.indexWhere((Person p) => p.name == name));
      }
      await tester.tap(find.byTooltip('Hint'));
      await tester.pumpAndSettle();
      var step = 1;
      while (true) {
        await save('hint_${tag}_step_$step');
        final next = find.byKey(const ValueKey<String>('hint-next'));
        if (next.evaluate().isEmpty) break;
        await tester.tap(next);
        await tester.pumpAndSettle();
        step++;
      }
    }

    // The longest first step of all packs (hard-065 on 2026-12-04), cut at
    // a whole line with the arrow, and scrolled to its end.
    {
      final hard = casePacks['hard']!;
      final index = hard.indexWhere(
        (String t) => t.contains('case hard-065${String.fromCharCode(10)}'),
      );
      for (final size in <Size>[const Size(360, 780), const Size(411, 914)]) {
        final tag = '${size.width.toInt()}x${size.height.toInt()}';
        await open(hard, index, size);
        await tester.tap(find.byTooltip('Hint'));
        await tester.pumpAndSettle();
        await save('longest_${tag}_top');
        final cue = find.byKey(const ValueKey<String>('solved-tips-more'));
        for (var i = 0; i < 10 && cue.evaluate().isNotEmpty; i++) {
          await tester.tap(cue, warnIfMissed: false);
          await tester.pumpAndSettle();
        }
        await save('longest_${tag}_end');
      }
    }

    // 67: an object's card with its objects ringed.
    const size = Size(411, 914);
    final pack = casePacks['normal']!;
    for (final index in <int>[0, 5]) {
      final d = parseCase(pack[index]);
      await open(pack, index, size);
      final kind = d.kinds[d.cells.firstWhere((Cell x) => x.kind >= 0).kind];
      tester
          .widgetList<ClueText>(find.byType(ClueText))
          .firstWhere((ClueText t) => t.onTerm != null)
          .onTerm!(objectLinkOf(kind));
      await tester.pumpAndSettle();
      await save('object_card_${d.id}');
    }

    // A long press on an object on the grid opens its card (owner,
    // 2026-12-04: "Long press opens the card"): one that blocks, one a
    // person can be on.
    for (final sits in <bool>[false, true]) {
      final index = pack.indexWhere((String t) {
        final d = parseCase(t);
        return d.grids.length == 1 &&
            d.cells.any(
              (Cell x) => x.kind >= 0 && d.kinds[x.kind].canOccupy == sits,
            );
      });
      final d = parseCase(pack[index]);
      await open(pack, index, size);
      final x = d.cells.firstWhere(
        (Cell x) => x.kind >= 0 && d.kinds[x.kind].canOccupy == sits,
      );
      await tester.longPressAt(squareCentre(tester, d, x.index));
      await tester.pumpAndSettle();
      await save('long_press_${sits ? 'sit' : 'block'}_${d.id}');
    }

    // 68: the glass arriving, the find in a corner where there is one.
    var at = -1;
    for (var i = 0; i < pack.length && at < 0; i++) {
      final e = parseCase(pack[i]);
      if (e.grids.length != 1 || e.liar) continue;
      final x = e.cells[e.solution![e.silent]];
      final corner =
          (x.row == 0 || x.row == e.grids.first.rows - 1) &&
          (x.col == 0 || x.col == e.grids.first.cols - 1);
      final s = CaseSession(e);
      for (var p = 0; p < e.people.length; p++) {
        if (p != e.silent) s.place(p, e.solution![p]);
      }
      if (corner && s.lastSquare >= 0) at = i;
    }
    for (final index in <int>[if (at >= 0) at, 0]) {
      final e = parseCase(pack[index]);
      await open(pack, index, size);
      for (var p = 0; p < e.people.length; p++) {
        if (p != e.silent) await place(e, p);
      }
      final card = find.byKey(
        ValueKey<String>('person-${e.people[e.silent].id}'),
      );
      await tester.ensureVisible(card);
      await tester.pumpAndSettle();
      await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
      await tester.pump();
      await tester.scrollUntilVisible(
        find.byKey(const ValueKey<String>('grid-0')),
        -200,
      );
      await tester.pumpAndSettle();
      await tapSquare(tester, e, e.solution![e.silent]);
      var t = 0;
      for (final ms in <int>[0, 150, 350, 700, 1400]) {
        await tester.pump(Duration(milliseconds: ms - t));
        t = ms;
        await save('glass_${e.id}_${ms.toString().padLeft(4, '0')}ms');
      }
      await tester.pumpAndSettle();
    }
    tester.view.reset();
  });
}
