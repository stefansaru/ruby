import 'dart:ui' show Rect;

import '../engine/model.dart';

/// What a lesson's step keeps in view under its strip (owner, 2026-12-03,
/// the tutorial audit A1; APP-GAM-008): "when the map fits under the
/// strip, show all of it; otherwise keep every lit square and the tag of
/// every area the text names in view."
///
/// Pure geometry, apart from the screen: the case screen measures and
/// scrolls; this decides what to bring into view.

/// The squares where the board may write the tag of area [area] of [c]
/// (APP-UX-008, owner 2026-12-09): its top-left square, under its top
/// wall, and the left square of its lowest row with its bottom wall under
/// it (a one-square-wide area with an object on its top square, or a tag
/// moved off a head). Empty for an area on no grid.
List<int> areaTagCells(CaseDef c, int area) {
  final out = <int>[];
  for (var g = 0; g < c.grids.length; g++) {
    final grid = c.grids[g];
    bool mine(int r, int k) =>
        r >= 0 &&
        k >= 0 &&
        r < grid.rows &&
        k < grid.cols &&
        grid.cellAt[r][k] >= 0 &&
        c.cells[grid.cellAt[r][k]].area == area;
    int? first;
    int? last;
    for (var r = 0; r < grid.rows; r++) {
      for (var k = 0; k < grid.cols; k++) {
        if (!mine(r, k)) continue;
        first ??= grid.cellAt[r][k];
        // The lowest row's first square with the area's wall below it.
        if (!mine(r + 1, k) && (last == null || c.cells[last].row < r)) {
          last = grid.cellAt[r][k];
        }
      }
    }
    if (first == null) continue;
    out.add(first);
    if (last != null && last != first) out.add(last);
  }
  return out;
}

/// The areas of [c] whose name, as [nameOf] writes it, is in [text]
/// (any case): the areas a step's text names.
List<int> namedAreas(CaseDef c, String text, String Function(int) nameOf) {
  final said = text.toLowerCase();
  return <int>[
    for (var a = 0; a < c.areas.length; a++)
      if (nameOf(a).trim().isNotEmpty && said.contains(nameOf(a).toLowerCase()))
        a,
  ];
}

/// What to bring into view under the strip, in [room] pixels of height
/// with [margin] round it, in this order while it fits: what the step
/// lights ([lit], always), the tags of the areas its text names ([tags]),
/// the whole [map]. A step that lights nothing is about the board: its
/// tags, then the map. Null when there is nothing to show.
///
/// What is lit comes first because the step waits on it or speaks of it
/// (a card far below the map: the card, not the tags; the agent's
/// reading, 2026-12-03, of a rule that cannot hold both).
Rect? focusOf({
  required Rect? lit,
  required Rect? tags,
  required Rect? map,
  required double room,
  double margin = 8,
}) {
  Rect? want;
  for (final layer in <Rect?>[lit, tags, map]) {
    if (layer == null) continue;
    if (want == null) {
      want = layer;
      continue;
    }
    final more = want.expandToInclude(layer);
    if (more.height + 2 * margin <= room) want = more;
  }
  return want;
}

/// Whether [focus] holds [part] (both on the screen), give or take half a
/// pixel.
bool holds(Rect focus, Rect part) =>
    part.top >= focus.top - 0.5 && part.bottom <= focus.bottom + 0.5;

/// [rects] as one, or null for none.
Rect? unionOf(Iterable<Rect> rects) {
  Rect? all;
  for (final r in rects) {
    all = all == null ? r : all.expandToInclude(r);
  }
  return all;
}
