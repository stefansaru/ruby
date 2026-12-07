// Clean sound (owner, 2026-12-05: "We should ensure a clean start of the
// app, board, etc. wherever sounds are played, to sound clean"; APP-UX-030):
// no effect cuts itself off, none is heard late, at most three at once, the
// board's pops few and apart, every file from silence to silence. With a
// fake clock and fake players of the files' real lengths.
import 'dart:async';
import 'dart:io';
import 'dart:math' show max;
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/story.dart' show Mode;
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/home_screen.dart';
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
  final List<double> volumes = <double>[];

  @override
  Duration? get length => _lengths[path];

  @override
  Future<void> start(double volume) async {
    final at = clock();
    volumes.add(volume);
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
    await sounds.play('${Sounds.folder}${sfx.file}.wav', volume: sfx.volume);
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
    // tap rings 88 ms and has one player.
    await phone.play(Sfx.tap, at: 0);
    await phone.play(Sfx.tap, at: 40);
    await phone.play(Sfx.tap, at: 200);
    expect(phone.heard(Sfx.tap), <int>[0, 200]);
    // board_land rings 354 ms and has sixteen players: asked for every
    // 10 ms, sixteen ring and the rest is dropped until one has rung out.
    for (var at = 1000; at < 1300; at += 10) {
      await phone.play(Sfx.boardLand, at: at);
    }
    final pops = phone.heard(Sfx.boardLand);
    expect(pops, hasLength(Sfx.boardLand.voices));
    expect(pops.first, 1000);
    for (final v in phone.voices) {
      expect(v.starts, isNotEmpty);
    }
    expect(
      phone.voices.where((_Voice v) => v.path.contains('board_land')),
      hasLength(Sfx.boardLand.voices),
    );
  });

  test('APP-UX-011 the board: one click per object, every one heard, at the '
      'closest pace of any case in the packs', () async {
    // The closest landings of any pack case or lesson (2026-12-07): the
    // board with the most objects.
    var most = 0;
    for (final mode in Mode.values) {
      for (final pack in packsFor(mode).values) {
        for (final text in pack) {
          final n = BoardEntrance.of(parseCase(text)).count;
          if (n > most) most = n;
        }
      }
    }
    final entrance = BoardEntrance(<int, int>{
      for (var i = 0; i < most; i++) i: i,
    });
    final phone = _Phone();
    final at = <int>[
      for (var i = 0; i < most; i++) entrance.landsAt(i).floor(),
    ];
    for (final ms in at) {
      await phone.play(Sfx.boardLand, at: ms);
    }
    expect(phone.heard(Sfx.boardLand), at, reason: '$most objects');
    // While they ring, an ordinary effect is not held back by them.
    await phone.play(Sfx.button, at: at.last);
    expect(phone.heard(Sfx.button), <int>[at.last]);
  });

  test('APP-UX-011 the length of a file played through the pool for short '
      'sounds, which cannot say it, is read from its header', () {
    for (final MapEntry(:key, :value) in _lengths.entries) {
      final bytes = File(key).readAsBytesSync();
      expect(
        wavLength(ByteData.sublistView(bytes))!.inMilliseconds,
        value.inMilliseconds,
        reason: key,
      );
    }
    expect(wavLength(ByteData(4)), isNull);
    expect(wavLength(ByteData.sublistView(Uint8List(40))), isNull);
  });

  test('APP-UX-030 the three doors are three whole pops', () async {
    final phone = _Phone();
    // The doors land 180 ms apart and each pop rings 440 ms.
    for (final at in <int>[0, 180, 360]) {
      await phone.play(Sfx.doorLand, at: at);
    }
    expect(phone.heard(Sfx.doorLand), <int>[0, 180, 360]);
    expect(Sfx.doorLand.voices, 3);
  });

  test('APP-UX-030 the doors at start: three pops asked for at their '
      'landing times, at their volume, each on its own player of the pool, '
      'none dropped', () async {
    final phone = _Phone();
    // The landing times on the landing's clock: 330, 510, 690 ms.
    final at = <int>[
      for (var i = 0; i < HomeScreen.doors.length; i++)
        (HomeScreen.landedAt(i) * HomeScreen.landingTotal.inMilliseconds)
            .round(),
    ];
    expect(at, <int>[330, 510, 690]);
    for (final ms in at) {
      await phone.play(Sfx.doorLand, at: ms);
    }
    expect(phone.heard(Sfx.doorLand), at);
    final doors = phone.voices.where((_Voice v) => v.path.contains('door'));
    expect(doors, hasLength(3), reason: 'one player each');
    for (final v in doors) {
      expect(v.volumes, <double>[0.5]);
    }
    expect(Sfx.doorLand.lowLatency, isTrue, reason: 'the pool');
    // Even bunched by a long frame, none is dropped.
    final bunched = _Phone();
    for (var i = 0; i < 3; i++) {
      await bunched.play(Sfx.doorLand, at: 330);
    }
    expect(bunched.heard(Sfx.doorLand), <int>[330, 330, 330]);
  });

  test('APP-UX-030 the pops of the doors summed sample by sample stay below full '
      'scale: at their offsets, and even all three on the same sample', () {
    final wav = _Wav.read(File('${Sounds.folder}door_land.wav'));
    double peakOf(List<int> offsetsMs) {
      final offsets = <int>[
        for (final ms in offsetsMs) ms * wav.rate ~/ 1000,
      ];
      final mix = Float64List(offsets.last + wav.samples.length);
      for (final o in offsets) {
        for (var i = 0; i < wav.samples.length; i++) {
          mix[o + i] += wav.samples[i] / 32768 * Sfx.doorLand.volume;
        }
      }
      return mix.fold<double>(0, (double m, double v) => max(m, v.abs()));
    }

    final gap = HomeScreen.landingGap.inMilliseconds;
    final apart = peakOf(<int>[0, gap, 2 * gap]);
    final together = peakOf(<int>[0, 0, 0]);
    final spaced = peakOf(<int>[
      0,
      HomeScreen.popSpacing.inMilliseconds,
      2 * HomeScreen.popSpacing.inMilliseconds,
    ]);
    // Measured on 2026-12-07: 0.333, 0.826, 0.402.
    expect(apart, lessThan(0.4));
    expect(spaced, lessThan(0.5));
    expect(together, lessThan(0.9));
    expect(together, greaterThan(0.8), reason: 'still heard');
  });

  test('APP-UX-011 the case-solved jingle always plays: over three effects '
      'ringing, over the board clicks in flight, late, and solved again '
      'within its length', () async {
    final phone = _Phone();
    // A quick placement before the last one: place and right still ring.
    await phone.play(Sfx.place, at: 0);
    await phone.play(Sfx.right, at: 0);
    // The last board clicks still ring.
    for (var ms = 0; ms < 160; ms += 10) {
      await phone.play(Sfx.boardLand, at: ms);
    }
    // The last placement on the find: place, target_found, case_solved.
    await phone.play(Sfx.place, at: 200);
    await phone.play(Sfx.targetFound, at: 200);
    await phone.play(Sfx.caseSolved, at: 200);
    expect(phone.sounds.ringing(200), greaterThan(AudioSounds.atOnce));
    expect(phone.heard(Sfx.caseSolved), <int>[200]);
    // Undo and the same piece again, while the first jingle rings.
    await phone.play(Sfx.caseSolved, at: 900);
    expect(phone.heard(Sfx.caseSolved), <int>[200, 900]);
    // A jingle whose player is slow is heard late rather than not at all.
    final slow = _Phone()..slow = Completer<void>();
    final late = slow.play(Sfx.caseSolved, at: 0);
    slow.ms = 400;
    slow.slow!.complete();
    await late;
    expect(slow.heard(Sfx.caseSolved), <int>[400]);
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
    // Until the doors have popped, only the doors' players are made
    // (2026-12-07, APP-UX-030 rule 7): nothing else at the start.
    expect(
      <String>{for (final v in phone.voices) v.path.split('/').last},
      <String>{'door_land.wav'},
    );
    expect(phone.voices, hasLength(Sfx.doorLand.voices));
    Sounds.startHeard();
    await pumpEventQueue();
    final made = <String>[
      for (final v in phone.voices) v.path.split('/').last.split('.').first,
    ];
    expect(made.take(24), <String>[
      for (var i = 0; i < Sfx.doorLand.voices; i++) 'door_land',
      for (var i = 0; i < Sfx.boardLand.voices; i++) 'board_land',
      'sparkle',
      'magnifier_pop',
      // The jingle and the find, before the moves (2026-12-07).
      'case_solved',
      'case_solved',
      'target_found',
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

  test('APP-UX-030 the first play of any other effect lets the rest get '
      'ready even if no door has popped', () async {
    Progress.init(MemoryStore());
    final phone = _Phone();
    Sounds.player = phone.sounds;
    addTearDown(Sounds.reset);
    await Sounds.load(assets: _lengths.keys);
    await pumpEventQueue();
    expect(phone.voices, hasLength(Sfx.doorLand.voices));
    Sounds.play(Sfx.doorLand);
    await pumpEventQueue();
    expect(phone.voices, hasLength(Sfx.doorLand.voices), reason: 'a door');
    Sounds.play(Sfx.tap);
    await pumpEventQueue();
    expect(
      <String>{for (final v in phone.voices) v.path.split('/').last},
      containsAll(<String>['board_land.wav', 'case_solved.wav', 'tap.wav']),
    );
  });

  testWidgets('APP-UX-011 while the largest board is drawn each object has '
      'its own click, in step with its landing, and every one is heard', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(411, 914) * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    Progress.init(MemoryStore());
    var ms = 0;
    final pops = <int>[];
    // The game's own scheduling (pool, cap) with players of the files'
    // real lengths, behind a recorder of when each click was asked for.
    final phone = _Phone();
    Sounds.player = _At(() => ms, pops, phone.sounds);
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
    final entrance = BoardEntrance.of(parseCase(most));
    expect(count, greaterThan(20));
    await tester.pumpWidget(
      MaterialApp(home: CaseScreen(pack: <String>[most], index: 0)),
    );
    // The motion's clock starts on the first frame after this one.
    for (var i = 0; i < 300; i++) {
      ms += 10;
      phone.ms = ms;
      await tester.pump(const Duration(milliseconds: 10));
    }
    expect(pops, hasLength(count), reason: '$pops');
    // Each in the frame its object lands: within a frame or two of its
    // landing time, on the clock of the first frame.
    final start = pops.first - entrance.landsAt(0);
    for (var i = 0; i < count; i++) {
      expect(
        (pops[i] - start - entrance.landsAt(i)).abs(),
        lessThanOrEqualTo(20),
        reason: 'click $i at ${pops[i]}: $pops',
      );
    }
    // And every one of them was heard, none dropped.
    expect(phone.heard(Sfx.boardLand), hasLength(count));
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

/// A player that writes down when each board pop was asked for, and hands
/// every play on to [next].
class _At implements SoundPlayer {
  _At(this.clock, this.pops, this.next);

  final int Function() clock;
  final List<int> pops;
  final SoundPlayer next;

  @override
  Future<void> play(String path, {double volume = 1}) {
    if (path.contains('board_land')) pops.add(clock());
    return next.play(path, volume: volume);
  }
}
