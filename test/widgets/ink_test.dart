// Where the ink is, measured on drawn pixels with the game's real fonts
// (owner, 2026-12-01: problem 30, letters not centred in their discs nor
// discs in their squares; problem 24, the numbers under a grid nearly on
// its border):
//
// - the table of glyph ink (`faceInk`) agrees with what Flutter draws;
// - a letter's ink is in the middle of its disc within 1 px, at several
//   sizes (APP-GAM-015);
// - a disc is in the middle of its square within 0.5 px (APP-GAM-015);
// - the ink of the numbers round a grid is the same distance from the
//   border under and left of the grid within 1 px, none over it or on its
//   right (2026-12-13), at two sizes (APP-UX-010);
// - the game's crosses are in the colour of the walls (APP-GAM-015).
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/theme/faces.dart';
import 'package:ruby/theme/palette.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/ink.dart';
import 'package:ruby/widgets/piece.dart';

import '../support/fonts.dart';

/// Pixels of a picture, read as RGBA.
class _Pixels {
  _Pixels(this.bytes, this.width, this.height);
  final ByteData bytes;
  final int width;
  final int height;

  /// Red, green, blue and alpha at (x, y), from 0 to 255.
  (int, int, int, int) at(int x, int y) {
    final i = (y * width + x) * 4;
    return (
      bytes.getUint8(i),
      bytes.getUint8(i + 1),
      bytes.getUint8(i + 2),
      bytes.getUint8(i + 3),
    );
  }

  /// The box round every pixel inside [within] for which [ink] holds, in
  /// pixel edges (a pixel x covers x to x + 1); null when there is none.
  Rect? box(bool Function(int, int, int, int) ink, [Rect? within]) {
    final area =
        within ?? Rect.fromLTWH(0, 0, width.toDouble(), height.toDouble());
    var left = width;
    var top = height;
    var right = -1;
    var bottom = -1;
    for (var y = area.top.floor(); y < area.bottom.ceil(); y++) {
      for (var x = area.left.floor(); x < area.right.ceil(); x++) {
        if (x < 0 || y < 0 || x >= width || y >= height) continue;
        final (r, g, b, a) = at(x, y);
        if (!ink(r, g, b, a)) continue;
        if (x < left) left = x;
        if (x > right) right = x;
        if (y < top) top = y;
        if (y > bottom) bottom = y;
      }
    }
    if (right < 0) return null;
    return Rect.fromLTRB(
      left.toDouble(),
      top.toDouble(),
      right + 1.0,
      bottom + 1.0,
    );
  }
}

Future<_Pixels> _draw(
  WidgetTester tester,
  int width,
  int height,
  void Function(Canvas) paint,
) async {
  late _Pixels pixels;
  await tester.runAsync(() async {
    final recorder = ui.PictureRecorder();
    paint(Canvas(recorder));
    final image = await recorder.endRecording().toImage(width, height);
    pixels = _Pixels((await image.toByteData())!, width, height);
  });
  return pixels;
}

bool _light(int r, int g, int b, int a) => a > 128 && r + g + b > 3 * 160;
bool _dark(int r, int g, int b, int a) => a > 128 && r + g + b < 3 * 110;

void main() {
  testWidgets('APP-GAM-015 the table of glyph ink agrees with the fonts as '
      'Flutter draws them', (tester) async {
    await loadGameFonts(tester);
    const size = 100.0;
    for (final (String face, String text) in <(String, String)>[
      (gridFace, 'A'),
      (gridFace, 'I'),
      (gridFace, 'M'),
      (gridFace, 'Q'),
      (gridFace, '?'),
      (tinyFace, '1'),
      (tinyFace, '8'),
      (tinyFace, '12'),
    ]) {
      final painter = TextPainter(
        text: TextSpan(
          text: text,
          style: TextStyle(
            fontFamily: face,
            fontSize: size,
            height: 1,
            color: Colors.black,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      final pixels = await _draw(tester, 300, 200, (Canvas canvas) {
        canvas.drawRect(
          const Rect.fromLTWH(0, 0, 300, 200),
          Paint()..color = Colors.white,
        );
        painter.paint(canvas, const Offset(20, 20));
      });
      final drawn = pixels.box(_dark)!.shift(const Offset(-20, -20));
      final table = inkBox(painter, text, face, size);
      for (final (double a, double b) in <(double, double)>[
        (drawn.left, table.left),
        (drawn.right, table.right),
        (drawn.top, table.top),
        (drawn.bottom, table.bottom),
      ]) {
        expect(a, closeTo(b, 1.5), reason: '$face $text: $drawn vs $table');
      }
      painter.dispose();
    }
  });

  testWidgets('APP-GAM-015 the ink of a letter is in the middle of its disc '
      'within a pixel, at several sizes', (tester) async {
    await loadGameFonts(tester);
    const side = 120;
    const centre = Offset(60, 60);
    for (final radius in <double>[9, 14, 20, 30, 45]) {
      for (final letter in <String>['A', 'B', 'I', 'L', 'M', 'O', '?']) {
        final pixels = await _draw(tester, side, side, (Canvas canvas) {
          paintPiece(
            canvas,
            centre,
            radius,
            const Piece.letter(),
            letterBlack,
            letter,
          );
        });
        final ink = pixels.box(
          _light,
          Rect.fromCircle(center: centre, radius: radius * 0.9),
        )!;
        expect(
          (ink.center - centre).dx.abs(),
          lessThanOrEqualTo(1),
          reason: '$letter at $radius: $ink',
        );
        expect(
          (ink.center - centre).dy.abs(),
          lessThanOrEqualTo(1),
          reason: '$letter at $radius: $ink',
        );
      }
    }
  });

  testWidgets('APP-GAM-015 APP-UX-010 a disc stands in the middle of its '
      'square, and the numbers under and left of a grid are the same distance '
      'from its border, none over it or on its right, at two sizes', (
    tester,
  ) async {
    await loadGameFonts(tester);
    Progress.init(MemoryStore());
    Art.loaded.value = null;
    // A person on a square no area's name lies over, at either width (the
    // names are 8/34 of a square since 2026-12-04, APP-UX-019, and their
    // dark edge reached into the first person's square). Until 2026-12-08
    // a name hung only under its area's top wall, and a square with its
    // own area above was clear; since then a name may go on any row of
    // its area (APP-UX-008), so the tabs themselves are asked. The first
    // case of one grid that has one.
    int? clear(CaseDef c) {
      for (var p = 0; p < c.solution!.length; p++) {
        final x = c.cells[c.solution![p]];
        var free = true;
        for (final width in <double>[300, 560]) {
          final g = GridGeometry(c.grids.first, Size(width, width));
          final square = g.rectOf(x.row, x.col);
          for (final t in areaTabs(c, g, tinyFace)) {
            if (t.box.inflate(2).overlaps(square)) free = false;
          }
        }
        if (free) return p;
      }
      return null;
    }

    final c = casePacks['tutorial']!
        .map(parseCase)
        .firstWhere((CaseDef c) => c.grids.length == 1 && clear(c) != null);
    final who = clear(c)!;
    final session = CaseSession(c)..place(who, c.solution![who]);
    final key = GlobalKey();
    for (final width in <double>[300, 560]) {
      tester.view.physicalSize = const Size(800, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(colorScheme: const ColorScheme.light()),
          home: Align(
            alignment: Alignment.topLeft,
            child: RepaintBoundary(
              key: key,
              child: ColoredBox(
                color: Colors.white,
                child: SizedBox(
                  width: width,
                  height: width,
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: CaseGrid(
                      session: session,
                      gridIndex: 0,
                      onTapCell: (_) {},
                      heads: false,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      const scale = 4.0;
      late _Pixels pixels;
      await tester.runAsync(() async {
        final boundary =
            key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
        final image = await boundary.toImage(pixelRatio: scale);
        pixels = _Pixels(
          (await image.toByteData())!,
          image.width,
          image.height,
        );
      });
      final g = GridGeometry(c.grids.first, Size(width, width));

      // The disc of the first person, in the one neutral colour of a placed
      // letter (owner, 2026-12-03: "Neutral disc + corner X"): its middle is
      // the square's. The search keeps off the square's edges, where the
      // walls and the grid line are dark too.
      final x = c.cells[c.solution![who]];
      final square = g.rectOf(x.row, x.col);
      final inner = square.deflate(square.width * 0.15);
      final dark = pixels.box(
        (int r, int gr, int b, int a) =>
            a > 200 &&
            (r - 0x1A).abs() < 3 &&
            (gr - 0x1A).abs() < 3 &&
            (b - 0x1A).abs() < 3,
        Rect.fromLTRB(
          inner.left * scale,
          inner.top * scale,
          inner.right * scale,
          inner.bottom * scale,
        ),
      )!;
      final disc = dark.center / scale;
      expect(
        (disc - square.center).distance,
        lessThanOrEqualTo(0.5),
        reason: 'disc at $disc, square at ${square.center}',
      );

      // The numbers: from each a run of ink, then a gap, then the border.
      double gapOf(Rect band, {required bool down, required bool forward}) {
        final n = (down ? band.height : band.width) * scale;
        bool darkAt(int i) {
          final along = forward ? i : n.toInt() - 1 - i;
          final line = down
              ? Rect.fromLTWH(
                  band.left * scale,
                  band.top * scale + along,
                  band.width * scale,
                  1,
                )
              : Rect.fromLTWH(
                  band.left * scale + along,
                  band.top * scale,
                  1,
                  band.height * scale,
                );
          return pixels.box(_dark, line) != null;
        }

        var i = 0;
        while (!darkAt(i)) {
          i++;
        }
        // A pale row inside the digit (CI's Linux renderer draws the foot
        // of the "1" apart from its stem, 2026-12-11: gaps [0.25, 3.5, 4.0,
        // 3.5]) is not the gap: a light run thinner than one logical pixel
        // belongs to the digit.
        while (true) {
          while (darkAt(i)) {
            i++;
          }
          final from = i;
          while (!darkAt(i)) {
            i++;
          }
          if (i - from >= scale) return (i - from) / scale;
        }
      }

      final m = g.margin;
      final cell = g.cell;
      final size = g.size;
      for (final k in <int>[0, c.grids.first.cols - 1]) {
        final across = Rect.fromLTWH(
          m + (k + 0.25) * cell,
          0,
          cell * 0.5,
          m * 2,
        );
        final bottom = gapOf(
          across.shift(Offset(0, size.height - 2 * m)),
          down: true,
          forward: false,
        );
        final row = Rect.fromLTWH(0, m + (k + 0.25) * cell, m * 2, cell * 0.5);
        final left = gapOf(row, down: false, forward: true);
        // None over the grid or on its right since 2026-12-13 (owner: "we
        // can hide the grid numbers on the top and on the right"): the
        // outer half of those margins has no ink.
        Rect scaled(Rect r) => Rect.fromLTRB(
          r.left * scale,
          r.top * scale,
          r.right * scale,
          r.bottom * scale,
        );
        expect(
          pixels.box(
            _dark,
            scaled(Rect.fromLTWH(across.left, 0, across.width, m / 2)),
          ),
          isNull,
          reason: 'width $width: a number over column ${k + 1}',
        );
        expect(
          pixels.box(
            _dark,
            scaled(
              Rect.fromLTWH(size.width - m / 2, row.top, m / 2, row.height),
            ),
          ),
          isNull,
          reason: 'width $width: a number right of row ${k + 1}',
        );
        final gaps = <double>[bottom, left];
        final most = gaps.reduce((double a, double b) => a > b ? a : b);
        final least = gaps.reduce((double a, double b) => a < b ? a : b);
        expect(
          most - least,
          lessThanOrEqualTo(1),
          reason: 'width $width, number ${k + 1}: gaps $gaps',
        );
        expect(least, greaterThan(0));
      }

      // The game's crosses are in the ink of the board, as the walls are.
      final crosses = session.crossedOut;
      expect(crosses, isNotEmpty);
      final crossed = c.cells[crosses.first];
      final cr = g.rectOf(crossed.row, crossed.col).deflate(cell * 0.4);
      final (r, gr, b, a) = pixels.at(
        (cr.center.dx * scale).round(),
        (cr.center.dy * scale).round(),
      );
      final floor = areaColor(crossed.area);
      // boardInk over the floor: dark, not the red of before.
      expect(a, 255);
      expect(r, lessThan(((floor.r * 255) * 0.2).round() + 8));
      expect((r - gr).abs() + (r - b).abs(), lessThan(40));
    }
    expect(tester.takeException(), isNull);
  });

  test('APP-GAM-015 the board has one ink: walls, tabs and crosses', () {
    expect(boardInk.toARGB32(), 0xDD000000);
  });

  test('APP-UX-010 a glyph the table does not know is centred by its box', () {
    final painter = TextPainter(
      text: const TextSpan(text: 'é', style: TextStyle(fontSize: 10)),
      textDirection: TextDirection.ltr,
    )..layout();
    expect(inkBox(painter, 'é', gridFace, 10), Offset.zero & painter.size);
    expect(inkBox(painter, 'A', 'Unknown', 10), Offset.zero & painter.size);
    expect(inkBox(painter, '', gridFace, 10), Offset.zero & painter.size);
    painter.dispose();
  });
}
