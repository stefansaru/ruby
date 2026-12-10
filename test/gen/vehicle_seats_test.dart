// GEN-077: which vehicles hold a piece on one square only. TODO 3 (closed
// 2026-12-10) asked for the car's front and back seat and the back half of
// the boat; the vehicle drawings of 2026-12-01 (docs/Art.md 12.12) keep a
// place for a head on each square of the car, the bus, the rickshaw, the
// sleigh, the boats, the wagon and the raft, and the owner restricted the
// tractor alone (2026-12-05: "people can be 'inside' the vehicles, in the
// front, middle (in case of buses), or back ... Perhaps we should restrict
// the seating to only the 'back seat' in case of the tractor"). So every
// two-square vehicle a piece can be on is either a back-seat kind or one
// drawn with a head place on both squares; a new vehicle must join one list.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cats.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/more_settings.dart';
import 'package:ruby/data/settings.dart';

/// The vehicles docs/Art.md 12.12 draws with "a free place for a head on
/// each of its squares": the roof of the car, the bus and the rickshaw, the
/// seats of the sleigh and the boats, the bed of the wagon, the top of the
/// raft. The tractor keeps a place on both too (its seat and its bonnet) and
/// is restricted by the owner's ruling, GEN-077.
const Set<String> headOnEachSquare = <String>{
  'car', 'bus', 'rickshaw', 'sleigh', 'boat', 'canoe', 'lifeboat', 'wagon', //
  'raft', 'toboggan', //
};

void main() {
  test('GEN-077 every long vehicle a piece can be on either seats people at '
      'the back (the tractor) or is drawn with a head place on each square: '
      'the car and the boat are the latter', () {
    final places = <SettingDef>[
      ...settings,
      ...catSettings,
      ...christmasSettings,
      ...moreSettings,
    ];
    final seen = <String>{};
    for (final place in places) {
      for (final k in place.kinds) {
        if (!k.sit || !k.wide || !k.vehicle) continue;
        seen.add(k.name);
        expect(
          k.backSeat || headOnEachSquare.contains(k.name),
          isTrue,
          reason: '${k.name} in ${place.name}: a back seat or both squares?',
        );
        expect(
          k.backSeat && headOnEachSquare.contains(k.name),
          isFalse,
          reason: '${k.name} is in both lists',
        );
      }
    }
    expect(seen, containsAll(<String>['car', 'boat', 'tractor']));
    expect(backSeatKinds, <String>{'tractor'});
    for (final name in <String>['car', 'boat']) {
      expect(backSeatKinds, isNot(contains(name)));
      expect(catCanBeOn[name], isTrue);
    }
  });
}
