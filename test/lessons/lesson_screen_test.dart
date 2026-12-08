// The owner's rulings of 2026-12-02 and 2026-12-03 on the lessons
// (APP-GAM-008): one card at the end, the step in a strip under the top bar
// with what it lights in view below it, Previous / Next / X, "Your move"
// greyed, Start or Resume tutorial, Back asks first, a tap that misses the
// lit square nudges, and the copy of lessons 9 and 11.
//
// Set RUBY_SHOTS to a folder to have the changed steps saved there as PNGs.

import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lang/lang.dart' show dropTestWordings;
import 'package:ruby/engine/lesson.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/lessons.dart';
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/main.dart' show themeFor;
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/lesson_focus.dart';
import 'package:ruby/screens/solved_card.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/ui_art.dart';
import 'package:ruby/widgets/walkthrough.dart';

import '../support/fonts.dart';
import '../support/languages.dart';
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
    testWidgets(
      'APP-GAM-008 the step is a strip under the top bar and '
      'what a step lights is on the screen below it, never under it, with '
      'the tags of the areas it names and the whole map when it fits (A1), at '
      '${size.width.toInt()}x${size.height.toInt()} in every story '
      '(owner, 2026-12-03: "Top bar instead of card")',
      (WidgetTester tester) async {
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
            // The map has the size it has without the strip.
            final mapHeight = tester
                .getSize(find.byKey(const ValueKey<String>('grid-0')))
                .height;
            do {
              final walk = walkthroughOf(tester)!;
              final step = lessonStepOf(tester)!;
              final screen =
                  Offset.zero & tester.getSize(find.byType(WalkthroughOverlay));
              final strip = walk.clear!;
              final card = _card(tester);
              final why = '$id, ${mode.name}, "${walk.title}"';
              // Right under the top bar, the width of the screen.
              expect(strip.top, lessThan(140), reason: why);
              expect(strip.width, screen.width, reason: why);
              expect(strip.contains(card.center), isTrue, reason: why);
              expect(
                tester
                    .getSize(find.byKey(const ValueKey<String>('grid-0')))
                    .height,
                closeTo(mapHeight, 0.5),
                reason: '$why: the map keeps its size',
              );
              final squares = switch (step.act) {
                Act.place || Act.lift => true,
                Act.next => switch (step.spot?.kind) {
                  SpotKind.squares ||
                  SpotKind.area ||
                  SpotKind.row ||
                  SpotKind.column => true,
                  _ => false,
                },
                _ => false,
              };
              for (final hole in walk.holes) {
                expect(
                  hole.deflate(1).overlaps(strip),
                  isFalse,
                  reason: '$why: the lit $hole is under the strip $strip',
                );
                expect(
                  screen.contains(hole.topLeft) &&
                      screen.contains(hole.bottomRight - const Offset(1, 1)),
                  isTrue,
                  reason: '$why: the lit $hole is off the screen',
                );
                // In the top bar (the lamp, Start again), or on the page
                // under the strip and seen whole there: never cut by the
                // strip nor by the bottom of the screen, but the list of
                // all the cards, which is taller than the page.
                if (hole.bottom <= strip.top) continue;
                if (squares && hole.height < 120) {
                  expect(
                    hole.width,
                    closeTo(hole.height, 1),
                    reason: '$why: a lit square is cut: $hole',
                  );
                }
                if (step.spot?.kind == SpotKind.cards) continue;
                expect(
                  hole.top,
                  greaterThan(strip.bottom + 0.5),
                  reason: '$why: the lit $hole is cut by the strip $strip',
                );
                expect(
                  hole.bottom,
                  lessThan(screen.bottom - 0.5),
                  reason: '$why: the lit $hole is cut by the bottom',
                );
              }
              // A1 (owner, 2026-12-03): the tags of the areas the step names
              // are in view below the strip, and the whole map with what is
              // lit when it all fits.
              final c = lessonCase(shown[i], mode);
              final room = Rect.fromLTRB(
                0,
                strip.bottom,
                screen.width,
                screen.bottom,
              );
              Rect cellRect(int cell) {
                final x = c.cells[cell];
                final grid = find.byKey(ValueKey<String>('grid-${x.grid}'));
                final box = tester
                    .getRect(grid)
                    .shift(-tester.getTopLeft(find.byType(WalkthroughOverlay)));
                return GridGeometry(
                  c.grids[x.grid],
                  box.size,
                  numbers: true,
                ).rectOf(x.row, x.col).shift(box.topLeft);
              }

              final said =
                  '${lessonText(step.title, c, mode)} '
                  '${lessonText(step.text, c, mode)}';
              final tags = <Rect>[
                for (final a in namedAreas(
                  c,
                  said,
                  (int a) => words.name(
                    NameKind.area,
                    c.areas[a].name,
                    place: c.setting,
                  ),
                ))
                  for (final cell in areaTagCells(c, a)) cellRect(cell),
              ];
              final map = unionOf(<Rect>[
                for (var g = 0; g < c.grids.length; g++)
                  tester
                      .getRect(find.byKey(ValueKey<String>('grid-$g')))
                      .shift(
                        -tester.getTopLeft(find.byType(WalkthroughOverlay)),
                      ),
              ])!;
              // What is lit first, then the tags, then the whole map, as
              // far as they fit: whatever fits is in view.
              final lit = unionOf(<Rect>[
                for (final hole in walk.holes)
                  if (hole.top >= strip.bottom - 0.5) hole,
              ]);
              final tagged = unionOf(tags);
              final want = focusOf(
                lit: lit,
                tags: tagged,
                map: map,
                room: room.height,
              )!;
              if (want.height + 4 <= room.height) {
                expect(
                  holds(room, want),
                  isTrue,
                  reason:
                      '$why: $want (lit $lit, tags $tagged, map $map) is '
                      'not all in view under $strip',
                );
              }
              // Where the lit place leaves room for the tags, they are in
              // view; where it leaves room for the map too, all of it is.
              if (lit == null ||
                  tagged == null ||
                  lit.expandToInclude(tagged).height + 16 <= room.height) {
                for (final tag in tags) {
                  expect(
                    holds(room, tag),
                    isTrue,
                    reason: '$why: the tag in $tag is not in view',
                  );
                }
              }
              if (lit == null && tagged == null) {
                expect(
                  holds(room, map),
                  isTrue,
                  reason: '$why: a step that lights nothing shows the map',
                );
              }
              if (want.top <= map.top + 0.5 &&
                  want.bottom >= map.bottom - 0.5) {
                expect(
                  holds(room, map),
                  isTrue,
                  reason: '$why: the map $map fits but is not all in view',
                );
              }
              // Where the strip is short, its text scrolls; count those steps.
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
            } while (await doLessonStep(tester) &&
                walkthroughOf(tester) != null);
            await tester.pageBack();
            await tester.pumpAndSettle();
            // Back from a solved lesson, or from one whose walkthrough ended
            // on its own: whatever asked, Leave.
            final leave = find.byKey(
              const ValueKey<String>('lesson-leave-yes'),
            );
            if (leave.evaluate().isNotEmpty) {
              await tester.tap(leave);
              await tester.pumpAndSettle();
            }
          }
        }
        expect(checked, greaterThan(400));
        // ignore: avoid_print
        print(
          '${size.width.toInt()}: ${scrolls.length} strips scroll: $scrolls',
        );
        // No step's text scrolls in its strip, at either size, in any story
        // (2026-12-03; the rule of 2026-12-02, TODO 175, for the card): the
        // strip grows to its text, draws its words a little smaller where
        // what a step lights needs the room, and gives up room only when
        // even that is not enough.
        expect(scrolls, isEmpty, reason: 'strips whose text scrolls');
        expect(tester.takeException(), isNull);
      },
    );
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
        // B7 (owner, 2026-12-03): the end of the tutorial says so, and its
        // button goes back to the cases.
        expect(find.text(words.lastLessonLine), findsOneWidget, reason: id);
        final back = find.byKey(const ValueKey<String>('solved-back'));
        expect(back, findsOneWidget, reason: id);
        expect(
          tester.widget<PixelButton>(back).label,
          words.backToCases,
          reason: id,
        );
        await _shot(tester, 'round_end_last_lesson');
        await tester.tap(back);
        await tester.pumpAndSettle();
        expect(find.byType(CaseScreen), findsNothing, reason: id);
        expect(find.byKey(const ValueKey<String>('open')), findsOneWidget);
      }
      if (lesson.tips.isNotEmpty && i + 1 < lessons.length) {
        await _shot(tester, 'round_end_lesson_${i + 1}');
      }
      expect(tester.takeException(), isNull);
    }
  });

  for (final size in const <Size>[Size(360, 780), Size(411, 914)]) {
    testWidgets('APP-GAM-008 A4 the tips of a solved lesson fit, or are cut '
        'at a whole line with an arrow that says more is below, in every '
        'story at ${size.width.toInt()}x${size.height.toInt()} (owner, '
        '2026-12-03)', (WidgetTester tester) async {
      await loadGameFonts(tester);
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      var cut = 0;
      for (final mode in Mode.values) {
        Progress.setMode(mode);
        final shown = lessonsFor(mode);
        for (var i = 0; i < shown.length; i++) {
          final lesson = shown[i];
          if (lesson.tips.isEmpty) continue;
          if (lesson.walk.any((LessonStep s) => s.act == Act.restart)) continue;
          await _open(tester, shown, i);
          while (await doLessonStep(tester)) {}
          final why = '${readHeader(lesson.text).id} ${mode.name}';
          final box = find.byType(TipsBox);
          expect(box, findsOneWidget, reason: why);
          final scroll = tester.state<ScrollableState>(
            find.descendant(of: box, matching: find.byType(Scrollable)),
          );
          final view = tester.getRect(
            find.descendant(of: box, matching: find.byType(Scrollable)),
          );
          // Every line of the tips is seen whole or not at all.
          for (final element
              in find
                  .descendant(of: box, matching: find.byType(RichText))
                  .evaluate()) {
            final p = element.renderObject! as RenderParagraph;
            final at = p.localToGlobal(Offset.zero);
            for (final line in p.getBoxesForSelection(
              TextSelection(
                baseOffset: 0,
                extentOffset: p.text.toPlainText().length,
              ),
            )) {
              final r = line.toRect().shift(at);
              final whole =
                  r.top >= view.top - 0.5 && r.bottom <= view.bottom + 0.5;
              final gone =
                  r.top >= view.bottom - 0.5 || r.bottom <= view.top + 0.5;
              expect(
                whole || gone,
                isTrue,
                reason: '$why: a line $r is cut by the tips box $view',
              );
            }
          }
          final more = scroll.position.maxScrollExtent > 0.5;
          final cue = find.byKey(const ValueKey<String>('solved-tips-more'));
          if (more) {
            cut++;
            expect(cue, findsOneWidget, reason: '$why: no arrow');
            final opacity = tester.widget<AnimatedOpacity>(
              find.ancestor(of: cue, matching: find.byType(AnimatedOpacity)),
            );
            expect(opacity.opacity, 1, reason: '$why: the arrow is hidden');
            // The arrow scrolls on.
            await tester.tap(cue);
            await tester.pumpAndSettle();
            expect(scroll.position.pixels, greaterThan(0), reason: why);
          }
          await _shot(
            tester,
            'a4_${mode.name}_${size.width.toInt()}_lesson_${i + 1}',
          );
          await tester.pageBack();
          await tester.pumpAndSettle();
        }
      }
      // ignore: avoid_print
      print('${size.width.toInt()}: $cut tips boxes scroll');
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('APP-GAM-008 A7 once the walkthrough has run to its end the '
      'button at the bottom reads "Replay the lesson" and starts it again '
      'on an empty board (owner, 2026-12-03)', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    Progress.setMode(Mode.detective);
    expect(words.replayLesson, 'Replay the lesson');
    var seen = 0;
    for (var i = 0; i < lessons.length; i++) {
      await _open(tester, lessons, i);
      while (await doLessonStep(tester)) {}
      if (find.text(words.caseSolved).evaluate().isEmpty) {
        // The walkthrough ended before the case was solved.
        seen++;
        final reopen = find.byKey(const ValueKey<String>('walkthrough-reopen'));
        expect(reopen, findsOneWidget);
        expect(tester.widget<PixelButton>(reopen).label, words.replayLesson);
        await tester.tap(reopen);
        await tester.pumpAndSettle();
        expect(walkthroughOf(tester)!.count, startsWith('1 / '));
        final pos = tester
            .widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')))
            .session
            .pos;
        expect(pos.every((int x) => x < 0), isTrue);
        // Closed on its first step again: "Start tutorial".
        await tester.tap(
          find.byKey(const ValueKey<String>('walkthrough-close')),
        );
        await tester.pumpAndSettle();
        expect(tester.widget<PixelButton>(reopen).label, words.walkStart);
      }
      await tester.pageBack();
      await tester.pumpAndSettle();
      final leave = find.byKey(const ValueKey<String>('lesson-leave-yes'));
      if (leave.evaluate().isNotEmpty) {
        await tester.tap(leave);
        await tester.pumpAndSettle();
      }
    }
    expect(
      seen,
      greaterThan(0),
      reason: 'a lesson whose walkthrough ends first',
    );
    expect(tester.takeException(), isNull);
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
    await tester.tap(find.byKey(const ValueKey<String>('walkthrough-close')));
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

  testWidgets('APP-GAM-008 the strip has Previous, Next and an X like the '
      "hint's bar; a step that waits says 'Your move' on a Next that is "
      'off; Previous puts the step before back as it was, its move taken '
      'back (owner, 2026-12-03)', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    Progress.setMode(Mode.detective);
    await _open(tester, lessons, 0);
    PixelButton button(String key) =>
        tester.widget<PixelButton>(find.byKey(ValueKey<String>(key)));
    List<int> board() => List<int>.of(
      tester
          .widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')))
          .session
          .pos,
    );
    // The first step: Previous is there and off; Next is on; the X.
    expect(button('walkthrough-previous').onPressed, isNull);
    expect(button('walkthrough-previous').label, words.hintPreviousButton);
    expect(button('walkthrough-next').onPressed, isNotNull);
    expect(button('walkthrough-next').label, words.walkNext);
    expect(find.byKey(const ValueKey<String>('walkthrough-close')), findsOne);
    expect(find.byTooltip(words.closeButton), findsOne);
    // On to the first step that waits for a move.
    while (walkthroughOf(tester)!.onNext != null) {
      await doLessonStep(tester);
    }
    final waiting = walkthroughOf(tester)!;
    expect(button('walkthrough-next').onPressed, isNull);
    expect(button('walkthrough-next').label, words.walkYourMove);
    expect(find.text(words.walkYourMove), findsOne);
    expect(button('walkthrough-previous').onPressed, isNotNull);
    final before = board();
    await doLessonStep(tester);
    final after = board();
    expect(after, isNot(before), reason: 'the move was made');
    expect(walkthroughOf(tester)!.title, isNot(waiting.title));
    // Previous: the step that waited, and the move taken back.
    await tester.tap(
      find.byKey(const ValueKey<String>('walkthrough-previous')),
    );
    await tester.pumpAndSettle();
    expect(walkthroughOf(tester)!.title, waiting.title);
    expect(walkthroughOf(tester)!.count, waiting.count);
    expect(board(), before);
    expect(button('walkthrough-next').onPressed, isNull);
    // The same move again moves it on to the same step.
    await doLessonStep(tester);
    expect(board(), after);
    // Back to the first step, one Previous at a time: Previous is then off.
    while (walkthroughOf(tester)!.onPrevious != null) {
      await tester.tap(
        find.byKey(const ValueKey<String>('walkthrough-previous')),
      );
      await tester.pumpAndSettle();
    }
    expect(walkthroughOf(tester)!.count, startsWith('1 / '));
    expect(board().every((int x) => x < 0), isTrue);
    // And the whole lesson can still be played through to its end.
    while (await doLessonStep(tester)) {}
    expect(find.text(words.caseSolved), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-GAM-008 once the X closes the walkthrough a full-width '
      'button at the bottom opens it again: "Resume tutorial" at the step '
      'reached, with the board of that step; "Start tutorial" from the '
      'first; none on a solved lesson (owner, 2026-12-03)', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    Progress.setMode(Mode.detective);
    await _open(tester, lessons, 0);
    final reopen = find.byKey(const ValueKey<String>('walkthrough-reopen'));
    expect(reopen, findsNothing);
    // Closed on the first step: "Start tutorial".
    await tester.tap(find.byKey(const ValueKey<String>('walkthrough-close')));
    await tester.pumpAndSettle();
    expect(walkthroughOf(tester), isNull);
    expect(find.text(words.walkStart), findsOne);
    expect(words.walkStart, 'Start tutorial');
    expect(words.walkResume, 'Resume tutorial');
    // The width of the screen, at its bottom.
    final rect = tester.getRect(reopen);
    expect(rect.width, greaterThan(300));
    expect(rect.bottom, greaterThan(740));
    await tester.tap(reopen);
    await tester.pumpAndSettle();
    expect(walkthroughOf(tester)!.count, startsWith('1 / '));
    expect(reopen, findsNothing);
    // Past the first move, then closed: "Resume tutorial".
    while (walkthroughOf(tester)!.onNext != null) {
      await doLessonStep(tester);
    }
    await doLessonStep(tester);
    final reached = walkthroughOf(tester)!;
    final session = tester
        .widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')))
        .session;
    final then = List<int>.of(session.pos);
    await tester.tap(find.byKey(const ValueKey<String>('walkthrough-close')));
    await tester.pumpAndSettle();
    expect(find.text(words.walkResume), findsOne);
    // A move of the player's own after closing.
    final c = session.c;
    final free = c.cells.firstWhere(
      (x) => c.canOccupy(x.index) && session.personAt(x.index) < 0,
    );
    await tester.tapAt(squareCentre(tester, c, free.index));
    await tester.pumpAndSettle();
    expect(session.pos, isNot(then));
    await tester.tap(reopen);
    await tester.pumpAndSettle();
    expect(walkthroughOf(tester)!.title, reached.title);
    expect(walkthroughOf(tester)!.count, reached.count);
    expect(session.pos, then, reason: 'the board of that step');
    // Played to the end: solved, and no button.
    while (await doLessonStep(tester)) {}
    expect(find.text(words.caseSolved), findsOneWidget);
    expect(reopen, findsNothing);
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
      // Another free square of the grid, seen below the strip: on the
      // dimmed part, so the overlay takes the tap.
      final strip = waiting.clear!;
      final other = c.cells.firstWhere(
        (x) =>
            c.canOccupy(x.index) &&
            x.index != lessonSquare(c, step.square) &&
            squareCentre(tester, c, x.index).dy > strip.bottom + 20 &&
            squareCentre(tester, c, x.index).dy < 760,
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

  testWidgets('pictures of the steps changed on 2026-12-03, when RUBY_SHOTS '
      'is set', (WidgetTester tester) async {
    if (Platform.environment['RUBY_SHOTS'] == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    Progress.setMode(Mode.detective);
    // Problems 41, 43, 44, 45 and the audit of the same day.
    for (final (index, titles) in <(int, Set<String>)>[
      (0, <String>{'Your goal'}),
      (1, <String>{'Stuck?', 'The marks', 'One more statement'}),
      (3, <String>{'More columns than rows', 'Above the statements'}),
      (4, <String>{'A square is missing'}),
      (5, <String>{'Comparing two'}),
      (7, <String>{'Company', "{D}'s one other"}),
      (8, <String>{'Hats and glasses', 'Statements about everyone'}),
      (11, <String>{'A rule for this case'}),
      (12, <String>{'One false statement'}),
    ]) {
      await _open(tester, lessons, index, art: true);
      do {
        final step = lessonStepOf(tester);
        if (step != null && titles.contains(step.title)) {
          await _shot(
            tester,
            'text_lesson_${index + 1}_'
            '${step.title.replaceAll(RegExp('[^A-Za-z0-9]+'), '_')}',
          );
        }
      } while (await doLessonStep(tester) && walkthroughOf(tester) != null);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
    Art.loaded.value = null;
  });

  testWidgets('pictures of the steps of input/problem40 to 45 in Romanian '
      'with the strip, and the button that opens a closed walkthrough, '
      'when RUBY_SHOTS is set (2026-12-03)', (WidgetTester tester) async {
    if (Platform.environment['RUBY_SHOTS'] == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    addTearDown(dropTestWordings);
    Progress.setMode(Mode.detective);
    for (final (language, size) in <(Language, Size)>[
      (Language.ro, const Size(1080, 2340)),
      (Language.ro, const Size(1233, 2742)),
      (Language.enGb, const Size(1080, 2340)),
    ]) {
      speak(language);
      Progress.language.value = language;
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 3;
      final tag = '${language.code}_${(size.width / 3).round()}';
      // (lesson, step numbers): problem 40 and 41 (lesson 2, steps 6 and
      // 14), 42 (lesson 3, step 8), 43 (lesson 4, step 1), 44 and 45
      // (lesson 9, steps 1 and 2).
      for (final (index, steps) in <(int, Set<int>)>[
        (1, <int>{6, 14}),
        (2, <int>{8}),
        (3, <int>{1}),
        (8, <int>{1, 2}),
      ]) {
        await _open(tester, lessons, index, art: true);
        do {
          final n = int.parse(walkthroughOf(tester)!.count.split('/').first);
          if (steps.contains(n)) {
            await _shot(tester, 'strip_${tag}_lesson_${index + 1}_step_$n');
          }
          if (n >= steps.reduce(math.max)) break;
        } while (await doLessonStep(tester) && walkthroughOf(tester) != null);
        if (index == 2) {
          // Closed with the X: the button at the bottom.
          await tester.tap(
            find.byKey(const ValueKey<String>('walkthrough-close')),
          );
          await tester.pumpAndSettle();
          await _shot(tester, 'strip_${tag}_closed');
        }
        await tester.pageBack();
        await tester.pumpAndSettle();
        final leave = find.byKey(const ValueKey<String>('lesson-leave-yes'));
        if (leave.evaluate().isNotEmpty) {
          await tester.tap(leave);
          await tester.pumpAndSettle();
        }
      }
    }
    tester.view.reset();
    Art.loaded.value = null;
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
    Set<String> all(int i) => <String>{
      for (final s in lessons[i].walk) s.title,
    };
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
