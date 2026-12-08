// The buttons of an open hint are always seen in landscape: on a phone on
// its side the hint had a third of the height (163 pixels of 480), so its
// bar scrolled as a whole and Next lay under the statements below it,
// half drawn or not at all (exploratory campaign C, 2026-12-08, F01). In
// landscape the column of statements stands beside the grids, so the hint
// takes more of it, and its sentence scrolls inside it while its buttons
// stay where the thumb is (APP-UX-033).
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';

import '../support/fonts.dart';
import '../support/languages.dart';

final Finder _next = find.byKey(const ValueKey<String>('hint-next'));
final Finder _count = find.byKey(const ValueKey<String>('hint-count'));

/// Phones on their side, among them the phablet of the campaign.
const List<Size> _sizes = <Size>[
  Size(1040, 480),
  Size(914, 411),
  Size(780, 360),
];

/// [button] lies whole on the screen and a tap on its top, middle and
/// bottom reaches it.
void _seen(WidgetTester tester, Finder button, String why) {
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
      for (final size in _sizes) {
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
          _seen(tester, _next, why);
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
