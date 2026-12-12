// In landscape an open hint is read and stepped through (APP-UX-033): the
// bar of a hint shared a third of the screen's height with any notice, as
// upright, though the column beside the grid is the whole height. Four
// agents of the exploratory campaign of 2026-12-08 found it, each on its
// own screens; the one fix is `HintBar.room` (three quarters of the
// column, never under 300 pixels, the whole bar scrolling below 260), and
// their cases are kept here together:
// - F (F01, F02): at 841 by 673 in Italian the sentence of a hint about a
//   wrong placement was cut to no line at all; at 915 by 412 and 882 by
//   344 the whole bar scrolled in 140 and 117 pixels with Next below it.
// - A: at 780 by 360 the sentence was cut in the middle of a line and Next
//   was hidden below the cards (Detective, en-GB, ro, de).
// - C (F01): on a phablet on its side (1040 by 480) the hint had 163
//   pixels, and Next lay under the statements (Christmas, pl, pt-PT).
// - B (F01, 882 by 344 and 780 by 360): in `hint_bar_test.dart`.
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/saved_boards.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/ui_art.dart';

import '../support/fonts.dart';
import '../support/languages.dart';
import '../support/taps.dart';

/// The landscape screens of the campaign: phones on their side, a
/// foldable folded and open, a phablet and a tablet. Not 640 by 360: there
/// a hint that shares the column with a notice scrolls as a whole and
/// shows a few pixels of its sentence (its buttons are seen, A's cases
/// below); the owner decides (REPORT of the campaign, 2026-12-09).
const List<Size> _sizes = <Size>[
  Size(915, 412),
  Size(914, 411),
  Size(780, 360),
  Size(882, 344),
  Size(841, 673),
  Size(1040, 480),
  Size(1280, 800),
];

final Finder _next = find.byKey(const ValueKey<String>('hint-next'));
final Finder _previous = find.byKey(const ValueKey<String>('hint-previous'));
final Finder _count = find.byKey(const ValueKey<String>('hint-count'));

void _screen(WidgetTester tester, Size size) {
  tester.view.physicalSize = size * 3;
  tester.view.devicePixelRatio = 3;
  const pad = FakeViewPadding(top: 24 * 3);
  tester.view.padding = pad;
  tester.view.viewPadding = pad;
}

Future<void> _open(WidgetTester tester, List<String> pack, int index) async {
  await tester.pumpWidget(
    MaterialApp(
      key: UniqueKey(),
      theme: themeFor(lookFor(Mode.cat, Art.loaded.value)),
      home: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => CaseScreen(pack: pack, index: index),
                ),
              ),
              child: const Text('go'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text('go'));
  await tester.pumpAndSettle();
}

/// How many pixels of the hint's sentence are seen, from its top to the
/// bottom of what holds it on the screen, as a share of the least to be
/// seen: two lines (40 pixels), or the whole sentence when it is shorter.
/// 1 or more: enough is seen.
double _sentenceSeen(WidgetTester tester, Size size) {
  final whole = tester
      .getRect(find.byKey(const ValueKey<String>('hint-text')))
      .height;
  return _seenPixels(tester, size) / (whole < 40 ? whole : 40);
}

double _seenPixels(WidgetTester tester, Size size) {
  final text = find.byKey(const ValueKey<String>('hint-text'));
  final top = tester.getRect(text).top;
  var bottom = size.height;
  for (final e
      in find
          .ancestor(of: text, matching: find.byType(Scrollable))
          .evaluate()) {
    final r = tester.getRect(find.byWidget(e.widget));
    if (r.bottom < bottom) bottom = r.bottom;
  }
  final own = tester.getRect(text).bottom;
  return (own < bottom ? own : bottom) - top;
}

/// [button] lies whole on the screen and a tap on its middle reaches it.
void _seenWhole(WidgetTester tester, Finder button, Size size, String why) {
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

/// [button] lies whole on the screen and a tap on its top, middle and
/// bottom reaches it.
void _seenTapped(WidgetTester tester, Finder button, String why) {
  expect(tester.takeException(), isNull, reason: why);
  expect(button, findsOneWidget, reason: why);
  final r = tester.getRect(button);
  final box = tester.renderObject(button);
  for (final at in <Offset>[
    r.topCenter + const Offset(0, 3),
    r.center,
    r.bottomCenter - const Offset(0, 3),
  ]) {
    expect(
      tester.hitTestOnBinding(at).path.any((HitTestEntry e) => e.target == box),
      isTrue,
      reason: '$why: the button is covered or cut at $at ($r)',
    );
  }
}

/// The case among the first twenty of [pack] whose first hint, from an
/// empty board, has the most steps.
int _longestHint(List<String> pack) {
  var best = 0;
  var most = -1;
  for (var i = 0; i < pack.length && i < 20; i++) {
    final c = parseCase(pack[i]);
    final hint = CaseSession(c).hint()!;
    final n = hintWalk(
      c,
      List<int>.filled(c.people.length, -1),
      hint,
    ).steps.length;
    if (n > most) (best, most) = (i, n);
  }
  return best;
}

void main() {
  setUp(() => Progress.init(MemoryStore()));
  tearDown(dropTestWordings);

  // Campaign F: Cats, a wrong placement in a Very hard case.
  for (final language in <Language>[Language.it, Language.de]) {
    testWidgets('APP-UX-033 APP-GAM-006 in landscape the hint about a wrong '
        'placement shows two lines of its sentence and its Next button, '
        'on every landscape screen, ${language.code}', (tester) async {
      await loadGameFonts(tester);
      addTearDown(tester.view.reset);
      await tester.runAsync(Art.load);
      addTearDown(() => Art.loaded.value = null);
      speak(language);
      Progress.language.value = language;
      Progress.setMode(Mode.cat);
      final pack = packsFor(Mode.cat)['huge']!;
      final index = pack.indexWhere(
        (String s) => readHeader(s).id == 'cat-huge-068',
      );
      final c = parseCase(pack[index]);
      for (final size in _sizes) {
        _screen(tester, size);
        final why = '${language.code} ${size.width}x${size.height}';
        await _open(tester, pack, index);
        final session = tester
            .widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')))
            .session;
        // The first person on the first square they may stand on that is
        // not theirs: the hint is about a wrong placement, nine steps.
        final p = c.people.indexWhere((Person x) => !x.isSilent);
        final at = c.cells
            .map((Cell x) => x.index)
            .firstWhere((int x) => x != c.solution![p] && c.canOccupy(x));
        session.select(p);
        await tapSquare(tester, c, at);
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip(words.hintButton));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: why);
        expect(
          _sentenceSeen(tester, size),
          greaterThanOrEqualTo(1),
          reason: '$why: two lines of the sentence are seen',
        );
        expect(_next, findsOneWidget, reason: why);
        final r = tester.getRect(_next);
        expect(r.bottom, lessThanOrEqualTo(size.height), reason: '$why $r');
        expect(
          tester
              .hitTestOnBinding(r.center)
              .path
              .any((HitTestEntry e) => e.target == tester.renderObject(_next)),
          isTrue,
          reason: '$why: Next can be pressed where it is drawn',
        );
        await tester.tap(_next);
        await tester.pumpAndSettle();
        expect(
          _sentenceSeen(tester, size),
          greaterThanOrEqualTo(1),
          reason: '$why: step 2 too',
        );
      }
      await tester.pumpWidget(const SizedBox());
    });
  }

  // Campaign A: Detective, every step of a hint from a wrong piece and
  // from the empty board, on three phones on their side.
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
      // and a Very hard case whose first hint was (Very hard 12, the
      // Museum, since 2026-12-12: Very hard 13, a station made again
      // that day, has a first hint of one sentence).
      final cases = <(String, int, bool)>[
        ('hard', 55, true),
        ('huge', 11, false),
      ];
      for (final (tier, index, wrong) in cases) {
        final pack = packsFor(Mode.detective)[tier]!;
        final c = parseCase(pack[index]);
        for (final size in const <Size>[
          Size(914, 411),
          Size(780, 360),
          Size(640, 360),
        ]) {
          final why = '${language.code} $tier $index $size';
          _screen(tester, size);
          // The same case from an empty board each time (APP-GAM-012).
          SavedBoards.init(MemoryStore());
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
            _seenWhole(tester, _next, size, '$why step ${steps + 1} Next');
            _seenWhole(
              tester,
              _previous,
              size,
              '$why step ${steps + 1} Previous',
            );
            await tester.tap(_next);
            await tester.pumpAndSettle();
            steps++;
            expect(steps, lessThan(60), reason: '$why: Next never ends');
          }
          expect(steps, greaterThan(0), reason: '$why: a walk of one step');
          _seenWhole(tester, _previous, size, '$why last step Previous');
        }
      }
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    });
  }

  // Campaign C: Christmas, the longest first hint of the Hard pack, every
  // step, on a phablet and two phones on their side.
  for (final language in <Language>[Language.pl, Language.ptPt]) {
    testWidgets('APP-UX-033 in landscape in ${language.code} every step of a '
        'long hint shows Next whole, and Next moves on', (tester) async {
      await loadGameFonts(tester);
      addTearDown(tester.view.reset);
      await tester.runAsync(Art.load);
      addTearDown(() => Art.loaded.value = null);
      speak(language);
      Progress.language.value = language;
      Progress.setMode(Mode.christmas);
      final pack = christmasPacks['expert']!;
      final index = _longestHint(pack);
      for (final size in const <Size>[
        Size(1040, 480),
        Size(914, 411),
        Size(780, 360),
      ]) {
        tester.view.physicalSize = size * 3;
        tester.view.devicePixelRatio = 3;
        await tester.pumpWidget(
          MaterialApp(
            key: UniqueKey(),
            theme: themeFor(),
            home: CaseScreen(pack: pack, index: index),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip(words.hintButton));
        await tester.pumpAndSettle();
        var steps = 0;
        while (_next.evaluate().isNotEmpty && steps < 30) {
          final why =
              '${size.width.round()}x${size.height.round()} '
              'step ${steps + 1}';
          _seenTapped(tester, _next, why);
          final before = tester.widget<Text>(_count).data;
          await tester.tap(_next);
          await tester.pumpAndSettle();
          expect(tester.widget<Text>(_count).data, isNot(before), reason: why);
          steps++;
        }
        expect(steps, greaterThan(2), reason: 'a hint of several steps');
      }
    });
  }
}
