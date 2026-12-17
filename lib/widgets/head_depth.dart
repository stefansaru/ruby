/// The heads in depth order: the walls capped at a quarter (owner, 2026-12-13, the
/// mockups of output/scratch/more87), the objects whole (2026-12-18;
/// docs/Borders.md 12.3): the switch, the share and the band, used by the grid's painter (`case_grid.dart`).
library;

import 'dart:ui';

import 'art.dart';
import 'border_paint.dart';

/// Whether the heads stand in depth order (owner, 2026-12-13, the mockups
/// of output/scratch/more87, "capped"; docs/Borders.md 12.3): a head is
/// behind the front walls in front of it, but never loses more than its
/// lowest [headCoverMost] to them (APP-UX-063); an object in front of it is
/// drawn whole over it since 2026-12-18 (APP-UX-062). Off: every head on top, as until
/// then (the tests compare the two).
bool headsInDepth = true;

/// The most of a head's height (its drawing's visible box) that what stands
/// in front of it may cover: its lowest quarter (owner, 2026-12-13).
const double headCoverMost = 0.25;

/// The band of a head drawn in [figure] (its visible box) that what stands
/// in front of it may cover: the lowest [headCoverMost] of its height.
Rect headCoverBand(Rect figure) => Rect.fromLTRB(
  figure.left,
  figure.bottom - figure.height * headCoverMost,
  figure.right,
  figure.bottom,
);

/// The visible box of the head [piece] drawn in [tile]: of its drawing when
/// [art] measured it, else the tile.
Rect headFigureOf(Art? art, Piece piece, Rect tile) {
  final image = piece.image;
  final share = image == null || piece.part != null
      ? null
      : art?.figureBox(image);
  return share == null || piece.turns % 4 != 0
      ? tile
      : Rect.fromLTRB(
          tile.left + share.left * tile.width,
          tile.top + share.top * tile.height,
          tile.left + share.right * tile.width,
          tile.top + share.bottom * tile.height,
        );
}

/// The lowest quarter of the head [piece] drawn in [tile] ([headCoverBand]).
Rect headCoverOf(Art? art, Piece piece, Rect tile) =>
    headCoverBand(headFigureOf(art, piece, tile));

/// Takes out of the head just drawn (in its own layer) what [covers] draw
/// opaque inside its [band]. A window's pane is a hole in its wall: the
/// head behind shows through it, under the glass ([BorderPainter.cutPanes];
/// owner, 2026-12-18, easy-068: "the window shows the floor, where it should
/// show part of her chin and neck"; docs/Borders.md 12.4).
///
/// The [objects] in front of the head are drawn whole over it (owner,
/// 2026-12-18, the street lamp of book-detective-07-61 "trimmed at the top":
/// "Object in front wins"): they take the head out wherever they are opaque
/// inside [whole], at every height, not only in its lowest quarter.
void cutHead(
  Canvas canvas,
  Rect band,
  List<void Function()> covers,
  BorderPainter? borders, {
  Rect? whole,
  List<void Function()> objects = const <void Function()>[],
}) {
  if (objects.isNotEmpty && whole != null) {
    canvas
      ..save()
      ..clipRect(whole)
      ..saveLayer(whole, Paint()..blendMode = BlendMode.dstOut);
    for (final draw in objects) {
      draw();
    }
    canvas
      ..restore()
      ..restore();
  }
  if (covers.isEmpty) return;
  canvas
    ..save()
    ..clipRect(band)
    ..saveLayer(band, Paint()..blendMode = BlendMode.dstOut);
  final panes = <(Rect, bool)>[];
  borders?.cutPanes = panes;
  for (final draw in covers) {
    draw();
  }
  borders?.cutPanes = null;
  canvas.restore();
  if (panes.isNotEmpty) {
    // The glass over the head only, where it still shows.
    canvas.saveLayer(band, Paint()..blendMode = BlendMode.srcATop);
    borders!.glassOver(canvas, panes);
    canvas.restore();
  }
  canvas.restore();
}
