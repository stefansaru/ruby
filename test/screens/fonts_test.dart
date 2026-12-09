// The fonts are fixed, and bold is a face, not a weight (APP-UX-009).
//
// Walks the main screens with the app's own theme and looks at every piece
// of text on them: each must be set in one of the four faces of the game,
// and none may carry a bold weight (neither pixel face has one, so the
// engine would smear a bold on). A flag is an emoji and comes from the
// device: it is exempt.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/lessons.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/solved_card.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/theme/faces.dart';
import 'package:ruby/widgets/term_picture.dart';

import '../support/doors.dart';
import '../support/taps.dart';

bool _isFlag(String text) =>
    text.isNotEmpty &&
    text.runes.every((int r) => r >= 0x1F1E6 && r <= 0x1F1FF);

/// Every run of text on screen with the style it is drawn in, and how
/// many were looked at.
int _check(WidgetTester tester, String where) {
  var seen = 0;
  for (final element in find.byType(RichText).evaluate()) {
    final widget = element.widget as RichText;
    widget.text.visitChildren((InlineSpan span) {
      if (span is! TextSpan) return true;
      final text = span.text;
      if (text == null || text.trim().isEmpty || _isFlag(text)) return true;
      // The style a span is drawn in: its own, on top of its parents'.
      var style = const TextStyle();
      final chain = <TextSpan>[];
      void climb(InlineSpan at, List<TextSpan> path) {
        if (at is! TextSpan) return;
        final here = <TextSpan>[...path, at];
        if (identical(at, span)) chain.addAll(here);
        for (final child in at.children ?? const <InlineSpan>[]) {
          climb(child, here);
        }
      }

      climb(widget.text, const <TextSpan>[]);
      for (final part in chain) {
        style = style.merge(part.style);
      }
      seen++;
      final shown = text.length > 30 ? text.substring(0, 30) : text;
      // An icon is a glyph of the icon font.
      if (style.fontFamily == 'MaterialIcons') return true;
      expect(
        gameFaces.contains(style.fontFamily),
        isTrue,
        reason: '$where: "$shown" is set in ${style.fontFamily}',
      );
      expect(
        (style.fontWeight ?? FontWeight.normal).value,
        lessThanOrEqualTo(FontWeight.normal.value),
        reason: '$where: "$shown" has weight ${style.fontWeight}',
      );
      expect(
        style.fontStyle,
        isNot(FontStyle.italic),
        reason: '$where: $shown',
      );
      return true;
    });
  }
  return seen;
}

void main() {
  setUp(() => Progress.init(MemoryStore()));

  testWidgets('APP-UX-009 every text of the main screens is set in one of '
      'the four faces, and none is bold by weight or slanted', (tester) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    var seen = 0;
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    await openDoor(tester, Progress.mode.value);
    seen += _check(tester, 'a list of cases');
    // The list opens on Easy (owner, 2026-12-03; APP-UX-017).
    await tester.ensureVisible(find.text('Tutorial'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tutorial'));
    await tester.pumpAndSettle();
    seen += _check(tester, 'the list of lessons');

    // The menu, the list of languages, the glossary.
    await tester.tap(find.byType(AppMenu));
    await tester.pumpAndSettle();
    seen += _check(tester, 'the menu');
    await tester.tap(find.text(words.languageLabel), warnIfMissed: false);
    await tester.pumpAndSettle();
    seen += _check(tester, 'the languages');
    // By its key: drawn on the art's card it is a Dialog, not a
    // SimpleDialog (APP-UX-012).
    Navigator.of(
      tester.element(find.byKey(const ValueKey<String>('languages'))),
    ).pop();
    await tester.pumpAndSettle();
    await tester.tap(find.byType(AppMenu));
    await tester.pumpAndSettle();
    await tester.tap(find.text(words.glossaryLabel), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.byType(GlossaryScreen), findsOneWidget);
    seen += _check(tester, 'the glossary');
    tester.state<NavigatorState>(find.byType(Navigator).first).pop();
    await tester.pumpAndSettle();

    // A lesson with its walkthrough card.
    await tester.tap(
      find.byKey(ValueKey<String>(parseCase(lessons.first.text).id)),
    );
    await tester.pumpAndSettle();
    seen += _check(tester, 'a lesson');
    tester.state<NavigatorState>(find.byType(Navigator).first).pop();
    await tester.pumpAndSettle();

    // A list of cases.
    await tester.tap(find.byType(Tab).at(1), warnIfMissed: false);
    await tester.pumpAndSettle();
    seen += _check(tester, 'a list of cases');

    // A case with a rule of its own and statements about everyone: its
    // cards, a wrong placement, the hint's bar, the card of a term, the
    // solved card.
    final pack = casePacks.values
        .expand((List<String> p) => p)
        .where((String t) => t.contains('\nrule '))
        .take(1)
        .toList();
    final c = parseCase(pack.single);
    await tester.pumpWidget(
      MaterialApp(
        theme: themeFor(),
        home: CaseScreen(pack: pack, index: 0),
      ),
    );
    await tester.pumpAndSettle();
    seen += _check(tester, 'a case');
    final answer = c.solution!;
    final wrong = c.cells
        .map((Cell x) => x.index)
        .firstWhere((int x) => c.canOccupy(x) && !answer.contains(x));
    await tapSquare(tester, c, wrong);
    await tester.pumpAndSettle();
    seen += _check(tester, 'a case with a wrong placement');
    await tester.tap(find.byTooltip(words.hintButton));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey<String>('hint-bar')), findsOneWidget);
    seen += _check(tester, 'the hint');
    await tester.tap(find.byKey(const ValueKey<String>('hint-close')));
    await tester.pumpAndSettle();
    showTerm(
      tester.element(find.byType(CaseScreen)),
      'beside',
      Mode.detective,
    ).ignore();
    await tester.pumpAndSettle();
    seen += _check(tester, 'the card of a term');
    Navigator.of(tester.element(find.byType(CaseScreen))).pop();
    await tester.pumpAndSettle();
    await tapSquare(tester, c, wrong);
    await tester.pumpAndSettle();
    for (var p = 0; p < c.people.length; p++) {
      final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
      await tester.ensureVisible(card);
      await tester.pumpAndSettle();
      await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
      await tester.pumpAndSettle();
      await tapSquare(tester, c, answer[p]);
      await tester.pumpAndSettle();
    }
    expect(find.byType(SolvedCard), findsOneWidget);
    seen += _check(tester, 'a solved case');
    // The walk did look at text, and a good deal of it.
    expect(seen, greaterThan(150));
    expect(tester.takeException(), isNull);
  });

  test('APP-UX-009 no widget of the game asks for a weight or a slant: '
      'bold is made in one place', () {
    // The check above sees what is on the screens it visits; this one
    // reads the source for what it may not have reached.
    // (`FontWeight.normal` is what the one place sets.)
    final weight = RegExp(r'FontWeight\.(?!normal\b)\w+|FontStyle\.italic');
    final family = RegExp(r'''fontFamily:\s*['"]''');
    var files = 0;
    for (final file in Directory('lib').listSync(recursive: true)) {
      if (file is! File || !file.path.endsWith('.dart')) continue;
      files++;
      final lines = file.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        final line = lines[i];
        if (line.trimLeft().startsWith('//')) continue;
        expect(
          weight.hasMatch(line),
          isFalse,
          reason: '${file.path}:${i + 1}: $line',
        );
        // A face is named by its constant of lib/theme/faces.dart.
        expect(
          family.hasMatch(line),
          isFalse,
          reason: '${file.path}:${i + 1}: $line',
        );
      }
    }
    expect(files, greaterThan(40));
  });
}
