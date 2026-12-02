import 'dart:async';

import 'package:flutter/foundation.dart';

import '../data/cases.dart';
import '../engine/story.dart';
import '../engine/tier.dart';
import 'progress.dart';
import 'random_case.dart';

/// A case made on request is ready at once most of the time (owner,
/// 2026-12-02; APP-GAM-018): while the player plays, the next case of each
/// level is made ahead, one at a time, off the screen's thread
/// ([RandomCases], an isolate), and kept in memory. "Generate" then takes
/// it; when none is ready the case is made then, as before, with the line
/// that says so and its Cancel.
///
/// - **One at a time.** Never two cases are made at once: a request for a
///   level that is not ready stops the one being made ahead (unless it is
///   that very level: then the request waits for it), and the making ahead
///   goes on after it.
/// - **Low priority.** It starts [delay] after the app starts and after
///   each case is taken, and stops while the app is in the background
///   ([pause], [resume]; the isolate is ended). Dart cannot lower a
///   thread's priority, so this is how it stays out of the way.
/// - **The story in use.** Only the levels of the list on show are made
///   ahead: the everyday levels (detective and cats share them) or the
///   Christmas ones.
/// - **Memory only.** Nothing is saved: a case is made again in seconds
///   on most levels, and a saved one could outlive a change of the
///   generator (the agent's decision, 2026-12-02).
abstract final class ReadyCases {
  /// The cases made ahead, by level and story.
  static final Map<(Tier, bool), String> _ready = <(Tier, bool), String>{};

  /// Counts every change of what is ready: for the tests, and for a
  /// screen that wants to show it.
  static final ValueNotifier<int> changes = ValueNotifier<int>(0);

  /// Makes one case: [RandomCases] by default, looked up at each call so a
  /// test that replaces `RandomCases.inBackground` is obeyed. Replaceable.
  static Future<String> Function(Tier tier, {required bool christmas}) maker =
      (Tier tier, {required bool christmas}) => christmas
      ? RandomCases.christmasInBackground(tier)
      : RandomCases.inBackground(tier);

  /// Ends the case being made, whoever asked for it. Replaceable.
  static void Function() stopper = RandomCases.cancel;

  /// The levels to have ready, in the order they are made: the story on
  /// show, easiest first (they take a second, so most are ready soon).
  /// Replaceable.
  static List<(Tier, bool)> Function() wanted = () {
    final christmas = Progress.mode.value == Mode.christmas;
    return <(Tier, bool)>[
      for (final tier in Tier.values)
        if (christmas
            ? (christmasPacks[tier.name]?.isNotEmpty ?? false)
            : tier == Tier.tutorial || casePacks.containsKey(tier.name))
          (tier, christmas),
    ];
  };

  /// How long the making ahead waits before it starts and between cases.
  static Duration delay = const Duration(seconds: 2);

  static bool _on = false;
  static bool _paused = false;

  /// A request is being made or waited for: nothing is made ahead.
  static bool _asked = false;

  /// What is being made ahead now, and its future.
  static (Tier, bool)? _making;
  static Future<String>? _job;

  /// The request took over the case being made ahead.
  static bool _claimed = false;

  /// Levels that gave no case; not tried again until a resume.
  static final Set<(Tier, bool)> _failed = <(Tier, bool)>{};

  static Timer? _timer;

  /// True when a case of [tier] is ready.
  static bool isReady(Tier tier, {required bool christmas}) =>
      _ready.containsKey((tier, christmas));

  /// What is being made ahead, or null.
  static (Tier, bool)? get making => _making;

  /// Starts making ahead. Called once by the app; the tests call it with
  /// their own [maker].
  static void start() {
    _on = true;
    _paused = false;
    _later();
  }

  /// The app went into the background: the case being made ahead is
  /// given up, and nothing more is made until [resume].
  static void pause() {
    _paused = true;
    _timer?.cancel();
    if (_making != null && !_claimed) stopper();
  }

  /// The app is back.
  static void resume() {
    if (!_paused) return;
    _paused = false;
    _failed.clear();
    _later();
  }

  /// Forgets everything and stops: for the tests.
  @visibleForTesting
  static void reset() {
    _timer?.cancel();
    _on = false;
    _paused = false;
    _asked = false;
    _making = null;
    _job = null;
    _claimed = false;
    _ready.clear();
    _failed.clear();
    maker = (Tier tier, {required bool christmas}) => christmas
        ? RandomCases.christmasInBackground(tier)
        : RandomCases.inBackground(tier);
    stopper = RandomCases.cancel;
    delay = const Duration(seconds: 2);
  }

  /// The case of [tier] made ahead, taken, or null when none is ready.
  static String? take(Tier tier, {required bool christmas}) {
    final text = _ready.remove((tier, christmas));
    if (text != null) {
      changes.value++;
      _later();
    }
    return text;
  }

  /// A case of [tier]: the one made ahead when there is one, the one
  /// being made ahead when it is that level, else one made now. Ends with
  /// a [StateError] of [RandomCases.givenUp] when it is cancelled.
  static Future<String> make(Tier tier, {required bool christmas}) async {
    final ready = take(tier, christmas: christmas);
    if (ready != null) return ready;
    final key = (tier, christmas);
    _asked = true;
    _timer?.cancel();
    try {
      if (_making == key && _job != null) {
        // Being made ahead: this is the one asked for.
        _claimed = true;
        return await _job!;
      }
      if (_job != null) {
        // Another level is being made ahead: it gives way.
        final other = _job!;
        stopper();
        await other.then((_) {}, onError: (Object _) {});
      }
      return await maker(tier, christmas: christmas);
    } finally {
      _asked = false;
      _later();
    }
  }

  static void _later() {
    _timer?.cancel();
    if (!_on || _paused || _asked || _job != null) return;
    _timer = Timer(delay, _fill);
  }

  static Future<void> _fill() async {
    if (!_on || _paused || _asked || _job != null) return;
    (Tier, bool)? next;
    for (final key in wanted()) {
      if (!_ready.containsKey(key) && !_failed.contains(key)) {
        next = key;
        break;
      }
    }
    if (next == null) return;
    _making = next;
    _claimed = false;
    final job = _job = maker(next.$1, christmas: next.$2);
    try {
      final text = await job;
      if (!_claimed) {
        _ready[next] = text;
        changes.value++;
      }
    } on Object catch (e) {
      // Given up (a request, or the app went away): tried again later.
      // Anything else: this level gives nothing now; not again until the
      // app comes back.
      if (!(e is StateError && e.message == RandomCases.givenUp)) {
        _failed.add(next);
      }
    } finally {
      if (identical(_job, job)) {
        _job = null;
        _making = null;
        _claimed = false;
      }
    }
    _later();
  }
}
