// No standing drawing is cut flat at its top where PixelLab's draft ran off
// its canvas.
//
// Found 2026-12-17 (output/scratch/more102/cut_tops_raw_vs_installed.png):
// the service desk's standing blanks were PixelLab drafts whose drawing ran
// off the top of the source canvas, so the board showed a counter cut flat
// at its far end. The owner's choice by multiple choice, "Redraw standing":
// redrawn whole (output/scratch/more104, docs/Art.md 24). A drawing of
// `assets/art/wide/` standing down a column whose sizes.json "source" is a
// raw draft must show that draft's top: its opaque pixels start below the
// draft canvas's first row.

import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';

/// Opaque enough to be seen, as footprint_art_test.
const seen = 128;

/// The two kinds of the fault of 2026-12-17: none of their standing drawings
/// may ever be on [stillCut].
const fixed = <String>['service_desk', 'toy_counter'];

/// Standing drawings whose raw draft still runs off its canvas's top, found
/// by this test on 2026-12-17 and left for the owner (TODO.md, "the other
/// standing drawings cut at the top"). Some may be meant (a bamboo stand, a
/// footbridge whose planks run on); each is judged by eye before a redraw.
const stillCut = <String>{
  'wide/bamboo_v1.png',
  'wide/bamboo_v2.png',
  'wide/beach_grass_v1.png',
  'wide/beach_grass_v2.png',
  'wide/footbridge_v1.png',
  'wide/planter_v1.png',
  'wide/reception_desk_v1.png',
  'wide/seesaw_v1.png',
  'wide/shop_counter_v1.png',
  'wide/shop_counter_v2.png',
  'wide/wagon_v1.png',
};

/// The first row with a seen pixel, or null when none.
Future<int?> _top(File f) async {
  final codec = await ui.instantiateImageCodec(f.readAsBytesSync());
  final image = (await codec.getNextFrame()).image;
  final bytes = (await image.toByteData())!;
  int? top;
  for (var y = 0; y < image.height && top == null; y++) {
    for (var x = 0; x < image.width; x++) {
      if (bytes.getUint8((y * image.width + x) * 4 + 3) >= seen) {
        top = y;
        break;
      }
    }
  }
  image.dispose();
  return top;
}

void main() {
  testWidgets('no standing drawing shows a raw draft that runs off the top '
      'of its canvas', (WidgetTester tester) async {
    final sizes =
        (jsonDecode(File('assets/art/sizes.json').readAsStringSync())
                as Map<String, dynamic>)['files']
            as Map<String, dynamic>;
    final cut = <String>[];
    final checked = <String>[];
    await tester.runAsync(() async {
      for (final MapEntry(key: key, value: e) in sizes.entries) {
        if (!key.startsWith('wide/')) continue;
        final entry = e as Map<String, dynamic>;
        final sq = (entry['squares'] as List<dynamic>?)?.cast<int>();
        if (sq == null || sq[0] != 1 || sq[1] < 2) continue;
        final source = entry['source'];
        if (source is! String || !RegExp(r'^raw/\S+\.png$').hasMatch(source)) {
          continue;
        }
        final raw = File('sprites/pixellab/$source');
        if (!raw.existsSync()) continue;
        checked.add(key);
        if (await _top(raw) == 0) cut.add(key);
      }
    });
    expect(checked.length, greaterThan(100), reason: 'the scan found the art');
    for (final kind in fixed) {
      expect(
        checked.where((k) => k.startsWith('wide/${kind}_v')),
        isNotEmpty,
        reason: '$kind standing drawings are checked',
      );
      expect(
        stillCut.where((k) => k.startsWith('wide/${kind}_')),
        isEmpty,
        reason: '$kind may not be left cut',
      );
    }
    expect(
      cut.toSet().difference(stillCut),
      isEmpty,
      reason: 'standing drawings cut at the top of their raw draft',
    );
    expect(
      stillCut.difference(cut.toSet()),
      isEmpty,
      reason: 'redrawn whole: take them off stillCut',
    );
  });
}
