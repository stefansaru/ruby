// A half-solved board kept as text and put back (APP-GAM-012; owner,
// 2026-12-12, bravo, TODO 81): the engine writes and reads the text, and
// refuses anything that does not fit the case, without ever throwing.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';

import 'fixtures.dart';

void main() {
  final c = parseCase(starterCase);
  final fp = caseFingerprint(starterCase);
  final free = <int>[
    for (final x in c.cells)
      if (c.canOccupy(x.index)) x.index,
  ];

  /// A session with two people placed (one by a tap), a cross and Ben
  /// selected.
  CaseSession played() {
    final s = CaseSession(c)
      ..place(0, c.solution![0])
      ..place(1, c.solution![1]);
    final spare = free.firstWhere(
      (int x) => !s.pos.contains(x) && !c.solution!.contains(x),
    );
    s
      ..toggleNote(spare)
      ..select(2);
    return s;
  }

  test('APP-GAM-012 the saved text puts back the board, the crosses, the '
      'selection and the undo history', () {
    final s = played();
    final back = CaseSession(c);
    expect(back.resume(s.toSaved(fp), fp), isTrue);
    expect(back.pos, s.pos);
    expect(back.notes, s.notes);
    expect(back.selected, 2);
    // Three actions to undo, as in the session it was saved from.
    expect(back.undo(), isTrue);
    expect(back.notes, isEmpty);
    expect(back.undo(), isTrue);
    expect(back.pos[1], -1);
    expect(back.undo(), isTrue);
    expect(back.empty, isTrue);
    expect(back.undo(), isFalse);
  });

  test('APP-GAM-012 the text is the same however often it is made, and '
      'a stroke of crosses under way is kept without being ended', () {
    final s = played();
    expect(s.toSaved(fp), s.toSaved(fp));
    final spare = free.lastWhere(
      (int x) => !s.pos.contains(x) && !s.notes.contains(x),
    );
    expect(s.startNotes(spare), isTrue);
    final text = s.toSaved(fp);
    expect(s.stroke, isTrue, reason: 'the stroke goes on');
    final back = CaseSession(c);
    expect(back.resume(text, fp), isTrue);
    expect(back.notes, contains(spare));
    expect(back.undo(), isTrue);
    expect(back.notes, isNot(contains(spare)));
  });

  test('APP-GAM-012 only the last ${CaseSession.savedHistory} boards of the '
      'undo history are kept', () {
    final s = CaseSession(c);
    final spare = free.firstWhere((int x) => !c.solution!.contains(x));
    for (var i = 0; i < CaseSession.savedHistory + 20; i++) {
      s.toggleNote(spare);
    }
    final back = CaseSession(c);
    expect(back.resume(s.toSaved(fp), fp), isTrue);
    var undone = 0;
    while (back.undo()) {
      undone++;
    }
    expect(undone, CaseSession.savedHistory);
  });

  test('APP-GAM-012 a board saved on another case, or a case made again, '
      'is refused and nothing changes', () {
    final text = played().toSaved(fp);
    final s = CaseSession(c)..place(0, c.solution![0]);
    expect(s.resume(text, caseFingerprint('$starterCase ')), isFalse);
    expect(s.pos.where((int x) => x >= 0), hasLength(1));
    expect(caseFingerprint(starterCase), fp);
    expect(fp, hasLength(8));
  });

  test('APP-GAM-012 a solved board is never put back', () {
    final s = CaseSession(c);
    for (final (p, x) in c.solution!.indexed) {
      s.place(p, x);
    }
    expect(CaseSession(c).resume(s.toSaved(fp), fp), isFalse);
  });

  test('APP-GAM-012 corrupt or foreign text is refused, never thrown', () {
    final good = played().toSaved(fp);
    final people = c.people.length;
    final minus = List<int>.filled(people, -1);
    final blocked = c.cells
        .map((Cell x) => x.index)
        .firstWhere((int x) => !c.canOccupy(x));
    String one(List<int> at, [String crosses = '', int selected = 0]) =>
        '1|$fp|${at.join(',')};$crosses;$selected';
    final bad = <String?>[
      null,
      '',
      '|',
      'garbage',
      '2${good.substring(1)}',
      good.replaceFirst(fp, 'deadbeef'),
      '$good|',
      '$good|1,2',
      good.replaceAll(',', ',x'),
      one(minus.sublist(1)),
      one(<int>[...minus, -1]),
      one(<int>[c.cells.length, ...minus.sublist(1)]),
      one(<int>[-2, ...minus.sublist(1)]),
      one(<int>[blocked, ...minus.sublist(1)]),
      one(<int>[free[0], free[0], ...minus.sublist(2)]),
      one(minus, '$blocked'),
      one(minus, '${free[0]},${free[0]}'),
      one(minus, '-1'),
      one(<int>[free[0], ...minus.sublist(1)], '${free[0]}'),
      one(minus, '', people),
      one(minus, '', -1),
      one(minus, '', 99999999999),
      '1|$fp|;;',
      '1|$fp|${'9' * 40};;0',
    ];
    for (final text in bad) {
      final s = CaseSession(c)..place(0, c.solution![0]);
      expect(() => s.resume(text, fp), returnsNormally, reason: text);
      expect(s.resume(text, fp), isFalse, reason: text);
      expect(s.pos[0], c.solution![0], reason: text);
    }
    // An empty board with no crosses is a board, and can be put back.
    expect(CaseSession(c).resume(one(minus), fp), isTrue);
  });

  test('APP-UX-042 the moves are counted: each action that changes the '
      'board, a stroke of crosses once, an Undo; a selection, an action that '
      'changes nothing and a board put back are none (owner, 2026-12-16, '
      'audit F1: a case is played at its first move)', () {
    final s = CaseSession(c);
    expect(s.moves, 0);
    expect(s.resume(played().toSaved(fp), fp), isTrue);
    expect(s.moves, 0, reason: 'a kept board put back');
    s.select(1);
    expect(s.moves, 0, reason: 'a selection');
    expect(s.pos[2], -1);
    s.remove(2);
    expect(s.moves, 0, reason: 'lifting one not on the board');
    expect(s.undo(), isTrue);
    expect(s.moves, 1);
    final spare = free.firstWhere(
      (int x) => !s.pos.contains(x) && !s.notes.contains(x),
    );
    expect(s.startNotes(spare), isTrue);
    expect(s.moves, 1, reason: 'a stroke counts when it ends');
    s.endNotes();
    expect(s.moves, 2);
    s.clear();
    expect(s.moves, 3);
  });
}
