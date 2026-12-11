// The clips themselves (owner, 2026-12-11, evening: "sounds are not realtime
// ... Perhaps some trimming needs to happen at the beginning of each audio
// clip"; "retro, vintage, low bit, simple, soothing beeping sounds"): every
// clip made by tool/make_sounds.py sounds from its first 5 ms and the family
// is one quiet loudness (2026-12-12: "Make them more soft digital vintage";
// docs/Sound.md, section 9).
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/services/sounds.dart';

/// The samples of a 16-bit mono wav, as shares of full scale.
List<double> _samples(File file) {
  final bytes = file.readAsBytesSync();
  final data = ByteData.sublistView(bytes);
  var at = 12;
  while (at + 8 <= bytes.length) {
    final tag = String.fromCharCodes(bytes.sublist(at, at + 4));
    final size = data.getUint32(at + 4, Endian.little);
    if (tag == 'data') {
      return <double>[
        for (var i = at + 8; i + 1 < at + 8 + size; i += 2)
          data.getInt16(i, Endian.little) / 32768,
      ];
    }
    at += 8 + size + (size.isOdd ? 1 : 0);
  }
  throw StateError('${file.path}: no data');
}

double _db(double v) => 20 * math.log(v) / math.ln10;

void main() {
  const rate = 22050;
  final clips = <Sfx, List<double>>{
    for (final sfx in Sfx.values)
      sfx: _samples(File('${Sounds.folder}${sfx.file}.wav')),
  };

  test('APP-UX-011 every clip sounds within 5 ms of its start: no head '
      'silence (the first sample above -40 dBFS)', () {
    final limit = math.pow(10, -40 / 20);
    for (final MapEntry(:key, :value) in clips.entries) {
      final head = value.indexWhere((double x) => x.abs() > limit);
      expect(head, greaterThanOrEqualTo(0), reason: key.file);
      expect(head * 1000 / rate, lessThanOrEqualTo(5), reason: key.file);
    }
  });

  test('APP-UX-011 the clips are one soft loudness: the loudest 50 ms of '
      'each within 1.5 dB of -18 dBFS, no peak above -6 dBFS; the door pop '
      'set by its peak, which the game plays at half', () {
    const window = rate ~/ 20;
    for (final MapEntry(:key, :value) in clips.entries) {
      var run = 0.0;
      for (var i = 0; i < window && i < value.length; i++) {
        run += value[i] * value[i];
      }
      var best = run;
      for (var i = window; i < value.length; i++) {
        run += value[i] * value[i] - value[i - window] * value[i - window];
        best = math.max(best, run);
      }
      final rms = _db(math.sqrt(best / math.min(window, value.length)));
      final peak = _db(value.fold<double>(0, (m, x) => math.max(m, x.abs())));
      if (key == Sfx.doorLand) {
        // Three doors may land on one sample at 0.5 each: 0.56 of full
        // scale, so the three stay under it (sound_pacing_test).
        expect(peak, closeTo(_db(0.56), 0.2), reason: key.file);
        expect(key.volume, 0.5);
        continue;
      }
      expect(rms, closeTo(-18, 1.5), reason: key.file);
      expect(peak, lessThanOrEqualTo(-6), reason: key.file);
    }
  });

  test('APP-UX-011 the clips are made by code, by one script', () {
    final tool = File('tool/make_sounds.py').readAsStringSync();
    for (final sfx in Sfx.values) {
      expect(tool, contains('def c_${sfx.file}('), reason: sfx.file);
    }
  });
}
