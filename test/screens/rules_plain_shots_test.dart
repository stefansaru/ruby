// Pictures of a case's rules as plain sentences behind the lightbulb
// (APP-UX-027; owner, 2026-12-05, problem 86), Cats and Christmas, English
// and Romanian; and of the rooms the display case left (problem 85, "Out
// now + toy counter"). Written only when RUBY_SHOTS names a folder:
//
//   RUBY_SHOTS=output/round_1205/rules2 flutter test test/screens/rules_plain_shots_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/fonts.dart';
import '../support/languages.dart';

final GlobalKey _boundary = GlobalKey();

void main() {
  tearDown(dropTestWordings);

  testWidgets('pictures of the plain rule lines and of the rooms without the '
      'display case, when RUBY_SHOTS is set', (WidgetTester tester) async {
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

    Future<void> show(Widget screen, Language language) async {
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
            locale: Locale(language.languageCode, language.countryCode),
            supportedLocales: <Locale>[
              for (final l in Language.values)
                Locale(l.languageCode, l.countryCode),
            ],
            localizationsDelegates: GlobalMaterialLocalizations.delegates,
            home: screen,
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    int first(List<String> pack, bool Function(CaseDef c) want) {
      for (var i = 0; i < pack.length; i++) {
        if (want(parseCase(pack[i]))) return i;
      }
      return -1;
    }

    // The rule lines: a Cats case with closed water and a rule more, a
    // Christmas case with both rules, in English and Romanian.
    final cat = first(
      catPackCases,
      (CaseDef c) =>
          c.grids.length == 1 &&
          c.areas.any((AreaDef a) => a.closed) &&
          (c.noTouch || c.liar),
    );
    final catPlain = first(
      catPackCases,
      (CaseDef c) =>
          c.grids.length == 1 && c.areas.any((AreaDef a) => a.closed),
    );
    final xmas = first(
      christmasPackCases,
      (CaseDef c) => c.grids.length == 1 && c.barred.length == 2,
    );
    for (final language in <Language>[Language.enGb, Language.ro]) {
      Progress.init(MemoryStore());
      speak(language);
      Progress.language.value = language;
      for (final (mode, pack, index, name)
          in <(Mode, List<String>, int, String)>[
            (Mode.cat, catPackCases, cat, 'cat_two_rules'),
            (Mode.cat, catPackCases, catPlain, 'cat_water'),
            (Mode.christmas, christmasPackCases, xmas, 'christmas'),
          ]) {
        if (index < 0) continue;
        Progress.setMode(mode);
        await show(CaseScreen(pack: pack, index: index), language);
        await save('${language.code}_$name');
      }
    }
    speak(Language.enGb);
    Progress.language.value = Language.enGb;

    // The rooms the display case left, their answers laid out: the Toy Shop
    // and the Department Store (Christmas), the Paris and Rooftops Bakeries
    // (Cats), the City Shop (Detective).
    Future<void> rooms(
      String name,
      Mode mode,
      List<String> pack,
      String setting,
      String room,
      String kind,
    ) async {
      // The first case where [room] holds [kind], the kind that came in.
      bool holds(CaseDef c, Cell x) =>
          x.kind >= 0 &&
          c.kinds[x.kind].name == kind &&
          c.areas[x.area].name == room;
      final i = first(
        pack,
        (CaseDef c) =>
            c.setting == setting && c.cells.any((Cell x) => holds(c, x)),
      );
      if (i < 0) return;
      final c = parseCase(pack[i]);
      final grid = c.cells.firstWhere((Cell x) => holds(c, x)).grid;
      final session = CaseSession(c);
      for (var p = 0; p < c.people.length; p++) {
        session.place(p, c.solution![p]);
      }
      Progress.setMode(mode);
      await show(
        Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(8),
            child: CaseGrid(
              session: session,
              gridIndex: grid,
              onTapCell: (_) {},
              mode: mode,
            ),
          ),
        ),
        Language.enGb,
      );
      await save('room_${name}_${c.id}');
    }

    await rooms(
      'toy_shop',
      Mode.christmas,
      christmasPackCases,
      'wintertown',
      'Toy Shop',
      'service counter',
    );
    await rooms(
      'department_store',
      Mode.christmas,
      christmasPackCases,
      'wintercity',
      'Department Store',
      'long sofa',
    );
    await rooms(
      'paris_bakery',
      Mode.cat,
      catPackCases,
      'paris',
      'Bakery',
      'long table',
    );
    await rooms(
      'rooftops_bakery',
      Mode.cat,
      catPackCases,
      'rooftops',
      'Bakery',
      'long table',
    );
    await rooms(
      'city_shop',
      Mode.detective,
      <String>[for (final p in casePacks.values) ...p],
      'city',
      'Shop',
      'service counter',
    );
    Progress.setMode(Mode.detective);
  });
}
