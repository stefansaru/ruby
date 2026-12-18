/// The floor styles: two areas that touch and have the same floor are
/// never drawn with the same drawing of it (owner, 2026-12-14, input/22,
/// 23 and 25.jpeg: "unclear where adjacent rooms on the same floor end",
/// the school's Gym and Hall on one wood, the ship's Deck and Bow on one
/// deck: "more floor styles, adjacent areas never share one").
///
/// A floor of [floorStyleCounts] is drawn in that many styles: style 0 its
/// own drawing (`floors/wood`), style n the drawing `floors/wood_<n + 1>`
/// (`floors/wood_2`, a pale ash; `floors/wood_3`, an oak herringbone).
/// Each area takes the first style that no area it touches on the same
/// floor has taken before it, in the order of the case's areas, so the first area
/// of a floor keeps the drawing it always had. The floors not listed (the
/// grounds of the open air, the water) keep one drawing: two areas of one
/// ground outdoors are parted by a shade and, on grass, a bush line
/// (docs/Borders.md 1 and 15).
library;

import '../data/christmas.dart' show floorOf;
import '../engine/model.dart';

/// How many drawings each floor has (docs/Art.md 16; the counts measured
/// on the packs on 2026-12-14: three areas of wood or carpet touch one
/// another at most, two of the others).
const Map<String, int> floorStyleCounts = <String, int>{
  'wood': 3,
  'carpet': 3,
  'tile': 2,
  'stone': 2,
  'metal': 2,
  'deck': 2,
  'festive_carpet': 2,
  'straw': 2,
};

/// The name of style [style] of floor [floor]'s drawing (without the
/// folder): `wood`, `wood_2`, `wood_3`.
String floorStyleName(String floor, int style) =>
    style <= 0 ? floor : '${floor}_${style + 1}';

/// The style of every area of [c], by the area's index (0 for an area
/// whose floor has one drawing).
List<int> floorStyles(CaseDef c) => _styles(c).$1;

/// Whether [floorStyles] keeps every two touching areas of one floor apart
/// in [c]: false only where the floor has too few drawings for the areas
/// that touch (three stone areas each touching the other two, with two
/// stones: cat-tutorial-178 of the packs of 2026-12-18), which first fit
/// then styles as before.
bool floorStylesApart(CaseDef c) => _styles(c).$2;

(List<int>, bool) _styles(CaseDef c) {
  final floors = <String?>[for (final a in c.areas) floorOf(a.name, c.setting)];
  final touching = <int, Set<int>>{};
  for (final x in c.cells) {
    for (final side in Side.values) {
      final n = c.neighbor(x.index, side);
      if (n < 0) continue;
      final other = c.cells[n].area;
      if (other == x.area || floors[other] != floors[x.area]) continue;
      (touching[x.area] ??= <int>{}).add(other);
    }
  }
  final out = List<int>.filled(c.areas.length, 0);
  // Each area in turn takes the lowest style no earlier neighbour holds; a
  // dead end goes back and tries the next style of an earlier area (since
  // 2026-12-18: cat-tutorial-178's Courtyard and Stairwell shared a stone,
  // the first-fit pass having spent both stones). Where first fit
  // succeeds, the search finds the same styles, so no other board changed.
  bool place(int a) {
    if (a == c.areas.length) return true;
    final count = floorStyleCounts[floors[a]] ?? 1;
    if (count <= 1) return place(a + 1);
    final taken = <int>{
      for (final b in touching[a] ?? const <int>{})
        if (b < a) out[b],
    };
    for (var style = 0; style < count; style++) {
      if (taken.contains(style)) continue;
      out[a] = style;
      if (place(a + 1)) return true;
    }
    return false;
  }

  if (place(0)) return (out, true);
  // No way to keep every pair apart: first fit, as before.
  for (var a = 0; a < c.areas.length; a++) {
    final count = floorStyleCounts[floors[a]] ?? 1;
    if (count <= 1) continue;
    final taken = <int>{
      for (final b in touching[a] ?? const <int>{})
        if (b < a) out[b],
    };
    var style = 0;
    while (taken.contains(style)) {
      style++;
    }
    out[a] = style % count;
  }
  return (out, false);
}

/// The floors drawn in planks, whose planks run one way.
const Set<String> plankFloors = <String>{'wood', 'deck'};

/// Whether each area of [c] (by index) has its planks turned a quarter:
/// two areas in planks that touch never run the same way (owner,
/// 2026-12-14, R26-11, input/40 and 41.jpeg: the Cabin, the Bridge and the
/// Deck of the boat all ran one way). Each area turns when an area in planks
/// it touches, earlier in the case's order, did not.
List<bool> plankTurns(CaseDef c) {
  final floors = <String?>[for (final a in c.areas) floorOf(a.name, c.setting)];
  final out = List<bool>.filled(c.areas.length, false);
  final touching = <int, Set<int>>{};
  for (final x in c.cells) {
    if (!plankFloors.contains(floors[x.area])) continue;
    for (final side in Side.values) {
      final n = c.neighbor(x.index, side);
      if (n < 0) continue;
      final other = c.cells[n].area;
      if (other == x.area || !plankFloors.contains(floors[other])) continue;
      (touching[x.area] ??= <int>{}).add(other);
    }
  }
  for (var a = 0; a < c.areas.length; a++) {
    final before = <bool>{
      for (final b in touching[a] ?? const <int>{})
        if (b < a) out[b],
    };
    out[a] = before.contains(false) && !before.contains(true);
  }
  return out;
}
