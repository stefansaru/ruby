// The hint on the game's own grid (APP-GAM-006) and right or wrong at
// once (APP-GAM-015), as a player meets them on the case screen: the
// marks, the bar with its sentence, Next and Close, what ends a hint, and
// what a wrong placement does and does not do.
//
// Cases are found by what they are, never by their place in a pack.
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/person_card.dart' show nbsp, unbroken;
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/piece.dart';
import 'package:ruby/widgets/ui_art.dart';

import '../support/sentences.dart';
import '../support/taps.dart';

/// The first small everyday case on one grid for which [test] holds.
(List<String>, int, CaseDef) _caseWith(bool Function(CaseDef c) test) {
  for (final pack in casePacks.values) {
    for (var i = 0; i < pack.length; i++) {
      final c = parseCase(pack[i]);
      if (c.grids.length == 1 && c.grids.first.cols <= 6 && test(c)) {
        return (pack, i, c);
      }
    }
  }
  throw StateError('no such case in the packs');
}

HintWalk _firstWalk(CaseDef c) {
  final s = CaseSession(c);
  return hintWalk(c, s.pos, s.hint()!);
}

Future<void> _open(WidgetTester tester, List<String> pack, int index) async {
  tester.view.physicalSize = const Size(400, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      home: CaseScreen(pack: pack, index: index),
    ),
  );
  await tester.pumpAndSettle();
}

CaseGrid _grid(WidgetTester tester) =>
    tester.widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')));

Future<void> _select(WidgetTester tester, CaseDef c, int p) async {
  final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
  await tester.ensureVisible(card);
  await tester.pumpAndSettle();
  await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
  await tester.pumpAndSettle();
}

String _plain(String marked) => marked.replaceAll('**', '');

final Finder _bar = find.byKey(const ValueKey<String>('hint-bar'));
final Finder _next = find.byKey(const ValueKey<String>('hint-next'));
final Finder _close = find.byKey(const ValueKey<String>('hint-close'));

String _textOf(WidgetTester tester, String key) => unpadded(
  tester
      .widget<RichText>(
        find.descendant(
          of: find.byKey(ValueKey<String>(key)),
          matching: find.byType(RichText),
        ),
      )
      .text
      .toPlainText(),
);

void main() {
  setUp(() => Progress.init(MemoryStore()));

  for (final size in <Size>[const Size(360, 780), const Size(411, 914)]) {
    testWidgets('APP-GAM-006 Close is in the top right corner of the hint '
        'note, on the line of "Step n of m", the sentence to its left '
        '(owner, 2026-12-04), at ${size.width.toInt()} by '
        '${size.height.toInt()}', (tester) async {
      final (pack, index, c) = _caseWith(
        (CaseDef c) => !c.liar && _firstWalk(c).steps.length >= 2,
      );
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          home: CaseScreen(pack: pack, index: index),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Hint'));
      await tester.pumpAndSettle();
      final bar = tester.getRect(_bar);
      final close = tester.getRect(_close);
      final count = tester.getRect(
        find.byKey(const ValueKey<String>('hint-count')),
      );
      final text = tester.getRect(
        find.byKey(const ValueKey<String>('hint-text')),
      );
      // In the corner: its top at the top of the note, its right at the
      // right, within the note's padding.
      expect(close.top - bar.top, lessThan(8));
      expect(bar.right - close.right, lessThan(12));
      // On the line of the count, not lower.
      expect((close.center.dy - count.center.dy).abs(), lessThan(4));
      // The sentence is under it and to its left, never under the X.
      expect(text.top, greaterThanOrEqualTo(close.bottom - 1));
      expect(text.right, lessThanOrEqualTo(bar.right));
    });
  }

  // The longest sentence a first hint says, over every pack (hard-065 on
  // 2026-12-04: 514 characters, three squares named and two on a boat).
  (List<String>, int, CaseDef)? longest;
  (List<String>, int, CaseDef) longestFirst() {
    if (longest != null) return longest!;
    var most = -1;
    for (final pack in casePacks.values) {
      for (var i = 0; i < pack.length; i++) {
        final c = parseCase(pack[i]);
        final n = _firstWalk(c).steps.first.text.length;
        if (n > most) {
          most = n;
          longest = (pack, i, c);
        }
      }
    }
    return longest!;
  }

  for (final size in <Size>[const Size(360, 780), const Size(411, 914)]) {
    testWidgets('APP-GAM-006 the longest step: the note grows to its share, '
        'the sentence is cut at a whole line with an arrow under it that '
        'scrolls on, and "Last step" is in the row of the buttons '
        '(2026-12-04), at ${size.width.toInt()} by ${size.height.toInt()}', (
      tester,
    ) async {
      final (pack, index, c) = longestFirst();
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          home: CaseScreen(pack: pack, index: index),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Hint'));
      await tester.pumpAndSettle();
      final bar = tester.getRect(_bar);
      final cue = find.descendant(
        of: _bar,
        matching: find.byKey(const ValueKey<String>('solved-tips-more')),
      );
      expect(cue, findsOneWidget, reason: 'the sentence does not fit');
      final arrow = tester.getRect(cue);
      expect(
        tester
            .widget<AnimatedOpacity>(
              find.ancestor(of: cue, matching: find.byType(AnimatedOpacity)),
            )
            .opacity,
        1,
      );
      // The sentence's box ends at a whole line above the arrow.
      final shown = tester.getRect(
        find
            .ancestor(
              of: find.byKey(const ValueKey<String>('hint-text')),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      expect(shown.bottom, lessThanOrEqualTo(arrow.top + 0.5));
      // The buttons stay inside the note, "Last step" with them, under
      // the sentence.
      final previous = tester.getRect(
        find.byKey(const ValueKey<String>('hint-previous')),
      );
      expect(previous.top, greaterThanOrEqualTo(arrow.bottom - 0.5));
      expect(previous.bottom, lessThanOrEqualTo(bar.bottom));
      final lastButton = find.byKey(const ValueKey<String>('hint-last'));
      if (lastButton.evaluate().isNotEmpty) {
        expect(
          tester.getRect(lastButton).top,
          greaterThanOrEqualTo(arrow.bottom - 0.5),
        );
      }
      // A tap on the arrow scrolls on; at the end the arrow goes.
      for (var i = 0; i < 20; i++) {
        final o = tester.widget<AnimatedOpacity>(
          find.ancestor(of: cue, matching: find.byType(AnimatedOpacity)),
        );
        if (o.opacity == 0) break;
        await tester.tap(cue);
        await tester.pumpAndSettle();
      }
      expect(
        tester
            .widget<AnimatedOpacity>(
              find.ancestor(of: cue, matching: find.byType(AnimatedOpacity)),
            )
            .opacity,
        0,
      );
      expect(tester.takeException(), isNull);
    });
  }

  // A low phone on its side (a foldable folded, 882x344; a phone, 780x360):
  // the cards stand beside the grid and have the whole height, so the hint
  // takes the share it has there, not a third of the screen. Until
  // 2026-12-08 it had 34% of the height, about 117 pixels: one line of its
  // sentence and Close scrolled off the top (exploratory campaign B, F01).
  for (final size in <Size>[const Size(882, 344), const Size(780, 360)]) {
    testWidgets('APP-GAM-006 on a low screen on its side the hint note shows '
        'its count, Close, two lines of its sentence and its buttons '
        'without scrolling, at ${size.width.toInt()} by '
        '${size.height.toInt()}', (tester) async {
      final (pack, index, c) = longestFirst();
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          home: CaseScreen(pack: pack, index: index),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Hint'));
      await tester.pumpAndSettle();
      final screen = Offset.zero & size;
      // The walk's buttons: "Next" with more steps to come; when the first
      // step is the only one, Previous (greyed) is the row's one button.
      final forward = _firstWalk(c).steps.length >= 2
          ? 'hint-next'
          : 'hint-previous';
      for (final key in <String>['hint-count', 'hint-close', forward]) {
        final r = tester.getRect(find.byKey(ValueKey<String>(key)));
        expect(
          screen.contains(r.topLeft) && screen.contains(r.bottomRight),
          isTrue,
          reason: '$key at $r',
        );
        expect(
          tester
              .hitTestOnBinding(r.center)
              .path
              .any(
                (HitTestEntry e) =>
                    e.target ==
                    tester.renderObject(find.byKey(ValueKey<String>(key))),
              ),
          isTrue,
          reason: '$key is covered or cut at $r',
        );
      }
      final shown = tester.getRect(
        find
            .ancestor(
              of: find.byKey(const ValueKey<String>('hint-text')),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      // Two lines of the game's text, about 18 pixels each: the share of
      // APP-UX-033 (three quarters of the column, at least 300 pixels); B
      // asked three, with nine tenths, and the owner decides (REPORT of the
      // campaign, 2026-12-09).
      expect(shown.height, greaterThanOrEqualTo(36), reason: '$shown');
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('APP-GAM-006 the lamp puts marks on the grid and a bar above '
      'the cards; Next and the lamp step on; the marks are those of the '
      'step, black while several are left and one when one is', (tester) async {
    final (pack, index, c) = _caseWith(
      (CaseDef c) => !c.liar && _firstWalk(c).steps.length >= 3,
    );
    final walk = _firstWalk(c);
    await _open(tester, pack, index);
    expect(_bar, findsNothing);
    expect(_grid(tester).marks, isNull);

    await tester.tap(find.byTooltip('Hint'));
    await tester.pumpAndSettle();
    expect(_bar, findsOneWidget);
    final letter = c.people[walk.person].id;
    for (var i = 0; i < walk.steps.length; i++) {
      final step = walk.steps[i];
      final last = i + 1 == walk.steps.length;
      final marks = _grid(tester).marks!;
      // One mark per square the step leaves, with the person's letter.
      expect(marks.letter, letter);
      expect(marks.left, step.left);
      expect(marks.lines, step.lines);
      expect(marks.objects, step.objects);
      expect(marks.spot, isNull);
      // Struck marks only for what a later step takes away: the first
      // reason shows what it leaves.
      expect(
        marks.removed,
        step.before.length == walk.start.length ? isEmpty : step.removed,
      );
      expect(_textOf(tester, 'hint-text'), _plain(step.text));
      expect(
        find.text('Step ${i + 1} of ${walk.steps.length}'),
        findsOneWidget,
      );
      expect(_close, findsOneWidget);
      expect(_next, last ? findsNothing : findsOneWidget);
      expect(
        find.byKey(const ValueKey<String>('hint-closing')),
        last ? findsOneWidget : findsNothing,
      );
      if (last) {
        // One square is left: the mark that turns green. Nothing was
        // placed for the player.
        expect(marks.left, <int>{c.solution![walk.person]});
        expect(
          _textOf(tester, 'hint-closing'),
          'One square is left for ${c.people[walk.person].name}.',
        );
        break;
      }
      expect(marks.left.length, greaterThan(1));
      // Next and the lamp do the same.
      if (i.isEven) {
        await tester.tap(_next);
      } else {
        await tester.tap(find.byTooltip('Hint'));
      }
      await tester.pumpAndSettle();
    }
    expect(
      find.textContaining('$nbsp$nbsp·  '),
      findsNothing,
      reason: 'nobody placed',
    );
    // The lamp at the last step changes nothing.
    await tester.tap(find.byTooltip('Hint'));
    await tester.pumpAndSettle();
    expect(
      find.text('Step ${walk.steps.length} of ${walk.steps.length}'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-GAM-006 Close, a placement, lifting and Start again each '
      'end the hint, and asking again starts a new one from the new board', (
    tester,
  ) async {
    final (pack, index, c) = _caseWith(
      (CaseDef c) => !c.liar && _firstWalk(c).steps.length >= 2,
    );
    final walk = _firstWalk(c);
    await _open(tester, pack, index);
    Future<void> lamp() async {
      await tester.tap(find.byTooltip('Hint'));
      await tester.pumpAndSettle();
      expect(_bar, findsOneWidget);
      expect(find.textContaining('Step 1 of'), findsOneWidget);
    }

    await lamp();
    await tester.tap(_next);
    await tester.pumpAndSettle();
    await tester.tap(_close);
    await tester.pumpAndSettle();
    expect(_bar, findsNothing);
    expect(_grid(tester).marks, isNull);

    // Asked again, it starts again at its first step. Start again ends it.
    await lamp();
    await tester.tap(find.byTooltip('Start again'));
    await tester.pumpAndSettle();
    expect(_bar, findsNothing);

    // The player places the person the hint is about on the square it
    // leads to: the hint simply ends, and the piece is right.
    await lamp();
    await tapSquare(tester, c, walk.cell);
    await tester.pumpAndSettle();
    expect(_bar, findsNothing);
    expect(_grid(tester).marks, isNull);
    expect(
      find.textContaining(
        '${c.people[walk.person].name}$nbsp$nbsp·  ${unbroken(words.square(c, walk.cell))}',
      ),
      findsOneWidget,
    );

    // A new hint is about somebody else, from the board as it is now.
    await lamp();
    final marks = _grid(tester).marks!;
    expect(marks.letter, isNot(c.people[walk.person].id));
    expect(marks.left.contains(walk.cell), isFalse);
    // Lifting somebody ends it too.
    await tapSquare(tester, c, walk.cell);
    await tester.pumpAndSettle();
    expect(_bar, findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-GAM-006 APP-GAM-015 a wrong placement: the piece is told '
      'wrong at once, the selection stays and nothing scrolls; the hint '
      'says why and to take it off, and takes nothing off itself', (
    tester,
  ) async {
    // Somebody whose statement about their own square fails on some free
    // square: the reason is that statement.
    late int p;
    late int wrong;
    final (pack, index, c) = _caseWith((CaseDef c) {
      if (c.liar || c.people.length < 5) return false;
      for (var q = 1; q < c.people.length; q++) {
        if (c.people[q].isSilent) continue;
        for (final x in c.cells) {
          if (!c.canOccupy(x.index) || c.solution!.contains(x.index)) continue;
          final s = CaseSession(c)..place(q, x.index);
          if (hintWalk(c, s.pos, s.hint()!).reason == WrongReason.statement) {
            p = q;
            wrong = x.index;
            return true;
          }
        }
      }
      return false;
    });
    await _open(tester, pack, index);
    await _select(tester, c, p);
    final list = tester.state<ScrollableState>(find.byType(Scrollable).last);
    final before = list.position.pixels;
    await tapSquare(tester, c, wrong);
    await tester.pumpAndSettle();
    // Still on the same card, the list where it was.
    expect(list.position.pixels, before);
    final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
    PieceView piece() => tester.widget<PieceView>(
      find.descendant(of: card, matching: find.byType(PieceView)),
    );
    expect(piece().standing, Standing.wrong);
    expect(
      find.byKey(ValueKey<String>('misplaced-${c.people[p].id}')),
      findsOneWidget,
    );
    // The next tap on a free square would place this same person: lift
    // them by their own square first, and they are selected still.
    await tapSquare(tester, c, wrong);
    await tester.pumpAndSettle();
    expect(piece().standing, Standing.waiting);
    await tapSquare(tester, c, wrong);
    await tester.pumpAndSettle();
    expect(piece().standing, Standing.wrong);

    await tester.tap(find.byTooltip('Hint'));
    await tester.pumpAndSettle();
    expect(_grid(tester).marks!.spot, wrong);
    expect(_grid(tester).marks!.left, isEmpty);
    expect(_textOf(tester, 'hint-text'), contains('said:'));
    expect(
      _textOf(tester, 'hint-text'),
      endsWith('This square does not fit that statement.'),
    );
    expect(find.text('Step 1 of 2'), findsOneWidget);
    await tester.tap(_next);
    await tester.pumpAndSettle();
    expect(
      _textOf(tester, 'hint-text'),
      startsWith('Take ${c.people[p].name} off this square and place'),
    );
    expect(_next, findsNothing);
    // The hint moved nobody.
    expect(piece().standing, Standing.wrong);

    // On their own square the card turns to "right", and the game moves
    // on to the next person.
    await tapSquare(tester, c, wrong);
    await tester.pumpAndSettle();
    await tapSquare(tester, c, c.solution![p]);
    await tester.pumpAndSettle();
    expect(piece().standing, Standing.right);
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-GAM-006 with two grids a hint marks squares on both, '
      'and a zoomed grid keeps its marks', (tester) async {
    for (final pack in casePacks.values) {
      for (var i = 0; i < pack.length; i++) {
        final c = parseCase(pack[i]);
        if (c.grids.length != 2 || c.liar) continue;
        final walk = _firstWalk(c);
        final grids = <int>{
          for (final x in walk.steps.first.left) c.cells[x].grid,
        };
        if (grids.length != 2) continue;
        await _open(tester, pack, i);
        await tester.tap(find.byTooltip('Hint'));
        await tester.pumpAndSettle();
        // The same marks are handed to both grids; each draws its own.
        for (var g = 0; g < 2; g++) {
          final grid = tester.widget<CaseGrid>(
            find.byKey(ValueKey<String>('grid-$g')),
          );
          expect(grid.marks!.left, walk.steps.first.left);
        }
        expect(tester.takeException(), isNull);
        return;
      }
    }
    fail('no case with two grids whose first hint marks both');
  });

  testWidgets('APP-GAM-006 Previous goes back a step with its marks exactly '
      'as they were: off on the first step; the bar reads "Step n of m", '
      'Close in the corner, the sentence, then Previous, Next and Last '
      'step; '
      'what a step takes from the others and the squares it speaks of are '
      'drawn', (tester) async {
    final (pack, index, c) = _caseWith(
      (CaseDef c) =>
          !c.liar &&
          _firstWalk(c).steps.length >= 4 &&
          _firstWalk(c).steps.any((WalkStep s) => s.gone.isNotEmpty),
    );
    final walk = _firstWalk(c);
    await _open(tester, pack, index);
    await tester.tap(find.byTooltip('Hint'));
    await tester.pumpAndSettle();
    final previous = find.byKey(const ValueKey<String>('hint-previous'));
    expect(previous, findsOneWidget);
    expect(find.text(words.hintPreviousButton), findsOneWidget);
    bool on() => tester.widget<PixelButton>(previous).onPressed != null;
    expect(on(), isFalse);
    // The layout the owner asked for: the count above the sentence with
    // Close beside it in the corner (2026-12-04), Previous, Next and Last
    // step under it.
    final count = tester.getRect(
      find.byKey(const ValueKey<String>('hint-count')),
    );
    final text = tester.getRect(
      find.byKey(const ValueKey<String>('hint-text')),
    );
    // What is seen of the sentence: its box, when it scrolls.
    final box = find.ancestor(
      of: find.byKey(const ValueKey<String>('hint-text')),
      matching: find.byType(Scrollable),
    );
    final visible = box.evaluate().isEmpty
        ? text
        : tester.getRect(box.first).intersect(text);
    final close = tester.getRect(_close);
    final prev = tester.getRect(previous);
    final next = tester.getRect(_next);
    expect(count.bottom, lessThanOrEqualTo(text.top + 1));
    expect(close.bottom, lessThanOrEqualTo(text.top + 1));
    expect(close.top, lessThan(prev.top));
    expect(prev.top, greaterThanOrEqualTo(visible.bottom - 1));
    expect(next.left, greaterThan(prev.left));
    if (walk.steps.length > 4) {
      final last = tester.getRect(
        find.byKey(const ValueKey<String>('hint-last')),
      );
      expect(last.top, greaterThanOrEqualTo(visible.bottom - 1));
      // Beside the buttons when there is room, else on its own line under
      // them (the bar's Wrap): never over or before Previous.
      expect(
        last.left > prev.left || last.top >= prev.bottom - 1,
        isTrue,
        reason: 'Last step $last, Previous $prev',
      );
    }

    // Step on to the end, keeping what each step drew.
    final seen = <GridMarks>[_grid(tester).marks!];
    for (var i = 1; i < walk.steps.length; i++) {
      await tester.tap(_next);
      await tester.pumpAndSettle();
      expect(on(), isTrue);
      final marks = _grid(tester).marks!;
      final step = walk.steps[i];
      expect(marks.squares, step.squares);
      expect(marks.areas, step.areas);
      expect(marks.gone.length, step.gone.length);
      seen.add(marks);
    }
    expect(_next, findsNothing);
    // And back, step by step, to the first: the same marks each time.
    for (var i = walk.steps.length - 2; i >= 0; i--) {
      await tester.tap(previous);
      await tester.pumpAndSettle();
      final marks = _grid(tester).marks!;
      expect(marks.left, seen[i].left, reason: 'step ${i + 1}');
      expect(marks.removed, seen[i].removed, reason: 'step ${i + 1}');
      expect(marks.others, seen[i].others, reason: 'step ${i + 1}');
      expect(marks.gone, seen[i].gone, reason: 'step ${i + 1}');
      expect(marks.lines, seen[i].lines, reason: 'step ${i + 1}');
      expect(_textOf(tester, 'hint-text'), _plain(walk.steps[i].text));
      expect(
        find.text('Step ${i + 1} of ${walk.steps.length}'),
        findsOneWidget,
      );
    }
    expect(on(), isFalse);
  });
}
