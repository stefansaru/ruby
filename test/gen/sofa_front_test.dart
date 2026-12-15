// Nothing that stands up in front of a sofa's seat (owner, 2026-12-14,
// R26-3, input/27.jpeg); no potted plant on the Cats' Roofs (R26-4).
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/gen/gen_scene.dart' show sofaFrontFault;

void main() {
  final texts = <String>[
    for (final p in casePacks.values) ...p,
    ...christmasPackCases,
    ...catPackCases,
  ];

  test('GEN-072 no case of the packs has anything standing in front of a '
      "sofa's seat; a rug may lie there", () {
    final bad = <String>[];
    for (final t in texts) {
      final c = parseCase(t);
      final fault = sofaFrontFault(c);
      if (fault != null) bad.add('${c.id}: $fault');
    }
    expect(bad, isEmpty);
  });

  test('GEN-072 the Roofs hold roof things, never a plant', () {
    var roofs = 0;
    for (final t in texts) {
      final c = parseCase(t);
      for (final x in c.cells) {
        if (c.areas[x.area].name != 'Roofs' || x.kind < 0) continue;
        roofs++;
        expect(c.kinds[x.kind].name, isNot('plant'), reason: c.id);
      }
    }
    expect(roofs, greaterThan(0));
  });

  test('GEN-072 the objects keep to the areas they fit (owner, 2026-12-14, '
      'R26-10, reviewed with ChatGPT)', () {
    const away = <String, List<String>>{
      'corner bench': <String>[
        'Gym', 'Dino Room', 'Hall', 'Mail Room', 'Post Office', 'Paint Room', //
        'Tack Room', 'Toy Bench', 'Wrapping Room', 'Bridge', 'Bow', 'Plaza', //
        'Square', 'Rose Garden',
      ],
      'log pile': <String>['Loading Bay', 'Basement', 'Wine Cellar'],
      'volleyball net': <String>['Yard'],
      'cardboard box': <String>['Hall'],
      'cat tree': <String>['Garage'],
      'wardrobe': <String>['Pantry'],
      'stool': <String>['Snowy Garden'],
      'long table': <String>['Field'],
      'small table': <String>['Field'],
      'deck hatch': <String>['Pier'],
      'school desk': <String>['Mail Room', 'Post Office'],
      'deckchair': <String>['Bow'],
      'candle': <String>['Mail Room', 'Toy Bench', 'Wrapping Room'],
      'lifeboat': <String>['Deck'],
    };
    final bad = <String>{};
    for (final t in texts) {
      final c = parseCase(t);
      for (final x in c.cells) {
        if (x.kind < 0) continue;
        final kind = c.kinds[x.kind].name;
        final area = c.areas[x.area].name;
        if (away[kind]?.contains(area) ?? false) {
          bad.add('${c.id}: $kind in $area');
        }
      }
    }
    expect(bad, isEmpty);
  });
}
