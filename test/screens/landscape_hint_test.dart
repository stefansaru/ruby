// In landscape a hint's sentence and its Next button are seen (campaign
// of 2026-12-08, agent F, findings F01 and F02): the bar of a hint shared
// a third of the screen's height with any notice, as upright, though the
// column beside the grid is the whole height. At 841 by 673 in Italian
// the sentence of a hint about a wrong placement was cut to no line at
// all (only the arrow under it); at 915 by 412 and 882 by 344 the whole
// bar scrolled in 140 and 117 pixels and Next was below its edge. Like the
// solved card (APP-UX-033), the bar may take three quarters of the column.
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/ui_art.dart';

import '../support/fonts.dart';
import '../support/languages.dart';
import '../support/taps.dart';

const List<Size> _sizes = <Size>[
  Size(915, 412),
  Size(780, 360),
  Size(882, 344),
  Size(841, 673),
  Size(1040, 480),
  Size(1280, 800),
];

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

void main() {
  setUp(() => Progress.init(MemoryStore()));
  tearDown(dropTestWordings);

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
        final next = find.byKey(const ValueKey<String>('hint-next'));
        expect(next, findsOneWidget, reason: why);
        final r = tester.getRect(next);
        expect(r.bottom, lessThanOrEqualTo(size.height), reason: '$why $r');
        expect(
          tester
              .hitTestOnBinding(r.center)
              .path
              .any((HitTestEntry e) => e.target == tester.renderObject(next)),
          isTrue,
          reason: '$why: Next can be pressed where it is drawn',
        );
        await tester.tap(next);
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
}
