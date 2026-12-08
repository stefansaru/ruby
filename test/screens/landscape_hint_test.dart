// A hint beside the grid in landscape shows its buttons whole: its count,
// its sentence (scrolling inside the bar when long) and Previous and Next
// stand on the screen at every step, and Next moves on (campaign A,
// 2026-12-08: at 780 by 360 the bar had a third of the screen's height,
// cut its sentence in the middle of a line and hid Next below the cards;
// APP-UX-033).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/fonts.dart';
import '../support/languages.dart';
import '../support/taps.dart';

/// Phones on their side.
const List<Size> _sizes = <Size>[
  Size(914, 411),
  Size(780, 360),
  Size(640, 360),
];

final Finder _next = find.byKey(const ValueKey<String>('hint-next'));
final Finder _previous = find.byKey(const ValueKey<String>('hint-previous'));

void _screen(WidgetTester tester, Size size) {
  tester.view.physicalSize = size * 3;
  tester.view.devicePixelRatio = 3;
  const pad = FakeViewPadding(top: 24 * 3);
  tester.view.padding = pad;
  tester.view.viewPadding = pad;
}

/// [button] lies whole on the screen and a tap on its middle reaches it.
void _seen(WidgetTester tester, Finder button, Size size, String why) {
  expect(button, findsOneWidget, reason: why);
  final rect = tester.getRect(button);
  final screen = Offset.zero & size;
  expect(
    screen.contains(rect.topLeft) && screen.contains(rect.bottomRight),
    isTrue,
    reason: '$why: $rect on $size',
  );
  expect(button.hitTestable(), findsOneWidget, reason: '$why: covered');
}

void main() {
  tearDown(dropTestWordings);

  setUp(() => Progress.init(MemoryStore()));

  for (final language in <Language>[Language.enGb, Language.ro, Language.de]) {
    testWidgets('APP-UX-033 a hint in landscape in ${language.code}: '
        'Previous and Next lie whole on the screen at every step', (
      tester,
    ) async {
      await loadGameFonts(tester);
      addTearDown(tester.view.reset);
      speak(language);
      Progress.language.value = language;
      // The hard case of the campaign whose wrong-square hint was cut,
      // and a Very hard case whose first hint was.
      final cases = <(String, int, bool)>[
        ('hard', 55, true),
        ('huge', 12, false),
      ];
      for (final (tier, index, wrong) in cases) {
        final pack = packsFor(Mode.detective)[tier]!;
        final c = parseCase(pack[index]);
        for (final size in _sizes) {
          final why = '${language.code} $tier $index $size';
          _screen(tester, size);
          await tester.pumpWidget(
            MaterialApp(
              key: UniqueKey(),
              home: CaseScreen(pack: pack, index: index),
            ),
          );
          await tester.pumpAndSettle();
          if (wrong) {
            // The first speaker on a square in neither the row nor the
            // column of their own.
            final p = c.people.indexWhere((Person x) => !x.isSilent);
            final right = c.cells[c.solution![p]];
            final square = c.cells.firstWhere(
              (Cell x) =>
                  x.index != right.index &&
                  c.canOccupy(x.index) &&
                  x.row != right.row &&
                  x.col != right.col,
            );
            final card = find.byKey(
              ValueKey<String>('person-${c.people[p].id}'),
            );
            await tester.ensureVisible(card);
            await tester.pumpAndSettle();
            await tester.tapAt(tester.getTopLeft(card) + const Offset(12, 12));
            await tester.pump();
            await tapSquare(tester, c, square.index);
            await tester.pumpAndSettle();
            final shown = tester.widget<CaseGrid>(
              find.byKey(const ValueKey<String>('grid-0')),
            );
            expect(shown.session.pos[p], square.index, reason: why);
          }
          await tester.tap(find.byTooltip(words.hintButton));
          await tester.pumpAndSettle();
          var steps = 0;
          while (_next.evaluate().isNotEmpty) {
            _seen(tester, _next, size, '$why step ${steps + 1} Next');
            _seen(tester, _previous, size, '$why step ${steps + 1} Previous');
            await tester.tap(_next);
            await tester.pumpAndSettle();
            steps++;
            expect(steps, lessThan(60), reason: '$why: Next never ends');
          }
          expect(steps, greaterThan(0), reason: '$why: a walk of one step');
          _seen(tester, _previous, size, '$why last step Previous');
        }
      }
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    });
  }
}
