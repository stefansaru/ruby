/// Where the drawn shape of a head sits in its picture: the centre of the
/// box of its pixels at least half opaque ([opaqueBoxOf]), measured once
/// per image and kept (owner, 2026-12-05, problems 91 and 94, ruling
/// "Centre all + 10%": "Cora and Ben are not centered vertically in their
/// panel"; APP-UX-029). The heads are drawn at different heights in their
/// 80-pixel pictures (Ben's shape is centred at 0.52 of the height, most
/// others' at 0.56), so a card that centres the picture does not centre
/// the face.
library;

import 'dart:async';
import 'dart:ui' as ui;

import 'art.dart';

/// The measured centres, as shares of each picture's width and height.
class ShapeCentres {
  ShapeCentres._();

  static final Map<ui.Image, ui.Offset> _known = <ui.Image, ui.Offset>{};
  static final Map<ui.Image, Future<void>> _pending =
      <ui.Image, Future<void>>{};

  /// The centre of the shape of [image] (0.5, 0.5 is the picture's own
  /// middle), or null while it is not measured yet ([measure]).
  static ui.Offset? of(ui.Image image) => _known[image];

  /// Measures [image] once; later calls hand back the same future.
  static Future<void> measure(ui.Image image) =>
      _pending[image] ??= _measure(image);

  /// Done when every measuring begun so far is done (for a test, which
  /// runs it outside its fake clock).
  static Future<void> settle() => Future.wait(_pending.values.toList());

  /// Sets the centre of [image] by hand: for a test.
  static void put(ui.Image image, ui.Offset centre) {
    _known[image] = centre;
    _pending[image] = Future<void>.value();
  }

  static Future<void> _measure(ui.Image image) async {
    final data = await image.toByteData(
      format: ui.ImageByteFormat.rawStraightRgba,
    );
    if (data == null) return;
    final box = opaqueBoxOf(
      data.buffer.asUint8List(),
      image.width,
      image.height,
    );
    _known[image] = box == null
        ? const ui.Offset(0.5, 0.5)
        : ui.Offset(box.center.dx / image.width, box.center.dy / image.height);
  }
}
