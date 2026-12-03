// Pictures of the screens drawn with the pixel art of the interface
// (APP-UX-012), written only when RUBY_SHOTS names a folder: the case list,
// the menu, the list of languages, the glossary, a lesson step, a case on a
// tall and on a small phone with a card selected and one placed, a hint, a
// misplaced card, a notice, and the solved moment frame by frame; in
// English and in French (a long language).
//
//   RUBY_SHOTS=output/shots/ui_art flutter test test/screens/ui_art_shots_test.dart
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
import 'package:ruby/lessons/lessons.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/term_picture.dart';

import '../support/fonts.dart';
import '../support/languages.dart';
import '../support/lesson_play.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

void main() {
  tearDown(dropTestWordings);

  testWidgets('pictures of the pixel interface, when RUBY_SHOTS is set', (
    WidgetTester tester,
  ) async {
    final root = Platform.environment['RUBY_SHOTS'];
    if (root == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    addTearDown(tester.view.reset);

    void phone(Size logical) {
      tester.view.physicalSize = logical * 3;
      tester.view.devicePixelRatio = 3;
    }

    for (final language in <Language>[Language.enGb, Language.fr]) {
      Progress.init(MemoryStore());
      speak(language);
      Progress.language.value = language;
      final dir = '$root/${language.code}';
      phone(const Size(360, 780));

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
      Future<void> show(Widget home) async {
        await tester.pumpWidget(
          RepaintBoundary(
            key: _boundary,
            child: MaterialApp(
              key: ValueKey<int>(shown++),
              debugShowCheckedModeBanner: false,
              theme: themeFor(),
              locale: Locale(language.languageCode, language.countryCode),
              supportedLocales: <Locale>[
                for (final l in Language.values)
                  Locale(l.languageCode, l.countryCode),
              ],
              localizationsDelegates: GlobalMaterialLocalizations.delegates,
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
        await tester.pumpAndSettle();
        await tapSquare(tester, c, cell);
        await tester.pumpAndSettle();
      }

      // The list: the lessons, a pack with a solved case, the menu, the
      // languages.
      final easy = casePacks['easy']!;
      Progress.markSolved(readHeader(easy.first).id);
      await show(ModeListScreen(mode: Progress.mode.value));
      await save('01_list_lessons');
      await tester.tap(find.byType(Tab).at(2), warnIfMissed: false);
      await tester.pumpAndSettle();
      await save('02_list_easy');
      await tester.tap(find.byType(AppMenu));
      await tester.pumpAndSettle();
      await save('03_menu');
      await tester.tap(find.text(words.languageLabel));
      await tester.pumpAndSettle();
      await save('04_languages');
      await tester.tapAt(const Offset(5, 5));
      await tester.pumpAndSettle();

      // The glossary.
      await show(const GlossaryScreen());
      await save('05_glossary');

      // A lesson's first step and a step that waits for a move.
      await show(CaseScreen.lesson(lessons: lessons, index: 0));
      await save('06_lesson_step_1');
      for (var i = 0; i < 4; i++) {
        final next = find.byKey(const ValueKey<String>('walkthrough-next'));
        if (next.evaluate().isEmpty || walkthroughOf(tester)?.onNext == null) {
          break;
        }
        await tester.tap(next);
        await tester.pumpAndSettle();
      }
      await save('07_lesson_step_5');

      // A case of five by five, on two phones: one card placed, the next
      // selected; a hint; a misplaced card.
      bool small(String t) {
        final c = parseCase(t);
        return c.grids.length == 1 && c.grids.first.cols == 5 && !c.liar;
      }

      final pack = casePacks.values.firstWhere(
        (List<String> p) => p.any(small),
      );
      final index = pack.indexWhere(small);
      final c = parseCase(pack[index]);
      final answer = c.solution!;
      for (final (String name, Size size) in <(String, Size)>[
        ('360', const Size(360, 780)),
        ('320', const Size(320, 568)),
      ]) {
        phone(size);
        await show(CaseScreen(pack: pack, index: index));
        await placeAt(c, 0, answer[0]);
        await save('08_case_${name}_placed');
        await tester.tap(find.byTooltip(words.hintButton));
        await tester.pumpAndSettle();
        await save('09_case_${name}_hint');
      }
      phone(const Size(360, 780));
      await show(CaseScreen(pack: pack, index: index));
      final wrong = c.cells
          .map((Cell x) => x.index)
          .firstWhere((int x) => x != answer[1] && c.canOccupy(x));
      await placeAt(c, 1, wrong);
      await save('10_case_misplaced');

      // Solved: the moment the stamp lands, a frame of the burst, the
      // card at rest; then a notice under it.
      await show(CaseScreen(pack: pack, index: index));
      for (var p = 0; p + 1 < c.people.length; p++) {
        await placeAt(c, p, answer[p]);
      }
      final last = find.byKey(
        ValueKey<String>('person-${c.people[c.people.length - 1].id}'),
      );
      await tester.ensureVisible(last);
      await tester.pumpAndSettle();
      await tester.tapAt(tester.getTopLeft(last) + const Offset(30, 30));
      await tester.pumpAndSettle();
      await tapSquare(tester, c, answer[c.people.length - 1]);
      await tester.pump(const Duration(milliseconds: 60));
      await save('11_solved_a_stamp_lands');
      await tester.pump(const Duration(milliseconds: 140));
      await save('12_solved_b_burst');
      await tester.pump(const Duration(milliseconds: 120));
      await save('13_solved_c_burst');
      await tester.pumpAndSettle();
      await save('14_solved_d_rest');
      await tester.tap(find.byTooltip(words.hintButton));
      await tester.pumpAndSettle();
      await save('15_solved_notice');
      expect(tester.takeException(), isNull);
    }
    await tester.pumpWidget(const SizedBox());
    Art.loaded.value = null;
  });
}
