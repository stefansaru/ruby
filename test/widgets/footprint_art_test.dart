// Every straight drawing of two or three squares covers its squares.
//
// Owner, 2026-12-14 00:22 (input/kitchen_L_offset.png): "every object's
// drawing must visibly cover exactly the squares it blocks" (no free-looking
// floor on a blocked square); 01:17 (input/snowbank_small.png): the lying
// snow bank "should be bigger, I get the impression characters can be
// there". The drawings were stretched over their squares by
// tool/pixellab/fill_footprints.py, which holds the same tolerances.

import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';

/// What may stay free, in art pixels of 64 a square: at a drawing's ends
/// (lying: left and right; standing: top and bottom) and under the top of
/// a lying drawing's squares. Six of 64 is under a tenth of a square: no
/// head fits there, and nothing reads as floor at the phone's size.
const tolerance = 6;

/// Opaque enough to be seen: glass at about 45% counts, a soft edge not.
const seen = 128;

/// Left as drawn, with the reason (fill_footprints.py KEEP).
const keep = <String, String>{
  'raft': 'raft_art_test pins the four log rafts byte for byte',
  'window_seat': 'laid against its window wall by its own rule',
};

/// Thin by nature: a lying one need not reach the top of its squares, only
/// its ends (fill_footprints.py THIN).
const thin = <String, String>{
  'surfboard': 'a board lying flat',
  'lane_rope': 'a rope with floats on the water',
  'park_bench':
      'a slim seat, centred in its squares (owner, 2026-12-14, R26-8)',
};

bool _of(String name, Iterable<String> kinds) =>
    kinds.any((k) => name == k || name.startsWith('${k}_'));

Future<List<int>?> _box(File f) async {
  final codec = await ui.instantiateImageCodec(f.readAsBytesSync());
  final image = (await codec.getNextFrame()).image;
  final bytes = (await image.toByteData())!;
  int? l, t, r, b;
  for (var y = 0; y < image.height; y++) {
    for (var x = 0; x < image.width; x++) {
      if (bytes.getUint8((y * image.width + x) * 4 + 3) < seen) continue;
      l = l == null || x < l ? x : l;
      t ??= y;
      r = r == null || x + 1 > r ? x + 1 : r;
      b = y + 1;
    }
  }
  image.dispose();
  return l == null ? null : <int>[l, t!, r!, b!];
}

void main() {
  testWidgets('every straight two- and three-square drawing covers its '
      'squares to within six art pixels', (WidgetTester tester) async {
    final sizes =
        (jsonDecode(File('assets/art/sizes.json').readAsStringSync())
                as Map<String, dynamic>)['files']
            as Map<String, dynamic>;
    final short = <String>[];
    var measured = 0;
    await tester.runAsync(() async {
      for (final MapEntry(key: key, value: e) in sizes.entries) {
        if (!key.startsWith('wide/') || RegExp(r'_f\d+\.png$').hasMatch(key)) {
          continue;
        }
        final entry = e as Map<String, dynamic>;
        if (entry['per_square'] != 64) continue;
        final sq = (entry['squares'] as List<dynamic>).cast<int>();
        final (across, down) = (sq[0], sq[1]);
        if (!((across == 1 && down >= 2) || (down == 1 && across >= 2))) {
          continue;
        }
        final name = key.substring(5, key.length - 4);
        if (_of(name, keep.keys)) continue;
        final file = File('assets/art/$key');
        if (!file.existsSync()) continue;
        // The still and its frames together.
        final files = <File>[
          file,
          ...Directory('assets/art/wide').listSync().whereType<File>().where(
            (f) => RegExp(
              '/${RegExp.escape(name)}'
              r'_f\d+\.png$',
            ).hasMatch(f.path.replaceAll(r'\', '/')),
          ),
        ];
        List<int>? box;
        for (final f in files) {
          final b = await _box(f);
          if (b == null) continue;
          final was = box;
          box = was == null
              ? b
              : <int>[
                  math.min(b[0], was[0]),
                  math.min(b[1], was[1]),
                  math.max(b[2], was[2]),
                  math.max(b[3], was[3]),
                ];
        }
        if (box == null) continue;
        final size = (entry['size'] as List<dynamic>).cast<int>();
        final (w, h) = (size[0], size[1]);
        final rise = h - 64 * down;
        measured++;
        if (across > 1) {
          if (box[0] > tolerance || w - box[2] > tolerance) {
            short.add('$name: ends ${box[0]} | ${w - box[2]}');
          }
          if (box[1] - rise > tolerance && !_of(name, thin.keys)) {
            short.add('$name: top ${box[1] - rise} below its squares');
          }
        } else {
          if (box[1] > tolerance || h - box[3] > tolerance) {
            short.add('$name: ends ${box[1]} | ${h - box[3]}');
          }
        }
      }
    });
    expect(measured, greaterThan(400));
    expect(short, isEmpty);
  });
}
