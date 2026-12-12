// A case left half done comes back as it was (owner, 2026-12-12, bravo,
// TODO 81; APP-GAM-012): the pieces, the player's crosses, who is selected
// and the undo history, with no word said; Start again and a solve forget
// it; a lesson is never kept; a kept board that no longer fits, or that
// cannot be read, is forgotten without a word and never breaks the case.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/lessons.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/saved_boards.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/taps.dart';

final List<String> _pack = casePacks['tutorial']!;

CaseSession _session(WidgetTester tester) => tester
    .widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')))
    .session;

/// Opens case [index] of [pack] afresh, as from its list.
Future<CaseDef> _open(
  WidgetTester tester, {
  List<String>? pack,
  int index = 0,
}) async {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 2.5;
  addTearDown(tester.view.reset);
  final shown = pack ?? _pack;
  await tester.pumpWidget(
    MaterialApp(
      key: UniqueKey(),
      theme: themeFor(),
      home: CaseScreen(pack: shown, index: index),
    ),
  );
  await tester.pumpAndSettle();
  return parseCase(shown[index]);
}

/// Leaves the case: the screen goes, as Back takes it away.
Future<void> _leave(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pumpAndSettle();
}

Future<void> _place(WidgetTester tester, CaseDef c, int p, int cell) async {
  final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
  await tester.ensureVisible(card);
  await tester.pumpAndSettle();
  if (_session(tester).selected != p) {
    await tester.tapAt(tester.getTopLeft(card) + const Offset(12, 12));
    await tester.pump();
  }
  await tapSquare(tester, c, cell);
  await tester.pumpAndSettle();
}

/// A square nobody is meant to stand on, free on the board.
int _spare(CaseDef c, CaseSession s) => c.cells
    .map((Cell x) => x.index)
    .firstWhere(
      (int x) =>
          c.canOccupy(x) &&
          c.cells[x].kind < 0 &&
          !c.solution!.contains(x) &&
          !s.pos.contains(x) &&
          !s.crossedOut.contains(x),
    );

String _key(CaseDef c) => SavedBoards.keyOf(mode: Mode.detective, id: c.id);

void main() {
  setUp(() => Progress.init(MemoryStore()));

  testWidgets('APP-GAM-012 placed, left and come back: the same board, '
      'crosses, selection and undo history', (tester) async {
    var c = await _open(tester);
    await _place(tester, c, 0, c.solution![0]);
    await _place(tester, c, 1, c.solution![1]);
    await setXMode(tester, on: true);
    final cross = _spare(c, _session(tester));
    await tapSquare(tester, c, cross);
    await tester.pumpAndSettle();
    final pos = List<int>.of(_session(tester).pos);
    final selected = _session(tester).selected;
    await _leave(tester);
    expect(SavedBoards.kept, <String>[_key(c)]);

    c = await _open(tester);
    final back = _session(tester);
    expect(back.pos, pos);
    expect(back.notes, <int>{cross});
    expect(back.selected, selected);
    // The undo history came back too: the cross, then the two people.
    expect(back.undo(), isTrue);
    expect(back.notes, isEmpty);
    expect(back.undo(), isTrue);
    expect(back.undo(), isTrue);
    expect(back.empty, isTrue);
  });

  testWidgets('APP-GAM-012 the board is kept as it changes, so a phone '
      'that closes the app loses nothing', (tester) async {
    final c = await _open(tester);
    await _place(tester, c, 0, c.solution![0]);
    // Still on the case: what is kept already holds the piece.
    final kept = SavedBoards.read(_key(c));
    final s = CaseSession(c);
    expect(s.resume(kept, caseFingerprint(_pack[0])), isTrue);
    expect(s.pos[0], c.solution![0]);
  });

  testWidgets('APP-GAM-012 Start again forgets the kept board', (tester) async {
    var c = await _open(tester);
    await _place(tester, c, 0, c.solution![0]);
    expect(SavedBoards.read(_key(c)), isNotNull);
    await tester.tap(find.byTooltip(words.restartButton));
    await tester.pumpAndSettle();
    expect(SavedBoards.read(_key(c)), isNull);
    expect(SavedBoards.kept, isEmpty);
    await _leave(tester);
    c = await _open(tester);
    expect(_session(tester).empty, isTrue);
  });

  testWidgets('APP-GAM-012 a solved case forgets its kept board and opens '
      'empty again', (tester) async {
    var c = await _open(tester);
    final session = _session(tester);
    final last = c.people.length - 1;
    await _place(tester, c, 0, c.solution![0]);
    for (var p = 1; p < last; p++) {
      session.place(p, c.solution![p]);
    }
    await _place(tester, c, last, c.solution![last]);
    expect(session.solved, isTrue);
    expect(SavedBoards.read(_key(c)), isNull);
    await _leave(tester);
    expect(SavedBoards.kept, isEmpty);
    c = await _open(tester);
    expect(_session(tester).empty, isTrue);
  });

  testWidgets('APP-GAM-012 each case keeps its own board', (tester) async {
    var c = await _open(tester);
    await _place(tester, c, 0, c.solution![0]);
    await _leave(tester);
    final other = await _open(tester, index: 1);
    expect(_session(tester).empty, isTrue);
    await _place(tester, other, 0, other.solution![0]);
    await _leave(tester);
    expect(SavedBoards.kept, <String>[_key(other), _key(c)]);
    c = await _open(tester);
    expect(_session(tester).pos[0], c.solution![0]);
  });

  testWidgets('APP-GAM-012 a kept board of a case made again, or that '
      'cannot be read, is forgotten without a word', (tester) async {
    final c = parseCase(_pack[0]);
    for (final bad in <String>[
      'garbage',
      '1|${caseFingerprint('another case')}|-1;;0',
      '1|${caseFingerprint(_pack[0])}|${'x;' * 3}',
    ]) {
      Progress.init(MemoryStore());
      SavedBoards.write(_key(c), bad);
      await _open(tester);
      expect(tester.takeException(), isNull);
      expect(_session(tester).empty, isTrue, reason: bad);
      expect(SavedBoards.read(_key(c)), isNull, reason: bad);
      // The case plays on.
      await _place(tester, c, 0, c.solution![0]);
      expect(_session(tester).pos[0], c.solution![0]);
      await _leave(tester);
    }
  });

  testWidgets('APP-GAM-012 a lesson is never kept', (tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: themeFor(),
        home: CaseScreen.lesson(lessons: lessons, index: 0),
      ),
    );
    await tester.pumpAndSettle();
    final s = _session(tester);
    final free = s.c.cells.map((Cell x) => x.index).firstWhere(s.c.canOccupy);
    s.place(0, free);
    await _leave(tester);
    expect(SavedBoards.kept, isEmpty);
  });

  test('APP-GAM-012 at most ${SavedBoards.cap} boards are kept, the oldest '
      'forgotten, and the list survives a restart', () {
    final store = MemoryStore();
    Progress.init(store);
    for (var i = 0; i < SavedBoards.cap + 5; i++) {
      SavedBoards.write('detective:case-$i', 'board $i');
    }
    expect(SavedBoards.kept, hasLength(SavedBoards.cap));
    expect(SavedBoards.kept.first, 'detective:case-${SavedBoards.cap + 4}');
    expect(SavedBoards.read('detective:case-0'), isNull);
    expect(store.read('board.detective:case-0'), isNull);
    expect(SavedBoards.read('detective:case-5'), 'board 5');
    // Played again, a case goes first.
    SavedBoards.write('detective:case-5', 'board 5 again');
    expect(SavedBoards.kept.first, 'detective:case-5');
    Progress.init(store);
    expect(SavedBoards.kept, hasLength(SavedBoards.cap));
    expect(SavedBoards.read('detective:case-5'), 'board 5 again');
    SavedBoards.clear('detective:case-5');
    expect(SavedBoards.read('detective:case-5'), isNull);
    expect(store.read('board.detective:case-5'), isNull);
  });

  test('APP-GAM-012 a book case is kept by its code, a case by mode and id, '
      'and an unreadable list is nothing kept', () {
    expect(
      SavedBoards.keyOf(mode: Mode.cat, id: 'cat-easy-001', book: '507261'),
      'book:507261',
    );
    expect(
      SavedBoards.keyOf(mode: Mode.christmas, id: 'christmas-easy-001'),
      'christmas:christmas-easy-001',
    );
    final store = MemoryStore()..write('boards', ',,,a,a,');
    Progress.init(store);
    expect(SavedBoards.kept, <String>['a']);
    expect(SavedBoards.read('a'), isNull);
  });
}
