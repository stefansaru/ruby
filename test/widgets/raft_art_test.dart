// The raft is a raft of logs, never the pedal boat (owner, 2026-12-12,
// input/6.jpeg, "6: not a raft": the board and the object card showed the
// Detective redraw's pedal boat as the "raft", Romanian "Plută"; the pedal
// boat becomes its own kind after bravo). The four pedal-boat drawings the
// raft kind showed until then are set aside in sprites/pixellab/unused/
// (`pedal_boat_as_raft_*.png`); none of them may come back under a raft's
// name, byte for byte or pixel for pixel.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';

/// Every file the raft kind draws, under assets/art (`Art.wide` for the
/// glossary and the card, `Art.long` for each way's variants): the first
/// drawing, two lying across, one standing.
const Set<String> raftFiles = <String>{
  'wide/raft.png',
  'wide/raft_h1.png',
  'wide/raft_h2.png',
  'wide/raft_v1.png',
};

/// The pedal boats once drawn as the raft.
const List<String> pedalBoats = <String>[
  'sprites/pixellab/unused/pedal_boat_as_raft_h1.png',
  'sprites/pixellab/unused/pedal_boat_as_raft_h2.png',
  'sprites/pixellab/unused/pedal_boat_as_raft_v1.png',
  'sprites/pixellab/unused/pedal_boat_as_raft_v2.png',
];

/// The raft's files there are in assets/art, in any folder (a period's
/// copy, `today/`, `storybook/`, `vintage/`, counts), relative to it.
List<String> _raftFilesOnDisk() {
  final root = Directory('assets/art');
  final out = <String>[];
  final name = RegExp(r'(^|/)raft(_[a-z]*\d*)?(_f\d+)?\.png$');
  for (final f in root.listSync(recursive: true).whereType<File>()) {
    final rel = f.path.replaceAll(r'\', '/').substring(root.path.length + 1);
    if (name.hasMatch(rel)) out.add(rel);
  }
  return out..sort();
}

/// The visible pixels of the PNG at [path]: its RGBA cut to the box of
/// what is not see-through, with that box's size.
Future<(int, int, Uint8List)> _visible(String path) async {
  final codec = await ui.instantiateImageCodec(File(path).readAsBytesSync());
  final image = (await codec.getNextFrame()).image;
  final data = (await image.toByteData())!.buffer.asUint8List();
  final w = image.width, h = image.height;
  var (l, t, r, b) = (w, h, -1, -1);
  for (var y = 0; y < h; y++) {
    for (var x = 0; x < w; x++) {
      if (data[(y * w + x) * 4 + 3] == 0) continue;
      if (x < l) l = x;
      if (x > r) r = x;
      if (y < t) t = y;
      if (y > b) b = y;
    }
  }
  if (r < 0) return (0, 0, Uint8List(0));
  final out = BytesBuilder();
  for (var y = t; y <= b; y++) {
    out.add(data.sublist((y * w + l) * 4, (y * w + r + 1) * 4));
  }
  return (r - l + 1, b - t + 1, out.toBytes());
}

bool _same(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

void main() {
  test('the raft kind draws exactly its named files', () {
    expect(_raftFilesOnDisk(), raftFiles.toList()..sort());
  });

  test('no raft file is a pedal boat, byte for byte', () {
    for (final boat in pedalBoats) {
      final b = File(boat).readAsBytesSync();
      for (final raft in raftFiles) {
        final r = File('assets/art/$raft').readAsBytesSync();
        expect(_same(r, b), isFalse, reason: '$raft is $boat');
      }
    }
  });

  testWidgets('no raft file is a pedal boat, pixel for pixel', (
    WidgetTester tester,
  ) async {
    await tester.runAsync(() async {
      final boats = <String, (int, int, Uint8List)>{
        for (final boat in pedalBoats) boat: await _visible(boat),
      };
      for (final raft in raftFiles) {
        final (w, h, px) = await _visible('assets/art/$raft');
        for (final MapEntry(key: boat, value: (bw, bh, bpx)) in boats.entries) {
          expect(
            w == bw && h == bh && _same(px, bpx),
            isFalse,
            reason: '$raft shows $boat',
          );
        }
      }
    });
  });

  test('every raft file is a PixelLab log raft (sizes.json)', () {
    final files =
        (jsonDecode(File('assets/art/sizes.json').readAsStringSync())
                as Map<String, dynamic>)['files']
            as Map<String, dynamic>;
    for (final raft in raftFiles) {
      final entry = files[raft] as Map<String, dynamic>?;
      expect(entry, isNotNull, reason: raft);
      expect(entry!['how'], 'pixellab64', reason: raft);
      expect(
        entry['source'] as String,
        matches(RegExp(r'^raw/raft_(lying|standing)_v\d\.png$')),
        reason: raft,
      );
    }
  });
}
