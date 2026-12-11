// A placed piece shows at once whether it is right: a wrong one has a
// small X in the corner of its square that says it by its shape, and a
// letter's disc is green or red (APP-GAM-015, APP-ACC-001; no tick on a
// right one since 2026-12-01; no outline at all since 2026-12-03). A head
// is whole, with no disc (APP-UX-014). Drawn here and read back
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
    square: _square,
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

/// The square the piece stands on: the whole picture, larger than the
/// piece, as a square of the grid is larger than a letter's disc.
const Rect _square = Rect.fromLTWH(0, 0, _size, _size);

/// The middle of the X of a wrong piece, in the bottom-right corner of
/// its square, and a point between two of its arms.
final Offset _x =
    _square.bottomRight -
    const Offset(1, 1) * (_size * (wrongXInset + wrongXShare / 2));
final Offset _between = _x + const Offset(_size * wrongXShare * 0.45, 0);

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
  testWidgets('APP-GAM-015 APP-UX-014 APP-ACC-001 a placed piece has no '
      'outline: a head or a thing is bare, right or wrong; a letter keeps '
      'one neutral disc, right or wrong, with no white outline; a wrong '
      'piece has a '
      'small X in the bottom-right corner of its square and nothing behind '
      'it', (tester) async {
    await tester.runAsync(() async {
      const skin = Color(0xFF8899AA);
      final head = await _round(skin);
      // The disc of a letter: green or red once placed, no white outline.
      const letter = Piece.letter();
      final rim = _centre - const Offset(_radius * 0.93, 0);
      final outline = _centre - const Offset(_radius * 1.05, 0);
      final waiting = await _paint(letter, Standing.waiting);
      final right = await _paint(letter, Standing.right);
      final wrong = await _paint(letter, Standing.wrong);
      // One neutral disc, right or wrong alike (owner, 2026-12-03:
      // "Neutral disc + corner X"): no green, no red.
      expect(_near(_at(right, rim), placedDisc), isTrue);
      expect(_near(_at(wrong, rim), placedDisc), isTrue);
      expect(_near(_at(waiting, rim), personColor(1)), isTrue);
      for (final placed in <ByteData>[right, wrong, waiting]) {
        expect(_at(placed, outline).a, lessThan(0.1));
      }

      for (final (String name, Piece piece) in <(String, Piece)>[
        ('head', Piece.head(head, null, distinct: true)),
        ('silent head', Piece.head(head, null, distinct: true, silent: true)),
        ('thing', Piece.thing(head, silent: false)),
      ]) {
        final right = await _paint(piece, Standing.right);
        final wrong = await _paint(piece, Standing.wrong);
        // The drawing itself, whole, in the middle.
        expect(_near(_at(right, _centre), skin), isTrue, reason: name);
        expect(_near(_at(wrong, _centre), skin), isTrue, reason: name);
        // Nothing round it: no green, no red, no white, no gold.
        final edge = name == 'thing' ? 0.92 : 1.0;
        Offset near(double out) => _centre - Offset(_edgeAt * edge + out, 0);
        for (final out in <double>[1.2, 1.4, 2.5, 4.0, 6.0]) {
          expect(_at(right, near(out)).a, lessThan(0.1), reason: '$name $out');
          expect(_at(wrong, near(out)).a, lessThan(0.1), reason: '$name $out');
        }
      }

      // The X: none on a piece on its own square nor on one that waits;
      // on a wrong one, red on a pale edge at the bottom right of its
      // square, with nothing behind its arms (no disc).
      for (final piece in <Piece>[letter, Piece.head(head, null)]) {
        final right = await _paint(piece, Standing.right);
        final wrong = await _paint(piece, Standing.wrong);
        final waiting = await _paint(piece, Standing.waiting);
        expect(_near(_at(wrong, _x), standingRed), isTrue);
        expect(_at(right, _x).a, lessThan(0.1));
        expect(_at(waiting, _x).a, lessThan(0.1));
        // Between two arms of the X: clear.
        expect(_at(wrong, _between).a, lessThan(0.1));
      }

      // While it waits a head several people share has an edge of the
      // person's colour (the silent piece has none: the next test).
      final shared = await _paint(Piece.head(head, null), Standing.waiting);
      expect(_near(_at(shared, _beyond(1.4)), personColor(1)), isTrue);
    });
  });

  testWidgets('APP-UX-014 a thing to find has no white halo and no gold edge: '
      'nothing round it while it waits nor once placed', (tester) async {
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
        expect(_at(right, out(by)).a, lessThan(0.1), reason: 'placed $by');
      }
    });
  });

  testWidgets('APP-UX-014 the silent piece drawn as a head (the mouse, the '
      'kitten) has no edge at all while it waits, nor its lettered disc a '
      'ring: no gold, no dark line', (tester) async {
    await tester.runAsync(() async {
      const fur = Color(0xFF8899AA);
      final mouse = await _round(fur);
      for (final (String name, Piece piece) in <(String, Piece)>[
        ('distinct', Piece.head(mouse, null, distinct: true, silent: true)),
        ('shared', Piece.head(mouse, null, silent: true)),
      ]) {
        final waiting = await _paint(piece, Standing.waiting);
        expect(_near(_at(waiting, _centre), fur), isTrue, reason: name);
        for (final out in <double>[1.2, 1.4, 2.5, 4.0, 6.0]) {
          expect(
            _at(waiting, _beyond(out)).a,
            lessThan(0.1),
            reason: '$name $out',
          );
        }
      }
      // The lettered disc of the silent piece: its own colour to the rim.
      final letter = await _paint(
        const Piece.letter(silent: true),
        Standing.waiting,
      );
      for (final share in <double>[0.85, 0.9, 0.95]) {
        expect(
          _near(
            _at(letter, _centre - Offset(_radius * share, 0)),
            personColor(1),
          ),
          isTrue,
          reason: '$share',
        );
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

  testWidgets('a cat wears the looks of overlays/cats/ where there are any, '
      'the people the others (2026-12-11: one pixel size a piece)', (
    tester,
  ) async {
    await tester.runAsync(() async {
      final person = await _plain(const Color(0xFF000001));
      final cat = await _plain(const Color(0xFF000002));
      final art = Art(<String, ui.Image>{
        'overlays/hat_01': person,
        'overlays/scarf_01': person,
        'overlays/cats/hat_01': cat,
      });
      Person wearing(String look) => Person(
        id: 'A',
        name: 'X',
        gender: Gender.male,
        traits: <String>{look},
      );
      expect(art.seriesOf('hat'), 1);
      expect(art.seriesOf('cats/hat'), 1);
      expect(art.looks(wearing('hat')).single.image, person);
      expect(art.looks(wearing('hat'), cat: true).single.image, cat);
      // No cat drawing of a look: the people's one.
      expect(art.looks(wearing('scarf'), cat: true).single.image, person);
    });
  });
}
