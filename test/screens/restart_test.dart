// Start again asks first (APP-GAM-005, owner 2026-12-01), and a case made
// on request offers another like it on its solved card (GEN-037, owner
// 2026-12-01).
import 'dart:async';
import 'dart:ui' as ui;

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
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/random_case.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/ui_art.dart';

import '../support/lesson_play.dart';
import '../support/taps.dart';

final Finder _ask = find.byKey(const ValueKey<String>('restart-ask'));
final Finder _clear = find.byKey(const ValueKey<String>('restart-clear'));
final Finder _cancel = find.byKey(const ValueKey<String>('restart-cancel'));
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

Future<void> _tapRestart(WidgetTester tester) async {
  await tester.tap(find.byTooltip(words.restartButton));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => Progress.init(MemoryStore()));

  testWidgets('APP-GAM-005 Start again asks first; Cancel keeps the board', (
    tester,
  ) async {
    final c = await _open(tester);
    await _place(tester, c, 0, c.solution![0]);
    final before = List<int>.of(_pos(tester));
    expect(before[0], c.solution![0]);
    await _tapRestart(tester);
    expect(_ask, findsOneWidget);
    expect(find.text(words.restartAsk), findsOneWidget);
    expect(find.text(words.restartClear), findsOneWidget);
    expect(find.text(words.restartCancel), findsOneWidget);
    await tester.tap(_cancel);
    await tester.pumpAndSettle();
    expect(_ask, findsNothing);
    expect(_pos(tester), before);
    // A tap beside the question is a Cancel too.
    await _tapRestart(tester);
    await tester.tapAt(const Offset(4, 4));
    await tester.pumpAndSettle();
    expect(_ask, findsNothing);
    expect(_pos(tester), before);
  });

  testWidgets('APP-GAM-005 Clear empties the board', (tester) async {
    final c = await _open(tester);
    await _place(tester, c, 0, c.solution![0]);
    await _tapRestart(tester);
    await tester.tap(_clear);
    await tester.pumpAndSettle();
    expect(_ask, findsNothing);
    expect(_pos(tester).every((int at) => at < 0), isTrue);
  });

  testWidgets('APP-GAM-005 an empty board is cleared without a question', (
    tester,
  ) async {
    await _open(tester);
    await _tapRestart(tester);
    expect(_ask, findsNothing);
    expect(_pos(tester).every((int at) => at < 0), isTrue);
  });

  testWidgets('APP-GAM-005 the question is drawn on the card of the art', (
    tester,
  ) async {
    final images = <String, ui.Image>{};
    await tester.runAsync(() async {
      for (final name in <String>[UiArt.panelCard, UiArt.panelButton]) {
        final recorder = ui.PictureRecorder();
        Canvas(recorder).drawRect(
          const Rect.fromLTWH(0, 0, 9, 9),
          Paint()..color = const Color(0xFF996633),
        );
        images['ui/$name'] = await recorder.endRecording().toImage(9, 9);
      }
    });
    Art.loaded.value = Art(
      images,
      panels: const <String, PanelInsets>{
        UiArt.panelCard: PanelInsets(left: 3, top: 3, right: 3, bottom: 3),
        UiArt.panelButton: PanelInsets(left: 3, top: 3, right: 3, bottom: 3),
      },
    );
    addTearDown(() => Art.loaded.value = null);
    final c = await _open(tester);
    await _place(tester, c, 0, c.solution![0]);
    await _tapRestart(tester);
    expect(
      tester
          .widgetList<NineSlice>(
            find.descendant(of: _ask, matching: find.byType(NineSlice)),
          )
          .map((NineSlice n) => n.name),
      containsAll(<String>[UiArt.panelCard, UiArt.panelButton]),
    );
    await tester.tap(_clear);
    await tester.pumpAndSettle();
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
      random: (tier: Tier.tutorial, christmas: false),
    );
    expect(isRandomId(c.id), isTrue);
    await _solve(tester, c);
    expect(find.byKey(const ValueKey<String>('solved-next')), findsNothing);
    expect(_another, findsOneWidget);
    expect(find.text(words.randomAnother), findsOneWidget);
    // One button across the card, and no "Back to the list" (APP-UX-012).
    expect(find.text(words.backToList), findsNothing);
    final row = find.ancestor(of: _another, matching: find.byType(Column));
    expect(
      tester.getSize(_another).width,
      tester.getSize(row.first).width,
    );
    expect(tester.getSize(_another).width, greaterThan(300));
    await tester.ensureVisible(_another);
    await tester.tap(_another);
    await tester.pumpAndSettle();
    expect(asked, <Tier>[Tier.tutorial]);
    // The new case is on screen, empty, and nothing is solved.
    final now = tester.widget<CaseScreen>(find.byType(CaseScreen));
    expect(now.random, (tier: Tier.tutorial, christmas: false));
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
      random: (tier: Tier.tutorial, christmas: true),
    );
    await _solve(tester, c);
    await tester.ensureVisible(_another);
    await tester.tap(_another);
    await tester.pumpAndSettle();
    expect(asked, <Tier>[Tier.tutorial]);
    final now = tester.widget<CaseScreen>(find.byType(CaseScreen));
    expect(parseCase(now.pack.single).lost, isNotNull);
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
      random: (tier: Tier.tutorial, christmas: false),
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
