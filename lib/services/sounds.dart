import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../engine/session.dart' show TapOutcome;
import '../engine/story.dart' show Mode;
import 'haptics.dart';
import 'progress.dart';

export 'haptics.dart' show Buzz;

/// The sound effects of the game (owner, 2026-12-01: short effects "in a
/// low-bitrate vintage computer style", no music; APP-UX-011). Each plays
/// the file `assets/sounds/<file>.<wav|mp3|ogg|m4a>` when the game ships
/// one, and is silent otherwise: a sound is added by dropping its file in
/// (docs/Sound.md).
///
/// Each effect that answers a touch also names its [buzz] (APP-UX-018):
/// the tick of a tap, the light buzz of a right placement, the strong one
/// of a wrong one. An effect that plays on its own (the glass appearing, a
/// case made in the background) or along with another of the same touch
/// (the placing, the target found) has none.
enum Sfx {
  tap('tap', buzz: Buzz.tick),
  place('place'),
  lift('lift', buzz: Buzz.tick),

  /// At 80% of its file's loudness (owner, 2026-12-03, problem 64: "the
  /// 'right' sound at 80% of its loudness; only that one").
  right('right', volume: 0.8, buzz: Buzz.light),
  wrong('wrong', buzz: Buzz.strong),
  hintOpen('hint_open', buzz: Buzz.tick),
  hintStep('hint_step', buzz: Buzz.tick),
  hintOneLeft('hint_one_left', buzz: Buzz.tick),
  magnifierPop('magnifier_pop'),
  magnifierOut('magnifier_out'),
  targetFound('target_found'),

  /// The last placement, which has no "right" of its own: its light buzz.
  caseSolved('case_solved', buzz: Buzz.light),
  menuOpen('menu_open', buzz: Buzz.tick),
  menuClose('menu_close', buzz: Buzz.tick),
  button('button', buzz: Buzz.tick),
  toggleOn('toggle_on', buzz: Buzz.tick),
  toggleOff('toggle_off', buzz: Buzz.tick),
  zoomIn('zoom_in', buzz: Buzz.tick),
  zoomOut('zoom_out', buzz: Buzz.tick),
  randomStart('random_start', buzz: Buzz.tick),
  randomReady('random_ready'),
  errorBlocked('error_blocked', buzz: Buzz.tick),
  lessonNext('lesson_next', buzz: Buzz.tick),
  languageSwitch('language_switch', buzz: Buzz.tick),
  catMeow('cat_meow', buzz: Buzz.tick),
  christmasBell('christmas_bell', buzz: Buzz.tick),
  detectiveSting('detective_sting', buzz: Buzz.tick),

  /// The motions of APP-UX-020 (owner, 2026-12-04, night: "maybe we would
  /// need a new popping sound"): a door of the main page landing; an
  /// object landing on a new board (heard many times in a row, so quieter);
  /// the sparkles of a solved case. Silent until the owner drops their
  /// files in (prompts in output/prompts/all_sfx_prompts.txt).
  doorLand('door_land', volume: 0.7),
  boardLand('board_land', volume: 0.5),
  sparkle('sparkle');

  const Sfx(this.file, {this.volume = 1, this.buzz});

  /// The name of the effect's file, without folder and ending.
  final String file;

  /// How loud it plays, from 0 to 1 of its file's own loudness: a
  /// per-effect volume, so that a file is never encoded again to be
  /// quieter.
  final double volume;

  /// The buzz of the touch it answers, or null for none.
  final Buzz? buzz;
}

/// What plays a sound file. The game's own is [AudioSounds]; a test puts
/// one in that only writes down what it was asked for.
abstract class SoundPlayer {
  /// Plays the asset at [path] ("assets/sounds/place.wav") once, at
  /// [volume] of its own loudness.
  Future<void> play(String path, {double volume = 1});
}

/// How the game's effects meet the phone's sound (APP-UX-011).
///
/// Android: on the media stream, at the media volume, as a game's sounds
/// are (usage "game", content "sonification"), and without taking the
/// audio focus, so the player's music goes on. Until 2026-12-01 the game
/// asked the package to "respect silence", which on Android plays on the
/// notification ringtone stream: a phone on vibrate muted every effect
/// whatever its media volume (owner, 2026-12-01: "sound is not heard even
/// at full volume", with the phone on vibrate in the screenshots).
///
/// iOS: the "ambient" category, which the ring/silent switch mutes and
/// which mixes with the player's music: an effect is never heard on a
/// phone set to silent, the reason given when the sound was planned.
AudioContext soundContext() => AudioContext(
  android: const AudioContextAndroid(
    usageType: AndroidUsageType.game,
    contentType: AndroidContentType.sonification,
    audioFocus: AndroidAudioFocus.none,
  ),
  iOS: AudioContextIOS(category: AVAudioSessionCategory.ambient),
);

/// Plays effects with the `audioplayers` package: one player per effect,
/// made and given its file when the effect is first asked for or when
/// [warm] is called, and played again from the start each time after.
///
/// The package's ordinary mode (Android's MediaPlayer) and not its
/// low-latency one (SoundPool): SoundPool drops a play asked for while it
/// is still loading the file, which is every first play of an effect, and
/// the game asked for a new file on each play of a pool of four. A short
/// file of the game's is ready in well under a frame once given.
class AudioSounds implements SoundPlayer {
  // A future each: an effect asked for twice before its file is ready
  // waits for the one player being made.
  final Map<String, Future<AudioPlayer>> _players =
      <String, Future<AudioPlayer>>{};
  Future<void>? _context;

  Future<void> _global() => _context ??= AudioPlayer.global
      .setAudioContext(soundContext())
      .catchError((Object e) => _failed('audio context', e));

  /// The player of [path], made and given its file once. One that failed
  /// is forgotten, so the next play tries again.
  Future<AudioPlayer> _of(String path) {
    final had = _players[path];
    if (had != null) return had;
    final made = _make(path);
    _players[path] = made;
    unawaited(
      made.then<void>(
        (_) {},
        onError: (Object _) {
          _players.remove(path);
        },
      ),
    );
    return made;
  }

  Future<AudioPlayer> _make(String path) async {
    await _global();
    final player = AudioPlayer();
    await player.setAudioContext(soundContext());
    await player.setReleaseMode(ReleaseMode.stop);
    // The package wants the path below `assets/`.
    await player.setSource(AssetSource(path.substring('assets/'.length)));
    return player;
  }

  /// Gets every effect of [paths] ready, so that none waits for its file
  /// the first time it plays.
  Future<void> warm(Iterable<String> paths) async {
    for (final path in paths) {
      try {
        await _of(path);
      } on Object catch (e) {
        _failed(path, e);
      }
    }
  }

  /// The volume each player was last given; a new player plays at 1.
  final Map<String, double> _volumes = <String, double>{};

  @override
  Future<void> play(String path, {double volume = 1}) async {
    final player = await _of(path);
    // From the start, also when it is still sounding from the last time.
    await player.stop();
    if ((_volumes[path] ?? 1) != volume) {
      await player.setVolume(volume);
      _volumes[path] = volume;
    }
    await player.resume();
  }
}

/// A sound that could not be played is silence, but a developer is told
/// why (in a debug build only).
void _failed(String what, Object error) {
  if (kDebugMode) debugPrint('sound: $what: $error');
}

/// The one place the game asks for a sound. Static, like [Progress]: one
/// per app. Nothing here ever throws or waits: a sound that cannot be
/// played is not played.
abstract final class Sounds {
  static const String folder = 'assets/sounds/';

  /// The endings a sound file may have, in the order they are looked for.
  static const List<String> endings = <String>['wav', 'mp3', 'ogg', 'm4a'];

  /// What plays; a test replaces it.
  static SoundPlayer player = AudioSounds();

  /// Effect to its asset, for the effects the game ships a file for.
  /// Null until [load] has looked.
  static Map<Sfx, String>? _files;

  /// The effects that have a file: for the tests and the docs.
  static Set<Sfx> get available => <Sfx>{...?_files?.keys};

  /// Looks which effects have a file. Called once at start; safe to call
  /// again. [assets] is the list of every asset of the game, read from
  /// the bundle when not given.
  static Future<void> load({
    Iterable<String>? assets,
    AssetBundle? from,
  }) async {
    try {
      final all =
          assets ??
          (await AssetManifest.loadFromAssetBundle(from ?? rootBundle))
              .listAssets();
      _files = filesOf(all);
    } on Object {
      _files = <Sfx, String>{};
    }
    warm();
  }

  /// Which of [assets] is the file of which effect.
  static Map<Sfx, String> filesOf(Iterable<String> assets) {
    final have = assets.where((String a) => a.startsWith(folder)).toSet();
    return <Sfx, String>{
      for (final sfx in Sfx.values)
        for (final ending in endings)
          if (have.contains('$folder${sfx.file}.$ending'))
            sfx: '$folder${sfx.file}.$ending',
    };
  }

  /// Plays [sfx], if sound is on and the game has a file for it, at its
  /// own volume; and buzzes its buzz, if vibration is on, whatever the
  /// sound (APP-UX-018). Returns at once; the sound starts when the player
  /// is ready.
  static void play(Sfx sfx) {
    if (sfx.buzz case final Buzz buzz) Haptics.feel(buzz);
    if (!Progress.sound.value) return;
    final path = _files?[sfx];
    if (path == null) return;
    try {
      unawaited(
        player
            .play(path, volume: sfx.volume)
            .catchError((Object e) => _failed(path, e)),
      );
    } on Object catch (e) {
      // A player that cannot play (no audio device, a test without the
      // plugin) is silence, not an error.
      _failed(path, e);
    }
  }

  /// Gets the files of the effects ready, after [load], so that the first
  /// play of each is not lost or late. Never throws or waits.
  static void warm() {
    final ready = player;
    final files = _files;
    if (ready is! AudioSounds || files == null) return;
    unawaited(
      ready
          .warm(<String>[
            for (final sfx in warmed)
              if (files[sfx] case final String path) path,
          ])
          .catchError((Object e) => _failed('warm', e)),
    );
  }

  /// The effects of every move, got ready at start ([warm]); the others
  /// get ready on their first play, which then waits a moment for its
  /// file but is not lost. Not all of them: each is a player of the
  /// phone's, and a game does not need twenty-five open at its start.
  static const Set<Sfx> warmed = <Sfx>{
    Sfx.tap,
    Sfx.place,
    Sfx.lift,
    Sfx.right,
    Sfx.wrong,
    Sfx.button,
    Sfx.errorBlocked,
  };

  /// Forgets what [load] found: for tests.
  @visibleForTesting
  static void reset() {
    _files = null;
    player = AudioSounds();
  }
}

/// The effect of a tap on a square, from what the session says happened.
/// The session decides (placed, lifted, refused; right or wrong; solved);
/// this only names the sound of each.
///
/// [wrong]: the piece just placed is on a wrong square. [solved]: the
/// placement solved the case. [target]: it was the last piece, put on the
/// square the magnifying glass was showing.
List<Sfx> effectsOfTap(
  TapOutcome outcome, {
  bool wrong = false,
  bool solved = false,
  bool target = false,
}) => switch (outcome) {
  TapOutcome.ignored => const <Sfx>[],
  TapOutcome.refused => const <Sfx>[Sfx.errorBlocked],
  TapOutcome.lifted => const <Sfx>[Sfx.lift],
  TapOutcome.placed => <Sfx>[
    Sfx.place,
    // The last placement has a sound of its own in place of "right".
    if (wrong) Sfx.wrong else if (!solved) Sfx.right,
    if (target) Sfx.targetFound,
    if (solved) Sfx.caseSolved,
  ],
};

/// The effect of choosing a story in the menu.
Sfx effectOfMode(Mode mode) => switch (mode) {
  Mode.detective => Sfx.detectiveSting,
  Mode.cat => Sfx.catMeow,
  Mode.christmas => Sfx.christmasBell,
};
