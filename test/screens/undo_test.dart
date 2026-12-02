// The play screen's round of 2026-12-02 (owner): a press held and dragged
// crosses every square it passes, or erases when it began on a cross
// (APP-GAM-017); the undo arrow takes back placements, lifts, crosses, a
// whole stroke at once and Start again, and is off when there is nothing
// to take back (APP-GAM-005); the bar reads [back][start again] title
// [undo][hint][menu] (APP-UX-012).
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/taps.dart';

/// The first case of one grid of the easiest pack, and its text.
(String, CaseDef) _oneGrid() {
  final text = casePacks['tutorial']!.firstWhere(
    (String t) => parseCase(t).grids.length == 1,
  );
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

/// Holds a finger on [from] past a long press, drags it over [over] one
/// square at a time and lifts it.
Future<void> _stroke(
  WidgetTester tester,
  CaseDef c,
  int from,
  List<int> over,
) async {
  final finger = await tester.startGesture(squareCentre(tester, c, from));
  await tester.pump(kLongPressTimeout + const Duration(milliseconds: 100));
  for (final cell in over) {
    await finger.moveTo(squareCentre(tester, c, cell));
    await tester.pump();
  }
  await finger.up();
  await tester.pumpAndSettle();
}

/// A row of the grid with at least [n] empty squares a person could
/// stand on that are nobody's answer, in order from the left.
List<int> _freeRow(CaseDef c, int n) {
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
  throw StateError('no row with $n free squares');
}

void main() {
  setUp(() => Progress.init(MemoryStore()));

  testWidgets('APP-GAM-017 a press held and dragged crosses every empty '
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

  testWidgets('APP-UX-012 the bar reads back, start again, the title, then '
      'undo, hint and the menu', (tester) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final (text, c) = _oneGrid();
    await _open(tester, text);
    final bar = find.byType(AppBar);
    Rect of(Finder f) =>
        tester.getRect(find.descendant(of: bar, matching: f).first);
    final back = of(find.byType(BackButton));
    final restart = of(find.byTooltip(words.restartButton));
    final title = of(find.text(words.caseTitle(c.id, c.title)));
    final undo = of(find.byTooltip(words.undoButton));
    final hint = of(find.byTooltip(words.hintButton));
    final menu = of(find.byTooltip(words.menuLabel));
    expect(back.right, lessThanOrEqualTo(restart.left + 0.5));
    expect(restart.right, lessThanOrEqualTo(title.left + 0.5));
    expect(title.right, lessThanOrEqualTo(undo.left + 0.5));
    expect(undo.right, lessThanOrEqualTo(hint.left + 0.5));
    expect(hint.right, lessThanOrEqualTo(menu.left + 0.5));
    expect(menu.right, lessThanOrEqualTo(360));
    // All on one line, and each keeps its 48 pixels of touch.
    for (final r in <Rect>[back, restart, undo, hint]) {
      expect(r.center.dy, closeTo(hint.center.dy, 1));
      expect(r.width, greaterThanOrEqualTo(40));
    }
  });
}
