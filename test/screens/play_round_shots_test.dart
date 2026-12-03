// Pictures of the play round of 2026-12-02, at phone size, written only
// when RUBY_SHOTS names a folder:
//
//   RUBY_SHOTS=output/shots/play_round flutter test \
//       test/screens/play_round_shots_test.dart
//
// A twelve by twelve case with its tabs (APP-UX-008), the two-grid lesson
// and its row numbers (APP-UX-010), the lesson with a window on the outer
// wall, a corner object with something in its empty quarter, and a wrong
// placement in each story with the one line of its card (APP-GAM-015).
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/engine/wrong_square.dart';
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';

import '../support/fonts.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

void main() {
  testWidgets('pictures of the play round, when RUBY_SHOTS is set', (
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

    Future<void> show(Widget home, String key) async {
      await tester.pumpWidget(
        RepaintBoundary(
          key: _boundary,
          child: MaterialApp(
            key: ValueKey<String>(key),
            debugShowCheckedModeBanner: false,
            theme: themeFor(),
            home: home,
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    Future<void> placeAt(CaseDef c, int p, int cell) async {
      final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
      await tester.ensureVisible(card);
      await tester.pumpAndSettle();
      await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
      await tester.pump();
      await tapSquare(tester, c, cell);
      await tester.pumpAndSettle();
    }

    // 1. Twelve by twelve, half the people placed: tabs over objects, the
    // names at the size of the numbers.
    Progress.setMode(Mode.detective);
    final huge = casePacks['huge']!;
    final hi = huge.indexWhere((String t) => parseCase(t).grids[0].rows >= 12);
    final big = parseCase(huge[hi]);
    await show(CaseScreen(pack: huge, index: hi), 'big');
    for (var p = 0; p < big.people.length; p += 2) {
      await placeAt(big, p, big.solution![p]);
    }
    await tester.tap(
      find.byKey(ValueKey<String>('person-${big.people[1].id}')),
    );
    await tester.pumpAndSettle();
    await save('01_12x12_tabs');

    // 2. The lessons: two grids, and the window on the outer wall.
    final lessons = lessonsFor(Mode.detective);
    final two = lessons.indexWhere(
      (l) => lessonCase(l, Mode.detective).grids.length == 2,
    );
    await show(CaseScreen.lesson(lessons: lessons, index: two), 'two');
    await save('02_two_grids_lesson');
    final window = lessons.indexWhere(
      (l) => lessonCase(l, Mode.detective).openings.any((o) => !o.isDoor),
    );
    await show(CaseScreen.lesson(lessons: lessons, index: window), 'window');
    await save('03_window_lesson');

    // 3. A corner object with an object in its empty quarter, if a pack
    // has one.
    for (final entry in casePacks.entries) {
      final at = entry.value.indexWhere((String t) {
        final c = parseCase(t);
        for (final group in objectsOf(c)) {
          if (group.length != 3) continue;
          final cells = <Cell>[for (final i in group) c.cells[i]];
          final rows = cells.map((x) => x.row).toSet();
          final cols = cells.map((x) => x.col).toSet();
          if (rows.length != 2 || cols.length != 2) continue;
          for (final r in rows) {
            for (final k in cols) {
              final i = c.grids[cells.first.grid].cellAt[r][k];
              if (i >= 0 && !group.contains(i) && c.cells[i].kind >= 0) {
                return true;
              }
            }
          }
        }
        return false;
      });
      if (at < 0) continue;
      await show(CaseScreen(pack: entry.value, index: at), 'corner');
      await save('04_corner_object_${entry.key}');
      break;
    }

    // 4. A wrong placement in each story: one whose own statement fails
    // there, one in the row or column of somebody placed right.
    for (final (mode, packs) in <(Mode, Map<String, List<String>>)>[
      (Mode.detective, casePacks),
      (Mode.cat, casePacks),
      (Mode.christmas, christmasPacks),
    ]) {
      Progress.setMode(mode);
      final pack = packs['easy']!;
      final c = parseCase(pack.first);
      final answer = c.solution!;
      final s = CaseSession(c);
      // Somebody right, then a wrong square for each of two others.
      await show(CaseScreen(pack: pack, index: 0), 'wrong-${mode.name}');
      final right = c.people.length - 2;
      await placeAt(c, right, answer[right]);
      s.place(right, answer[right]);
      final told = <WrongReason>{};
      for (var p = 0; p < 2; p++) {
        for (final x in c.cells) {
          if (!c.canOccupy(x.index) || x.index == answer[p]) continue;
          if (s.pos.contains(x.index)) continue;
          final t = CaseSession(c);
          for (var q = 0; q < s.pos.length; q++) {
            if (s.pos[q] >= 0) t.place(q, s.pos[q]);
          }
          t.place(p, x.index);
          final why = wrongWhyOf(c, t.pos, p);
          if (why == null || why.reason == WrongReason.walk) continue;
          if (told.contains(why.reason)) continue;
          told.add(why.reason);
          s.place(p, x.index);
          await placeAt(c, p, x.index);
          break;
        }
      }
      // The cards from the top, where the two wrong ones are.
      await tester.ensureVisible(
        find.byKey(ValueKey<String>('person-${c.people[0].id}')),
      );
      await tester.pumpAndSettle();
      await save('05_wrong_${mode.name}');
    }
    Progress.setMode(Mode.detective);
  });
}
