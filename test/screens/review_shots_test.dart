// The pictures of the translation review prompts (owner, 2026-12-04;
// docs/features/Translation.md, "The review prompts"): the English set the
// context primer names, and three or four pictures of each reviewed
// language, at the narrowest phone the game supports (360 x 780 dp at 3x),
// in the game's fonts and art. Written only when RUBY_REVIEW_SHOTS names a
// folder, so the suite stays fast and writes nothing:
//
//   RUBY_REVIEW_SHOTS=output/prompts/all_translation_review_prompts/images \
//       flutter test test/screens/review_shots_test.dart
//
// writes images/01_main_page.png ... (lib/services/review_prompts.dart,
// `primerShots`) and images/<code>/01_main_page.png ... (`languageShots`).
// The file names come from the same lists the prompts print.
//
// Not shown as on a phone: the flags (the stand-in font has no emoji).
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/lessons/lessons.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/review_prompts.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/term_picture.dart';

import '../support/fonts.dart';
import '../support/languages.dart';
import '../support/lesson_play.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

/// The first case with one grid whose first hint has at least five
/// steps, so that the picture of the hint shows its count and its buttons
/// (as test/screens/narrow_test.dart picks one).
String _caseWithALongHint() {
  for (final pack in casePacks.values) {
    for (final text in pack) {
      final c = parseCase(text);
      if (c.grids.length != 1 || c.grids.first.cols > 6 || c.liar) continue;
      final s = CaseSession(c);
      if (hintWalk(c, s.pos, s.hint()!).steps.length >= 5) return text;
    }
  }
  return casePacks['easy']!.first;
}

void main() {
  tearDown(dropTestWordings);

  final root = Platform.environment['RUBY_REVIEW_SHOTS'];

  for (final language in <Language>[Language.enGb, ...reviewedLanguages]) {
    final primer = language == Language.enGb;
    testWidgets('the review pictures of ${language.code}, when '
        'RUBY_REVIEW_SHOTS is set', (WidgetTester tester) async {
      if (root == null) return;
      final dir = primer ? root : '$root/${language.code}';
      final names = <String>[
        for (final (String name, String _)
            in primer ? primerShots : languageShots)
          name,
      ];
      await tester.runAsync(Art.load);
      await loadGameFonts(tester);
      tester.view.physicalSize = const Size(1080, 2340);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      Progress.init(MemoryStore());
      speak(language);
      Progress.language.value = language;

      final written = <String>[];
      Future<void> save(String name) async {
        expect(names, contains(name));
        await tester.runAsync(() async {
          final boundary =
              _boundary.currentContext!.findRenderObject()!
                  as RenderRepaintBoundary;
          final image = await boundary.toImage();
          final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
          File('$dir/$name')
            ..createSync(recursive: true)
            ..writeAsBytesSync(bytes!.buffer.asUint8List());
        });
        written.add(name);
      }

      Future<void> show(Widget home, String key) async {
        await tester.pumpWidget(
          RepaintBoundary(
            key: _boundary,
            child: MaterialApp(
              key: ValueKey<String>(key),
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
        await tester.tap(
          find.byKey(ValueKey<String>('person-${c.people[p].id}')),
          warnIfMissed: false,
        );
        await tester.pump();
        await tapSquare(tester, c, cell);
        await tester.pumpAndSettle();
      }

      // The main page.
      await show(const HomeScreen(), 'home');
      await save('01_main_page.png');

      // The case list and its menu.
      await show(ModeListScreen(mode: Progress.mode.value), 'list');
      if (primer) await save('02_case_list.png');
      await tester.tap(find.byType(AppMenu));
      await tester.pumpAndSettle();
      await save(primer ? '07_menu.png' : '04_menu.png');
      await tester.tapAt(const Offset(5, 5));
      await tester.pumpAndSettle();

      // A case, its hint, and solved.
      final text = _caseWithALongHint();
      await show(CaseScreen(pack: <String>[text, text], index: 0), 'case');
      await save(primer ? '03_case_screen.png' : '02_case_screen.png');
      await tester.tap(find.byTooltip(words.hintButton));
      await tester.pumpAndSettle();
      await save(primer ? '04_hint_panel.png' : '03_hint_panel.png');
      if (primer) {
        // Solved: the first easy case, every piece on its square.
        final easy = casePacks['easy']!.first;
        final e = parseCase(easy);
        await show(CaseScreen(pack: <String>[easy, easy], index: 0), 'solved');
        final answer = e.solution!;
        for (var p = 0; p < e.people.length; p++) {
          await placeAt(e, p, answer[p]);
        }
        await save('09_solved_card.png');

        // The glossary: its words, and the cards of the objects.
        await show(const GlossaryScreen(), 'glossary');
        await save('06_glossary.png');
        final list = tester.state<ScrollableState>(
          find.byType(Scrollable).first,
        );
        list.position.jumpTo(list.position.maxScrollExtent);
        await tester.pumpAndSettle();
        await save('05_object_card.png');

        // A lesson, a few steps in.
        await show(CaseScreen.lesson(lessons: lessons, index: 0), 'lesson');
        for (var i = 0; i < 2; i++) {
          final next = find.byKey(const ValueKey<String>('walkthrough-next'));
          if (next.evaluate().isEmpty ||
              walkthroughOf(tester)?.onNext == null) {
            break;
          }
          await tester.tap(next);
          await tester.pumpAndSettle();
        }
        await save('08_lesson.png');
      }
      expect(tester.takeException(), isNull);
      expect(written.toSet(), names.toSet());
      stdout.writeln('wrote ${written.length} pictures to $dir');
    });
  }
}
