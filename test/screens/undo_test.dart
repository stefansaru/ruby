// The play screen's round of 2026-12-02 (owner), as changed on 2026-12-04:
// in X mode a drag crosses every square it passes, or erases when it began
// on a cross (APP-GAM-017); the undo arrow takes back placements, lifts,
// crosses, a whole stroke at once and Start again, and is off when there is
// nothing to take back (APP-GAM-005); the bar reads back, start again, X,
// undo, hint, menu at equal distances, with no title (APP-UX-012).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/taps.dart';

/// The first case of one grid of the easiest pack with a row of three free
/// squares to stroke over, and its text (the packs change: on 2026-12-11
/// the first such case had no such row).
(String, CaseDef) _oneGrid() {
  final text = casePacks['tutorial']!.firstWhere((String t) {
    final c = parseCase(t);
    return c.grids.length == 1 && _freeRowOrNull(c, 3) != null;
  });
  return (text, parseCase(text));
}

/// Opens the case from a page before it, so that the bar has its back
/// arrow, as in the game.
Future<void> _open(WidgetTester tester, String text) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => CaseScreen(pack: <String>[text], index: 0),
                ),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

CaseSession _session(WidgetTester tester) => tester
    .widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')))
    .session;

/// The undo arrow's button, and whether it answers a tap.
bool _undoOn(WidgetTester tester) =>
    tester
        .widget<IconButton>(find.byKey(const ValueKey<String>('undo')))
        .onPressed !=
    null;

Future<void> _undo(WidgetTester tester) async {
  await tester.tap(find.byKey(const ValueKey<String>('undo')));
  await tester.pumpAndSettle();
}

/// Turns X mode on, drags a finger from [from] over [over] one square at a
/// time, lifts it and turns X mode off again (owner, 2026-12-04).
Future<void> _stroke(
  WidgetTester tester,
  CaseDef c,
  int from,
  List<int> over,
) async {
  await setXMode(tester, on: true);
  await dragCrosses(tester, c, from, over);
  await setXMode(tester, on: false);
}

/// A row of the grid with at least [n] empty squares a person could
/// stand on that are nobody's answer, in order from the left.
List<int> _freeRow(CaseDef c, int n) =>
    _freeRowOrNull(c, n) ?? (throw StateError('no row with $n free squares'));

List<int>? _freeRowOrNull(CaseDef c, int n) {
  final grid = c.grids.first;
  for (var r = 0; r < grid.rows; r++) {
    final row = <int>[
      for (var k = 0; k < grid.cols; k++)
        if (grid.cellAt[r][k] >= 0 &&
            c.canOccupy(grid.cellAt[r][k]) &&
            !c.solution!.contains(grid.cellAt[r][k]))
          grid.cellAt[r][k],
    ];
    if (row.length >= n) return row;
  }
  return null;
}

void main() {
  setUp(() => Progress.init(MemoryStore()));

  testWidgets('APP-GAM-017 in X mode a drag crosses every empty '
      'square it passes; begun on a cross it erases; a tap stays a tap', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final (text, c) = _oneGrid();
    await _open(tester, text);
    final row = _freeRow(c, 3);

    await _stroke(tester, c, row[0], row.sublist(1));
    expect(_session(tester).notes, row.toSet());
    expect(_session(tester).stroke, isNull);

    // Begun on a cross: every cross passed goes.
    await _stroke(tester, c, row[1], <int>[row[2]]);
    expect(
      _session(tester).notes,
      row.toSet()..removeAll(<int>[row[1], row[2]]),
    );

    // A drag that begins on an empty square crosses only empty squares:
    // over a piece it passes by.
    final answer = c.solution!;
    await tapSquare(tester, c, answer[0]);
    await tester.pumpAndSettle();
    expect(_session(tester).pos[0], answer[0]);
    await _stroke(tester, c, row[1], <int>[answer[0], row[2]]);
    expect(_session(tester).pos[0], answer[0]);
    expect(_session(tester).notes.contains(answer[0]), isFalse);
    expect(_session(tester).notes, containsAll(<int>[row[1], row[2]]));
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-GAM-005 the undo arrow is off with nothing to take back; '
      'it takes back a placement, a whole stroke at once, and Start again', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final (text, c) = _oneGrid();
    await _open(tester, text);
    final answer = c.solution!;
    final row = _freeRow(c, 3);

    expect(find.byTooltip(words.undoButton), findsOneWidget);
    expect(_undoOn(tester), isFalse);

    await tapSquare(tester, c, answer[0]);
    await tester.pumpAndSettle();
    expect(_undoOn(tester), isTrue);
    await _stroke(tester, c, row[0], row.sublist(1));
    expect(_session(tester).notes, row.toSet());

    // One undo takes back the whole stroke.
    await _undo(tester);
    expect(_session(tester).notes, isEmpty);
    expect(_session(tester).pos[0], answer[0]);

    // Start again clears at once, with no question (owner, 2026-12-02:
    // "No question, Undo is enough"); one undo brings the board back.
    await tester.tap(find.byTooltip(words.restartButton));
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsNothing);
    expect(find.byType(AlertDialog), findsNothing);
    expect(_session(tester).empty, isTrue);
    expect(_undoOn(tester), isTrue);
    await _undo(tester);
    expect(_session(tester).pos[0], answer[0]);

    // The placement itself, and then nothing is left to undo.
    await _undo(tester);
    expect(_session(tester).empty, isTrue);
    expect(_undoOn(tester), isFalse);
    expect(tester.takeException(), isNull);
  });

  for (final width in <double>[360, 411]) {
    testWidgets('APP-UX-012 the bar reads back, start again, X, undo, hint '
        'and the menu at equal distances, with no title, ${width.toInt()} '
        'wide (owner, 2026-12-04)', (tester) async {
      tester.view.physicalSize = Size(width, 780);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final (text, c) = _oneGrid();
      await _open(tester, text);
      final bar = find.byType(AppBar);
      Rect of(Finder f) =>
          tester.getRect(find.descendant(of: bar, matching: f).first);
      // The whole button, its 48 pixels of touch, not its tooltip's box.
      Rect button(String tip) => of(
        find.ancestor(
          of: find.byTooltip(tip),
          matching: find.byType(IconButton),
        ),
      );
      final buttons = <Rect>[
        of(find.byType(BackButton)),
        button(words.restartButton),
        button(words.xModeButton),
        button(words.undoButton),
        button(words.hintButton),
        of(find.byType(AppMenu)),
      ];
      // No title in the bar (it shows under it when the bar is tapped).
      expect(
        find.descendant(
          of: bar,
          matching: find.text(words.caseTitle(c.id, c.title)),
        ),
        findsNothing,
      );
      // In order, on one line, each with its 48 pixels of touch, and the
      // same room between every two and at both ends.
      final gaps = <double>[buttons.first.left];
      for (var i = 0; i < buttons.length; i++) {
        expect(buttons[i].center.dy, closeTo(buttons.first.center.dy, 1));
        expect(buttons[i].width, greaterThanOrEqualTo(48), reason: 'button $i');
        if (i > 0) gaps.add(buttons[i].left - buttons[i - 1].right);
      }
      gaps.add(width - buttons.last.right);
      for (final gap in gaps) {
        expect(gap, greaterThan(0));
        expect(gap, closeTo(gaps.first, 1));
      }
    });
  }
}
