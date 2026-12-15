// Problem 97 (owner, 2026-12-05): a tap on the water says the water rule, a tap
// on another square no cat can take says "No cat can go there."; Detective
// and Christmas keep "Nobody was there." (APP-UX-032; "Nobody can stand there." until 2026-12-15). The water takes
// the crosses like any other square since problem 120 (owner, 2026-12-07, "X
// on water too", GEN-070); from problem 97 until then it took none.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lang/base.dart' show WordingBase;
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/theme/palette.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/languages.dart';
import '../support/taps.dart';
import 'cat_notice_shots_test.dart' show firstBlocked, firstWithWater;

Finder get _message => find.byKey(const ValueKey<String>('message'));

String _shown(WidgetTester tester) {
  final rich = tester.widget<RichText>(
    find.descendant(of: _message, matching: find.byType(RichText)).first,
  );
  return rich.text.toPlainText();
}

Future<void> _open(
  WidgetTester tester,
  Mode mode,
  List<String> pack,
  int index,
) async {
  Progress.setMode(mode);
  tester.view.physicalSize = const Size(411, 914) * 2;
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      key: UniqueKey(),
      theme: themeFor(),
      home: CaseScreen(pack: pack, index: index),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => Progress.init(MemoryStore()));
  tearDown(dropTestWordings);

  test('APP-UX-032 GEN-070 the words: approved in English and Romanian, '
      'drafted in every other language, the water rule the rule line', () {
    expect(wordings[Language.enGb]!.noticeNoCat, 'No cat can go there.');
    expect(
      wordings[Language.ro]!.noticeNoCat,
      'Nicio pisică nu poate sta acolo.',
    );
    expect(
      wordings[Language.enGb]!.catsWaterRule,
      "Cats don't go in the water.",
    );
    expect(wordings[Language.ro]!.catsWaterRule, 'Pisicile nu intră în apă.');
    final i = firstWithWater(catPackCases);
    final c = parseCase(catPackCases[i]);
    for (final language in Language.values) {
      final w = wordings[language]!;
      expect(w.noticeNoCat, isNotEmpty);
      expect(w.noticeNoCat, isNot(w.noticeBlocked), reason: language.code);
      // The same sentence as the case's rule line (whose word for the water
      // is a link since 2026-12-07, problem 111) and the rules card's.
      // The case's own water line (with its boat or raft since 2026-12-09,
      // R16); the door says the plain rule.
      expect(
        w.rules(c, Mode.cat).map(stripLinks),
        contains((w as WordingBase).catsWaterPlain(c)),
      );
      expect(
        w.modeRules(Mode.cat).map(((String, String) r) => r.$1),
        contains(w.catsWaterRule),
      );
    }
  });

  for (final language in <Language>[Language.enGb, Language.ro]) {
    testWidgets('APP-UX-032 GEN-070 a tap on a square no cat can take says '
        '"No cat can go there.", on the water the water rule; Detective and '
        'Christmas say the blocked notice (${language.code})', (
      tester,
    ) async {
      final w = speak(language);
      final i = firstWithWater(catPackCases);
      final c = parseCase(catPackCases[i]);
      await _open(tester, Mode.cat, catPackCases, i);
      final blocked = c.cells.firstWhere(
        (Cell x) => !c.canOccupy(x.index) && !c.isClosed(x.index),
      );
      await tapSquare(tester, c, blocked.index);
      await tester.pumpAndSettle();
      expect(_shown(tester), w.noticeNoCat);
      final water = c.cells.firstWhere((Cell x) => c.isClosed(x.index));
      await tapSquare(tester, c, water.index);
      await tester.pumpAndSettle();
      expect(_shown(tester), w.catsWaterRule);
      for (final (mode, pack) in <(Mode, List<String>)>[
        (Mode.detective, <String>[for (final p in casePacks.values) ...p]),
        (Mode.christmas, christmasPackCases),
      ]) {
        final j = firstBlocked(pack);
        final d = parseCase(pack[j]);
        await _open(tester, mode, pack, j);
        final x = d.cells.firstWhere((Cell x) => !d.canOccupy(x.index));
        await tapSquare(tester, d, x.index);
        await tester.pumpAndSettle();
        expect(_shown(tester), w.noticeBlocked, reason: mode.name);
      }
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('GEN-070 the water of a Cats case is crossed as any square: '
      'not from the start, but in the row or column of a cat placed, and by '
      'the player; still no cat on it (owner, 2026-12-07, problem 120, '
      '"X on water too")', (tester) async {
    final c = parseCase(catPackCases[firstWithWater(catPackCases)]);
    final s = CaseSession(c);
    final water = c.cells.where((Cell x) => c.isClosed(x.index)).toList();
    final wet = <int>{for (final x in water) x.index};
    expect(s.crossedOut, isEmpty);
    // A cat on its own square in the row or column of some water.
    final p = List<int>.generate(c.people.length, (int i) => i).firstWhere(
      (int i) => water.any((Cell x) => c.clash(x.index, c.solution![i])),
    );
    s.place(p, c.solution![p]);
    final game = s.crossedOut.intersection(wet);
    expect(game, <int>{
      for (final x in water)
        if (c.clash(x.index, c.solution![p])) x.index,
    });
    expect(game, isNotEmpty);
    // The player can cross the water too, and take the cross away.
    final dry = water
        .firstWhere(
          (Cell x) => !game.contains(x.index),
          orElse: () => water.first,
        )
        .index;
    expect(s.toggleNote(dry), isTrue);
    expect(s.notes, contains(dry));
    expect(s.toggleNote(dry), isTrue);
    expect(s.notes, isNot(contains(dry)));
    expect(s.toggleNote(dry), isTrue);
    // Nobody stands on the water all the same.
    final q = List<int>.generate(c.people.length, (int i) => i)
        .firstWhere((int i) => i != p);
    expect(s.place(q, water.first.index), isFalse);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 360,
            height: 360,
            child: Align(
              alignment: Alignment.topLeft,
              child: CaseGrid(
                key: const ValueKey<String>('grid'),
                session: s,
                gridIndex: 0,
                onTapCell: (_) {},
                mode: Mode.cat,
              ),
            ),
          ),
        ),
      ),
    );
    final lines = <(Offset, Offset)>[];
    expect(
      find.descendant(
        of: find.byKey(const ValueKey<String>('grid')),
        matching: find.byType(CustomPaint),
      ),
      paints..everything((Symbol method, List<dynamic> args) {
        if (method == #drawLine &&
            (args[2] as Paint).color.toARGB32() == boardInk.toARGB32()) {
          lines.add((args[0] as Offset, args[1] as Offset));
        }
        return true;
      }),
    );
    final g = GridGeometry(
      c.grids.first,
      tester.getSize(find.byKey(const ValueKey<String>('grid'))),
    );
    // A cross is drawn on every crossed square of water, the game's and
    // the player's, and on no other.
    final crossed = <int>{...s.crossedOut, ...s.notes};
    for (final x in water) {
      final square = g.rectOf(x.row, x.col).deflate(1);
      expect(
        lines.where((l) => square.contains(l.$1) && square.contains(l.$2)),
        crossed.contains(x.index) ? isNotEmpty : isEmpty,
        reason: 'water at ${x.row},${x.col}',
      );
    }
  });
}
