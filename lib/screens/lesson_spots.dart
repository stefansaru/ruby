import 'package:flutter/material.dart';

import '../engine/lesson.dart';
import '../engine/model.dart';
import '../engine/wording.dart';
import '../theme/faces.dart';
import '../widgets/border_paint.dart' show openingSpot;
import '../widgets/case_grid.dart';
import 'lesson_focus.dart';

/// Where what a lesson's step speaks of is on the screen (APP-GAM-008):
/// the squares, the cards, the buttons, the tags of the areas it names, in
/// the coordinates of the whole screen ([screenKey]). The case screen
/// gives its keys and how to read what changes; this measures.
///
/// Taken out of `case_screen.dart` on 2026-12-03 (the file reached 2000
/// lines).
class LessonSpots {
  LessonSpots({
    required this.screenKey,
    required this.gridKeys,
    required this.cardKeys,
    required this.moreKeys,
    required this.hintKey,
    required this.restartKey,
    required this.hintBarKey,
    required this.cardsKey,
    required this.messageKey,
    required this.rulesKey,
    required this.generalKey,
    required this.caseOf,
    required this.numbers,
    required this.hintOpen,
    required this.posOf,
    required this.modeOf,
  });

  final GlobalKey screenKey;
  final List<GlobalKey> gridKeys;
  final List<GlobalKey> cardKeys;
  final List<GlobalKey> moreKeys;
  final GlobalKey hintKey;
  final GlobalKey restartKey;
  final GlobalKey hintBarKey;
  final GlobalKey cardsKey;
  final GlobalKey messageKey;
  final GlobalKey rulesKey;
  final GlobalKey generalKey;

  /// The case, whether its grid shows its numbers, whether a hint is
  /// open, where everyone is, and the story it is told in, as they are now.
  final CaseDef Function() caseOf;
  final bool Function() numbers;
  final bool Function() hintOpen;
  final List<int> Function() posOf;
  final Mode Function() modeOf;

  /// Where the widget of [key] is on the screen: one rect, or none.
  List<Rect> rectOf(GlobalKey key) {
    final box = key.currentContext?.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return const <Rect>[];
    final rect = onScreen(box, Offset.zero & box.size);
    return rect == null ? const <Rect>[] : <Rect>[rect];
  }

  /// [local], a rect in [box]'s own coordinates, on the screen: carried
  /// through every transform between them, the grid's zoom and pan
  /// included (owner, 2026-12-05, problem 107: "When i zoomed in and
  /// longpressed the barrel, the highlighted area appears misplaced";
  /// APP-UX-004). Until that day a rect was the box's top-left corner on
  /// the screen and its unzoomed size, which on a zoomed grid fell beside
  /// the squares.
  Rect? onScreen(RenderBox box, Rect local) {
    final screen = screenKey.currentContext?.findRenderObject();
    if (screen is! RenderBox) return null;
    return MatrixUtils.transformRect(box.getTransformTo(screen), local);
  }

  /// The squares [cells] on the screen.
  List<Rect> cellRects(List<int> cells) {
    final c = caseOf();
    final out = <Rect>[];
    for (final cell in cells) {
      if (cell < 0) continue;
      final at = c.cells[cell];
      final box = gridKeys[at.grid].currentContext?.findRenderObject();
      if (box is! RenderBox || !box.hasSize) continue;
      final square = GridGeometry(
        c.grids[at.grid],
        box.size,
        numbers: numbers(),
      ).rectOf(at.row, at.col);
      final rect = onScreen(box, square);
      if (rect != null) out.add(rect);
    }
    return out;
  }

  /// The holes of `ObjectSpotlight`: the squares [lit] and the doors or
  /// windows [openings] on the screen, at any zoom, each cut to the window the
  /// grids are seen through ([zoomKey]'s box), so that a square zoomed out
  /// of sight opens no hole over the cards (owner, 2026-12-05, problem 107;
  /// APP-UX-004).
  List<Rect> objectHoles(
    Set<int> lit,
    List<Opening> openings,
    GlobalKey zoomKey,
  ) {
    final all = <Rect>[
      ...cellRects(lit.toList()),
      for (final o in openings) ...openingRects(o),
    ];
    final box = zoomKey.currentContext?.findRenderObject();
    final window = box is RenderBox && box.hasSize
        ? onScreen(box, Offset.zero & box.size)
        : null;
    return clipRects(all, window);
  }

  /// Where door or window [o] is on the screen: a band along its side of its
  /// square, as wide as its opening ([openingSpot]).
  List<Rect> openingRects(Opening o) {
    final c = caseOf();
    final at = c.cells[o.cell];
    final box = gridKeys[at.grid].currentContext?.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return const <Rect>[];
    final square = GridGeometry(
      c.grids[at.grid],
      box.size,
      numbers: numbers(),
    ).rectOf(at.row, at.col);
    final rect = onScreen(box, openingSpot(square, o.side, door: o.isDoor));
    return rect == null ? const <Rect>[] : <Rect>[rect];
  }

  /// Where the lamp and Start again are, in the top bar: what is lit there
  /// is not on the page that scrolls.
  List<Rect> barRects() => <Rect>[
    for (final key in <GlobalKey>[hintKey, restartKey]) ...rectOf(key),
  ];

  /// The whole map: every grid, as one rect, or null.
  Rect? map() => unionOf(<Rect>[for (final k in gridKeys) ...rectOf(k)]);

  /// The squares that hold the tags of the areas [now]'s title and text
  /// name, as one rect (owner, 2026-12-03, audit A1), or null.
  Rect? namedTags(LessonStep now) {
    final c = caseOf();
    final mode = modeOf();
    final said =
        '${lessonText(now.title, c, mode)} '
        '${lessonText(now.text, c, mode)}';
    final areas = namedAreas(
      c,
      said,
      (int a) => words.name(NameKind.area, c.areas[a].name, place: c.setting),
    );
    return unionOf(<Rect>[
      for (final a in areas) ...cellRects(areaTagCells(c, a)),
    ]);
  }

  /// The tabs of the area names on the screen, as the grids draw them:
  /// kept clear of the dim and the lit outline of a step (owner,
  /// 2026-12-09, R45; APP-UX-008).
  List<Rect> tagRects() {
    final c = caseOf();
    final out = <Rect>[];
    for (var g = 0; g < c.grids.length; g++) {
      final box = gridKeys[g].currentContext?.findRenderObject();
      if (box is! RenderBox || !box.hasSize) continue;
      final geometry = GridGeometry(c.grids[g], box.size, numbers: numbers());
      for (final tab in areaTabs(c, geometry, tinyFace, pos: posOf())) {
        // Without the slanted end: the floor beside it stays dimmed.
        final rect = onScreen(box, tab.nameBox);
        if (rect != null) out.add(rect);
      }
    }
    return out;
  }

  /// Everything [now] lights, wherever it is.
  List<Rect> litWhole(LessonStep now) {
    final screen = screenKey.currentContext?.findRenderObject();
    if (screen is! RenderBox) return const <Rect>[];
    final c = caseOf();
    final one = rectOf;
    final squares = cellRects;
    final person = now.person.isEmpty ? -1 : lessonPerson(c, now.person);
    switch (now.act) {
      case Act.place:
        final cell = lessonSquare(c, now.square);
        // With a hint open the marks and the bar are part of the step:
        // the whole grid and the bar stay lit, and the green mark says
        // which square.
        if (hintOpen() && cell >= 0) {
          return <Rect>[
            ...one(gridKeys[c.cells[cell].grid]),
            ...one(hintBarKey),
          ];
        }
        return squares(<int>[cell]);
      case Act.hintNext:
        return <Rect>[
          ...one(hintKey),
          for (final key in gridKeys) ...one(key),
          ...one(hintBarKey),
        ];
      case Act.lift:
        return squares(<int>[posOf()[person]]);
      case Act.select:
        return one(cardKeys[person]);
      case Act.more:
        return one(moreKeys[person]);
      case Act.hint:
        return one(hintKey);
      case Act.restart:
        return one(restartKey);
      case Act.next:
        break;
    }
    final spot = now.spot;
    if (spot == null) return const <Rect>[];
    switch (spot.kind) {
      case SpotKind.grid:
        return one(gridKeys[spot.grid]);
      case SpotKind.squares:
      case SpotKind.area:
      case SpotKind.row:
      case SpotKind.column:
        return squares(spotSquares(c, spot) ?? const <int>[]);
      case SpotKind.cards:
        return one(cardsKey);
      case SpotKind.card:
        return one(cardKeys[lessonPerson(c, spot.name)]);
      case SpotKind.more:
        return one(moreKeys[lessonPerson(c, spot.name)]);
      case SpotKind.hint:
        return one(hintKey);
      case SpotKind.restart:
        return one(restartKey);
      case SpotKind.message:
        return one(messageKey);
      case SpotKind.rules:
        return one(rulesKey);
      case SpotKind.general:
        return one(generalKey);
    }
  }
}

/// The box of [box]'s widget in the coordinates of [screen]'s, or null
/// while either is not laid out. (Out of `case_screen.dart`, 2026-12-12.)
Rect? rectIn(GlobalKey screen, GlobalKey box) {
  final whole = screen.currentContext?.findRenderObject();
  final part = box.currentContext?.findRenderObject();
  if (whole is! RenderBox || part is! RenderBox || !part.hasSize) return null;
  return part.localToGlobal(Offset.zero, ancestor: whole) & part.size;
}

/// [all] as far as each is seen through [window] (those of [keep] whole,
/// those outside it left out); [all] itself with no window.
List<Rect> clipRects(
  List<Rect> all,
  Rect? window, {
  List<Rect> keep = const <Rect>[],
}) => window == null
    ? all
    : <Rect>[
        for (final rect in all)
          if (keep.contains(rect))
            rect
          else if (rect.overlaps(window))
            rect.intersect(window),
      ];

/// [a] and [b] hold the same boxes in the same order.
bool sameRects(List<Rect> a, List<Rect> b) =>
    a.length == b.length &&
    Iterable<int>.generate(a.length).every((int i) => a[i] == b[i]);
