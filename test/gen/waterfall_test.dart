// The waterfall stands on the stream only, one square, never on a bridge
// (GEN-109; owner, 2026-12-19, by multiple choice: "Anywhere on the
// stream", "No, one square only", "No, stream only").
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/books/frozen_cases.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/gen/gen_check.dart';

/// The eight book cases that held a waterfall in the Lake when the books
/// were frozen (GEN-108), made again under GEN-109 with their codes.
const List<String> remade = <String>[
  'book-detective-03-21',
  'book-detective-03-22',
  'book-detective-03-28',
  'book-detective-03-29',
  'book-detective-11-102',
  'book-detective-11-103',
  'book-detective-11-107',
  'book-detective-11-109',
];

void main() {
  test('GEN-109 only a Stream lists the waterfall, in every place of every '
      'mode, and it has one shape, one square', () {
    final listing = <String>{};
    for (final s in allSettings) {
      for (final k in s.kinds.where((KindSpec k) => k.name == 'waterfall')) {
        expect(k.shapes, <Shape>[Shape.one], reason: s.id);
        for (final a in s.areas.where((AreaSpec a) => a.allows(k))) {
          expect(a.name, 'Stream', reason: '${s.id} ${a.name}');
          listing.add(s.id);
        }
      }
    }
    expect(listing, <String>{'forest', 'park'});
    expect(acrossOnly, isNot(contains('waterfall')));
    expect(objectShapes('waterfall'), <Shape>[Shape.one]);
  });

  test('GEN-109 every waterfall of every pack is one square on a Stream '
      'square, one at most, never on a plank bridge, the stream keeping its '
      'two; no Lake or Pond holds one', () {
    var seen = 0;
    final places = <String>{};
    for (final pack in <Iterable<String>>[
      ...casePacks.values,
      catPackCases,
      christmasPackCases,
    ]) {
      for (final text in pack) {
        final c = parseCase(text);
        final groups = objectsOf(c)
            .where((g) => c.kinds[c.cells[g.first].kind].name == 'waterfall')
            .toList();
        if (groups.isEmpty) continue;
        expect(groups, hasLength(1), reason: c.id);
        final group = groups.single;
        expect(group, hasLength(1), reason: c.id);
        final cell = c.cells[group.single];
        expect(c.areas[cell.area].name, 'Stream', reason: c.id);
        final bridges = c.cells.where(
          (Cell x) =>
              x.area == cell.area &&
              x.kind >= 0 &&
              plankBridgeKinds.contains(c.kinds[x.kind].name),
        );
        expect(bridges, hasLength(kindsPerRoom), reason: c.id);
        expect(bridges, isNot(contains(cell)), reason: c.id);
        seen++;
        places.add(c.setting);
      }
    }
    // The waterfall still falls, in both places that list it.
    expect(seen, greaterThan(10));
    expect(places, <String>{'forest', 'park'});
  });

  test('GEN-109 the eight frozen book cases that held a waterfall in the Lake '
      'were made again: none holds one off the stream', () {
    for (final id in remade) {
      final c = parseCase(frozenBookCases[id]!);
      for (final x in c.cells) {
        if (x.kind < 0 || c.kinds[x.kind].name != 'waterfall') continue;
        expect(c.areas[x.area].name, 'Stream', reason: id);
      }
    }
  });

  test('GEN-109 the check refuses a waterfall in a Pond and one of two '
      'squares', () {
    const inPond = '''
case x
setting park
area P Pond
area L Lawn
kind 2 block waterfall
grid Park 4 4
P.. P2. P.. P..
P.. P.. P.. P..
L.. L.. L.. L..
L.. L.. L.. L..
person A Anna f
silent V Vera f
clue A is in P
solution A=1:1:1 V=1:2:3
''';
    expect(misplacedObject(parseCase(inPond)), contains('waterfall'));
    const wide = '''
case x
setting park
area W Stream
area L Lawn
kind 2 block waterfall
grid Park 4 4
L.. L.. L.. L..
L.. L.. L.. L..
L.. L.. L.. L..
W.. W21 W21 W..
person A Anna f
silent V Vera f
clue A is in L
solution A=1:1:1 V=1:2:2
''';
    expect(misshapenObject(parseCase(wide)), isNotNull);
  });
}
