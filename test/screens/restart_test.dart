// Start again clears at once and Undo brings the board back (APP-GAM-005,
// owner 2026-12-02; it asked first from 2026-12-01), and a case made
// on request offers another like it on its solved card (GEN-037, owner
// 2026-12-01).
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lesson.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/random_case.dart';
import 'package:ruby/services/ready_cases.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/lesson_play.dart';
import '../support/taps.dart';

final Finder _ask = find.byKey(const ValueKey<String>('restart-ask'));
final Finder _another = find.byKey(const ValueKey<String>('solved-another'));

List<int> _pos(WidgetTester tester) => tester
    .widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')))
    .session
    .pos;

Future<CaseDef> _open(
  WidgetTester tester, {
  List<String>? pack,
  RandomRequest? random,
}) async {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 2.5;
  addTearDown(tester.view.reset);
  final shown = pack ?? casePacks['tutorial']!;
  await tester.pumpWidget(
    MaterialApp(
      theme: themeFor(),
      home: CaseScreen(pack: shown, index: 0, random: random),
    ),
  );
  await tester.pumpAndSettle();
  return parseCase(shown[0]);
}

Future<void> _place(WidgetTester tester, CaseDef c, int p, int cell) async {
  final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
  await tester.ensureVisible(card);
  await tester.pumpAndSettle();
  final session = tester
      .widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')))
      .session;
  // A tap on the card of the one already selected would let go of them.
  if (session.selected != p) {
    // Near its top corner: a linked word in the middle opens its card.
    await tester.tapAt(tester.getTopLeft(card) + const Offset(12, 12));
    await tester.pump();
  }
  await tapSquare(tester, c, cell);
  await tester.pumpAndSettle();
}

Future<void> _solve(WidgetTester tester, CaseDef c) async {
  for (var p = 0; p < c.people.length; p++) {
    await _place(tester, c, p, c.solution![p]);
  }
}

/// Case [index] of [pack], opened afresh.
Future<CaseDef> _openAt(
  WidgetTester tester,
  List<String> pack,
  int index,
) async {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 2.5;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      key: UniqueKey(),
      theme: themeFor(),
      home: CaseScreen(pack: pack, index: index),
    ),
  );
  await tester.pumpAndSettle();
  return parseCase(pack[index]);
}

/// Everybody but the last put in place by the session, the last by taps:
/// the case is solved as a player solves it, in a moment.
Future<void> _solveFast(WidgetTester tester, CaseDef c) async {
  final session = tester
      .widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')))
      .session;
  final last = c.people.length - 1;
  for (var p = 0; p < last; p++) {
    session.place(p, c.solution![p]);
  }
  await _place(tester, c, last, c.solution![last]);
}

Future<void> _tapRestart(WidgetTester tester) async {
  await tester.tap(find.byTooltip(words.restartButton));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => Progress.init(MemoryStore()));

  testWidgets('APP-GAM-005 Start again clears at once, with no question, '
      'and one Undo brings the board back (owner, 2026-12-02)', (tester) async {
    final c = await _open(tester);
    await _place(tester, c, 0, c.solution![0]);
    final before = List<int>.of(_pos(tester));
    expect(before[0], c.solution![0]);
    await _tapRestart(tester);
    // "No question, Undo is enough".
    expect(_ask, findsNothing);
    expect(find.byType(Dialog), findsNothing);
    expect(find.byType(AlertDialog), findsNothing);
    expect(_pos(tester).every((int at) => at < 0), isTrue);
    await tester.tap(find.byTooltip(words.undoButton));
    await tester.pumpAndSettle();
    expect(_pos(tester), before);
  });

  testWidgets('APP-GAM-005 an empty board is cleared without a question', (
    tester,
  ) async {
    await _open(tester);
    await _tapRestart(tester);
    expect(_ask, findsNothing);
    expect(_pos(tester).every((int at) => at < 0), isTrue);
  });

  for (final mode in Mode.values) {
    testWidgets('APP-GAM-005 lesson 2 clears at its Start again step '
        'without a question, told as ${mode.name}', (tester) async {
      tester.view.physicalSize = const Size(360, 780);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      Progress.setMode(mode);
      final shown = lessonsFor(mode);
      final index = shown.indexWhere(
        (Lesson l) => l.steps.any((LessonStep s) => s.act == Act.restart),
      );
      expect(index, greaterThanOrEqualTo(0));
      await tester.pumpWidget(
        MaterialApp(
          home: CaseScreen.lesson(lessons: shown, index: index),
        ),
      );
      await tester.pumpAndSettle();
      var guard = 0;
      var cleared = false;
      while (true) {
        final step = lessonStepOf(tester);
        if (step == null) break;
        final restart = step.act == Act.restart;
        expect(await doLessonStep(tester), isTrue);
        if (restart) {
          expect(_ask, findsNothing);
          expect(_pos(tester).every((int at) => at < 0), isTrue);
          cleared = true;
        }
        expect(++guard, lessThan(100));
      }
      expect(cleared, isTrue);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('GEN-037 a shipped case has no "Generate another"', (
    tester,
  ) async {
    final c = await _open(tester);
    await _solve(tester, c);
    expect(find.byKey(const ValueKey<String>('solved-next')), findsOneWidget);
    expect(_another, findsNothing);
  });

  testWidgets('GEN-037 a random case offers another of the same level, which '
      'takes its place', (tester) async {
    final asked = <Tier>[];
    final normal = RandomCases.inBackground;
    addTearDown(() => RandomCases.inBackground = normal);
    RandomCases.inBackground = (Tier tier) async {
      asked.add(tier);
      return RandomCases.make(tier, 11);
    };
    final first = RandomCases.make(Tier.tutorial, 7);
    final c = await _open(
      tester,
      pack: <String>[first],
      random: (tier: Tier.tutorial, mode: Mode.detective),
    );
    expect(isRandomId(c.id), isTrue);
    await _solve(tester, c);
    expect(find.byKey(const ValueKey<String>('solved-next')), findsNothing);
    expect(_another, findsOneWidget);
    expect(find.text(words.randomAnother), findsOneWidget);
    // One button across the card, and no "Back to the list" (APP-UX-012).
    expect(find.text(words.backToList), findsNothing);
    final row = find.ancestor(of: _another, matching: find.byType(Column));
    expect(tester.getSize(_another).width, tester.getSize(row.first).width);
    expect(tester.getSize(_another).width, greaterThan(300));
    await tester.ensureVisible(_another);
    await tester.tap(_another);
    await tester.pumpAndSettle();
    expect(asked, <Tier>[Tier.tutorial]);
    // The new case is on screen, empty, and nothing is solved.
    final now = tester.widget<CaseScreen>(find.byType(CaseScreen));
    expect(now.random, (tier: Tier.tutorial, mode: Mode.detective));
    expect(parseCase(now.pack.single).id, isNot(c.id));
    expect(_pos(tester).every((int at) => at < 0), isTrue);
    expect(_another, findsNothing);
  });

  testWidgets('GEN-037 "Generate another" at Christmas makes a Christmas '
      'case', (tester) async {
    final asked = <Tier>[];
    final normal = RandomCases.christmasInBackground;
    addTearDown(() => RandomCases.christmasInBackground = normal);
    RandomCases.christmasInBackground = (Tier tier) async {
      asked.add(tier);
      return RandomCases.make(tier, 11, christmas: true);
    };
    final first = RandomCases.make(Tier.tutorial, 7, christmas: true);
    final c = await _open(
      tester,
      pack: <String>[first],
      random: (tier: Tier.tutorial, mode: Mode.christmas),
    );
    await _solve(tester, c);
    await tester.ensureVisible(_another);
    await tester.tap(_another);
    await tester.pumpAndSettle();
    expect(asked, <Tier>[Tier.tutorial]);
    final now = tester.widget<CaseScreen>(find.byType(CaseScreen));
    expect(parseCase(now.pack.single).lost, isNotNull);
  });

  testWidgets('APP-GAM-018 the last case of every level of every mode offers '
      '"Generate another" in place of "Next case", of its level and story '
      '(owner, 2026-12-03, problem 65)', (tester) async {
    final asked = <(Tier, Mode)>[];
    addTearDown(ReadyCases.reset);
    final made = <Mode, String>{
      for (final m in Mode.values)
        m: RandomCases.make(Tier.tutorial, 11, mode: m),
    };
    ReadyCases.maker = (Tier tier, {required Mode mode}) async {
      asked.add((tier, mode));
      return made[mode]!;
    };
    for (final mode in Mode.values) {
      Progress.setMode(mode);
      for (final tier in tiersOf(mode)) {
        final pack = packsFor(mode)[tier.name]!;
        final c = await _openAt(tester, pack, pack.length - 1);
        await _solveFast(tester, c);
        final where = '${mode.name} ${tier.name}';
        expect(
          find.byKey(const ValueKey<String>('solved-next')),
          findsNothing,
          reason: where,
        );
        expect(_another, findsOneWidget, reason: where);
        expect(find.text(words.randomAnother), findsOneWidget, reason: where);
        // A case that is not the last still goes on to the next one.
        if (tier == Tier.easy) {
          final d = await _openAt(tester, pack, pack.length - 2);
          await _solveFast(tester, d);
          expect(
            find.byKey(const ValueKey<String>('solved-next')),
            findsOneWidget,
            reason: where,
          );
          expect(_another, findsNothing, reason: where);
          await _openAt(tester, pack, pack.length - 1);
          await _solveFast(tester, c);
        }
        await tester.ensureVisible(_another);
        await tester.tap(_another);
        await tester.pumpAndSettle();
        expect(asked.last, (tier, mode), reason: where);
        final now = tester.widget<CaseScreen>(find.byType(CaseScreen));
        expect(now.random, (tier: tier, mode: mode), reason: where);
        expect(now.pack.single, made[mode], reason: where);
      }
    }
    expect(
      asked,
      hasLength(
        Mode.values.fold<int>(0, (int n, Mode m) => n + tiersOf(m).length),
      ),
    );
    Progress.setMode(Mode.detective);
  });

  testWidgets('APP-GAM-018 the last case of a level takes the case made '
      'ahead, at once', (tester) async {
    addTearDown(ReadyCases.reset);
    final ahead = RandomCases.make(Tier.normal, 11);
    var made = 0;
    ReadyCases.maker = (Tier tier, {required Mode mode}) async {
      made++;
      return ahead;
    };
    ReadyCases.wanted = () => <(Tier, Mode)>[(Tier.normal, Mode.detective)];
    ReadyCases.delay = Duration.zero;
    ReadyCases.start();
    await tester.pump(const Duration(milliseconds: 10));
    await tester.pump(const Duration(milliseconds: 10));
    expect(ReadyCases.isReady(Tier.normal, mode: Mode.detective), isTrue);
    expect(made, 1);
    final pack = casePacks['normal']!;
    final c = await _openAt(tester, pack, pack.length - 1);
    await _solveFast(tester, c);
    await tester.ensureVisible(_another);
    await tester.tap(_another);
    await tester.pump();
    // No line that says a case is being made: it was ready.
    expect(find.text(randomMaking), findsNothing);
    await tester.pumpAndSettle();
    final now = tester.widget<CaseScreen>(find.byType(CaseScreen));
    expect(now.pack.single, ahead);
    expect(now.random, (tier: Tier.normal, mode: Mode.detective));
    ReadyCases.reset();
  });

  testWidgets('GEN-037 the wait for another case can be ended, and a case '
      'that cannot be made is said', (tester) async {
    var waiting = Completer<String>();
    final normal = RandomCases.inBackground;
    addTearDown(() => RandomCases.inBackground = normal);
    RandomCases.inBackground = (Tier tier) => waiting.future;
    final c = await _open(
      tester,
      pack: <String>[RandomCases.make(Tier.tutorial, 7)],
      random: (tier: Tier.tutorial, mode: Mode.detective),
    );
    await _solve(tester, c);
    await tester.ensureVisible(_another);
    await tester.tap(_another);
    await tester.pump();
    expect(find.text(randomMaking), findsOneWidget);
    final cancel = find.byKey(const ValueKey<String>('solved-another-cancel'));
    expect(cancel, findsOneWidget);
    expect(find.text(words.backToList), findsNothing);
    waiting.completeError(StateError(RandomCases.givenUp));
    await tester.pump();
    await tester.pump();
    expect(find.text(words.randomAnother), findsOneWidget);
    expect(cancel, findsNothing);
    expect(find.byType(SnackBar), findsNothing);
    // A failure that is not the player's: the notice of the home screen.
    waiting = Completer<String>();
    await tester.tap(_another);
    await tester.pump();
    waiting.completeError(StateError('no case'));
    await tester.pump();
    await tester.pump();
    expect(find.text(noticeNoRandomCase), findsOneWidget);
    expect(find.text(words.randomAnother), findsOneWidget);
  });
}
