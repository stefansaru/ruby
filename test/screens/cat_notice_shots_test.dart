// Pictures of problem 97 (owner, 2026-12-05): a Cats case's notice card
// with its corner kitties after a tap on a blocked square ("No cat can go
// there."), its water without a cross, and the notice after a tap on the
// water ("Cats don't go in the water."), English and Romanian; and the
// corner ornaments of the other modes on the same card. Written only when
// RUBY_SHOTS names a folder:
//
//   RUBY_SHOTS=output/round_1205c flutter test test/screens/cat_notice_shots_test.dart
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
import 'package:ruby/engine/story.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';

import '../support/fonts.dart';
import '../support/languages.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

/// The first case of [pack] with water, a square that blocks and one grid.
int firstWithWater(List<String> pack) {
  for (var i = 0; i < pack.length; i++) {
    final c = parseCase(pack[i]);
    if (c.grids.length == 1 &&
        c.cells.any((Cell x) => c.isClosed(x.index)) &&
        c.cells.any((Cell x) => !c.canOccupy(x.index) && x.kind >= 0)) {
      return i;
    }
  }
  return -1;
}

/// The first case of [pack] with a square that blocks and one grid.
int firstBlocked(List<String> pack) {
  for (var i = 0; i < pack.length; i++) {
    final c = parseCase(pack[i]);
    if (c.grids.length == 1 &&
        c.cells.any((Cell x) => !c.canOccupy(x.index) && x.kind >= 0)) {
      return i;
    }
  }
  return -1;
}

void main() {
  tearDown(dropTestWordings);

  testWidgets('pictures of the Cats notice, the water and the corner '
      'ornaments, when RUBY_SHOTS is set', (WidgetTester tester) async {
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

    Progress.init(MemoryStore());
    final detective = <String>[for (final p in casePacks.values) ...p];
    for (final language in <Language>[Language.enGb, Language.ro]) {
      speak(language);
      Progress.language.value = language;
      final cats = firstWithWater(catPackCases);
      final c = parseCase(catPackCases[cats]);
      Progress.setMode(Mode.cat);
      await show(CaseScreen(pack: catPackCases, index: cats), language);
      await save('${language.code}_cats_water_no_x');
      final blocked = c.cells.firstWhere(
        (Cell x) => !c.canOccupy(x.index) && x.kind >= 0,
      );
      await tapSquare(tester, c, blocked.index);
      await tester.pumpAndSettle();
      await save('${language.code}_cats_notice_blocked');
      final water = c.cells.firstWhere((Cell x) => c.isClosed(x.index));
      await tapSquare(tester, c, water.index);
      await tester.pumpAndSettle();
      await save('${language.code}_cats_notice_water');
    }
    // The other modes' corner ornaments on the same card.
    speak(Language.enGb);
    Progress.language.value = Language.enGb;
    for (final (mode, pack, name) in <(Mode, List<String>, String)>[
      (Mode.christmas, christmasPackCases, 'christmas'),
      (Mode.detective, detective, 'detective'),
    ]) {
      final i = firstBlocked(pack);
      final c = parseCase(pack[i]);
      Progress.setMode(mode);
      await show(CaseScreen(pack: pack, index: i), Language.enGb);
      final blocked = c.cells.firstWhere(
        (Cell x) => !c.canOccupy(x.index) && x.kind >= 0,
      );
      await tapSquare(tester, c, blocked.index);
      await tester.pumpAndSettle();
      await save('en-GB_${name}_notice_blocked');
    }
    // Problem 100 (owner, 2026-12-05): the snow on the corners of the
    // Christmas solved card.
    final i = firstBlocked(christmasPackCases);
    final c = parseCase(christmasPackCases[i]);
    Progress.setMode(Mode.christmas);
    await show(
      CaseScreen(pack: christmasPackCases, index: i),
      Language.enGb,
    );
    for (var p = 0; p < c.people.length; p++) {
      final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
      await tester.ensureVisible(card);
      await tester.pumpAndSettle();
      await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
      await tester.pumpAndSettle();
      await tapSquare(tester, c, c.solution![p]);
      await tester.pumpAndSettle();
    }
    await save('en-GB_christmas_solved');
    Progress.setMode(Mode.detective);
  });
}
