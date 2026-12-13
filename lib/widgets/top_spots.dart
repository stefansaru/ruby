/// Where the tops stand on the counters and tables (owner, 2026-12-13, on
/// the disputed 44, of the toy counter: "should define placement points for
/// additional objects on these counters", as the critters' perch points,
/// `perches.dart`). The points are data next to the art,
/// `assets/art/top_spots.json` (written by `tool/make_top_spots.py`): by
/// blank drawing (`"wide/toy_counter_h1_blank"`), several points in the
/// drawing's own art pixels from its top left, each where a top's foot (the
/// bottom middle of what it shows) stands on the table's surface. The view
/// lays each top of a table on the point nearest the middle of its part of
/// the surface, never two on one point (`BoardObjects`), so a top sits on
/// the surface, never floating past it or over another top.
library;

import 'dart:convert';
import 'dart:ui' show Offset;

/// Read from the text of `assets/art/top_spots.json`: by drawing key, its
/// points. Anything that does not read (a drawing or a point) is left out,
/// never thrown.
Map<String, List<Offset>> readTopSpots(String text) {
  final out = <String, List<Offset>>{};
  final Object? data;
  try {
    data = jsonDecode(text);
  } on FormatException {
    return out;
  }
  final drawings = data is Map ? data['drawings'] : null;
  if (drawings is! Map) return out;
  for (final MapEntry(key: key, value: points) in drawings.entries) {
    if (key is! String || points is! List) continue;
    final list = <Offset>[
      for (final p in points)
        if (p is List && p.length == 2 && p[0] is num && p[1] is num)
          Offset((p[0] as num).toDouble(), (p[1] as num).toDouble()),
    ];
    if (list.isNotEmpty) out[key] = list;
  }
  return out;
}

/// Of [spots] (shares of a drawing, x and y), the one for a top whose part
/// of the surface runs from [from] to [to] along it (shares, along x when
/// [alongX], else along y): the nearest to the part's middle among those
/// inside the part and not in [taken]; null when none is inside it.
Offset? spotFor(
  List<Offset> spots,
  double from,
  double to, {
  required bool alongX,
  Set<Offset> taken = const <Offset>{},
}) {
  final middle = (from + to) / 2;
  Offset? best;
  var bestGap = double.infinity;
  for (final s in spots) {
    if (taken.contains(s)) continue;
    final at = alongX ? s.dx : s.dy;
    if (at < from - 1e-9 || at > to + 1e-9) continue;
    final gap = (at - middle).abs();
    if (gap < bestGap) {
      bestGap = gap;
      best = s;
    }
  }
  return best;
}
