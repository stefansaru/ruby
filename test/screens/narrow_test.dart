// Long words on a narrow phone (APP-L10N-002, 2026-12-01): in every
// language the game offers, drawn in the game's own fonts,
//
// - the walkthrough card and the bar of a hint keep their buttons inside
//   the card at 320 points of width (they wrap, or scale down), and
// - the longest title of the packs can be read whole in the bar of its
//   case at 360 points, with the buttons of the bar where they were.
//
// Before, translators shortened words to make them fit ("Fim" for "Last
// step") and every long title was cut with "…".
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_bar.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/walkthrough.dart';

import '../support/fonts.dart';
import '../support/languages.dart';

void _phone(WidgetTester tester, double width, double height) {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

/// A small everyday case whose first hint is long enough for the "Last
/// step" button (more than three steps to come).
(List<String>, int) _longHint() {
  for (final pack in casePacks.values) {
    for (var i = 0; i < pack.length; i++) {
      final c = parseCase(pack[i]);
      if (c.grids.length != 1 || c.grids.first.cols > 6 || c.liar) continue;
      final s = CaseSession(c);
      if (hintWalk(c, s.pos, s.hint()!).steps.length >= 5) return (pack, i);
    }
  }
  throw StateError('no case with a long first hint');
}

void main() {
  setUp(() => Progress.init(MemoryStore()));
  tearDown(dropTestWordings);

  for (final language in languagesToTest()) {
    final code = language.code;

    testWidgets('[$code] the walkthrough strip keeps its buttons inside the '
        'strip on a phone 320 wide', (tester) async {
      await loadGameFonts(tester);
      _phone(tester, 320, 640);
      final w = speak(language);
      Progress.language.value = language;
      for (final (bool waits, bool last) in const <(bool, bool)>[
        (true, false),
        (false, false),
        (false, true),
      ]) {
        await tester.pumpWidget(
          MaterialApp(
            theme: themeFor(),
            home: Scaffold(
              body: WalkthroughStrip(
                title: 'A title',
                text: 'A text of a step.',
                count: '13 / 13',
                last: last,
                onNext: waits ? null : () {},
                onPrevious: () {},
                onClose: () {},
              ),
            ),
          ),
        );
        final where = '$code ${waits ? 'your move' : (last ? 'done' : 'next')}';
        expect(tester.takeException(), isNull, reason: where);
        final card = tester.getRect(
          find.byKey(const ValueKey<String>('walkthrough')),
        );
        for (final label in <String>[
          w.hintPreviousButton,
          '13 / 13',
          if (waits) w.walkYourMove else if (last) w.walkDone else w.walkNext,
        ]) {
          final rect = tester.getRect(find.text(label));
          expect(rect.left, greaterThanOrEqualTo(card.left), reason: where);
          expect(rect.right, lessThanOrEqualTo(card.right), reason: where);
          expect(rect.width, greaterThan(0), reason: where);
        }
      }
    });

    testWidgets('[$code] the bar of a long hint keeps its count and its '
        'buttons inside the card on a phone 320 wide', (tester) async {
      await loadGameFonts(tester);
      _phone(tester, 320, 640);
      final w = speak(language);
      Progress.language.value = language;
      final (pack, index) = _longHint();
      await tester.pumpWidget(
        MaterialApp(
          theme: themeFor(),
          home: CaseScreen(pack: pack, index: index),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: code);
      await tester.tap(find.byTooltip(w.hintButton));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: code);
      final bar = tester.getRect(
        find.byKey(const ValueKey<String>('hint-bar')),
      );
      for (final key in <String>['hint-count', 'hint-last', 'hint-next']) {
        final found = find.byKey(ValueKey<String>(key));
        expect(found, findsOneWidget, reason: '$code $key');
        final rect = tester.getRect(found);
        expect(rect.left, greaterThanOrEqualTo(bar.left), reason: '$code $key');
        expect(rect.right, lessThanOrEqualTo(bar.right), reason: '$code $key');
      }
      expect(find.text(w.hintLastButton), findsOneWidget);
    });

    testWidgets('[$code] APP-UX-022 the longest line of the bar ("Case 100 · '
        'Very hard" and the like; the title until 2026-12-05) is read whole '
        'under the bar of its case on a phone 360 wide, and the buttons of '
        'the bar stay', (
      tester,
    ) async {
      await loadGameFonts(tester);
      _phone(tester, 360, 760);
      final w = speak(language);
      Progress.language.value = language;
      // The three longest lines, as this language says them: the last case
      // of the longest levels' names.
      final titles = <(String, List<String>, int)>[
        for (final MapEntry<String, List<String>>(key: name, value: pack)
            in casePacks.entries)
          if (pack.isNotEmpty)
            (
              w.caseLine(
                pack.length,
                Tier.values.firstWhere((Tier t) => t.name == name),
              ),
              pack,
              pack.length - 1,
            ),
      ]..sort((a, b) => b.$1.length.compareTo(a.$1.length));
      for (final (String title, List<String> pack, int index) in titles.take(
        3,
      )) {
        await tester.pumpWidget(
          MaterialApp(
            theme: themeFor(),
            home: CaseScreen(
              key: ValueKey<String>(title),
              pack: pack,
              index: index,
            ),
          ),
        );
        // Shown under the bar when the bar's top is tapped (APP-UX-022;
        // not as the case opens, owner 2026-12-04: "Only on tap").
        await tester.pump();
        final where = '$code "$title"';
        expect(tester.takeException(), isNull, reason: where);
        final top = tester.getRect(
          find.byKey(const ValueKey<String>('case-bar-top')),
        );
        await tester.tapAt(Offset(top.center.dx, top.top + 2));
        await tester.pump();
        expect(
          find.descendant(of: find.byType(AppBar), matching: find.text(title)),
          findsNothing,
          reason: where,
        );
        final shown = find.descendant(
          of: find.byKey(const ValueKey<String>('title-toast')),
          matching: find.text(title),
        );
        expect(shown, findsOneWidget, reason: where);
        final paragraph = tester.renderObject<RenderParagraph>(
          find.descendant(of: shown, matching: find.byType(RichText)),
        );
        expect(paragraph.didExceedMaxLines, isFalse, reason: where);
        final toast = tester.getRect(shown);
        expect(toast.left, greaterThanOrEqualTo(0), reason: where);
        expect(toast.right, lessThanOrEqualTo(360), reason: where);
        // The buttons of the bar are where they are for a short title.
        final hint = tester.getRect(find.byTooltip(w.hintButton));
        final menu = tester.getRect(find.byTooltip(w.menuLabel));
        expect(menu.right, lessThanOrEqualTo(360));
        expect(hint.width, greaterThanOrEqualTo(40), reason: where);
        await tester.pump(titleToastFor);
        await tester.pumpAndSettle();
      }
    });
  }
}
