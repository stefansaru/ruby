// Pictures of problems 120 to 123 (owner, 2026-12-07): a Cats case on the
// sea with a cat placed, the game's crosses on the water of its row and
// column and a cross of the player's on the water (problem 120); the word
// "water" of the rule line tapped, only the bare water lit, not the raft
// (problem 121); a Cats case with a statue solved, a cat on the statue if
// the case puts one there (problem 122); the cat café's tabs in Romanian
// and Spanish (problem 123). Written only when RUBY_SHOTS names a folder:
//
//   RUBY_SHOTS=output/p120 flutter test test/screens/p120_shots_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/glossary.dart';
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
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

void main() {
  tearDown(dropTestWordings);

  testWidgets('pictures of the water crosses, the water link, the statue '
      'and the whole tabs, when RUBY_SHOTS is set', (WidgetTester tester) async {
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

    Future<void> place(CaseDef c, int p) async {
      final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
      await tester.ensureVisible(card);
      await tester.pumpAndSettle();
      await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
      await tester.pumpAndSettle();
      await tapSquare(tester, c, c.solution![p]);
      await tester.pumpAndSettle();
    }

    Progress.init(MemoryStore());
    Progress.setMode(Mode.cat);
    // The sea with a raft or a boat on it, on one grid.
    final sea = catPackCases.indexWhere((String t) {
      final c = parseCase(t);
      if (c.grids.length != 1) return false;
      final a = c.areas.indexWhere((AreaDef a) => a.closed);
      return a >= 0 && c.cells.any((Cell x) => x.area == a && x.kind >= 0);
    });
    final s = parseCase(catPackCases[sea]);
    final water = s.areas.indexWhere((AreaDef a) => a.closed);
    final wet = <Cell>[
      for (final x in s.cells)
        if (s.isClosed(x.index)) x,
    ];
    final cat = List<int>.generate(s.people.length, (int i) => i).firstWhere(
      (int i) =>
          !s.people[i].isSilent &&
          wet.any((Cell x) => s.clash(x.index, s.solution![i])),
    );
    // A statue a cat sits on in the solution, or at least a statue.
    final statueCases = <int>[
      for (var i = 0; i < catPackCases.length; i++)
        if (catPackCases[i].contains(' sit statue') &&
            parseCase(catPackCases[i]).grids.length == 1)
          i,
    ];
    final statue = statueCases.firstWhere((int i) {
      final c = parseCase(catPackCases[i]);
      return c.solution!.any(
        (int x) => c.cells[x].kind >= 0 && c.kinds[c.cells[x].kind].name == 'statue',
      );
    }, orElse: () => statueCases.first);
    final t = parseCase(catPackCases[statue]);
    // The cat café, for its tabs.
    final cafe = catPackCases.indexWhere(
      (String x) =>
          x.contains('\nsetting catcafe') && x.contains('area ') &&
          x.contains('Nap Room') && parseCase(x).grids.length == 1,
    );

    for (final language in <Language>[Language.enGb, Language.ro]) {
      speak(language);
      Progress.language.value = language;
      await show(CaseScreen(pack: catPackCases, index: sea));
      await place(s, cat);
      final crossed = <int>{
        for (final x in wet)
          if (s.clash(x.index, s.solution![cat])) x.index,
      };
      final mine = wet.firstWhere(
        (Cell x) => !crossed.contains(x.index),
        orElse: () => wet.first,
      );
      await setXMode(tester, on: true);
      await tapSquare(tester, s, mine.index);
      await tester.pumpAndSettle();
      await setXMode(tester, on: false);
      await tester.pumpAndSettle();
      await save('${language.code}_cats_water_crosses');
      final rule = find.byType(RuleLine).last;
      await tester.ensureVisible(rule);
      await tester.pumpAndSettle();
      tester.widget<RuleLine>(rule).onTerm!(waterLinkOf(water));
      await tester.pumpAndSettle();
      await save('${language.code}_cats_water_tapped');

      await show(CaseScreen(pack: catPackCases, index: statue));
      for (var p = 0; p < t.people.length; p++) {
        await place(t, p);
      }
      await save('${language.code}_cats_statue_solved');
    }
    for (final language in <Language>[Language.ro, Language.es]) {
      speak(language);
      Progress.language.value = language;
      if (cafe >= 0) {
        await show(CaseScreen(pack: catPackCases, index: cafe));
        await save('${language.code}_cats_cafe_tabs');
      }
    }
    // Which cases, for the report.
    File('$dir/cases.txt').writeAsStringSync(
      'sea ${s.id} (cat ${s.people[cat].name} in row/column of the '
      '${s.areas[water].name}); statue ${t.id}; cafe '
      '${cafe >= 0 ? parseCase(catPackCases[cafe]).id : 'none'}\n',
    );
    Progress.setMode(Mode.detective);
  });
}
