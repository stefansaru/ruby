// The sound effects (APP-UX-011): which effect an event has, that each is
// asked of the player once, that nothing plays with the sound off, and
// that an effect without a file is silent. With a player that only writes
// down what it was asked for.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/sounds.dart';
import 'package:ruby/services/store.dart';

import '../support/taps.dart';

class _Heard implements SoundPlayer {
  final List<String> paths = <String>[];

  /// The volume of each play, in the order of [paths].
  final List<double> volumes = <double>[];

  /// When set, playing fails: a phone without sound, a missing plugin.
  bool broken = false;

  @override
  Future<void> play(String path, {double volume = 1}) async {
    paths.add(path);
    volumes.add(volume);
    if (broken) throw StateError('no audio');
  }
}

/// Every effect has a file, as if the owner had dropped all of them in.
List<String> _allFiles() => <String>[
  for (final sfx in Sfx.values) '${Sounds.folder}${sfx.file}.wav',
];

List<Sfx> _effects(_Heard heard) => <Sfx>[
  for (final path in heard.paths)
    Sfx.values.firstWhere((Sfx s) => path == '${Sounds.folder}${s.file}.wav'),
];

void main() {
  late _Heard heard;

  setUp(() async {
    Progress.init(MemoryStore());
    heard = _Heard();
    Sounds.player = heard;
    await Sounds.load(assets: _allFiles());
  });

  tearDown(Sounds.reset);

  test('APP-UX-011 APP-UX-020 the effects are the twenty-seven the owner '
      'listed and the three of the motions, by the names of their files', () {
    expect(
      <String>[for (final s in Sfx.values) s.file],
      <String>[
        'tap', 'place', 'lift', 'right', 'wrong', 'hint_open', 'hint_step', //
        'hint_one_left', 'magnifier_pop', 'magnifier_out', 'target_found',
        'case_solved', 'menu_open', 'menu_close', 'button', 'toggle_on',
        'toggle_off', 'zoom_in', 'zoom_out', 'random_start', 'random_ready',
        'error_blocked', 'lesson_next', 'language_switch', 'cat_meow',
        'christmas_bell', 'detective_sting',
        // The motions (owner, 2026-12-04, night; APP-UX-020).
        'door_land', 'board_land', 'sparkle',
        // A tapped critter (owner, 2026-12-12).
        'critter',
      ],
    );
    // The converter reads the names from the same file.
    final tool = File('tool/convert_sounds.py').readAsStringSync();
    expect(tool, contains('sounds.dart'));
    expect(
      File('pubspec.yaml').readAsStringSync(),
      contains('- assets/sounds/'),
    );
  });

  test('APP-UX-011 an effect plays its file once; without a file, or with '
      'the sound off, nothing is asked of the player', () async {
    Sounds.play(Sfx.place);
    expect(heard.paths, <String>['assets/sounds/place.wav']);
    // Off: silent. On again: heard again.
    Progress.setSound(value: false);
    Sounds.play(Sfx.place);
    expect(heard.paths, hasLength(1));
    Progress.setSound(value: true);
    Sounds.play(Sfx.lift);
    expect(_effects(heard), <Sfx>[Sfx.place, Sfx.lift]);

    // Only some files are there: the others are silent, with no error.
    await Sounds.load(
      assets: <String>[
        'assets/sounds/place.mp3',
        'assets/sounds/README.txt',
        'assets/art/objects/stool.png',
        'assets/sounds/not_an_effect.wav',
      ],
    );
    expect(Sounds.available, <Sfx>{Sfx.place});
    heard.paths.clear();
    for (final sfx in Sfx.values) {
      Sounds.play(sfx);
    }
    expect(heard.paths, <String>['assets/sounds/place.mp3']);

    // Nothing was looked for yet (the game has just started): silent.
    Sounds.reset();
    Sounds.player = heard;
    heard.paths.clear();
    Sounds.play(Sfx.place);
    expect(heard.paths, isEmpty);
  });

  test('APP-UX-011 the files as the game ships them today: every one is '
      'the file of an effect', () {
    final dir = Directory('assets/sounds');
    expect(dir.existsSync(), isTrue);
    final names = <String>{for (final s in Sfx.values) s.file};
    for (final file in dir.listSync().whereType<File>()) {
      final name = file.uri.pathSegments.last;
      if (name == 'README.txt') continue;
      final dot = name.lastIndexOf('.');
      expect(names.contains(name.substring(0, dot)), isTrue, reason: name);
      expect(
        Sounds.endings.contains(name.substring(dot + 1)),
        isTrue,
        reason: name,
      );
    }
  });

  test('APP-UX-011 "right" plays at 80% of its loudness, every other '
      'effect at its own (owner, 2026-12-03, problem 64)', () {
    for (final sfx in Sfx.values) {
      Sounds.play(sfx);
    }
    expect(heard.paths, hasLength(Sfx.values.length));
    for (final (int i, Sfx sfx) in Sfx.values.indexed) {
      // The pops of the motions (APP-UX-020) are new effects with their
      // own volume, quieter because they come several at a time.
      final own = switch (sfx) {
        Sfx.right => 0.8,
        // 0.7 until 2026-12-07: three at once clipped (APP-UX-030).
        Sfx.doorLand => 0.5,
        Sfx.boardLand => 0.5,
        // A tapped critter's tiny chirp (owner, 2026-12-12).
        Sfx.critter => 0.5,
        _ => 1.0,
      };
      expect(heard.volumes[i], own, reason: sfx.file);
    }
  });

  test('APP-UX-011 a player that fails is silence, not an error', () async {
    heard.broken = true;
    Sounds.play(Sfx.place);
    await Future<void>.delayed(Duration.zero);
    expect(heard.paths, hasLength(1));
  });

  test('APP-UX-011 what a tap sounds like follows from what the session '
      'says it did', () {
    expect(effectsOfTap(TapOutcome.ignored), isEmpty);
    expect(effectsOfTap(TapOutcome.refused), <Sfx>[Sfx.errorBlocked]);
    expect(effectsOfTap(TapOutcome.lifted), <Sfx>[Sfx.lift]);
    expect(effectsOfTap(TapOutcome.placed), <Sfx>[Sfx.place, Sfx.right]);
    expect(effectsOfTap(TapOutcome.placed, wrong: true), <Sfx>[
      Sfx.place,
      Sfx.wrong,
    ]);
    expect(effectsOfTap(TapOutcome.placed, solved: true), <Sfx>[
      Sfx.place,
      Sfx.caseSolved,
    ]);
    expect(effectsOfTap(TapOutcome.placed, solved: true, target: true), <Sfx>[
      Sfx.place,
      Sfx.targetFound,
      Sfx.caseSolved,
    ]);
    expect(effectOfMode(Mode.cat), Sfx.catMeow);
    expect(effectOfMode(Mode.christmas), Sfx.christmasBell);
    expect(effectOfMode(Mode.detective), Sfx.detectiveSting);
  });

  testWidgets('APP-UX-011 on the case screen each thing the player does is '
      'heard once: a blocked square, a wrong and a right placement, a lift, '
      'the hint and its steps, start again, the solved case', (tester) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    // A small case with a square nobody can stand on.
    final pack = <String>[
      casePacks.values.expand((List<String> p) => p).firstWhere((String t) {
        final c = parseCase(t);
        return c.grids.length == 1 &&
            c.grids.first.cols <= 5 &&
            c.cells.any((Cell x) => !c.canOccupy(x.index));
      }),
    ];
    final c = parseCase(pack.single);
    final answer = c.solution!;
    await tester.pumpWidget(
      MaterialApp(home: CaseScreen(pack: pack, index: 0)),
    );
    await tester.pumpAndSettle();
    List<Sfx> since() {
      final got = _effects(heard);
      heard.paths.clear();
      return got;
    }

    // Opening, only the objects landing on the new board (APP-UX-020).
    expect(since(), everyElement(Sfx.boardLand));
    await tapSquare(
      tester,
      c,
      c.cells.firstWhere((Cell x) => !c.canOccupy(x.index)).index,
    );
    expect(since(), <Sfx>[Sfx.errorBlocked]);
    final wrong = c.cells
        .map((Cell x) => x.index)
        .firstWhere((int x) => c.canOccupy(x) && !answer.contains(x));
    await tapSquare(tester, c, wrong);
    expect(since(), <Sfx>[Sfx.place, Sfx.wrong]);
    await tapSquare(tester, c, wrong);
    expect(since(), <Sfx>[Sfx.lift]);
    await tapSquare(tester, c, answer[0]);
    expect(since(), <Sfx>[Sfx.place, Sfx.right]);

    await tester.tap(find.byTooltip('Hint'));
    await tester.pumpAndSettle();
    expect(since(), <Sfx>[Sfx.hintOpen]);
    final next = find.byKey(const ValueKey<String>('hint-next'));
    var steps = <Sfx>[];
    while (next.evaluate().isNotEmpty) {
      await tester.tap(next);
      await tester.pumpAndSettle();
      steps = <Sfx>[...steps, ...since()];
    }
    if (steps.isNotEmpty) {
      expect(steps.last, Sfx.hintOneLeft);
      expect(
        steps.take(steps.length - 1).toSet(),
        anyOf(isEmpty, <Sfx>{Sfx.hintStep}),
      );
    }
    // Start again clears at once (owner, 2026-12-02; APP-GAM-005): one
    // button sound, no question and so no menu sound.
    await tester.tap(find.byTooltip('Start again'));
    await tester.pumpAndSettle();
    expect(since(), <Sfx>[Sfx.button]);

    // With the sound off the same things are silent.
    await tester.tap(find.byType(AppMenu));
    await tester.pumpAndSettle();
    expect(since(), <Sfx>[Sfx.menuOpen]);
    await tester.tap(find.text(words.soundLabel), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(since(), <Sfx>[Sfx.toggleOff]);
    expect(Progress.sound.value, isFalse);
    await tapSquare(tester, c, answer[0]);
    await tapSquare(tester, c, answer[0]);
    expect(since(), isEmpty);
    await tester.tap(find.byType(AppMenu));
    await tester.pumpAndSettle();
    await tester.tap(find.text(words.soundLabel), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(since(), <Sfx>[Sfx.toggleOn]);

    // Solved: the last placement has its own sound in place of "right".
    for (var p = 0; p < c.people.length; p++) {
      final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
      await tester.ensureVisible(card);
      await tester.pumpAndSettle();
      await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
      await tester.pumpAndSettle();
      expect(since(), <Sfx>[Sfx.tap]);
      await tapSquare(tester, c, answer[p]);
      await tester.pumpAndSettle();
      expect(
        since(),
        p + 1 < c.people.length
            ? <Sfx>[Sfx.place, Sfx.right]
            // And the celebration's sparkle as the glass settles
            // (APP-UX-020).
            : <Sfx>[Sfx.place, Sfx.caseSolved, Sfx.sparkle],
      );
    }
    expect(tester.takeException(), isNull);
  });

  test('APP-UX-011 one engine: on Android its low-latency output (where '
      'SoLoud leaves the stream on media, heard on a phone on vibrate), on '
      'an iPhone 48 kHz with a larger buffer, and the "ambient" category '
      '(muted by the silent switch, mixing with other audio)', () {
    final android = engineSettingsFor(TargetPlatform.android);
    expect(android.lowLatency, isTrue);
    expect(android.sampleRate, 48000);
    // A period of 1024 frames: 21 ms.
    expect(android.bufferSize * 1000 ~/ android.sampleRate, 21);
    final ios = engineSettingsFor(TargetPlatform.iOS);
    expect(ios, (sampleRate: 48000, bufferSize: 4096, lowLatency: false));
    // The engine leaves the iPhone's audio session to the app.
    final delegate = File('ios/Runner/AppDelegate.swift').readAsStringSync();
    expect(delegate, contains('setCategory(.ambient)'));
    // Every effect is decoded at start, the effects of every move among
    // the first.
    expect(Sounds.warmed, Sfx.values.toSet());
    expect(
      Sounds.warmed.take(13),
      containsAll(<Sfx>[Sfx.place, Sfx.right, Sfx.wrong]),
    );
  });

  test('APP-UX-011 the output is kept running while the game is on screen '
      'and let go when it is hidden', () {
    expect(SoundEngine.keptAwake, isTrue);
    Sounds.hide();
    expect(SoundEngine.keptAwake, isFalse);
    Sounds.show();
    expect(SoundEngine.keptAwake, isTrue);
    Sounds.hide();
    Sounds.reset();
    expect(SoundEngine.keptAwake, isTrue);
  });

  test('APP-UX-011 getting the effects ready where there is no audio (a '
      'test has no plugin) is silence, not an error', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final real = AudioSounds();
    await real.warm(<String>['assets/sounds/place.wav']);
    // The failed player was forgotten: playing tries again, and fails
    // quietly through [Sounds.play].
    Sounds.player = real;
    Sounds.play(Sfx.place);
    Sounds.warm();
    await Future<void>.delayed(const Duration(milliseconds: 50));
  });

  test('APP-UX-011 the switch is on at first, saved and restored', () {
    final store = MemoryStore();
    Progress.init(store);
    expect(Progress.sound.value, isTrue);
    Progress.setSound(value: false);
    expect(store.read('sound'), 'off');
    Progress.init(store);
    expect(Progress.sound.value, isFalse);
    Progress.setSound(value: true);
    Progress.init(store);
    expect(Progress.sound.value, isTrue);
  });
}
