// A case left half done shows the pieces placed so far in its board
// picture, on the Recent page and in a list with "Hide grids" off, and the
// picture follows the board when the case is played again (owner,
// 2026-12-16, the player audit's F2; before, the bare board).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart' show Mode;
import 'package:ruby/screens/app_theme.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/screens/recent_screen.dart';
import 'package:ruby/services/list_filter.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/case_picture.dart';
import 'package:ruby/widgets/case_picture_cache.dart';

import '../support/taps.dart';

Future<void> wait(WidgetTester tester, [int tenths = 20]) async {
  // No pumpAndSettle: the mark of the case played last pulses.
  for (var i = 0; i < tenths; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// The people placed on the board the picture of case [c] draws.
List<int> placedIn(WidgetTester tester, CaseDef c, String key) {
  final picture = tester.widget<CasePicture>(find.byKey(ValueKey<String>(key)));
  final session = CasePicture.sessionOf(
    c,
    solved: picture.solved,
    board: picture.board,
    text: picture.text,
  );
  return session.pos;
}

void main() {
  setUp(() {
    Progress.init(MemoryStore());
    CasePictureCache.instance.clear();
  });

  testWidgets('APP-UX-040 APP-UX-042 APP-GAM-012 a case left half done shows '
      'its pieces in the list picture and on the Recent page, and the '
      'picture follows a second visit', (tester) async {
    tester.view.physicalSize = const Size(411, 914);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    Progress.setMode(Mode.detective);
    ListFilters.setHideGrids(value: false);
    final pack = packsFor(Mode.detective)['easy']!;
    final c = parseCase(pack[0]);
    await tester.pumpWidget(
      MaterialApp(
        theme: themeFor(),
        home: const ModeListScreen(mode: Mode.detective),
      ),
    );
    await wait(tester);
    final rowKey = 'row-picture-${c.id}';
    expect(placedIn(tester, c, rowKey).every((int at) => at < 0), isTrue);
    // One person placed, back.
    await tester.tap(find.byKey(ValueKey<String>(c.id)));
    await wait(tester, 30);
    final free = c.cells.where((Cell x) => c.canOccupy(x.index)).toList();
    await tapSquare(tester, c, free.first.index);
    await wait(tester, 10);
    await tester.pageBack();
    await wait(tester);
    final once = placedIn(tester, c, rowKey);
    expect(once.where((int at) => at >= 0), <int>[free.first.index]);
    // Again: two more people, back; the picture follows the last move,
    // not only the first of the visit (`SavedBoards.left`).
    await tester.tap(find.byKey(ValueKey<String>(c.id)));
    await wait(tester, 30);
    final taken = <Cell>[free.first];
    for (var k = 0; k < 2; k++) {
      final next = free.firstWhere(
        (Cell x) => taken.every((Cell t) => x.row != t.row && x.col != t.col),
      );
      taken.add(next);
      await tapSquare(tester, c, next.index);
      await wait(tester, 10);
    }
    await tester.pageBack();
    await wait(tester);
    final twice = placedIn(tester, c, rowKey);
    // The last square tapped holds a piece (a piece on a wrong square
    // stays selected, so the second tap may have moved it there).
    expect(twice, contains(taken.last.index));
    expect(twice, isNot(once));
    // The Recent page shows the same board.
    await tester.pumpWidget(
      MaterialApp(
        key: const ValueKey<String>('recent'),
        theme: themeFor(),
        home: const RecentScreen(),
      ),
    );
    await wait(tester);
    expect(placedIn(tester, c, 'recent-picture-${c.id}'), twice);
    expect(tester.takeException(), isNull);
  });

  test('APP-UX-040 a board kept for a case, or a solved one, is drawn; a '
      'board that does not fit the case is the bare board', () {
    final text = packsFor(Mode.detective)['easy']!.first;
    final c = parseCase(text);
    final played = CaseSession(c)..place(0, c.solution![0]);
    final board = played.toSaved(caseFingerprint(text));
    expect(
      CasePicture.sessionOf(c, solved: false, board: board, text: text).pos,
      played.pos,
    );
    expect(
      CasePicture.sessionOf(c, solved: false, board: 'junk', text: text).empty,
      isTrue,
    );
    expect(
      CasePicture.sessionOf(c, solved: true, board: board, text: text).pos,
      c.solution,
    );
    expect(CasePicture.sessionOf(c, solved: false).empty, isTrue);
  });
}
