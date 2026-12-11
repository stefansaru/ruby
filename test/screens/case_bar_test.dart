// The case bar of 2026-12-04 (owner): no title in it; the title shows under
// it for a few seconds when the case opens and when the bar's top is
// tapped (APP-UX-022); the X button draws a stand-in, on and off told apart,
// until its icons are drawn (APP-UX-012, TODO 236).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/lessons.dart';
import 'package:ruby/screens/case_bar.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/book_cases.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';

import '../support/taps.dart';

final Finder _toast = find.byKey(const ValueKey<String>('title-toast'));

void main() {
  setUp(() => Progress.init(MemoryStore()));

  testWidgets('APP-UX-022 the title does not show as the case opens (owner, '
      '2026-12-04: "Only on tap"); a tap on the bar that is not a button '
      'shows it under the bar for a few seconds; a tap on a button does not '
      '(owner, 2026-12-04: "Tap the place art")', (tester) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final text = casePacks['tutorial']!.first;
    final c = parseCase(text);
    // Since 2026-12-05 the case's number and level, never its title
    // (owner: "please remove the level titles"; APP-UX-025).
    final title = words.caseLine(1, Tier.tutorial);
    expect(title, 'Case 1 · Very easy');
    await tester.pumpWidget(
      MaterialApp(home: CaseScreen(pack: <String>[text], index: 0)),
    );
    await tester.pump();
    expect(showTitleOnOpen, isFalse);
    expect(_toast, findsNothing);
    final bar = tester.getRect(find.byType(AppBar));

    // A tap on a button: no title.
    await tester.tap(find.byTooltip(words.hintButton));
    await tester.pumpAndSettle();
    expect(_toast, findsNothing);
    // A tap between two buttons, and one on the bar's top (the mode's top
    // until the place tops are drawn): the title.
    final restart = tester.getRect(
      find.ancestor(
        of: find.byTooltip(words.restartButton),
        matching: find.byType(IconButton),
      ),
    );
    final x = tester.getRect(xButton);
    await tester.tapAt(Offset((restart.right + x.left) / 2, x.center.dy));
    await tester.pump();
    expect(_toast, findsOneWidget);
    expect(
      find.descendant(of: _toast, matching: find.text(title)),
      findsOneWidget,
    );
    expect(find.text(words.caseTitle(c.id, c.title)), findsNothing);
    // Under the bar, not in it.
    expect(tester.getRect(_toast).top, greaterThanOrEqualTo(bar.bottom));
    await tester.pump(titleToastFor + const Duration(milliseconds: 100));
    expect(_toast, findsNothing);
    final top = tester.getRect(
      find.byKey(const ValueKey<String>('case-bar-top')),
    );
    await tester.tapAt(Offset(top.center.dx, top.top + 2));
    await tester.pump();
    expect(_toast, findsOneWidget);
    // It takes no touch: the grid under it still does.
    expect(
      tester
          .widget<IgnorePointer>(
            find
                .ancestor(of: _toast, matching: find.byType(IgnorePointer))
                .first,
          )
          .ignoring,
      isTrue,
    );
    await tester.pump(titleToastFor + const Duration(milliseconds: 100));
    expect(tester.takeException(), isNull);
  });

  test('APP-UX-022 APP-UX-025 the bar says "Case 12 · Easy" where the title '
      'was (owner, 2026-12-05); a case made on request its level alone; a '
      'lesson its own title', () {
    final easy = parseCase(casePacks['easy']![11]);
    expect(caseBarLine(easy, 11, lesson: false), 'Case 12 · Easy');
    // A case of no list whose id names a level: its index and that level.
    final cat = parseCase(casePacks['huge']!.first)
        .copyWith(id: 'test-huge-041');
    expect(caseBarLine(cat, 40, lesson: false), 'Case 41 · Very hard');
    final made = easy.copyWith(id: '${randomIdPrefix}christmas-hard-77');
    expect(caseBarLine(made, 0, lesson: false), 'Hard');
    final lesson = parseCase(lessons.first.text);
    expect(
      caseBarLine(lesson, 0, lesson: true),
      words.caseTitle(lesson.id, lesson.title),
    );
    expect(tierInId('lesson-03'), isNull);
    expect(tierInId('christmas-tutorial-002'), Tier.tutorial);
    // An id without a level says "Case 1", never the title (owner,
    // 2026-12-11; APP-UX-039; until then it fell back to the title).
    expect(caseBarLine(easy.copyWith(id: 'odd-1'), 0, lesson: false), 'Case 1');
  });

  test('APP-UX-039 a case is named by its number in its level list and '
      'the level, found by its id however it was opened, and a book case '
      'says its app code under it (owner, 2026-12-11: "remove these titles, '
      'and just use the Case number and the difficulty level and the App '
      'Code")', () {
    // A book case of a level list (GEN-085): its id names no level.
    final pack = casePacks['easy']!;
    final i = pack.indexWhere((String t) => BookCases.ofText(t) != null);
    expect(i, greaterThanOrEqualTo(0));
    final book = BookCases.ofText(pack[i])!;
    final c = parseCase(pack[i]);
    expect(tierInId(c.id), isNull);
    final name = 'Case ${i + 1} · Easy';
    expect(caseName(c, i, lesson: false), name);
    // Opened by its code, alone in a pack of one: the same name.
    expect(caseName(c, 0, lesson: false), name);
    expect(casePlace(c.id), (number: i + 1, tier: Tier.easy));
    final code = '${book.code.substring(0, 3)}-${book.code.substring(3)}';
    expect(
      caseBarLine(c, 0, lesson: false, code: book.code),
      '$name\nApp code $code',
    );
    expect(caseBarLine(c, 0, lesson: false), isNot(contains(c.title)));
    // The Cats and Christmas lists too.
    for (final mode in <Mode>[Mode.cat, Mode.christmas]) {
      final hard = packsFor(mode)['hard']!;
      expect(
        caseName(parseCase(hard[6]), 0, lesson: false),
        'Case 7 · ${words.tierLabel(Tier.hard)}',
      );
    }
  });

  testWidgets('APP-UX-022 a lesson does not show the title as it opens: its '
      'strip is under the bar', (tester) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(home: CaseScreen.lesson(lessons: lessons, index: 0)),
    );
    await tester.pump();
    expect(_toast, findsNothing);
    await tester.pumpAndSettle();
  });

  testWidgets('APP-UX-012 APP-GAM-017 until its icons are drawn the X button '
      'draws a stand-in, off and on told apart', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Row(
            children: <Widget>[
              XModeButton(on: false, wobbles: 0, onPressed: () {}),
              XModeButton(on: true, wobbles: 0, onPressed: () {}),
              const XModeButton(on: false, wobbles: 0, onPressed: null),
            ],
          ),
        ),
      ),
    );
    expect(
      find.byKey(const ValueKey<String>('x-mode-stand-in-off')),
      findsNWidgets(2),
    );
    expect(
      find.byKey(const ValueKey<String>('x-mode-stand-in-on')),
      findsOneWidget,
    );
    final buttons = tester.widgetList<IconButton>(xButton).toList();
    expect(buttons.map((IconButton b) => b.isSelected), <bool>[
      false,
      true,
      false,
    ]);
    expect(buttons.last.onPressed, isNull);
    expect(XModeButtonState.angleAt(0), 0);
    expect(XModeButtonState.angleAt(1), 0);
    expect(XModeButtonState.angleAt(0.125).abs(), greaterThan(0.1));
  });
}
