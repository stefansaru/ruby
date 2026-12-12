import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_soloud/flutter_soloud.dart';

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
  /// The three doors land 180 ms apart: three voices, so that each is
  /// heard whole (APP-UX-030). Since 2026-12-07 (owner: the doors' sounds
  /// "pile up / clip"; APP-UX-030 rule 7) at 0.5 and outside the cap: the
  /// file peaks at 0.56 of full scale, so three started on the same sample
  /// stay below full scale.
  ///
  /// The board: one click per object, in step with its landing (owner,
  /// 2026-12-07, "One click per object, in step"; APP-UX-011). The objects
  /// land `BoardEntrance.gapMs` apart, closer on a crowded board (37 ms
  /// at the closest in the packs of 2026-12-07, 31 objects), and a click
  /// rings 270 ms: sixteen voices of one file, enough for a click every
  /// 21 ms (its length and [AudioSounds.marginMs] over sixteen), outside
  /// the cap of [AudioSounds.atOnce] ([uncapped]).
  doorLand('door_land', volume: 0.5, voices: 3, uncapped: true),
  boardLand('board_land', volume: 0.5, voices: 16, uncapped: true),
  sparkle('sparkle'),

  /// A critter of the board tapped: a tiny chirp at half its loudness and
  /// the tick of a tap (owner, 2026-12-12: "a tapped critter reacts a
  /// little (a hop or flap, a tiny sound; the switches respected)").
  critter('critter', volume: 0.5, buzz: Buzz.tick);

  const Sfx(
    this.file, {
    this.volume = 1,
    this.buzz,
    this.voices = 1,
    this.always = false,
    this.uncapped = false,
  });

  /// The name of the effect's file, without folder and ending.
  final String file;

  /// How loud it plays, from 0 to 1 of its file's own loudness: a
  /// per-effect volume, so that a file is never encoded again to be
  /// quieter.
  final double volume;

  /// The buzz of the touch it answers, or null for none.
  final Buzz? buzz;

  /// How many plays of the effect may ring at once (its voices on the
  /// mixer). A play asked for while all of them still ring is dropped,
  /// never cutting one off (owner, 2026-12-05; APP-UX-030).
  final int voices;

  /// Never dropped: not by the cap of [AudioSounds.atOnce], not for being
  /// late (the case-solved jingle; owner, 2026-12-07).
  final bool always;

  /// Neither counted in nor held back by the cap of [AudioSounds.atOnce]:
  /// the board's clicks, one per object, and the doors' pops at the start
  /// (owner, 2026-12-07). Named `lowLatency` until 2026-12-12, when these
  /// two alone played through Android's SoundPool; every effect is quick
  /// since then ([SoundEngine]).
  final bool uncapped;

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

/// How the one audio engine is started on a platform: the mixer's rate in
/// Hz, its buffer in frames, and whether it asks the phone for its
/// low-latency output.
typedef EngineSettings = ({int sampleRate, int bufferSize, bool lowLatency});

/// The settings of [SoundEngine] on [platform] (APP-UX-011, 2026-12-12).
///
/// Android: the low-latency output (SoLoud's default; AAudio's fast path),
/// at the phone's own 48 kHz and 1024 frames (21 ms) a period, half of
/// SoLoud's default 2048 at 44.1 kHz (46 ms). Reason: the effects came a
/// fraction of a second after what is seen (owner, 2026-12-12). On this
/// path SoLoud leaves the stream's usage at AAudio's default, which is
/// media: the effects are on the **media stream**, at the media volume,
/// heard on a phone on vibrate, and take no audio focus, so the player's
/// music goes on. amethyst turned it off (2026-11-06) for Android Auto,
/// where only a tagged stream holding the focus reached the car; the game
/// has no music and no car to reach.
///
/// iOS (and macOS): 48 kHz, 4096 frames, low latency off, as amethyst
/// does since 2026-09-18: with SoLoud's defaults an iPhone crackled there,
/// resampling 44.1 kHz into too small a buffer. The category of the
/// audio session, "ambient" (muted by the silent switch, mixing with the
/// player's music), is set in `ios/Runner/AppDelegate.swift`: SoLoud
/// leaves it to the app.
EngineSettings engineSettingsFor(TargetPlatform platform) => switch (platform) {
  TargetPlatform.iOS || TargetPlatform.macOS => (
    sampleRate: 48000,
    bufferSize: 4096,
    lowLatency: false,
  ),
  _ => (sampleRate: 48000, bufferSize: 1024, lowLatency: true),
};

/// The game's one live audio engine (since 2026-12-12; owner: "yes, switch
/// the sounds to flutter_soloud now"): one software mixer on its own
/// native thread, started once at the app's start, every effect decoded
/// into memory once, each play a new voice on the running mixer. Until
/// then each effect had players of its own (`audioplayers`), and each
/// start went through the phone's player: the effects came a fraction of
/// a second after what was seen (docs/Sound.md section 7).
///
/// While the game is on screen the output is kept running (no idle stop),
/// so no play waits for the device to start; when the game is hidden it
/// stops as soon as nothing rings ([foreground]).
///
/// The engine does not load under `flutter test`: every call here fails
/// there, as on a phone without sound, and a failure is silence.
abstract final class SoundEngine {
  static SoLoud get _soloud => SoLoud.instance;

  static Future<void>? _started;

  static final Map<String, Future<AudioSource>> _sources =
      <String, Future<AudioSource>>{};

  static bool _shown = true;

  /// Whether the output is to be kept running: the game is on screen.
  static bool get keptAwake => _shown;

  /// Starts the engine, once. One that failed is forgotten, so the next
  /// play tries again.
  static Future<void> start() =>
      _started ??= _once(_init, () => _started = null);

  static Future<void> _init() async {
    final settings = engineSettingsFor(defaultTargetPlatform);
    await _soloud.init(
      sampleRate: settings.sampleRate,
      bufferSize: settings.bufferSize,
      lowLatency: settings.lowLatency,
    );
    _keepAwake();
  }

  /// The effect's file at [path], decoded into memory once (all its plays
  /// share it): read from the bundle and given to the engine as bytes.
  /// Never `loadAsset`, which copies the file into the cache folder first,
  /// where Android may delete it while the app runs (amethyst crashed on
  /// it twice, AudioDesign.md).
  static Future<AudioSource> source(String path) async {
    await start();
    return _sources[path] ??= _once(
      () => _load(path),
      () => _sources.remove(path),
    );
  }

  static Future<AudioSource> _load(String path) async {
    final data = await rootBundle.load(path);
    return _soloud.loadMem(
      path,
      data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
      mode: LoadMode.memory,
    );
  }

  /// The game is on screen ([shown]) or hidden: on screen the output runs
  /// without stopping, hidden it stops once nothing rings, and starts
  /// again (at once) when the game is back.
  static void foreground({required bool shown}) {
    _shown = shown;
    if (_started != null) _keepAwake();
  }

  static void _keepAwake() {
    try {
      if (!_soloud.isInitialized) return;
      _soloud.setAudioDeviceIdleTimeout(_shown ? null : Duration.zero);
    } on Object catch (e) {
      _failed('output', e);
    }
  }

  /// Forgets the state of [foreground]: for tests.
  @visibleForTesting
  static void reset() => _shown = true;
}

/// [make] once: its future, which [forget] drops when it fails.
Future<T> _once<T>(Future<T> Function() make, void Function() forget) {
  final made = make();
  unawaited(made.then<void>((_) {}, onError: (Object _) => forget()));
  return made;
}

/// One player of one effect's file. The game's own plays a new voice of
/// the engine; a test puts in one that writes down when it started.
abstract class Voice {
  /// How long the file rings, when the player knows it.
  Duration? get length;

  /// Plays the file from its start at [volume] of its loudness. Asked only
  /// of a voice that has rung out (APP-UX-030).
  Future<void> start(double volume);
}

/// A voice of [SoundEngine]: the effect's decoded file, played as a new
/// voice of the mixer on each start, fire and forget. The slots of one
/// effect share the file; they are kept as the limit of how many plays of
/// it ring at once ([Sfx.voices]).
class _EngineVoice implements Voice {
  _EngineVoice(this._source, this.length);

  final AudioSource _source;

  @override
  final Duration? length;

  static Future<Voice> make(String path) async {
    final source = await SoundEngine.source(path);
    final length = SoLoud.instance.getLength(source);
    return _EngineVoice(source, length > Duration.zero ? length : null);
  }

  @override
  Future<void> start(double volume) async {
    SoLoud.instance.play(_source, volume: volume);
  }
}

/// One voice of an effect and until when it rings.
class _Slot {
  Future<Voice>? voice;

  /// On the clock of [AudioSounds.now]: until then the slot is taken.
  int until = 0;
}

/// Plays effects on [SoundEngine], each effect on a few voices, so that
/// they sound clean (owner, 2026-12-05: "We should ensure a clean start of the app,
/// board, etc. wherever sounds are played, to sound clean"; APP-UX-030):
///
/// - each effect has [Sfx.voices] voices, given their file when the effect
///   is first asked for or when [warm] is called (at start); a play is
///   given a voice that has rung out, and is dropped when none has: an
///   effect never cuts itself off;
/// - at most [atOnce] effects ring at once; one more is dropped;
/// - a play whose voice was not ready, and that would start more than
///   [lateMs] after it was asked for, is dropped: never heard late, bunched
///   with the ones after it.
///
/// Since 2026-12-07 two kinds of effect stand outside the last two rules
/// (owner: "sometimes the congratulations jingle is not played", and
/// "currently only about two clicks one after the other are played"):
/// an [Sfx.always] effect (the case-solved jingle) is never dropped by the
/// cap nor for being late; an [Sfx.uncapped] one (the board's clicks)
/// is neither counted in the cap nor held back by it.
class AudioSounds implements SoundPlayer {
  /// [voice] makes the voice of a file, the engine's when not given;
  /// [now] is the clock in ms, a running stopwatch when not given. A test
  /// gives both.
  AudioSounds({Future<Voice> Function(String path)? voice, int Function()? now})
    : _make = voice ?? _EngineVoice.make,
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

  /// Rung out a little after its length: the mixer starts a voice within
  /// one buffer of being asked (21 ms on Android, 85 ms on an iPhone). Kept
  /// at the 60 ms of the players of before 2026-12-12, which the clips'
  /// lengths are made to (docs/Sound.md section 9).
  static const int marginMs = 60;

  /// How long a play is taken to ring when its voice cannot say.
  static const int unknownMs = 1000;

  final Map<String, List<_Slot>> _pools = <String, List<_Slot>>{};

  List<_Slot> _pool(String path) => _pools[path] ??= <_Slot>[
    for (var i = 0; i < (Sfx.ofPath(path)?.voices ?? 1); i++) _Slot(),
  ];

  /// The voice of [slot], made and given its file once. One that failed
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
  /// but the [Sfx.uncapped] ones.
  int ringing(int at) => <_Slot>[
    for (final MapEntry(:key, :value) in _pools.entries)
      if (!(Sfx.ofPath(key)?.uncapped ?? false)) ...value,
  ].where((_Slot s) => s.until > at).length;

  /// Gets every voice of the effects of [paths] ready, in that order, so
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
    final apart = sfx?.uncapped ?? false;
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
  /// are not queued behind the decoding of the other files.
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
  /// then those of every move, then every other effect: since 2026-12-12
  /// each file is decoded into memory once ([SoundEngine]), and the
  /// twenty-seven are small (a few hundred KB together), so none waits for
  /// its file on its first play. Until then only these thirteen were got
  /// ready: each was a player of the phone's.
  static final Set<Sfx> warmed = <Sfx>{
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
    // Then the rest, in the order of [Sfx]; those above stay where they are.
    ...Sfx.values,
  };

  /// The game went off screen: the output stops once nothing rings
  /// ([SoundEngine.foreground]).
  static void hide() => SoundEngine.foreground(shown: false);

  /// The game is back on screen: the output starts again at once and is
  /// kept running, so that no effect waits for it.
  static void show() => SoundEngine.foreground(shown: true);

  /// Forgets what [load] found: for tests.
  @visibleForTesting
  static void reset() {
    _files = null;
    player = AudioSounds();
    _started = Completer<void>();
    SoundEngine.reset();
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
