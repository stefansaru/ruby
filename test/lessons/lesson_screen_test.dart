// The owner's rulings of 2026-12-02 on the lessons (APP-GAM-008): one card
// at the end, the card never over what a step lights, Back asks first, a
// tap that misses the lit square nudges, and the copy of lessons 9 and 11
// (made again in the ruby round, 2026-12-02).
//
// Set RUBY_SHOTS to a folder to have the changed steps saved there as PNGs.

import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lesson.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/lessons.dart';
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/main.dart' show themeFor;
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/walkthrough.dart';

import '../support/fonts.dart';
import '../support/lesson_play.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

/// The lesson [index] of [shown], opened from a page under it so that Back
/// has somewhere to go.
Future<void> _open(
  WidgetTester tester,
  List<Lesson> shown,
  int index, {
  bool reduced = false,
  bool art = false,
}) async {
  await tester.pumpWidget(
    RepaintBoundary(
      key: _boundary,
      child: MaterialApp(
        key: UniqueKey(),
        theme: art ? themeFor() : null,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: reduced),
          child: child!,
        ),
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                key: const ValueKey<String>('open'),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        CaseScreen.lesson(lessons: shown, index: index),
                  ),
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.byKey(const ValueKey<String>('open')));
  await tester.pumpAndSettle();
}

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

/// The card of the walkthrough on screen, in the overlay's coordinates.
Rect _card(WidgetTester tester) => tester
    .getRect(find.byKey(const ValueKey<String>('walkthrough')))
    .shift(-tester.getTopLeft(find.byType(WalkthroughOverlay)));

void main() {
  setUp(() {
    Progress.init(MemoryStore());
  });

  for (final size in const <Size>[Size(360, 780), Size(411, 914)]) {
    testWidgets('APP-GAM-008 the lesson card never covers what a step '
        'lights, and what it lights is on the screen, at '
        '${size.width.toInt()}x${size.height.toInt()} in every story '
        '(owner, 2026-12-02)', (WidgetTester tester) async {
      await loadGameFonts(tester);
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      var checked = 0;
      final scrolls = <String>[];
      for (final mode in Mode.values) {
        Progress.setMode(mode);
        final shown = lessonsFor(mode);
        for (var i = 0; i < shown.length; i++) {
          final id = readHeader(shown[i].text).id;
          await _open(tester, shown, i);
          do {
            final overlay = walkthroughOf(tester)!;
            final screen =
                Offset.zero & tester.getSize(find.byType(WalkthroughOverlay));
            final card = _card(tester);
            final why = '$id, ${mode.name}, "${overlay.title}"';
            expect(
              screen.contains(card.topLeft) &&
                  screen.contains(card.bottomRight - const Offset(1, 1)),
              isTrue,
              reason: '$why: the card is off the screen',
            );
            for (final hole in overlay.holes) {
              expect(
                hole.deflate(1).overlaps(card),
                isFalse,
                reason: '$why: the card $card covers the lit $hole',
              );
              expect(
                screen.contains(hole.center),
                isTrue,
                reason: '$why: the lit $hole is off the screen',
              );
            }
            // Where the room beside the holes is short, the card's text
            // scrolls; count those steps.
            final scroll = tester.state<ScrollableState>(
              find.descendant(
                of: find.byKey(const ValueKey<String>('walkthrough')),
                matching: find.byType(Scrollable),
              ),
            );
            if (scroll.position.maxScrollExtent > 0) {
              scrolls.add('$why +${scroll.position.maxScrollExtent.round()}');
            }
            checked++;
          } while (await doLessonStep(tester) && walkthroughOf(tester) != null);
          await tester.pageBack();
          await tester.pumpAndSettle();
          // Back from a solved lesson, or from one whose walkthrough ended
          // on its own: whatever asked, Leave.
          final leave = find.byKey(const ValueKey<String>('lesson-leave-yes'));
          if (leave.evaluate().isNotEmpty) {
            await tester.tap(leave);
            await tester.pumpAndSettle();
          }
        }
      }
      expect(checked, greaterThan(400));
      // ignore: avoid_print
      print('${size.width.toInt()}: ${scrolls.length} steps scroll: $scrolls');
      // Owner, 2026-12-02 (TODO 175): lesson 2's "The marks" and "Place
      // {C}" were shortened so that nothing scrolls, in English.
      expect(
        scrolls.where((String s) => s.startsWith('lesson-02')),
        isEmpty,
        reason: 'lesson 2 has a card whose text scrolls',
      );
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('APP-GAM-008 the move that solves a lesson closes its card: '
      'the tips are in the solved card, above one Next lesson button the '
      'width of the card (owner, 2026-12-02)', (WidgetTester tester) async {
    await loadGameFonts(tester);
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    Progress.setMode(Mode.detective);
    for (var i = 0; i < lessons.length; i++) {
      final lesson = lessons[i];
      if (lesson.walk.any((LessonStep s) => s.act == Act.restart)) continue;
      await _open(tester, lessons, i);
      while (await doLessonStep(tester)) {}
      final id = readHeader(lesson.text).id;
      // No walkthrough card is left over the solved one.
      expect(find.byType(WalkthroughOverlay), findsNothing, reason: id);
      expect(find.text(words.caseSolved), findsOneWidget, reason: id);
      final solved = tester.getRect(find.text(words.caseSolved));
      final c = lessonCase(lesson, Mode.detective);
      for (final tip in lesson.tips) {
        final title = find.text(lessonText(tip.title, c));
        expect(title, findsOneWidget, reason: '$id ${tip.title}');
        expect(tester.getRect(title).top, greaterThan(solved.top));
      }
      final next = find.byKey(const ValueKey<String>('solved-next'));
      if (i + 1 < lessons.length) {
        expect(next, findsOneWidget, reason: id);
        for (final tip in lesson.tips) {
          expect(
            tester.getRect(next).top,
            greaterThan(
              tester.getRect(find.text(lessonText(tip.title, c))).bottom,
            ),
            reason: '$id: Next lesson comes after the tips',
          );
        }
        // The whole of the button is seen without scrolling: a tap on its
        // top and on its bottom edge reaches it.
        final button = tester.getRect(next);
        final box = tester.renderObject(next);
        for (final at in <Offset>[
          button.topCenter + const Offset(0, 3),
          button.bottomCenter - const Offset(0, 3),
        ]) {
          expect(
            tester
                .hitTestOnBinding(at)
                .path
                .any((HitTestEntry e) => e.target == box),
            isTrue,
            reason: '$id: Next lesson is cut at $at',
          );
        }
      } else {
        expect(next, findsNothing, reason: id);
      }
      if (lesson.tips.isNotEmpty) {
        await _shot(tester, 'round_end_lesson_${i + 1}');
      }
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('APP-GAM-008 Back in a lesson under way asks "Leave the '
      'lesson?": Stay keeps the step, Leave goes back (owner, 2026-12-02)', (
    WidgetTester tester,
  ) async {
    Progress.setMode(Mode.detective);
    await _open(tester, lessons, 0);
    // On the first step nothing is lost: Back leaves at once.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(CaseScreen), findsNothing);
    await tester.tap(find.byKey(const ValueKey<String>('open')));
    await tester.pumpAndSettle();
    await doLessonStep(tester);
    final title = walkthroughOf(tester)!.title;
    // The phone's Back.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey<String>('lesson-leave-ask')), findsOne);
    expect(find.text(words.lessonLeaveAsk), findsOneWidget);
    expect(
      words.lessonLeaveAsk,
      'Leave the lesson? You will start it again from the beginning.',
    );
    await tester.tap(find.byKey(const ValueKey<String>('lesson-leave-no')));
    await tester.pumpAndSettle();
    expect(find.byType(CaseScreen), findsOneWidget);
    expect(walkthroughOf(tester)!.title, title);
    // The bar's back arrow asks the same, once the walkthrough is skipped
    // (while it leads, the arrow is under its dimmed part).
    await tester.tap(find.byKey(const ValueKey<String>('walkthrough-skip')));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text(words.lessonStay), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey<String>('lesson-leave-yes')));
    await tester.pumpAndSettle();
    expect(find.byType(CaseScreen), findsNothing);
    // Opened again, the lesson starts from its beginning.
    await tester.tap(find.byKey(const ValueKey<String>('open')));
    await tester.pumpAndSettle();
    expect(find.text('1 / ${lessons.first.walk.length}'), findsOneWidget);
    // A solved lesson has nothing to lose: Back leaves at once.
    while (await doLessonStep(tester)) {}
    expect(find.text(words.caseSolved), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(CaseScreen), findsNothing);
    expect(tester.takeException(), isNull);
  });

  for (final reduced in <bool>[false, true]) {
    testWidgets('APP-GAM-008 a tap off the lit square makes it pulse and the '
        'card shake, without words${reduced ? '; with reduced motion '
                  'nothing moves' : ''} (owner, 2026-12-02)', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(360, 780);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      Progress.setMode(Mode.detective);
      await _open(tester, lessons, 0, reduced: reduced);
      while (walkthroughOf(tester)!.onNext != null) {
        await doLessonStep(tester);
      }
      final waiting = walkthroughOf(tester)!;
      final rest = _card(tester);
      final c = lessonCase(lessons.first, Mode.detective);
      final step = lessonStepOf(tester)!;
      // Another free square of the grid: on the dimmed part, so the
      // overlay takes the tap.
      final other = c.cells.firstWhere(
        (x) => c.canOccupy(x.index) && x.index != lessonSquare(c, step.square),
      );
      final text = find.byType(Text).evaluate().length;
      await tester.tapAt(squareCentre(tester, c, other.index));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 80));
      final nudged = tester.state<WalkthroughOverlayState>(
        find.byType(WalkthroughOverlay),
      );
      expect(walkthroughOf(tester)!.missed, waiting.missed + 1);
      if (reduced) {
        expect(_card(tester), rest, reason: 'the card stays still');
        expect(nudged.glow, 1);
      } else {
        expect(_card(tester).left, isNot(rest.left), reason: 'it shakes');
        expect(nudged.glow, greaterThan(0));
      }
      // No notice, no words: as many texts as before.
      expect(find.byType(Text).evaluate().length, text);
      await tester.pumpAndSettle();
      await tester.pump(WalkthroughOverlay.nudge);
      expect(_card(tester), rest);
      expect(nudged.glow, 0);
      // The step still waits for its own square.
      expect(walkthroughOf(tester)!.title, waiting.title);
      // A read step takes no nudge: a tap off it does nothing at all.
      await doLessonStep(tester);
      while (walkthroughOf(tester)!.onNext == null) {
        await doLessonStep(tester);
      }
      final read = walkthroughOf(tester)!;
      await tester.tapAt(squareCentre(tester, c, other.index));
      await tester.pumpAndSettle();
      expect(walkthroughOf(tester)!.missed, read.missed);
      expect(tester.takeException(), isNull);
    });
  }

  test('APP-GAM-008 lesson 9 counts a suspect, never the ruby, and lesson '
      '11 lights only the square left for Ava (owner, 2026-12-02)', () {
    final nine = lessons[8];
    LessonStep titled(Lesson l, String title) =>
        l.steps.firstWhere((LessonStep s) => s.title == title);
    // The ruby round (2026-12-02, GEN-059): the silent piece is a thing,
    // never counted as a man; the man with Cora is Dan, a suspect.
    final other = titled(nine, 'Exactly 1 other {man}');
    final c = lessonCase(nine, Mode.detective);
    expect(
      lessonText(other.text, c),
      'The ruby never counts in a statement about men or women. Ben is in '
      'the Bar, so the man with Cora in the Garden is Dan.',
    );
    final cora = c.people.indexWhere((Person p) => p.name == 'Cora');
    expect(
      c.clues
          .where((clue) => clue.subject == cora)
          .map((clue) => describeClue(c, clue)),
      contains('She had exactly **1** other man in her area.'),
    );
    // With the cats it reads the same, by their words.
    expect(
      lessonText(other.text, lessonCase(nine, Mode.cat), Mode.cat),
      startsWith('The mouse never counts'),
    );
    final eleven = lessons[10];
    final where = titled(eleven, 'Where {A} was');
    expect(where.spot!.squares, <String>['C1']);
  });

  testWidgets('pictures of the steps changed on 2026-12-02, when RUBY_SHOTS '
      'is set', (WidgetTester tester) async {
    if (Platform.environment['RUBY_SHOTS'] == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    Progress.setMode(Mode.detective);
    // (lesson, titles of the steps to picture)
    // The ruby round (2026-12-02): every step of the lessons whose board or
    // words changed.
    Set<String> all(int i) => <String>{for (final s in lessons[i].walk) s.title};
    for (final (index, titles) in <(int, Set<String>)>[
      (0, <String>{'{TheV}', 'Your goal'}),
      (3, <String>{'A row with one free square'}),
      (4, all(4)),
      (6, <String>{'The only one'}),
      (7, all(7)),
      (8, all(8)),
      (9, all(9)),
      (10, all(10)),
      (13, all(13)),
    ]) {
      await _open(tester, lessons, index, art: true);
      do {
        final step = lessonStepOf(tester);
        if (step != null && titles.contains(step.title)) {
          await _shot(tester, 'round_lesson_${index + 1}_${step.title}');
        }
      } while (await doLessonStep(tester) && walkthroughOf(tester) != null);
      // The end of the lesson: one card.
      await _shot(tester, 'round_lesson_${index + 1}_end');
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
    // The question Back asks, and a nudge in the middle of its shake.
    await _open(tester, lessons, 0, art: true);
    await doLessonStep(tester);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await _shot(tester, 'round_back_asks');
    await tester.tap(find.byKey(const ValueKey<String>('lesson-leave-no')));
    await tester.pumpAndSettle();
    while (walkthroughOf(tester)!.onNext != null) {
      await doLessonStep(tester);
    }
    final c = lessonCase(lessons.first, Mode.detective);
    await tester.tapAt(squareCentre(tester, c, 0));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 130));
    await _shot(tester, 'round_nudge');
    await tester.pumpAndSettle();
    Art.loaded.value = null;
  });
}
