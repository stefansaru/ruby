// Clean sound (owner, 2026-12-05: "We should ensure a clean start of the
// app, board, etc. wherever sounds are played, to sound clean"; APP-UX-030):
// no effect cuts itself off, none is heard late, at most three at once, the
// board's pops few and apart, every file from silence to silence. With a
// fake clock and fake players of the files' real lengths.
import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/story.dart' show Mode;
import 'package:ruby/screens/case_motion.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/sounds.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/board_motion.dart';

/// A wav file of the game's: its format and its samples.
class _Wav {
  _Wav(this.rate, this.channels, this.bits, this.samples);

  factory _Wav.read(File file) {
    final bytes = file.readAsBytesSync();
    final data = ByteData.sublistView(bytes);
    String tag(int at) => String.fromCharCodes(bytes.sublist(at, at + 4));
    expect(tag(0), 'RIFF', reason: file.path);
    expect(tag(8), 'WAVE', reason: file.path);
    var at = 12;
    int? rate;
    int? channels;
    int? bits;
    Int16List? samples;
    while (at + 8 <= bytes.length) {
      final size = data.getUint32(at + 4, Endian.little);
      final body = at + 8;
      if (tag(at) == 'fmt ') {
        channels = data.getUint16(body + 2, Endian.little);
        rate = data.getUint32(body + 4, Endian.little);
        bits = data.getUint16(body + 14, Endian.little);
      } else if (tag(at) == 'data') {
        samples = Int16List.fromList(<int>[
          for (var i = body; i + 1 < body + size; i += 2)
            data.getInt16(i, Endian.little),
        ]);
      }
      at = body + size + (size.isOdd ? 1 : 0);
    }
    return _Wav(rate!, channels!, bits!, samples!);
  }

  final int rate;
  final int channels;
  final int bits;
  final Int16List samples;

  Duration get length =>
      Duration(microseconds: samples.length * 1000000 ~/ rate);
}

/// The real length of each effect's file.
final Map<String, Duration> _lengths = <String, Duration>{
  for (final sfx in Sfx.values)
    '${Sounds.folder}${sfx.file}.wav': _Wav.read(
      File('${Sounds.folder}${sfx.file}.wav'),
    ).length,
};

/// A player that writes down when it started, and checks it was never
/// started while it rang.
class _Voice implements Voice {
  _Voice(this.path, this.clock);

  final String path;
  final int Function() clock;
  final List<int> starts = <int>[];

  @override
  Duration? get length => _lengths[path];

  @override
  Future<void> start(double volume) async {
    final at = clock();
    if (starts.isNotEmpty) {
      expect(
        at - starts.last,
        greaterThanOrEqualTo(length!.inMilliseconds),
        reason: '$path started again while it rang: cut off',
      );
    }
    starts.add(at);
  }
}

/// The fake phone: a clock in ms and the players it made.
class _Phone {
  int ms = 0;
  final List<_Voice> voices = <_Voice>[];

  /// When set, a player is ready only when this is completed.
  Completer<void>? slow;

  /// When set, making a player fails.
  bool broken = false;

  late final AudioSounds sounds = AudioSounds(
    now: () => ms,
    voice: (String path) async {
      if (broken) throw StateError('no audio');
      final wait = slow;
      if (wait != null) await wait.future;
      final v = _Voice(path, () => ms);
      voices.add(v);
      return v;
    },
  );

  Future<void> play(Sfx sfx, {required int at}) async {
    ms = at;
    await sounds.play('${Sounds.folder}${sfx.file}.wav');
  }

  /// When each play of [sfx] started, in order.
  List<int> heard(Sfx sfx) => <int>[
    for (final v in voices)
      if (v.path.endsWith('/${sfx.file}.wav')) ...v.starts,
  ]..sort();
}

void main() {
  test('APP-UX-030 an effect asked for again while it rings is dropped, '
      'never cut off; once rung out it plays again', () async {
    final phone = _Phone();
    // board_land rings 354 ms and has two players; tap 88 ms and one.
    await phone.play(Sfx.tap, at: 0);
    await phone.play(Sfx.tap, at: 40);
    await phone.play(Sfx.tap, at: 200);
    expect(phone.heard(Sfx.tap), <int>[0, 200]);
    // The old pacing: a pop every 90 ms. Two ring, the rest is dropped
    // until one has rung out.
    for (var at = 1000; at < 1800; at += 90) {
      await phone.play(Sfx.boardLand, at: at);
    }
    final pops = phone.heard(Sfx.boardLand);
    expect(pops.first, 1000);
    expect(pops, hasLength(lessThan(9)));
    for (final v in phone.voices) {
      expect(v.starts, isNotEmpty);
    }
    expect(
      phone.voices.where((_Voice v) => v.path.contains('board_land')),
      hasLength(Sfx.boardLand.voices),
    );
  });

  test('APP-UX-030 the three doors are three whole pops; the board at its '
      'pace is every pop', () async {
    final phone = _Phone();
    // The doors land 180 ms apart and each pop rings 440 ms.
    for (final at in <int>[0, 180, 360]) {
      await phone.play(Sfx.doorLand, at: at);
    }
    expect(phone.heard(Sfx.doorLand), <int>[0, 180, 360]);
    expect(Sfx.doorLand.voices, 3);
    // The board: one pop every 250 ms, at most four.
    for (var i = 0; i < CaseMotion.maxPops; i++) {
      await phone.play(Sfx.boardLand, at: 2000 + i * 250);
    }
    expect(phone.heard(Sfx.boardLand), <int>[2000, 2250, 2500, 2750]);
  });

  test('APP-UX-030 at most three effects ring at once: a fourth is dropped, '
      'and heard again once one has rung out', () async {
    final phone = _Phone();
    // The last placement on the find: three at once.
    await phone.play(Sfx.place, at: 0);
    await phone.play(Sfx.targetFound, at: 0);
    await phone.play(Sfx.caseSolved, at: 0);
    await phone.play(Sfx.sparkle, at: 10);
    expect(phone.heard(Sfx.sparkle), isEmpty);
    expect(phone.sounds.ringing(10), AudioSounds.atOnce);
    // place (185 ms) has rung out: the sparkle of the celebration is heard.
    await phone.play(Sfx.sparkle, at: 900);
    expect(phone.heard(Sfx.sparkle), <int>[900]);
    expect(phone.sounds.ringing(900), 3);
  });

  test('APP-UX-030 a play whose player is not ready is heard if it is at '
      'most 150 ms late, dropped if later, never late', () async {
    final phone = _Phone()..slow = Completer<void>();
    final late = phone.play(Sfx.doorLand, at: 0);
    phone.ms = AudioSounds.lateMs + 1;
    phone.slow!.complete();
    await late;
    expect(phone.heard(Sfx.doorLand), isEmpty);
    // The player is ready now: the next play is on time.
    await phone.play(Sfx.doorLand, at: 300);
    expect(phone.heard(Sfx.doorLand), <int>[300]);

    final soon = _Phone()..slow = Completer<void>();
    final ok = soon.play(Sfx.menuOpen, at: 0);
    soon.ms = AudioSounds.lateMs;
    soon.slow!.complete();
    await ok;
    expect(soon.heard(Sfx.menuOpen), <int>[AudioSounds.lateMs]);
  });

  test('APP-UX-030 a player that cannot be made is silence, and frees its '
      'place: the next play tries again', () async {
    final phone = _Phone()..broken = true;
    await expectLater(phone.play(Sfx.place, at: 0), throwsStateError);
    expect(phone.sounds.ringing(0), 0);
    phone.broken = false;
    await phone.play(Sfx.place, at: 10);
    expect(phone.heard(Sfx.place), <int>[10]);
  });

  test('APP-UX-030 the effects that play without a touch are got ready '
      'first at start, every player of them', () async {
    Progress.init(MemoryStore());
    final phone = _Phone();
    Sounds.player = phone.sounds;
    addTearDown(Sounds.reset);
    expect(Sounds.warmed.take(4), <Sfx>[
      Sfx.doorLand,
      Sfx.boardLand,
      Sfx.sparkle,
      Sfx.magnifierPop,
    ]);
    await Sounds.load(assets: _lengths.keys);
    await pumpEventQueue();
    final made = <String>[
      for (final v in phone.voices) v.path.split('/').last.split('.').first,
    ];
    expect(made.take(7), <String>[
      'door_land',
      'door_land',
      'door_land',
      'board_land',
      'board_land',
      'sparkle',
      'magnifier_pop',
    ]);
    expect(made.toSet(), <String>{for (final s in Sounds.warmed) s.file});
    // Ready: the doors at start are on time, all three.
    for (final at in <int>[0, 180, 360]) {
      phone.ms = at;
      Sounds.play(Sfx.doorLand);
      await pumpEventQueue();
    }
    expect(phone.heard(Sfx.doorLand), <int>[0, 180, 360]);
  });

  testWidgets('APP-UX-030 while the largest board is drawn its pops are at '
      'least 250 ms apart and at most four', (tester) async {
    tester.view.physicalSize = const Size(411, 914) * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    Progress.init(MemoryStore());
    var ms = 0;
    final pops = <int>[];
    Sounds.player = _At(() => ms, pops);
    addTearDown(Sounds.reset);
    await Sounds.load(assets: _lengths.keys);
    // The case with the most objects to land.
    var most = packsFor(Mode.detective)['huge']!.first;
    var count = 0;
    for (final text in packsFor(Mode.detective)['huge']!) {
      final n = BoardEntrance.of(parseCase(text)).count;
      if (n > count) {
        count = n;
        most = text;
      }
    }
    expect(count, greaterThan(CaseMotion.maxPops));
    await tester.pumpWidget(
      MaterialApp(home: CaseScreen(pack: <String>[most], index: 0)),
    );
    for (var i = 0; i < 300; i++) {
      await tester.pump(const Duration(milliseconds: 10));
      ms += 10;
    }
    expect(pops, isNotEmpty);
    expect(pops, hasLength(lessThanOrEqualTo(CaseMotion.maxPops)));
    for (var i = 1; i < pops.length; i++) {
      expect(
        pops[i] - pops[i - 1],
        greaterThanOrEqualTo(CaseMotion.popGapMs - 10),
        reason: '$pops',
      );
    }
    await tester.pumpAndSettle();
  });

  test('APP-UX-030 every sound file starts and ends at silence (within 1% '
      'of full scale), in the format of the game: 22050 Hz, mono, 16 bit', () {
    final files = Directory('assets/sounds')
        .listSync()
        .whereType<File>()
        .where((File f) => f.path.endsWith('.wav'))
        .toList();
    expect(files, hasLength(Sfx.values.length));
    const limit = 32768 * 0.01;
    for (final file in files) {
      final wav = _Wav.read(file);
      expect(
        (wav.rate, wav.channels, wav.bits),
        (22050, 1, 16),
        reason: file.path,
      );
      expect(wav.samples, isNotEmpty, reason: file.path);
      expect(
        wav.samples.first.abs(),
        lessThanOrEqualTo(limit),
        reason: '${file.path} starts on a click',
      );
      expect(
        wav.samples.last.abs(),
        lessThanOrEqualTo(limit),
        reason: '${file.path} ends on a click',
      );
    }
    // The tool that made them so keeps the originals.
    final tool = File('tool/clean_sounds.py').readAsStringSync();
    expect(tool, contains('sounds_original_2026-12-05'));
  });
}

/// A player that writes down when each board pop was asked for.
class _At implements SoundPlayer {
  _At(this.clock, this.pops);

  final int Function() clock;
  final List<int> pops;

  @override
  Future<void> play(String path, {double volume = 1}) async {
    if (path.contains('board_land')) pops.add(clock());
  }
}
