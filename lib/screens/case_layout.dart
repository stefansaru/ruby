/// The case screen's page outside a lesson: the grids and the cards, one
/// above the other upright and side by side in landscape; and the notes a
/// tap on an area's name gives. Out of `case_screen.dart` (2026-12-09, its
/// 2000-line cap); it lays out what the case screen gives it.
library;

import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../engine/model.dart';
import '../engine/tier.dart';
import '../engine/wording.dart';
import '../services/packs.dart';
import '../widgets/case_grid.dart';

/// The page of a case: [grids] over [cards] upright, the grids at most
/// 58% of the height; side by side when the room is wider than high, the
/// grids' column only as wide as the grids drawn at the height there is
/// ([landscapeGridsWidth]), the rest to the cards (owner, 2026-12-09, R09;
/// APP-UX-033). Until that day the grids had three fifths of the width
/// whatever their size, and a short grid left 90 to 110 pixels empty
/// beside it while the cards wrapped at one to three words a line.
class CasePage extends StatelessWidget {
  const CasePage({
    required this.box,
    required this.c,
    required this.numbers,
    required this.grids,
    required this.cards,
    super.key,
  });

  final BoxConstraints box;
  final CaseDef c;
  final bool numbers;
  final Widget grids;
  final Widget cards;

  /// The padding round the grids.
  static const double pad = 8;

  @override
  Widget build(BuildContext context) {
    if (box.maxWidth > box.maxHeight) {
      return Row(
        children: <Widget>[
          SizedBox(
            width: landscapeGridsWidth(
              c,
              Size(box.maxWidth, box.maxHeight),
              numbers: numbers,
              label: c.grids.length > 1 ? gridLabelHeight(context) : 0,
            ),
            child: Padding(
              padding: const EdgeInsets.all(pad),
              child: Align(alignment: Alignment.topCenter, child: grids),
            ),
          ),
          Expanded(child: cards),
        ],
      );
    }
    return Column(
      children: <Widget>[
        ConstrainedBox(
          constraints: BoxConstraints(maxHeight: box.maxHeight * 0.58),
          child: Padding(padding: const EdgeInsets.all(pad), child: grids),
        ),
        Expanded(child: cards),
      ],
    );
  }
}

/// The height of the name over each grid of a case with two.
double gridLabelHeight(BuildContext context) {
  final painter = TextPainter(
    text: TextSpan(text: 'Hg', style: Theme.of(context).textTheme.labelLarge),
    textDirection: TextDirection.ltr,
    textScaler: MediaQuery.textScalerOf(context),
  )..layout();
  final height = painter.height;
  painter.dispose();
  return height;
}

/// How wide the grids' column is in landscape in [room] (R09): the grids
/// side by side, each drawn as large as the height allows ([label] taken
/// off for the name over each), with [CasePage.pad] round them; never
/// more than three fifths of the width, as before 2026-12-09, so the cards
/// keep two fifths at least.
double landscapeGridsWidth(
  CaseDef c,
  Size room, {
  required bool numbers,
  double label = 0,
}) {
  const pad = CasePage.pad;
  final height = math.max(0, room.height - 2 * pad - label).toDouble();
  var widest = 0.0;
  for (final grid in c.grids) {
    final size = GridGeometry(
      grid,
      Size(double.infinity, height),
      numbers: numbers,
    ).size;
    widest = math.max(widest, size.width);
  }
  final want = widest * c.grids.length + 2 * pad;
  return math.min(want.ceilToDouble() + 1, room.width * 0.6);
}

/// The level of case [index] of [pack]: the level whose pack is [pack],
/// looked for first in [story]'s own packs, then by the case's text; null
/// for a pack of no level (a test's own). (Out of `case_screen.dart`,
/// 2026-12-09.)
Tier? levelOf(List<String> pack, int index, Mode story) {
  final text = pack[index];
  for (final byText in <bool>[false, true]) {
    for (final m in <Mode>[story, ...Mode.values.where((x) => x != story)]) {
      final packs = packsFor(m);
      for (final tier in tiersOf(m)) {
        final own = packs[tier.name]!;
        if (byText ? own.contains(text) : identical(own, pack)) return tier;
      }
    }
  }
  return null;
}

/// What a tap on the name of area [area] says besides opening its card:
/// the line of each rule that keeps the selected [person] out of it ("No
/// reindeer can be here." for a reindeer, "Frosty cannot be here." for
/// Frosty), and nothing for anyone else (owner, 2026-12-09, R47: "only the
/// line that keeps that piece out"; APP-UX-026). Until that day every
/// rule's line of the room was said, whoever was selected.
List<String> barredForSelected(CaseDef c, int area, int person, Mode mode) =>
    <String>[
      for (final b in c.barred)
        if (b.areas.contains(area) && b.people.contains(person))
          words.barredHere(c, b, mode),
    ];
