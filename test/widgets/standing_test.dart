// A placed piece shows at once whether it is right: green or red, and a
// wrong one a cross that says it by its shape (APP-GAM-015, APP-ACC-001;
// no tick on a right one since 2026-12-01). A head is whole, with no disc,
// its outline hugging its shape (APP-UX-014). Drawn here and read back
// pixel by pixel. Also the series of drawings of a look, which may have
// gaps in its numbers.
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/theme/palette.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/piece.dart';

const double _size = 120;
const Offset _centre = Offset(_size / 2, _size / 2);
const double _radius = 40;

/// A plain picture of one colour, to stand for a drawing.
Future<ui.Image> _plain(Color colour) {
  final recorder = ui.PictureRecorder();
  Canvas(recorder)
      .drawRect(const Rect.fromLTWH(0, 0, 16, 16), Paint()..color = colour);
  return recorder.endRecording().toImage(16, 16);
}

/// Paints [piece] in [standing] and hands back its pixels.
Future<ByteData> _paint(Piece piece, Standing standing) async {
  final recorder = ui.PictureRecorder();
  paintPiece(
    Canvas(recorder),
    _centre,
    _radius,
    piece,
    personColor(1),
    'B',
    standing: standing,
  );
  final image = await recorder.endRecording().toImage(
    _size.toInt(),
    _size.toInt(),
  );
  return (await image.toByteData())!;
}

Color _at(ByteData pixels, Offset at) {
  final i = (at.dy.round() * _size.toInt() + at.dx.round()) * 4;
  return Color.fromARGB(
    pixels.getUint8(i + 3),
    pixels.getUint8(i),
    pixels.getUint8(i + 1),
    pixels.getUint8(i + 2),
  );
}

bool _near(Color a, Color b) =>
    ((a.r - b.r).abs() + (a.g - b.g).abs() + (a.b - b.b).abs()) * 255 < 40 &&
    a.a > 0.9;

bool _white(Color c) => _near(c, Colors.white);

/// White, perhaps partly clear (the pixels are read premultiplied): the
/// soft outer edge of an outline.
bool _pale(Color c) =>
    c.a > 0.6 &&
    (c.r - c.a).abs() < 0.08 &&
    (c.g - c.a).abs() < 0.08 &&
    (c.b - c.a).abs() < 0.08;

/// The middle of the badge, and a point on the lower right arm of a cross
/// in it, where a tick has nothing.
final Offset _badge = _centre + const Offset(_radius * 0.72, _radius * 0.72);
final Offset _arm =
    _badge + const Offset(_radius * 0.42 * 0.34, _radius * 0.42 * 0.34);

/// A round drawing on a clear ground, as a head is: a disc of [colour]
/// [_figure] pixels across in a picture of 64, so that drawn in the tile
/// of a piece (80 pixels) its edge is 30 pixels from the centre.
Future<ui.Image> _round(Color colour) {
  final recorder = ui.PictureRecorder();
  Canvas(recorder)
      .drawCircle(const Offset(32, 32), _figure / 2, Paint()..color = colour);
  return recorder.endRecording().toImage(64, 64);
}

const double _figure = 48;

/// The edge of the round drawing in the tile, from the centre.
const double _edgeAt = _radius * _figure / 64;

/// A point [out] pixels outside the drawing's edge, to the left.
Offset _beyond(double out) => _centre - Offset(_edgeAt + out, 0);

void main() {
  testWidgets('APP-GAM-015 APP-UX-014 APP-ACC-001 a placed letter is a green '
      'or red disc; a placed head has a green or red outline that hugs its '
      'shape, with no disc behind it; only a wrong piece has a badge, a '
      'cross', (tester) async {
    await tester.runAsync(() async {
      const skin = Color(0xFF8899AA);
      final head = await _round(skin);
      // The disc of a letter: its rim green or red, a white outline round
      // it once placed, none before.
      const letter = Piece.letter();
      final rim = _centre - const Offset(_radius * 0.93, 0);
      final outline = _centre - const Offset(_radius * 1.05, 0);
      final waiting = await _paint(letter, Standing.waiting);
      final right = await _paint(letter, Standing.right);
      final wrong = await _paint(letter, Standing.wrong);
      expect(_near(_at(right, rim), standingGreen), isTrue);
      expect(_near(_at(wrong, rim), standingRed), isTrue);
      expect(_near(_at(waiting, rim), personColor(1)), isTrue);
      expect(_white(_at(right, outline)), isTrue);
      expect(_at(waiting, outline).a, lessThan(0.1));

      for (final (String name, Piece piece) in <(String, Piece)>[
        ('head', Piece.head(head, null, distinct: true)),
        ('thing', Piece.thing(head, silent: false)),
      ]) {
        final waiting = await _paint(piece, Standing.waiting);
        final right = await _paint(piece, Standing.right);
        final wrong = await _paint(piece, Standing.wrong);
        // The drawing itself, whole, in the middle.
        expect(_near(_at(right, _centre), skin), isTrue, reason: name);
        // Waiting: nothing round it, no disc, no ring.
        final edge = name == 'thing' ? 0.92 : 1.0;
        Offset near(double out) => _centre - Offset(_edgeAt * edge + out, 0);
        expect(_at(waiting, near(1.5)).a, lessThan(0.1), reason: name);
        // Placed: a thin band of green or red just outside the shape, and
        // white just outside that.
        expect(
          _near(_at(right, near(1.4)), standingGreen),
          isTrue,
          reason: name,
        );
        expect(_near(_at(wrong, near(1.4)), standingRed), isTrue, reason: name);
        // A head has white outside that, so that green shows on a lawn; a
        // thing has none (owner, 2026-12-02: the white round a necklace's
        // pearls looked "nasty").
        if (name == 'head') {
          expect(_pale(_at(right, near(4.0))), isTrue, reason: name);
        } else {
          expect(_at(right, near(4.0)).a, lessThan(0.1), reason: name);
        }
        // Further out it is clear: the outline is thin and follows the
        // shape. Where a disc would have been there is nothing.
        expect(_at(right, near(7)).a, lessThan(0.1), reason: name);
        expect(
          _at(right, _centre - const Offset(_radius * 0.9, 0)).a,
          lessThan(0.1),
          reason: name,
        );
      }

      // The badge: none on a piece on its own square (owner, 2026-12-01:
      // no green ticks); a white cross on red on a wrong one, which says
      // by its shape what the red says.
      for (final piece in <Piece>[
        letter,
        Piece.head(head, null, distinct: true),
      ]) {
        final right = await _paint(piece, Standing.right);
        final wrong = await _paint(piece, Standing.wrong);
        final waiting = await _paint(piece, Standing.waiting);
        expect(_white(_at(wrong, _badge)), isTrue);
        expect(_white(_at(wrong, _arm)), isTrue);
        // (The middle of the badge lies on a disc's white outline.)
        expect(_white(_at(right, _arm)), isFalse);
        expect(_white(_at(waiting, _badge)), isFalse);
      }

      // The silent piece keeps its gold: an edge that hugs its shape while
      // it waits, and inside the green or red once placed.
      final silent = Piece.head(head, null, distinct: true, silent: true);
      final waitingSilent = await _paint(silent, Standing.waiting);
      final rightSilent = await _paint(silent, Standing.right);
      expect(_near(_at(waitingSilent, _beyond(1.2)), silentGold), isTrue);
      expect(_near(_at(rightSilent, _beyond(1.2)), silentGold), isTrue);
      expect(_near(_at(rightSilent, _beyond(3.8)), standingGreen), isTrue);
      expect(_pale(_at(rightSilent, _beyond(6.0))), isTrue);
      // A lettered silent piece has its gold ring while it waits.
      final silentLetter = await _paint(
        const Piece.letter(silent: true),
        Standing.waiting,
      );
      expect(
        _near(
          _at(silentLetter, _centre - const Offset(_radius * 0.93, 0)),
          silentGold,
        ),
        isTrue,
      );
      // A head several people share is told apart by an edge of the
      // person's colour while it waits.
      final shared = await _paint(Piece.head(head, null), Standing.waiting);
      expect(_near(_at(shared, _beyond(1.4)), personColor(1)), isTrue);
    });
  });

  testWidgets('APP-UX-014 a thing to find has no white halo and no gold edge: '
      'nothing round it while it waits, only the thin green or red once '
      'placed', (tester) async {
    await tester.runAsync(() async {
      const pearl = Color(0xFFEEDDCC);
      final drawing = await _round(pearl);
      // The find of a case is its silent piece.
      final thing = Piece.thing(drawing);
      const edge = _edgeAt * 0.92;
      Offset out(double by) => _centre - Offset(edge + by, 0);
      final waiting = await _paint(thing, Standing.waiting);
      final right = await _paint(thing, Standing.right);
      for (final by in <double>[1.2, 2.5, 4.0, 6.0]) {
        expect(_at(waiting, out(by)).a, lessThan(0.1), reason: 'waiting $by');
      }
      expect(_near(_at(right, out(1.2)), standingGreen), isTrue);
      expect(_near(_at(right, out(1.2)), silentGold), isFalse);
      for (final by in <double>[4.0, 6.0]) {
        expect(_at(right, out(by)).a, lessThan(0.1), reason: 'placed $by');
      }
    });
  });

  test('APP-ACC-001 green and red differ in lightness too, and both carry '
      'white', () {
    double luminance(Color c) => c.computeLuminance();
    // White on either has a contrast of more than 4.5 to 1.
    for (final colour in <Color>[standingGreen, standingRed]) {
      expect(1.05 / (luminance(colour) + 0.05), greaterThan(4.5));
    }
  });

  testWidgets('the drawings of a look are the files that exist, whatever '
      'their numbers: a gap does not end the series', (tester) async {
    await tester.runAsync(() async {
      final a = await _plain(const Color(0xFF000001));
      final b = await _plain(const Color(0xFF000002));
      final c = await _plain(const Color(0xFF000003));
      final art = Art(<String, ui.Image>{
        'overlays/hat_01': a,
        'overlays/hat_02': b,
        // No hat_03.
        'overlays/hat_04': c,
        'overlays/scarf_07': a,
        // Not part of a series: the sheets of the old figures.
        'overlays/people_hat': b,
      });
      expect(art.seriesOf('hat'), 3);
      expect(art.seriesOf('scarf'), 1);
      expect(art.seriesOf('glasses'), 0);
      Person wearing(String id, String look) => Person(
        id: id,
        name: 'X',
        gender: Gender.female,
        traits: <String>{look},
      );
      // By the person's letter, round the series: A, B, C get the three
      // hats and D the first again.
      final hats = <ui.Image?>[
        for (final id in <String>['A', 'B', 'C', 'D'])
          art.looks(wearing(id, 'hat')).single.image,
      ];
      expect(hats, <ui.Image?>[a, b, c, a]);
      expect(art.looks(wearing('E', 'scarf')).single.image, a);
      // A look with no drawing at all: the game draws its own stand-in.
      expect(art.looks(wearing('A', 'glasses')).single.image, isNull);
    });
  });
}
