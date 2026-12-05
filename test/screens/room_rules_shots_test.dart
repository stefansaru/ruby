// Pictures of a room's rule shown by a tap on its name (APP-UX-026) and of
// lesson 10 told at Christmas without Frosty (GEN-071), written only when
// RUBY_SHOTS names a folder:
//
//   RUBY_SHOTS=output/round_1205/rules flutter test test/screens/room_rules_shots_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/lessons.dart';
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/theme/faces.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/fonts.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

void main() {
  testWidgets('pictures of a room rule note and of lesson 10 at Christmas, '
      'when RUBY_SHOTS is set', (WidgetTester tester) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    Progress.init(MemoryStore());
    Progress.setMode(Mode.christmas);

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

    Future<void> show(Widget screen) async {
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
            home: screen,
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    // A case with both rules, and one with the reindeer's only: a tap on
    // each barred room's name in turn.
    const pack = christmasPackCases;
    int first(bool Function(CaseDef c) want) {
      for (var i = 0; i < pack.length; i++) {
        if (want(parseCase(pack[i]))) return i;
      }
      return -1;
    }

    for (final index in <int>[
      first((CaseDef c) => c.grids.length == 1 && c.barred.length == 2),
      first(
        (CaseDef c) =>
            c.grids.length == 1 &&
            c.barred.length == 1 &&
            c.barred.single.rule == BarredRule.animals,
      ),
    ]) {
      if (index < 0) continue;
      final c = parseCase(pack[index]);
      await show(CaseScreen(pack: pack, index: index));
      final (geometry, box) = gridOnScreen(tester, c, 0);
      var n = 0;
      for (final tab in areaTabs(c, geometry, tinyFace)) {
        if (barredHereLines(c, tab.area, Mode.christmas).isEmpty) continue;
        await tester.tapAt(box.topLeft + tab.box.center);
        await tester.pumpAndSettle();
        await save('note_${c.id}_${n++}_${c.areas[tab.area].name}');
        if (n == 2) break;
      }
    }

    // Lesson 10 at Christmas: Ginger in the Hall where Frosty stood.
    final shown = lessonsFor(Mode.christmas);
    final ten = shown.indexOf(lessons[9]);
    await show(CaseScreen.lesson(lessons: shown, index: ten));
    await save('lesson_10_christmas');
    // Its answer laid out on both grids, to see who stands where.
    final c = lessonCase(lessons[9], Mode.christmas);
    final session = CaseSession(c);
    for (var p = 0; p < c.people.length; p++) {
      session.place(p, c.solution![p]);
    }
    await show(
      Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              for (var g = 0; g < c.grids.length; g++)
                Expanded(
                  child: CaseGrid(
                    session: session,
                    gridIndex: g,
                    onTapCell: (_) {},
                    mode: Mode.christmas,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
    await save('lesson_10_christmas_answer');
    Progress.setMode(Mode.detective);
  });
}
