import 'dart:async';
import 'dart:isolate';

import '../engine/case_text.dart';
import '../engine/story.dart' show Mode;
import '../engine/tier.dart';
import '../gen/gen_campaign.dart';
import '../gen/gen_case.dart';
import '../gen/gen_check.dart';

/// Makes a new case of a tier on the device (GEN-037).
///
/// This is the one file of the app allowed to import the generator
/// (`test/architecture_test.dart`): screens ask here and get case text
/// back, exactly as if it came from a pack.
abstract final class RandomCases {
  /// How many seeds [make] tries before it gives up.
  static const int seedsTried = 40;

  /// The case text for [tier], starting at [seed]. A seed whose draws all
  /// fail a gate, or whose case fails the check every shipped case gets,
  /// is replaced by the next one. Throws a [StateError] when [tries]
  /// seeds in a row give nothing, so a tier that cannot be
  /// made is an error and not an endless wait.
  ///
  /// With [christmas] it is a Christmas case: its own places and cast,
  /// and something lost; with [mode] a case of that mode's door
  /// (GEN-061: a Cats case is in a cat place and named after its find).
  /// With [places] or [sizes] (the filter of the mode's list) its place
  /// and grids are drawn among them (`randomConfigFor`, GEN-105).
  static String make(
    Tier tier,
    int seed, {
    int tries = seedsTried,
    bool christmas = false,
    Mode? mode,
    Set<String> places = const <String>{},
    Set<String> sizes = const <String>{},
  }) {
    final door = mode ?? (christmas ? Mode.christmas : Mode.detective);
    for (var s = seed; s < seed + tries; s++) {
      final config = randomConfigFor(
        door,
        tier,
        s,
        places: places,
        sizes: sizes,
      );
      final made = generateCase(config).result;
      if (made == null) continue;
      final text = writeCase(made);
      if (checkShipped(text, tier) == null) return text;
    }
    throw StateError('no ${tier.name} case in $tries seeds from $seed');
  }

  /// How long one seed may take in the background before it is given up
  /// and the next one is tried; null for no limit. Only "Very hard" has
  /// one. *Why:* on a grid of ten and more most seeds give a case in
  /// seconds, but an unlucky scene keeps the checks busy for many minutes
  /// (measured 2026-12-01, docs/Levels.md), and nothing inside the
  /// generator can end such a draw. The pack pins its seeds for the same
  /// reason; a case made on request need not be the same on every phone,
  /// so here a clock may decide. Replaceable for the tests.
  static Duration? Function(Tier tier) seedLimit = (Tier tier) =>
      tier == Tier.huge ? const Duration(seconds: 30) : null;

  /// [make] off the screen's thread, with a seed from the clock.
  /// Replaceable so widget tests need no second isolate.
  static Future<String> Function(Tier tier) inBackground = (Tier tier) =>
      _start(tier, Mode.detective);

  /// The same for a Christmas case.
  static Future<String> Function(Tier tier) christmasInBackground = (
    Tier tier,
  ) => _start(tier, Mode.christmas);

  /// The same for a case behind the Cats door (APP-UX-017): one of the
  /// cats' own places, named after its find (GEN-061).
  static Future<String> Function(Tier tier) catInBackground = (Tier tier) =>
      _start(tier, Mode.cat);

  /// A case of `mode` whose place is one of `places` and whose grids are
  /// one of `sizes` (the filter of the mode's list; owner, 2026-12-14;
  /// GEN-105), made off the screen's thread as the others. Replaceable.
  static Future<String> Function(
    Tier tier, {
    required Mode mode,
    required Set<String> places,
    required Set<String> sizes,
  })
  filteredInBackground = (
    Tier tier, {
    required Mode mode,
    required Set<String> places,
    required Set<String> sizes,
  }) => _start(tier, mode, places: places, sizes: sizes);

  /// Gives up the case being made: its future ends with a [StateError].
  /// A very hard case can take minutes (every tier has the button since
  /// 2026-12-01), so the wait can be ended. It also ends a case being
  /// made ahead (`ReadyCases`): one is made at a time.
  static void cancel() => _current?.cancel();

  /// The case being made, if any.
  static _Job? _current;

  static Future<String> _start(
    Tier tier,
    Mode mode, {
    Set<String> places = const <String>{},
    Set<String> sizes = const <String>{},
  }) async {
    final wish = (places.toList(), sizes.toList());
    final limit = seedLimit(tier);
    final seed = DateTime.now().microsecondsSinceEpoch & 0x3fffffff;
    final job = _current = _Job();
    try {
      // Without a limit one isolate walks through the seeds itself. With
      // one, each seed gets an isolate of its own, ended when its time is
      // up.
      return limit == null
          ? await _run(job, tier, seed, seedsTried, mode: mode, wish: wish)
          : await _watched(job, tier, seed, limit, mode: mode, wish: wish);
    } finally {
      if (identical(_current, job)) _current = null;
    }
  }

  /// One seed after the other, each for [limit] at most.
  static Future<String> _watched(
    _Job job,
    Tier tier,
    int seed,
    Duration limit, {
    required Mode mode,
    required _Wish wish,
  }) async {
    for (var s = seed; s < seed + seedsTried; s++) {
      // Given up between two seeds: no next one.
      if (job.cancelled) throw StateError(givenUp);
      try {
        return await _run(
          job,
          tier,
          s,
          1,
          mode: mode,
          wish: wish,
          limit: limit,
        );
      } on StateError catch (e) {
        if (e.message == givenUp) rethrow;
        // Out of time, or no case from this seed: the next one.
      }
    }
    throw StateError('no ${tier.name} case in $seedsTried seeds from $seed');
  }

  static Future<String> _run(
    _Job job,
    Tier tier,
    int seed,
    int tries, {
    required Mode mode,
    required _Wish wish,
    Duration? limit,
  }) async {
    final done = Completer<String>();
    final port = ReceivePort();
    // Given up while the isolate is still being started: remembered in
    // [job], and acted on as soon as there is something to end.
    job.stop = null;
    final isolate = await Isolate.spawn(
      _job,
      (port.sendPort, tier.index, seed, tries, mode.index, wish),
      onError: port.sendPort,
      onExit: port.sendPort,
    );
    Timer? clock;
    void end() {
      clock?.cancel();
      port.close();
      job.stop = null;
    }

    void kill(String why) {
      isolate.kill(priority: Isolate.immediate);
      if (!done.isCompleted) done.completeError(StateError(why));
      end();
    }

    job.stop = () => kill(givenUp);
    if (job.cancelled) {
      kill(givenUp);
      return done.future;
    }
    if (limit != null) clock = Timer(limit, () => kill(outOfTime));
    port.listen((Object? message) {
      if (done.isCompleted) return;
      if (message is String) {
        done.complete(message);
      } else {
        // An error of the isolate, or its end without a case.
        done.completeError(StateError('no case: $message'));
      }
      end();
    });
    return done.future;
  }

  /// The message of the error a cancelled wait ends with.
  static const String givenUp = 'given up';

  /// The message of the error a seed ends with when its time is up.
  static const String outOfTime = 'out of time';

  static void _job((SendPort, int, int, int, int, _Wish) job) => Isolate.exit(
    job.$1,
    make(
      Tier.values[job.$2],
      job.$3,
      tries: job.$4,
      mode: Mode.values[job.$5],
      places: job.$6.$1.toSet(),
      sizes: job.$6.$2.toSet(),
    ),
  );
}

/// The places and sizes a case is asked for, as lists to cross into the
/// isolate.
typedef _Wish = (List<String>, List<String>);

/// One case being made: whether it was given up, and how to end the
/// isolate working on it now.
class _Job {
  bool cancelled = false;
  void Function()? stop;

  void cancel() {
    cancelled = true;
    stop?.call();
  }
}
