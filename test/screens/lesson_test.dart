// Plays every lesson through its walkthrough the way a player would: Next
// on the steps that are read, a tap on what is lit on the steps that wait.
//
// Set RUBY_SHOTS to a folder to have some steps saved there as PNGs.

import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lesson.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/lessons.dart';
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/solved_card.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/walkthrough.dart';

import '../support/doors.dart';
import '../support/fonts.dart';
import '../support/lesson_play.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

Future<void> _open(WidgetTester tester, List<Lesson> shown, int index) async {
  await tester.pumpWidget(
    RepaintBoundary(
      key: _boundary,
      child: MaterialApp(
        home: CaseScreen.lesson(
          key: ValueKey<int>(index),
          lessons: shown,
          index: index,
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Walkthrough? _overlay(WidgetTester tester) => walkthroughOf(tester);

/// Does what the step on screen asks for. Returns false when the
/// walkthrough is over.
Future<bool> _doStep(WidgetTester tester) => doLessonStep(tester);

Future<void> _shot(WidgetTester tester, String name) async {
  final dir = Platform.environment['RUBY_SHOTS'];
  if (dir == null) return;
  await tester.runAsync(() async {
    final boundary =
        _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage();
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    File('$dir/$name.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

void main() {
  setUp(() {
    Progress.init(MemoryStore());
  });

  for (final mode in Mode.values) {
    testWidgets('every lesson can be played through its walkthrough, told '
        'as ${mode.name}', (WidgetTester tester) async {
      tester.view.physicalSize = const Size(360, 780);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      Progress.setMode(mode);
      final shown = lessonsFor(mode);
      for (var i = 0; i < shown.length; i++) {
        final lesson = shown[i];
        final id = readHeader(lesson.text).id;
        await _open(tester, shown, i);
        var done = 0;
        while (await _doStep(tester)) {
          done++;
          // A step that lights something has found it on the screen.
          final overlay = _overlay(tester);
          final step = done < lesson.walk.length ? lesson.walk[done] : null;
          if (overlay != null && step != null) {
            final lights = step.act != Act.next || step.spot != null;
            expect(
              overlay.holes.isNotEmpty,
              lights,
              reason: '$id step ${done + 1} "${step.title}"',
            );
            expect(overlay.title, isNot(contains('{')));
            expect(overlay.text, isNot(contains('{')));
          }
          expect(done, lessThanOrEqualTo(lesson.walk.length));
        }
        expect(done, lesson.walk.length, reason: id);
        // Every lesson but the one that ends on "start again" is solved
        // by its own steps.
        final restarts = lesson.steps.any(
          (LessonStep s) => s.act == Act.restart,
        );
        expect(
          find.byType(SolvedCard),
          restarts ? findsNothing : findsOneWidget,
          reason: id,
        );
        expect(Progress.solved.value.contains(id), !restarts, reason: id);
        expect(tester.takeException(), isNull);
      }
    });
  }

  testWidgets('pictures of some steps, when RUBY_SHOTS is set', (
    WidgetTester tester,
  ) async {
    if (Platform.environment['RUBY_SHOTS'] == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    for (final (mode, index, every) in <(Mode, int, int)>[
      (Mode.detective, 0, 2),
      (Mode.detective, 1, 1),
      (Mode.cat, 2, 4),
      (Mode.christmas, 4, 4),
      (Mode.detective, 9, 4),
    ]) {
      Progress.setMode(mode);
      final shown = lessonsFor(mode);
      await tester.pumpWidget(
        RepaintBoundary(
          key: _boundary,
          child: MaterialApp(
            theme: themeFor(),
            home: CaseScreen.lesson(
              key: ValueKey<String>('${mode.name}-$index'),
              lessons: shown,
              index: index,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      var n = 0;
      do {
        if (n % every == 0) {
          await _shot(tester, 'lesson_${mode.name}_${index + 1}_${n + 1}');
        }
        n++;
      } while (await _doStep(tester));
    }
    Art.loaded.value = null;
  });

  testWidgets('APP-GAM-006 lesson 2 teaches the hint on the grid: the lamp '
      'opens it, the lamp again gives the next reason, and the green mark '
      'is the square to tap', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    Progress.setMode(Mode.detective);
    await _open(tester, lessons, 1);
    CaseGrid grid() =>
        tester.widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')));
    while (lessonStepOf(tester)!.act != Act.hint) {
      expect(grid().marks, isNull);
      await _doStep(tester);
    }
    expect(find.byKey(const ValueKey<String>('hint-bar')), findsNothing);
    await _doStep(tester);
    // The hint is open, and the step that follows lights the lamp, the
    // grid and the bar, so that neither the marks nor the sentence is
    // under the dimmed part of the screen.
    expect(lessonStepOf(tester)!.act, Act.hintNext);
    final bar = find.byKey(const ValueKey<String>('hint-bar'));
    expect(bar, findsOneWidget);
    expect(grid().marks!.left.length, greaterThan(1));
    final origin = tester.getTopLeft(find.byType(WalkthroughOverlay));
    bool lit(Rect what) => _overlay(tester)!.holes.any(
      (Rect hole) =>
          hole.inflate(2).contains(what.topLeft - origin) &&
          hole.inflate(2).contains(what.bottomRight - origin),
    );
    expect(lit(tester.getRect(bar)), isTrue);
    expect(
      lit(tester.getRect(find.byKey(const ValueKey<String>('grid-0')))),
      isTrue,
    );
    // A tap on a square does nothing on this step: it waits for the lamp.
    final c = lessonCase(lessons[1], Mode.detective);
    await tapSquare(tester, c, grid().marks!.left.first);
    await tester.pumpAndSettle();
    expect(lessonStepOf(tester)!.act, Act.hintNext);
    expect(bar, findsOneWidget);
    // Start again is inside the lit part too, and does nothing either.
    await tester.tapAt(tester.getCenter(find.byTooltip(words.restartButton)));
    await tester.pumpAndSettle();
    expect(bar, findsOneWidget);
    await _doStep(tester);
    // One mark is left: the square the next step asks for.
    final step = lessonStepOf(tester)!;
    expect(step.act, Act.place);
    expect(grid().marks!.left, <int>{lessonSquare(c, step.square)});
    expect(lit(tester.getRect(bar)), isTrue);
    await _doStep(tester);
    // Placing ends the hint.
    expect(bar, findsNothing);
    expect(grid().marks, isNull);
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-UX-010 a lesson shows the numbers round its grid even '
      'when the menu has them off', (WidgetTester tester) async {
    Progress.setMode(Mode.detective);
    Progress.setGridNumbers(value: false);
    await _open(tester, lessons, 0);
    final grid = tester.widget<CaseGrid>(
      find.byKey(const ValueKey<String>('grid-0')),
    );
    expect(grid.numbers, isTrue);
  });

  testWidgets('APP-GAM-008 a walkthrough can be closed with its X at any '
      'step and the case played without it (owner, 2026-12-03)', (
    WidgetTester tester,
  ) async {
    Progress.setMode(Mode.detective);
    await _open(tester, lessons, 0);
    expect(find.byType(WalkthroughOverlay), findsOneWidget);
    expect(find.text('1 / ${lessons.first.walk.length}'), findsOneWidget);
    await _doStep(tester);
    await tester.tap(find.byKey(const ValueKey<String>('walkthrough-close')));
    await tester.pumpAndSettle();
    expect(find.byType(WalkthroughOverlay), findsNothing);
    expect(find.byType(WalkthroughStrip), findsNothing);
    // The board answers taps again.
    await tester.tap(find.byKey(const ValueKey<String>('person-C')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('while a step is read nothing under it can be tapped, and a '
      'step that waits takes only its own square', (WidgetTester tester) async {
    Progress.setMode(Mode.detective);
    await _open(tester, lessons, 0);
    // Step 1 is read: a tap on the hint button does nothing.
    await tester.tapAt(tester.getCenter(find.byTooltip('Hint')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey<String>('message')), findsNothing);
    expect(find.byKey(const ValueKey<String>('hint-bar')), findsNothing);
    expect(find.text('1 / ${lessons.first.walk.length}'), findsOneWidget);
    // On to the first step that waits (place Anna on the chair).
    while (_overlay(tester)!.onNext != null) {
      await _doStep(tester);
    }
    final waiting = _overlay(tester)!;
    final origin = tester.getTopLeft(find.byType(WalkthroughOverlay));
    final hole = waiting.holes.single;
    // A tap beside the lit square is swallowed.
    await tester.tapAt(origin + hole.center + Offset(hole.width, 0));
    await tester.pumpAndSettle();
    expect(_overlay(tester)!.title, waiting.title);
    await tester.tapAt(origin + hole.center);
    await tester.pumpAndSettle();
    expect(_overlay(tester)!.title, isNot(waiting.title));
  });

  testWidgets('the Tutorial tab lists the lessons of the story and the '
      'easiest cases are called Very easy', (WidgetTester tester) async {
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    await openDoor(tester, Progress.mode.value);
    expect(find.text('Tutorial'), findsOneWidget);
    expect(find.text('Very easy'), findsOneWidget);
    // The list opens on Easy (owner, 2026-12-03; APP-UX-017).
    await tester.ensureVisible(find.text('Tutorial'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tutorial'));
    await tester.pumpAndSettle();
    expect(find.text('The First Case'), findsOneWidget);
    expect(find.text(lessons.first.teaches), findsOneWidget);
    await tester.tap(find.text('The First Case'));
    await tester.pumpAndSettle();
    expect(find.byType(WalkthroughOverlay), findsOneWidget);
    expect(find.text('The scene'), findsOneWidget);
  });
}
