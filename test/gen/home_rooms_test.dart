// GEN-086: the rooms of a home keep their sizes in order (owner,
// 2026-12-10: "the bathroom should be the smaller room, and the livingroom
// the bigger room").
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/books/books.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/christmas.dart' show findSetting;
import 'package:ruby/data/layout.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/gen/gen_scene.dart';

/// The areas of grid [g] of [c] with their sizes in squares: the rule holds
/// among the rooms of one grid (a Kitchen downstairs is not measured
/// against a Bathroom upstairs; GEN-086).
(List<String>, List<int>) _rooms(CaseDef c, int g) {
  final sizes = <int, int>{};
  for (final cell in c.cells) {
    if (cell.grid == g) sizes.update(cell.area, (n) => n + 1, ifAbsent: () => 1);
  }
  final areas = sizes.keys.toList()..sort();
  return (
    <String>[for (final a in areas) c.areas[a].name],
    <int>[for (final a in areas) sizes[a]!],
  );
}

void main() {
  test('GEN-086 the rule on sizes: a bathroom or a hall no larger than a '
      'bedroom or a kitchen, the living room the largest and larger than '
      'the bathroom; other rooms bound by the living room only', () {
    bool ok(Map<String, int> rooms) =>
        homeRoomsOk(rooms.keys.toList(), rooms.values.toList());
    expect(ok({'Living Room': 8, 'Bedroom': 5, 'Bathroom': 3}), isTrue);
    expect(ok({'Living Room': 6, 'Bedroom': 5, 'Bathroom': 12}), isFalse);
    expect(ok({'Bedroom': 4, 'Bathroom': 5}), isFalse);
    expect(ok({'Bedroom': 4, 'Bathroom': 4}), isTrue);
    expect(ok({'Kitchen': 4, 'Hall': 5}), isFalse);
    expect(ok({'Kitchen': 5, 'Hall': 5}), isTrue);
    // The living room is no smaller than any other area, even a garden.
    expect(ok({'Living Room': 6, 'Garden': 7}), isFalse);
    expect(ok({'Living Room': 7, 'Garden': 7}), isTrue);
    // Strictly larger than a bathroom or a hall.
    expect(ok({'Living Room': 5, 'Hall': 5}), isFalse);
    expect(ok({'Living Room': 5, 'Bedroom': 5}), isTrue);
    // Bathroom and hall are not ranked against each other, nor bedroom
    // against kitchen.
    expect(ok({'Bathroom': 6, 'Hall': 2}), isTrue);
    expect(ok({'Bedroom': 2, 'Kitchen': 9}), isTrue);
    // No home rooms: nothing to keep.
    expect(ok({'Garden': 2, 'Garage': 9}), isTrue);
  });

  test('GEN-086 the names move between the regions drawn: the identity when '
      'the rule holds, the living room to the largest region, a bathroom '
      'or a hall off a region larger than a bedroom or a kitchen, null when '
      'no assignment keeps it', () {
    List<String>? named(List<String> names, List<int> sizes) {
      final order = homeRoomOrder(names, sizes);
      return order == null ? null : [for (final i in order) names[i]];
    }

    // Kept as drawn.
    expect(
      homeRoomOrder(['Living Room', 'Bedroom', 'Bathroom'], [8, 5, 3]),
      [0, 1, 2],
    );
    // The living room takes the largest region.
    expect(
      named(['Bathroom', 'Living Room', 'Garden'], [12, 6, 7]),
      ['Living Room', 'Bathroom', 'Garden'],
    );
    // The bathroom and the bedroom swap.
    expect(
      named(['Bathroom', 'Bedroom', 'Living Room'], [6, 4, 9]),
      ['Bedroom', 'Bathroom', 'Living Room'],
    );
    // A tie with the living room: the bathroom takes a smaller unranked room.
    expect(
      named(['Living Room', 'Hall', 'Garage'], [5, 5, 3]),
      ['Living Room', 'Garage', 'Hall'],
    );
    // No unranked room to take: no scene.
    expect(named(['Living Room', 'Hall'], [5, 5]), isNull);
    // No home rooms: the identity.
    expect(homeRoomOrder(['Garden', 'Garage'], [2, 9]), [0, 1]);
    // Whatever comes out keeps the rule.
    for (final (names, sizes) in <(List<String>, List<int>)>[
      (['Kitchen', 'Hall', 'Living Room', 'Bathroom', 'Garden'], [3, 7, 4, 6, 2]),
      (['Bedroom', 'Bathroom', 'Kitchen', 'Living Room'], [2, 9, 3, 4]),
    ]) {
      final out = named(names, sizes)!;
      expect(homeRoomsOk(out, sizes), isTrue, reason: '$out $sizes');
      expect(out.toSet(), names.toSet());
    }
  });

  test('GEN-086 every shipped case of every pack and book keeps it', () {
    var homes = 0;
    final texts = <String>[
      for (final pack in casePacks.values) ...pack,
      ...catPackCases,
      ...christmasPackCases,
      for (final e in bookEditions)
        for (final b in e.cases) b.text,
    ];
    for (final text in texts) {
      final c = parseCase(text);
      if (c.areas.any((a) => homeRoomRank.containsKey(a.name))) homes++;
      // The outdoors is not measured, nor the spine of a house laid out as
      // a plan (GEN-090; the night of 2026-12-10).
      final place = findSetting(c.setting);
      final layout = place?.layout ?? const OpenAir();
      bool measured(String name) {
        final spec = place?.areas.where((a) => a.name == name).firstOrNull;
        if (spec != null && !spec.indoor) return false;
        return !(layout is House && name == layout.spine);
      }

      for (var g = 0; g < c.grids.length; g++) {
        final (names, sizes) = _rooms(c, g);
        expect(
          homeRoomsOk(
            names,
            sizes,
            measured: <bool>[for (final n in names) measured(n)],
          ),
          isTrue,
          reason: '${c.id} grid $g: ${Map.fromIterables(names, sizes)}',
        );
      }
    }
    expect(homes, greaterThan(100));
  });
}
