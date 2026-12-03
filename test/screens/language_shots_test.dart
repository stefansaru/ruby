// Pictures of the app in one language, for whoever writes or reviews it:
// written only when RUBY_SHOTS names a folder. The language is the one
// RUBY_LANG names ("fr", "pt-BR"; offered or not), English (UK) without.
//
//   RUBY_SHOTS=output/shots RUBY_LANG=fr \
//       flutter test test/screens/language_shots_test.dart
//
// writes output/shots/fr/01_list.png ... : the case list, the menu, the
// list of languages, a lesson step, a case, a case with two grids, a
// misplaced card, the hint page, the glossary, the card of an object, a
// solved case, and the same for Christmas. Look for: a name cut short on
// an area's tab or on an object's tile, a button or a tab too narrow for
// its word, a line that wraps badly.
//
// Not shown as on a phone: the flags. The font of these pictures (Arial,
// standing in for Roboto) has no emoji, so a flag is an empty box here; on
// Android and iOS it is drawn.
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

  testWidgets('pictures of the app in one language, when RUBY_SHOTS is set', (
    WidgetTester tester,
  ) async {
    final root = Platform.environment['RUBY_SHOTS'];
    if (root == null) return;
    final language = languageUnderWay ?? Language.enGb;
    final dir = '$root/${language.code}';
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    Progress.init(MemoryStore());
    speak(language);
    Progress.language.value = language;

    var number = 0;
    Future<void> save(String name) async {
      number++;
      await tester.runAsync(() async {
        final boundary =
            _boundary.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        final image = await boundary.toImage();
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        File('$dir/${'$number'.padLeft(2, '0')}_$name.png')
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

    /// A case: as opened, with a wrong placement, its hint, solved.
    Future<void> shootCase(String name, String text) async {
      final c = parseCase(text);
      await show(CaseScreen(pack: <String>[text, text], index: 0), name);
      await save(name);
      final answer = c.solution!;
      final wrong = c.cells
          .map((Cell x) => x.index)
          .firstWhere((int x) => x != answer[0] && c.canOccupy(x));
      await placeAt(c, 0, wrong);
      await save('${name}_misplaced');
      await placeAt(c, 0, wrong);
      await tester.tap(find.byTooltip(words.hintButton));
      await tester.pumpAndSettle();
      await save('${name}_hint');
      // The hint is told on the grid: every step of it, then closed.
      final next = find.byKey(const ValueKey<String>('hint-next'));
      for (var i = 2; i < 12 && next.evaluate().isNotEmpty; i++) {
        await tester.tap(next);
        await tester.pumpAndSettle();
        await save('${name}_hint_$i');
      }
      await tester.tap(find.byKey(const ValueKey<String>('hint-close')));
      await tester.pumpAndSettle();
      for (var p = 0; p < c.people.length; p++) {
        await placeAt(c, p, answer[p]);
      }
      await save('${name}_solved');
    }

    // The list, each tab, and the menu.
    await show(ModeListScreen(mode: Progress.mode.value), 'home');
    await save('list_lessons');
    final tabs = find.byType(Tab);
    await tester.tap(tabs.at(1), warnIfMissed: false);
    await tester.pumpAndSettle();
    await save('list_cases');
    await tester.tap(tabs.last, warnIfMissed: false);
    await tester.pumpAndSettle();
    await save('list_last_tab');
    await tester.tap(find.byType(AppMenu));
    await tester.pumpAndSettle();
    await save('menu');
    await tester.tap(find.text(words.languageLabel));
    await tester.pumpAndSettle();
    await save('languages');
    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();

    // The glossary: its top, its middle, and the cards of the objects.
    await show(const GlossaryScreen(), 'glossary');
    await save('glossary_top');
    final list = tester.state<ScrollableState>(find.byType(Scrollable).first);
    list.position.jumpTo(list.position.maxScrollExtent * 0.4);
    await tester.pumpAndSettle();
    await save('glossary_middle');
    list.position.jumpTo(list.position.maxScrollExtent);
    await tester.pumpAndSettle();
    await save('glossary_objects');

    // A lesson: its first step, a step that waits for a move.
    await show(CaseScreen.lesson(lessons: lessons, index: 0), 'lesson');
    await save('lesson_step_1');
    for (var i = 0; i < 4; i++) {
      final next = find.byKey(const ValueKey<String>('walkthrough-next'));
      if (next.evaluate().isEmpty || walkthroughOf(tester)?.onNext == null) {
        break;
      }
      await tester.tap(next);
      await tester.pumpAndSettle();
    }
    await save('lesson_step_5');

    // Cases: an easy one, one with two grids, one with a rule of its own,
    // a large one (the narrowest tabs), and one from Christmas.
    final everyday = <String>[for (final p in casePacks.values) ...p];
    await shootCase('case', casePacks['easy']!.first);
    final two = everyday.where((String t) => readHeader(t).sizes.length > 1);
    if (two.isNotEmpty) await shootCase('case_two_grids', two.first);
    final ruled = everyday.where((String t) => t.contains('\nrule '));
    if (ruled.isNotEmpty) await shootCase('case_with_a_rule', ruled.first);
    await show(
      CaseScreen(pack: <String>[casePacks.values.last.first], index: 0),
      'large',
    );
    await save('case_large');
    // The longest title of the packs as this language says it, in the bar
    // of its case: on two lines, or smaller, never cut (2026-12-01).
    final longest = <String>[...everyday, ...christmasPackCases].reduce((
      String a,
      String b,
    ) {
      String said(String t) {
        final head = readHeader(t);
        return words.caseTitle(head.id, head.title);
      }

      return said(b).length > said(a).length ? b : a;
    });
    await show(CaseScreen(pack: <String>[longest], index: 0), 'longest-title');
    await save('case_longest_title');
    Progress.setMode(Mode.christmas);
    await show(ModeListScreen(mode: Progress.mode.value), 'christmas-home');
    await save('christmas_list');
    await shootCase('christmas_case', christmasPacks['normal']!.first);
    Progress.setMode(Mode.detective);
    expect(tester.takeException(), isNull);
    stdout.writeln('wrote $number pictures to $dir');
  });
}
