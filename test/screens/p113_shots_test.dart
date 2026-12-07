// Pictures of problem 113 (owner, 2026-12-07): the corner ornaments of the
// note (Christmas's holly, the Cats' kitties and tail) beside the snow of
// the Christmas solved card, to judge how far down the note's ornaments
// sit (APP-UX-015). Written only when RUBY_SHOTS names a folder; each
// picture comes with `<name>.json`, the note's rectangle in logical pixels:
//
//   RUBY_SHOTS=output/p113/now flutter test test/screens/p113_shots_test.dart
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/ui_art.dart';

import '../support/fonts.dart';
import '../support/languages.dart';
import '../support/taps.dart';
import 'cat_notice_shots_test.dart' show firstBlocked;

final GlobalKey _boundary = GlobalKey();

void main() {
  tearDown(dropTestWordings);

  testWidgets('pictures of the note corner ornaments and the solved snow, '
      'when RUBY_SHOTS is set', (WidgetTester tester) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    addTearDown(tester.view.reset);

    Future<void> save(String name) async {
      final card = find.byType(CornerOrnaments).first;
      final r = tester.getRect(card);
      await tester.runAsync(() async {
        final boundary =
            _boundary.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        final image = await boundary.toImage(pixelRatio: 2);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        File('$dir/$name.png')
          ..createSync(recursive: true)
          ..writeAsBytesSync(bytes!.buffer.asUint8List());
        File('$dir/$name.json').writeAsStringSync(
          jsonEncode(<String, double>{
            'left': r.left,
            'top': r.top,
            'right': r.right,
            'bottom': r.bottom,
          }),
        );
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

    Progress.init(MemoryStore());
    speak(Language.enGb);
    Progress.language.value = Language.enGb;
    for (final (mode, pack, name) in <(Mode, List<String>, String)>[
      (Mode.christmas, christmasPackCases, 'christmas'),
      (Mode.cat, catPackCases, 'cats'),
    ]) {
      // Two cases each: the note's left corner draws one of the mode's
      // ornaments by the case (the Cats: a kitty or a tail).
      var shown = 0;
      for (var i = firstBlocked(pack); shown < 2 && i < pack.length; i++) {
        final c = parseCase(pack[i]);
        if (c.grids.length != 1 ||
            !c.cells.any((Cell x) => !c.canOccupy(x.index) && x.kind >= 0)) {
          continue;
        }
        Progress.setMode(mode);
        await show(CaseScreen(pack: pack, index: i));
        final blocked = c.cells.firstWhere(
          (Cell x) => !c.canOccupy(x.index) && x.kind >= 0,
        );
        await tapSquare(tester, c, blocked.index);
        await tester.pumpAndSettle();
        await save('${name}_note_$i');
        shown++;
      }
    }
    // The Christmas solved card, whose snow the owner calls well placed.
    final i = firstBlocked(christmasPackCases);
    final c = parseCase(christmasPackCases[i]);
    Progress.setMode(Mode.christmas);
    await show(CaseScreen(pack: christmasPackCases, index: i));
    for (var p = 0; p < c.people.length; p++) {
      final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
      await tester.ensureVisible(card);
      await tester.pumpAndSettle();
      await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
      await tester.pumpAndSettle();
      await tapSquare(tester, c, c.solution![p]);
      await tester.pumpAndSettle();
    }
    await save('christmas_solved');
    Progress.setMode(Mode.detective);
  });
}
