// Pictures of problem 111 (owner, 2026-12-07): the tappable words of the
// rule lines and the statements, each on its soft square shade, in the
// three modes; and an area tapped in a Christmas rule line, its squares lit
// and its card up; since the afternoon of the same day an area of a
// statement too, and the Cats case shows its water line. Written only when
// RUBY_SHOTS names a folder:
//
//   RUBY_SHOTS=output/p111 flutter test test/screens/p111_shots_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/lang/base.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/person_card.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';

import '../support/fonts.dart';
import '../support/languages.dart';

final GlobalKey _boundary = GlobalKey();

void main() {
  tearDown(dropTestWordings);

  testWidgets('pictures of the shaded links in the three modes, when '
      'RUBY_SHOTS is set', (WidgetTester tester) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    addTearDown(tester.view.reset);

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

    Progress.init(MemoryStore());
    for (final language in <Language>[Language.enGb, Language.ro]) {
      speak(language);
      Progress.language.value = language;
      // Christmas: a case whose barred line names areas and objects.
      final christmas = christmasPackCases.indexWhere((String t) {
        final c = parseCase(t);
        return c.grids.length == 1 &&
            c.barred.any((Barred b) {
              final l = barredLine(c, b);
              return l.areas.isNotEmpty && l.kinds.isNotEmpty;
            });
      });
      final detective = <String>[for (final p in casePacks.values) ...p];
      for (final (mode, pack, i, name) in <(Mode, List<String>, int, String)>[
        (Mode.christmas, christmasPackCases, christmas, 'christmas'),
        (
          Mode.cat,
          catPackCases,
          // A case with both the climbing line and the water line (the
          // water a link since the afternoon of 2026-12-07).
          catPackCases.indexWhere(
            (String t) =>
                t.contains('\nclimb ') &&
                t.contains('\nclosed ') &&
                parseCase(t).grids.length == 1,
          ),
          'cats',
        ),
        (Mode.detective, detective, 40, 'detective'),
      ]) {
        Progress.setMode(mode);
        await show(CaseScreen(pack: pack, index: i));
        final rules = find.byType(RuleLine);
        if (rules.evaluate().isNotEmpty) {
          await tester.ensureVisible(rules.last);
          await tester.pumpAndSettle();
        }
        await save('${language.code}_${name}_links');
      }
      // An area of the Christmas rule line tapped.
      Progress.setMode(Mode.christmas);
      final c = parseCase(christmasPackCases[christmas]);
      await show(CaseScreen(pack: christmasPackCases, index: christmas));
      final b = c.barred.firstWhere((Barred b) => !barredLine(c, b).isEmpty);
      final a = barredLine(c, b).areas.first;
      final rule = find.byType(RuleLine).last;
      await tester.ensureVisible(rule);
      await tester.pumpAndSettle();
      tester.widget<RuleLine>(rule).onTerm!(areaLinkOf(a));
      await tester.pumpAndSettle();
      await save('${language.code}_christmas_area_tapped');
      // An area named in a statement, tapped (afternoon of 2026-12-07).
      Progress.setMode(Mode.detective);
      final d = parseCase(detective[40]);
      final named = <int>[
        for (final clue in d.clues) ...areasOfClue(clue),
      ];
      if (named.isNotEmpty) {
        await show(CaseScreen(pack: detective, index: 40));
        tester
            .widget<PersonCard>(find.byType(PersonCard).first)
            .onTerm!(areaLinkOf(named.first));
        await tester.pumpAndSettle();
        await save('${language.code}_detective_area_tapped');
      }
    }
    Progress.setMode(Mode.detective);
  });
}
