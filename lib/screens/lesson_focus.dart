import 'dart:ui' show Rect;

import '../engine/model.dart';

/// What a lesson's step keeps in view under its strip (owner, 2026-12-03,
/// the tutorial audit A1; APP-GAM-008): "when the map fits under the
/// strip, show all of it; otherwise keep every lit square and the tag of
/// every area the text names in view."
///
/// Pure geometry, apart from the screen: the case screen measures and
/// scrolls; this decides what to bring into view.

/// The squares where the board may write the tag of area [area] of [c]: the
/// first square of its longest stretch of top wall and of its longest
/// stretch of left wall (`CaseGrid` hangs the tag from one of them, the
/// left one when the name has more room there). Empty for an area on no
/// grid.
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
    var across = (0, 0, 0);
    var down = (0, 0, 0);
    for (var r = 0; r < grid.rows; r++) {
      var run = 0;
      for (var k = 0; k < grid.cols; k++) {
        run = mine(r, k) && !mine(r - 1, k) ? run + 1 : 0;
        if (run > across.$3) across = (r, k - run + 1, run);
      }
    }
    for (var k = 0; k < grid.cols; k++) {
      var run = 0;
      for (var r = 0; r < grid.rows; r++) {
        run = mine(r, k) && !mine(r, k - 1) ? run + 1 : 0;
        if (run > down.$3) down = (r - run + 1, k, run);
      }
    }
    if (across.$3 == 0) continue;
    out.add(grid.cellAt[across.$1][across.$2]);
    final left = grid.cellAt[down.$1][down.$2];
    if (down.$3 > across.$3 && !out.contains(left)) out.add(left);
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
