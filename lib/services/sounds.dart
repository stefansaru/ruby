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
  ///
  /// The jingle is always heard (owner, 2026-12-07: "sometimes the
  /// congratulations jingle is not played"; APP-UX-011): never dropped by
  /// the cap of [AudioSounds.atOnce] nor for being late, got ready at
  /// start, and two players, so that a case solved again within its 1.4 s
  /// (Undo, then the same piece) is heard again.
  caseSolved('case_solved', buzz: Buzz.light, voices: 2, always: true),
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
  ///
  /// The three doors land 180 ms apart and each pop rings 440 ms: three
  /// players, so that each is heard whole (APP-UX-030). Since 2026-12-07
  /// (owner: the doors' sounds "pile up / clip"; APP-UX-030 rule 7) at 0.5
  /// and on the pool for short sounds: the file peaks at 0.551 of full
  /// scale, so three started on the same sample peak at 0.826 (1.156 at
  /// the 0.7 of before), and a pool stream starts when asked.
  ///
  /// The board: one click per object, in step with its landing (owner,
  /// 2026-12-07, "One click per object, in step"; APP-UX-011). The objects
  /// land `BoardEntrance.gapMs` apart, closer on a crowded board (37 ms
  /// at the closest in the packs of 2026-12-07, 31 objects), and a click
  /// rings 354 ms: sixteen players of one file, enough for a click every
  /// 26 ms (44 objects), on the phone's pool for short sounds
  /// ([lowLatency]), outside the cap of [AudioSounds.atOnce].
  doorLand('door_land', volume: 0.5, voices: 3, lowLatency: true),
  boardLand('board_land', volume: 0.5, voices: 16, lowLatency: true),
  sparkle('sparkle');

  const Sfx(
    this.file, {
    this.volume = 1,
    this.buzz,
    this.voices = 1,
    this.always = false,
    this.lowLatency = false,
  });

  /// The name of the effect's file, without folder and ending.
  final String file;

  /// How loud it plays, from 0 to 1 of its file's own loudness: a
  /// per-effect volume, so that a file is never encoded again to be
  /// quieter.
  final double volume;

  /// The buzz of the touch it answers, or null for none.
  final Buzz? buzz;

  /// How many players the effect has: how many plays of it may ring at
  /// once. A play asked for while all of them still ring is dropped,
  /// never cutting one off (owner, 2026-12-05; APP-UX-030).
  final int voices;

  /// Never dropped: not by the cap of [AudioSounds.atOnce], not for being
  /// late (the case-solved jingle; owner, 2026-12-07).
  final bool always;

  /// Played through the phone's pool for short sounds (Android's
  /// SoundPool, the package's low-latency mode): its players share one
  /// loaded file and each play is a new stream, so many may ring at once
  /// at little cost. Such an effect is neither counted in nor held back
  /// by the cap of [AudioSounds.atOnce]: the board's clicks, one per
  /// object, and the doors' pops at the start (owner, 2026-12-07).
  final bool lowLatency;

  /// The effect whose file is at [path] ("assets/sounds/place.wav"), or
  /// null.
  static Sfx? ofPath(String path) {
    final name = path.substring(path.lastIndexOf('/') + 1);
    final dot = name.lastIndexOf('.');
    final stem = dot < 0 ? name : name.substring(0, dot);
    for (final sfx in values) {
      if (sfx.file == stem) return sfx;
    }
    return null;
  }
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

/// One player of one effect's file. The game's own holds an
/// [AudioPlayer]; a test puts in one that writes down when it started.
abstract class Voice {
  /// How long the file rings, when the player knows it.
  Duration? get length;

  /// Plays the file from its start at [volume] of its loudness. Asked only
  /// of a voice that has rung out (APP-UX-030).
  Future<void> start(double volume);
}

/// A voice of the `audioplayers` package, in its ordinary mode (Android's
/// MediaPlayer) and not its low-latency one (SoundPool): SoundPool drops a
/// play asked for while it is still loading the file, which was every first
/// play of an effect. A short file of the game's is ready in well under a
/// frame once given.
///
/// An effect marked [Sfx.lowLatency] (the board's clicks) is the exception
/// since 2026-12-07: its players are in the low-latency mode, sharing one
/// file the phone has loaded once, and `setSource` waits until it is
/// loaded, so no play is asked of a file still loading. SoundPool cannot
/// say how long a file rings: the length is read from the file's header
/// ([wavLength]).
class _AudioVoice implements Voice {
  _AudioVoice(this._player, this.length, {this.quick = false});

  final AudioPlayer _player;

  @override
  final Duration? length;

  /// In the low-latency mode: a stream that has rung out is not started
  /// again by resume(), so each play is stop() (of a stream already
  /// silent, as the pool only gives a rung-out player) then resume().
  final bool quick;

  /// The volume last given; a new player plays at 1.
  double _volume = 1;

  static Future<void>? _context;

  static Future<void> _global() => _context ??= AudioPlayer.global
      .setAudioContext(soundContext())
      .catchError((Object e) => _failed('audio context', e));

  static Future<Voice> make(String path) async {
    await _global();
    final quick = Sfx.ofPath(path)?.lowLatency ?? false;
    final player = AudioPlayer();
    await player.setAudioContext(soundContext());
    if (quick) await player.setPlayerMode(PlayerMode.lowLatency);
    // Stopped and back at its start when it has rung out, so the next
    // play needs neither stop() nor seek(): one call, resume().
    await player.setReleaseMode(ReleaseMode.stop);
    // The package wants the path below `assets/`.
    await player.setSource(AssetSource(path.substring('assets/'.length)));
    final length = await player.getDuration() ?? await _lengthOf(path);
    return _AudioVoice(player, length, quick: quick);
  }

  static Future<Duration?> _lengthOf(String path) async {
    try {
      return wavLength(await rootBundle.load(path));
    } on Object {
      return null;
    }
  }

  @override
  Future<void> start(double volume) async {
    if (_volume != volume) {
      await _player.setVolume(volume);
      _volume = volume;
    }
    if (quick) await _player.stop();
    // Never stop() then resume() on a voice still ringing: that cut the
    // board's pop off on itself every 90 ms (owner, 2026-12-05; APP-UX-030).
    await _player.resume();
  }
}

/// How long the WAV file [bytes] rings, from its header (its `fmt ` and
/// `data` chunks), or null when it is not a WAV file the game can read.
Duration? wavLength(ByteData bytes) {
  String tag(int at) => String.fromCharCodes(<int>[
    for (var i = at; i < at + 4; i++) bytes.getUint8(i),
  ]);
  if (bytes.lengthInBytes < 12 || tag(0) != 'RIFF' || tag(8) != 'WAVE') {
    return null;
  }
  int? perSecond;
  int? data;
  var at = 12;
  while (at + 8 <= bytes.lengthInBytes) {
    final size = bytes.getUint32(at + 4, Endian.little);
    if (tag(at) == 'fmt ' && at + 20 <= bytes.lengthInBytes) {
      perSecond = bytes.getUint32(at + 16, Endian.little);
    } else if (tag(at) == 'data') {
      data = size;
    }
    at += 8 + size + (size.isOdd ? 1 : 0);
  }
  if (perSecond == null || perSecond == 0 || data == null) return null;
  return Duration(microseconds: data * 1000000 ~/ perSecond);
}

/// One player of an effect and until when it rings.
class _Slot {
  Future<Voice>? voice;

  /// On the clock of [AudioSounds.now]: until then the slot is taken.
  int until = 0;
}

/// Plays effects through a few players of the phone's, so that they sound
/// clean (owner, 2026-12-05: "We should ensure a clean start of the app,
/// board, etc. wherever sounds are played, to sound clean"; APP-UX-030):
///
/// - each effect has [Sfx.voices] players, made and given their file when
///   the effect is first asked for or when [warm] is called; a play is
///   given a player that has rung out, and is dropped when none has: an
///   effect never cuts itself off;
/// - at most [atOnce] effects ring at once; one more is dropped;
/// - a play whose player was not ready, and that would start more than
///   [lateMs] after it was asked for, is dropped: never heard late, bunched
///   with the ones after it.
///
/// Since 2026-12-07 two kinds of effect stand outside the last two rules
/// (owner: "sometimes the congratulations jingle is not played", and
/// "currently only about two clicks one after the other are played"):
/// an [Sfx.always] effect (the case-solved jingle) is never dropped by the
/// cap nor for being late; an [Sfx.lowLatency] one (the board's clicks)
/// is neither counted in the cap nor held back by it.
class AudioSounds implements SoundPlayer {
  /// [voice] makes the player of a file, the game's own when not given;
  /// [now] is the clock in ms, a running stopwatch when not given. A test
  /// gives both.
  AudioSounds({Future<Voice> Function(String path)? voice, int Function()? now})
    : _make = voice ?? _AudioVoice.make,
      now = now ?? _stopwatch();

  static int Function() _stopwatch() {
    final watch = Stopwatch()..start();
    return () => watch.elapsedMilliseconds;
  }

  final Future<Voice> Function(String path) _make;

  /// The clock, in ms.
  final int Function() now;

  /// At most this many effects ring at once.
  static const int atOnce = 3;

  /// A play later than this is dropped.
  static const int lateMs = 150;

  /// Rung out a little after its length: the phone starts a sound some ms
  /// after it is asked to, and a player asked to play while it still rings
  /// does nothing (Android), so too short a margin would lose a play.
  static const int marginMs = 60;

  /// How long a play is taken to ring when its player cannot say.
  static const int unknownMs = 1000;

  final Map<String, List<_Slot>> _pools = <String, List<_Slot>>{};

  List<_Slot> _pool(String path) => _pools[path] ??= <_Slot>[
    for (var i = 0; i < (Sfx.ofPath(path)?.voices ?? 1); i++) _Slot(),
  ];

  /// The player of [slot], made and given its file once. One that failed
  /// is forgotten, so the next play tries again.
  Future<Voice> _voice(String path, _Slot slot) {
    final had = slot.voice;
    if (had != null) return had;
    final made = _make(path);
    slot.voice = made;
    unawaited(
      made.then<void>(
        (_) {},
        onError: (Object _) {
          if (identical(slot.voice, made)) slot.voice = null;
        },
      ),
    );
    return made;
  }

  /// How many plays counted in the cap ring at [at]: those of every effect
  /// but the [Sfx.lowLatency] ones.
  int ringing(int at) => <_Slot>[
    for (final MapEntry(:key, :value) in _pools.entries)
      if (!(Sfx.ofPath(key)?.lowLatency ?? false)) ...value,
  ].where((_Slot s) => s.until > at).length;

  /// Gets every player of the effects of [paths] ready, in that order, so
  /// that none waits for its file the first time it plays.
  Future<void> warm(Iterable<String> paths) async {
    for (final path in paths) {
      for (final slot in _pool(path)) {
        try {
          await _voice(path, slot);
        } on Object catch (e) {
          _failed(path, e);
        }
      }
    }
  }

  @override
  Future<void> play(String path, {double volume = 1}) async {
    final asked = now();
    final sfx = Sfx.ofPath(path);
    final always = sfx?.always ?? false;
    final apart = sfx?.lowLatency ?? false;
    if (!always && !apart && ringing(asked) >= atOnce) return;
    _Slot? free;
    for (final slot in _pool(path)) {
      if (slot.until <= asked) {
        free = slot;
        break;
      }
    }
    if (free == null) return;
    // Taken at once, so that a play asked for while this one waits for
    // its player neither takes the same slot nor makes a fourth sound.
    free.until = asked + unknownMs;
    final Voice voice;
    try {
      voice = await _voice(path, free);
    } on Object {
      free.until = 0;
      rethrow;
    }
    final at = now();
    if (!always && at - asked > lateMs) {
      free.until = 0;
      return;
    }
    free.until = at + (voice.length?.inMilliseconds ?? unknownMs) + marginMs;
    await voice.start(volume);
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
    if (!atStart.contains(sfx)) startHeard();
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
    List<String> paths(bool first) => <String>[
      for (final sfx in warmed)
        if (atStart.contains(sfx) == first)
          if (files[sfx] case final String path) path,
    ];
    final started = _started.future;
    unawaited(
      ready
          .warm(paths(true))
          .then((_) => started)
          .then((_) => ready.warm(paths(false)))
          .catchError((Object e) => _failed('warm', e)),
    );
  }

  /// The effects heard at the app's start, got ready first and alone: the
  /// doors' pops (owner, 2026-12-07: they "pile up / clip"; APP-UX-030
  /// rule 7). The others wait for [startHeard], so that the doors' pops
  /// are not queued on the phone behind the making of some thirty players.
  static const Set<Sfx> atStart = <Sfx>{Sfx.doorLand};

  static Completer<void> _started = Completer<void>();

  /// The sounds of the start have been asked for (the main page's last
  /// pop, or nothing landed): the other effects may be got ready. Also
  /// called by the first play of any other effect. Safe to call again.
  static void startHeard() {
    if (!_started.isCompleted) _started.complete();
  }

  /// The effects got ready at start ([warm]), in this order ([atStart]
  /// alone first, the rest after [startHeard]): first those
  /// that play without a touch (the doors as the main page shows, the
  /// board's pops, the sparkle and the glass: owner, 2026-12-05;
  /// APP-UX-030), then the case-solved jingle and the find (2026-12-07),
  /// then those of every move. The others get ready on their
  /// first play, which is dropped if its player is more than
  /// [AudioSounds.lateMs] late. Not all of them: each is a player of the
  /// phone's, and a game does not need thirty open at its start.
  static const Set<Sfx> warmed = <Sfx>{
    Sfx.doorLand,
    Sfx.boardLand,
    Sfx.sparkle,
    Sfx.magnifierPop,
    // The jingle and the find, so that the first solve of a session is
    // not lost to a player still being made (owner, 2026-12-07).
    Sfx.caseSolved,
    Sfx.targetFound,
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
    _started = Completer<void>();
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
