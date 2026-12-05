// GEN-077: in Detective and Christmas a piece stands on a tractor only on
// its seat at the back (the right square lying across, the top square
// standing); in Cats a cat is on either square. Owner, 2026-12-05: "Perhaps
// we should restrict the seating to only the 'back seat' in case of the
// tractor"; ruled "People seat, cats both".
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/cats.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/exact_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/gen/gen_check.dart';

import '../support/oracle.dart';

/// A small Detective case on the Farm: a tractor lying across at row 1,
/// columns 1 and 2 (its seat at column 2), and one standing at column 1,
/// rows 3 and 4 (its seat at row 3).
String farm({
  String id = 'easy-001',
  String seat = 'seat a',
  String solution = 'solution A=1:1:2 B=1:2:1 C=1:3:4 V=1:4:3',
}) =>
    'case $id\ntitle The Missing Ruby in the Field\nsetting farm\n'
    'area A Field\narea B Barn\n'
    'kind a sit tractor\nkind f block fence\n$seat\n'
    'grid Farm 4 4\n'
    'Aa1 Aa1 A.. B..\nA.. A.. Af. B..\nAa2 A.. B.. B..\nAa2 A.. B.. B..\n'
    'person A Anna f\nperson B Ben m\nperson C Cora f\nsilent V Vera f\n'
    '$solution\n';

int at(CaseDef c, int row, int col) => c.grids[0].cellAt[row - 1][col - 1];

void main() {
  group('GEN-077 the case text', () {
    test('GEN-077 only the back square of a tractor holds a piece: the '
        'right one lying across, the top one standing', () {
      final c = parseCase(farm());
      expect(c.seat, <int>{0});
      expect(c.isSeatFront(at(c, 1, 1)), isTrue);
      expect(c.canOccupy(at(c, 1, 1)), isFalse);
      expect(c.canOccupy(at(c, 1, 2)), isTrue);
      expect(c.canOccupy(at(c, 3, 1)), isTrue);
      expect(c.isSeatFront(at(c, 4, 1)), isTrue);
      expect(c.canOccupy(at(c, 4, 1)), isFalse);
      expect(c.canOccupy(at(c, 2, 1)), isTrue);
      // Without the line both squares hold a piece (a Cats case).
      final both = parseCase(farm(seat: ''));
      for (final (r, k) in const <(int, int)>[(1, 1), (1, 2), (3, 1), (4, 1)]) {
        expect(both.canOccupy(at(both, r, k)), isTrue, reason: '$r $k');
        expect(both.isSeatFront(at(both, r, k)), isFalse);
      }
    });

    test('GEN-077 the seat line is written back and read again the same', () {
      final text = writeCase(parseCase(farm()));
      expect(text, contains('\nseat a\n'));
      expect(writeCase(parseCase(text)), text);
      expect(writeCase(parseCase(farm(seat: ''))), isNot(contains('seat')));
      final c = parseCase(farm());
      expect(c.copyWith(liar: false).seat, c.seat);
      expect(() => c.seat.add(1), throwsUnsupportedError);
    });

    test('GEN-077 the parser refuses a seat line that makes no sense', () {
      for (final bad in <String>[
        'seat',
        'seat z',
        'seat f', // a fence is no seat
        'seat a a',
        'seat a\nseat a',
      ]) {
        expect(
          () => parseCase(farm(seat: bad)),
          throwsA(isA<CaseFormatException>()),
          reason: bad,
        );
      }
    });

    test("GEN-077 a stated solution with somebody on the tractor's engine is "
        'wrong; the second witness agrees on every square', () {
      expect(
        () => parseCase(
          farm(solution: 'solution A=1:1:1 B=1:2:2 C=1:3:4 V=1:4:3'),
        ),
        throwsA(isA<CaseFormatException>()),
      );
      final c = parseCase(farm());
      final o = Oracle(farm());
      for (final x in c.cells) {
        expect(
          o.canHold((x.grid, x.row, x.col)),
          c.canOccupy(x.index),
          reason: '${x.row}:${x.col}',
        );
      }
    });
  });

  group('GEN-077 the solvers and the session', () {
    test('GEN-077 no answer of the brute-force solver puts anybody on the '
        'engine', () {
      final c = parseCase(farm());
      final found = solveExact(c, limit: 200);
      expect(found, isNotEmpty);
      for (final pos in found) {
        expect(pos.any(c.isSeatFront), isFalse);
      }
    });

    test('GEN-077 a tap on the engine is refused, on the seat it places', () {
      final c = parseCase(farm());
      final s = CaseSession(c);
      expect(s.place(1, at(c, 1, 1)), isFalse);
      expect(s.place(1, at(c, 1, 2)), isTrue);
      expect(s.place(2, at(c, 4, 1)), isFalse);
    });
  });

  group('GEN-077 the data and the packs', () {
    test('GEN-077 the tractor is the one kind with a seat at the back, a '
        'kind one can be on, and a cat is on both its squares', () {
      expect(backSeatKinds, <String>{'tractor'});
      for (final place in settings) {
        for (final k in place.kinds.where((KindSpec k) => k.backSeat)) {
          expect(k.sit, isTrue);
          expect(k.vehicle, isTrue);
          expect(k.wide, isTrue);
        }
      }
      expect(catCanBeOn['tractor'], isTrue);
    });

    test('GEN-077 seatRuleFault: a Detective case with a tractor names it, '
        'a Cats case does not', () {
      expect(seatRuleFault(parseCase(farm())), isNull);
      expect(seatRuleFault(parseCase(farm(seat: ''))), contains('tractor'));
      expect(
        seatRuleFault(parseCase(farm(id: 'cat-easy-001'))),
        contains('tractor'),
      );
      expect(
        seatRuleFault(parseCase(farm(id: 'cat-easy-001', seat: ''))),
        isNull,
      );
      // A lesson or a test's case is not judged.
      expect(seatRuleFault(parseCase(farm(id: 'lesson-99', seat: ''))), isNull);
    });

    test('GEN-077 every Detective and Christmas case with a tractor has the '
        'seat line, no Cats case does, and nobody stands on an engine', () {
      var seated = 0;
      var onSeat = 0;
      for (final text in <String>[
        for (final pack in casePacks.values) ...pack,
        ...christmasPackCases,
      ]) {
        final c = parseCase(text);
        expect(seatRuleFault(c), isNull, reason: c.id);
        if (c.seat.isEmpty) continue;
        seated++;
        for (final x in c.solution!) {
          expect(c.isSeatFront(x), isFalse, reason: c.id);
          if (c.seat.contains(c.cells[x].kind)) onSeat++;
        }
      }
      expect(seated, greaterThan(5));
      expect(onSeat, greaterThan(0));
      var tractors = 0;
      for (final text in catPackCases) {
        final c = parseCase(text);
        expect(c.seat, isEmpty, reason: c.id);
        if (c.kinds.any((ObjectKind k) => k.name == 'tractor')) tractors++;
      }
      expect(tractors, greaterThan(0));
    });
  });
}
