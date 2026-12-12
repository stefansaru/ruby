// The clue census (TODO 5, 2026-12-10): every statement of every pack is of
// a family the engine names, and the table says which families the
// generator never draws (GEN-025: the clues of a case are a mix, and a
// family the generator never offers cannot be in the mix).
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/gen/clue_census.dart';

void main() {
  test(
    'GEN-025 every clue the engine has is named by a family of the '
    'catalogue, and the catalogue holds the four the generator never draws',
    () {
      final all = everyFamily;
      expect(all.toSet(), hasLength(all.length), reason: 'a family twice');
      // One clue of each shape.
      final shapes = <Clue, String>{
        const Is(0, InArea(<int>{1})): 'is in',
        const Is(0, InArea(<int>{1, 2})): 'is in|',
        const Is(0, Not(InArea(<int>{1}))): 'is not in',
        const Is(0, OnKind(0)): 'is on',
        const Is(0, BesideKind(0)): 'is beside',
        const Is(0, BesideKind(0, exactly: 1)): 'is beside x1',
        const Is(0, BesideKind(0, exactly: 2)): 'is beside x2',
        const Is(0, BesideKind(0, exactly: 3)): 'is beside x3',
        const Is(0, FrontOf(door: true)): 'is front door',
        const Is(0, Not(FrontOf(door: false))): 'is not front window',
        const Is(0, InRow(0)): 'is row',
        const Is(0, InCol(0)): 'is col',
        const Is(0, InGrid(0)): 'is grid',
        const Is(0, OnBorder()): 'is border',
        const Is(0, Not(GridCorner())): 'is not corner',
        const Is(0, AreaCorner()): 'is areacorner',
        const Is(0, Sees(0)): 'is sees',
        const Is(0, LineHas(0, row: true)): 'is line row',
        const Is(0, LineHas(0, row: false)): 'is line col',
        const OnlyOne(0, OnKind(0)): 'only on',
        const AllOthers(0, OnKind(0)): 'allothers on',
        const Count(OnKind(0), 2): 'count on',
        const Group(Selector.gender(Gender.male), OnBorder()): 'group border',
        const Rel(0, 1, RelKind.direction, a: -1, b: 0): 'dir (one axis)',
        const Rel(0, 1, RelKind.direction, a: -1, b: 1): 'dir (both axes)',
        const Rel(0, 1, RelKind.offset, a: 2): 'offset (one axis)',
        const Rel(0, 1, RelKind.offset, a: 2, b: -1): 'offset (both axes)',
        const Rel(0, 1, RelKind.diagonal): 'diag',
        const Rel(0, 1, RelKind.sameArea): 'with',
        const Rel(0, 1, RelKind.notSameArea): 'notwith',
        const Rel(0, 1, RelKind.sameGrid): 'samegrid',
        const Rel(0, 1, RelKind.samePosition): 'samepos',
        const Rel(0, 1, RelKind.distance, a: 3): 'dist',
        const Alone(0): 'alone',
        const AloneWith(0, <int>[1]): 'alonewith',
        const Others(0, Selector.any(), 1): 'others any',
        const Others(0, Selector.gender(Gender.female), 1): 'others m|f',
        const Others(0, Selector.trait('hat'), 1): 'others look',
        const More(0, 1): 'more',
        const Negated(Is(0, OnKind(0))): 'is on',
      };
      for (final MapEntry(:key, :value) in shapes.entries) {
        expect(familyOf(key), value);
        expect(all, contains(value));
      }
      // The four of TODO 5, by their names in the item.
      for (final f in <String>[
        'allothers on', // everyone except
        'offset (both axes)', // two-axis exact offsets
        'is beside x1', 'is beside x3', // on exactly 1 or 3 sides
        'is not front door', 'is not corner', // negated front and corner
      ]) {
        expect(all, contains(f));
      }
    },
  );

  test('GEN-025 over every shipped case every statement is of a family of '
      'the catalogue, and the table names what is never drawn', () {
    final census = ClueCensus(<String>[
      for (final pack in casePacks.values) ...pack,
      ...catPackCases,
      ...christmasPackCases,
    ]);
    expect(census.cases, 3600);
    expect(
      census.counts.keys.toSet(),
      everyFamily.toSet(),
      reason: 'a statement of a family the catalogue does not name',
    );
    var sum = 0;
    for (final n in census.counts.values) {
      sum += n.total;
      expect(
        n.byMode.values.fold(0, (int a, int b) => a + b),
        n.total,
        reason: 'every pack case is of a mode',
      );
    }
    expect(sum, census.statements);
    // What the generator never offers (listCandidates, gen_clues.dart) is
    // never drawn: "beside x1" and "not corner" (left out by the ruling of
    // 2026-12-11, TODO 340), and "everyone except", offered since but true
    // in no case yet. "beside x3" was drawn in the packs of the evening of
    // 2026-12-11 to 2026-12-12 (one Very hard case: a hedge on three sides)
    // and is not asserted either way since the stations were made again
    // (GEN-100): it hangs on one case.
    for (final f in <String>['allothers on', 'is beside x1', 'is not corner']) {
      expect(census.neverDrawn, contains(f));
    }
    // Drawn since that ruling.
    for (final f in <String>[
      'offset (both axes)',
      'is not front door',
      'is not areacorner',
    ]) {
      expect(census.neverDrawn, isNot(contains(f)));
    }
    final table = renderCensus(census);
    expect(table, contains('| `is in` |'));
    expect(table, contains('Never drawn, by clue word:'));
    expect(census.counts['is in']!.byMode[Mode.detective], greaterThan(0));
    // ignore: avoid_print
    print(table);
  });
}
