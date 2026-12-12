// The hint's names and pictures of why, the squares of a chosen person,
// and the case rules as their own group (owner, 2026-12-11, batch 9 on
// item 25 and batch 10 on item 157), as a player meets them on the case
// screen.
//
// With RUBY_SHOTS naming a folder the same tests also draw the art and the
// fonts and write a picture of each new thing there:
//
//   RUBY_SHOTS=output/scratch/more42 flutter test test/screens/hint_pictures_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/logic_solver.dart' show Technique;
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/hint_bar.dart';
import 'package:ruby/screens/person_card.dart' show RuleLine;
import 'package:ruby/screens/statement_list.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/fonts.dart';
import '../support/taps.dart';

final String? _shots = Platform.environment['RUBY_SHOTS'];
final GlobalKey _boundary = GlobalKey();

/// A case of [packs] on one grid, the people to place (person, square) to
/// reach a board whose hint has a step [want] holds for, and that step.
({List<String> pack, int index, List<(int, int)> moves, int step}) _find(
  bool Function(CaseDef c, WalkStep s) want, {
  List<String> packs = const <String>['hard', 'expert', 'normal'],
  int most = 9,
}) {
  for (final name in packs) {
    final pack = casePacks[name]!;
    for (var i = 0; i < pack.length; i++) {
      final c = parseCase(pack[i]);
      if (c.grids.length != 1 || c.grids.first.cols > most) continue;
      final s = CaseSession(c);
      final moves = <(int, int)>[];
      for (var guard = 0; guard <= c.people.length; guard++) {
        final h = s.hint();
        if (h == null) break;
        final steps = hintWalk(c, s.pos, h).steps;
        for (var k = 0; k < steps.length; k++) {
          if (want(c, steps[k])) {
            return (pack: pack, index: i, moves: moves, step: k);
          }
        }
        moves.add((h.person, h.cell));
        s.place(h.person, h.cell);
      }
    }
  }
  throw StateError('no such step in $packs');
}

Future<void> _open(WidgetTester tester, List<String> pack, int index) async {
  if (_shots != null) {
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    tester.view.physicalSize = const Size(1233, 2742);
    tester.view.devicePixelRatio = 3;
  } else {
    tester.view.physicalSize = const Size(411, 914);
    tester.view.devicePixelRatio = 1;
  }
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    RepaintBoundary(
      key: _boundary,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: themeFor(),
        home: CaseScreen(pack: pack, index: index),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Finder _card(CaseDef c, int p) =>
    find.byKey(ValueKey<String>('person-${c.people[p].id}'));

/// Places [moves] on the board, each by selecting the card and tapping the
/// square.
Future<void> _play(
  WidgetTester tester,
  CaseDef c,
  List<(int, int)> moves,
) async {
  for (final (p, x) in moves) {
    await tester.ensureVisible(_card(c, p));
    await tester.pumpAndSettle();
    await tester.tapAt(tester.getTopLeft(_card(c, p)) + const Offset(30, 30));
    await tester.pumpAndSettle();
    await tapSquare(tester, c, x);
    await tester.pumpAndSettle();
  }
}

/// Opens the hint and goes to its step [k].
Future<void> _hintTo(WidgetTester tester, int k) async {
  await tester.tap(find.byTooltip(words.hintButton));
  await tester.pumpAndSettle();
  for (var n = 0; n < k; n++) {
    await tester.tap(find.byKey(const ValueKey<String>('hint-next')));
    await tester.pumpAndSettle();
  }
}

GridMarks? _marks(WidgetTester tester) =>
    tester.widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0'))).marks;

Future<void> _shoot(WidgetTester tester, String name) async {
  final dir = _shots;
  if (dir == null) return;
  await tester.runAsync(() async {
    final boundary =
        _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 3);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    File('$dir/$name.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

void main() {
  setUp(() => Progress.init(MemoryStore()));

  testWidgets('APP-GAM-006 a step of the solver names its technique beside '
      '"Step n of m", and a tap on the name opens its glossary card', (
    WidgetTester tester,
  ) async {
    final at = _find(
      (c, s) => s.term == techniqueTerm(Technique.lastInLine),
      packs: const <String>['normal', 'hard'],
    );
    final c = parseCase(at.pack[at.index]);
    await _open(tester, at.pack, at.index);
    await _play(tester, c, at.moves);
    await _hintTo(tester, at.step);
    final label = find.byKey(TechniqueLabel.labelKey);
    expect(label, findsOneWidget);
    final title = words.termTitle(techniqueTerm(Technique.lastInLine));
    expect(title, 'Last in the line');
    expect(
      find.descendant(of: label, matching: find.text(title)),
      findsOneWidget,
    );
    await _shoot(tester, 'label_last_in_line');
    await tester.tap(label);
    await tester.pumpAndSettle();
    // The card: its title again, in the sheet, with its words.
    expect(find.text(title), findsNWidgets(2));
    await _shoot(tester, 'label_card');
  });

  testWidgets("APP-GAM-006 the person's own statements carry no label", (
    WidgetTester tester,
  ) async {
    final at = _find(
      (c, s) => s.cause == WalkCause.ownStatement,
      packs: const <String>['easy'],
    );
    await _open(tester, at.pack, at.index);
    await _play(tester, parseCase(at.pack[at.index]), at.moves);
    await _hintTo(tester, at.step);
    expect(find.byKey(TechniqueLabel.labelKey), findsNothing);
  });

  testWidgets('APP-GAM-006 a counting step about one area puts its count on '
      "that area's tab", (WidgetTester tester) async {
    final at = _find((c, s) => s.count != null);
    final c = parseCase(at.pack[at.index]);
    await _open(tester, at.pack, at.index);
    await _play(tester, c, at.moves);
    await _hintTo(tester, at.step);
    final count = _marks(tester)!.count!;
    final s = CaseSession(c);
    for (final (p, x) in at.moves) {
      s.place(p, x);
    }
    final step = hintWalk(c, s.pos, s.hint()!).steps[at.step];
    expect(count.$1, step.count!.area);
    expect(count.$2, '${step.count!.have} of ${step.count!.need}');
    expect(_marks(tester)!.areas, contains(count.$1));
    expect(find.byKey(TechniqueLabel.labelKey), findsOneWidget);
    await _shoot(tester, 'count_on_tab');
  });

  testWidgets('APP-GAM-006 a group step draws its people in their own '
      'colour', (WidgetTester tester) async {
    final at = _find((c, s) => s.group.length >= 2);
    final c = parseCase(at.pack[at.index]);
    await _open(tester, at.pack, at.index);
    await _play(tester, c, at.moves);
    await _hintTo(tester, at.step);
    final marks = _marks(tester)!;
    expect(marks.tinted, isNotEmpty);
    for (final letter in marks.tinted.keys) {
      expect(marks.others.keys, contains(letter));
    }
    await _shoot(tester, 'shared_rows');
  });

  testWidgets('APP-GAM-006 a dead end draws the chain of the one left with no '
      'square, struck with their letter', (WidgetTester tester) async {
    final at = _find(
      (c, s) => s.chainOf != null,
      packs: const <String>['expert', 'hard'],
    );
    final c = parseCase(at.pack[at.index]);
    await _open(tester, at.pack, at.index);
    await _play(tester, c, at.moves);
    await _hintTo(tester, at.step);
    final s = CaseSession(c);
    for (final (p, x) in at.moves) {
      s.place(p, x);
    }
    final step = hintWalk(c, s.pos, s.hint()!).steps[at.step];
    final marks = _marks(tester)!;
    final letter = pieceLetter(
      c.people[step.chainOf!],
      findOf(c, Mode.detective),
    );
    expect(marks.gone[letter], containsAll(step.chain));
    expect(
      marks.others[letter] ?? const <int>{},
      isNot(contains(step.chain.first)),
    );
    await _shoot(tester, 'dead_end_chain');
  });

  testWidgets("APP-GAM-006 a long press on a person's card shows every square "
      'they can still be on, with Close', (WidgetTester tester) async {
    final at = _find((c, s) => true, packs: const <String>['normal']);
    final c = parseCase(at.pack[at.index]);
    await _open(tester, at.pack, at.index);
    final p = c.people.indexWhere((Person x) => !x.isSilent);
    await tester.ensureVisible(_card(c, p));
    await tester.pumpAndSettle();
    await tester.longPressAt(
      tester.getTopLeft(_card(c, p)) + const Offset(30, 30),
    );
    await tester.pumpAndSettle();
    final marks = _marks(tester)!;
    expect(marks.left, CaseSession(c).openSquaresOf(p));
    expect(marks.left, isNotEmpty);
    expect(
      find.text('${c.people[p].name} can still be on these squares.'),
      findsOneWidget,
    );
    expect(find.byKey(TechniqueLabel.labelKey), findsNothing);
    await _shoot(tester, 'long_press');
    // Close puts it away.
    await tester.tap(find.byTooltip(words.closeButton).last);
    await tester.pumpAndSettle();
    expect(_marks(tester), isNull);
  });

  testWidgets('APP-UX-027 the case rules are a group of their own: "Case '
      'rules" above them, "Statements" above the cards', (
    WidgetTester tester,
  ) async {
    final at = _find(
      (c, s) => StatementList.grouped(c, Mode.detective) && c.noTouch,
      packs: const <String>['normal', 'hard', 'expert'],
    );
    final c = parseCase(at.pack[at.index]);
    await _open(tester, at.pack, at.index);
    final rules = find.byKey(StatementList.rulesHeadingKey);
    final statements = find.byKey(StatementList.statementsHeadingKey);
    expect(rules, findsOneWidget);
    expect(statements, findsOneWidget);
    expect(find.text('CASE RULES'), findsOneWidget);
    expect(find.text('STATEMENTS'), findsOneWidget);
    // In order: the heading, the rules, the heading, the first card.
    final bulb = find.byType(RuleLine).first;
    expect(tester.getTopLeft(rules).dy, lessThan(tester.getTopLeft(bulb).dy));
    expect(
      tester.getTopLeft(bulb).dy,
      lessThan(tester.getTopLeft(statements).dy),
    );
    expect(
      tester.getTopLeft(statements).dy,
      lessThan(tester.getTopLeft(_card(c, 0)).dy),
    );
    await _shoot(tester, 'rules_group');
  });

  testWidgets('APP-UX-027 a case with no rule and no statement about everyone '
      'has no headings', (WidgetTester tester) async {
    final at = _find(
      (c, s) => !StatementList.grouped(c, Mode.detective),
      packs: const <String>['easy', 'normal'],
    );
    await _open(tester, at.pack, at.index);
    expect(find.byKey(StatementList.rulesHeadingKey), findsNothing);
    expect(find.byKey(StatementList.statementsHeadingKey), findsNothing);
  });
}
