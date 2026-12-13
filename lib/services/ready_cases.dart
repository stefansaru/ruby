import 'dart:async';

import 'package:flutter/foundation.dart';

import '../engine/case_text.dart' show readHeader;
import '../engine/story.dart';
import '../engine/tier.dart';
import 'list_filter.dart';
import 'packs.dart';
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
/// - **The mode in use.** Only the levels of the list on show are made
///   ahead, and a case made ahead belongs to its mode (APP-UX-017): one
///   made behind the Cats door is not taken behind the Detective door.
/// - **Memory only.** Nothing is saved: a case is made again in seconds
///   on most levels, and a saved one could outlive a change of the
///   generator (the agent's decision, 2026-12-02).
/// - **The filter.** While the mode's list has a filter of places or sizes
///   (APP-UX-040), a case is taken only when it passes it, and one made on
///   request is drawn among them (owner, 2026-12-14: "Generate a random
///   case" uses the filter; GEN-105, APP-UX-040). Cases are made ahead
///   without it, as before: one that does not pass stays for later.
abstract final class ReadyCases {
  /// The cases made ahead, by level and mode.
  static final Map<(Tier, Mode), String> _ready = <(Tier, Mode), String>{};

  /// Counts every change of what is ready: for the tests, and for a
  /// screen that wants to show it.
  static final ValueNotifier<int> changes = ValueNotifier<int>(0);

  /// Makes one case: [RandomCases] by default, looked up at each call so a
  /// test that replaces `RandomCases.inBackground` is obeyed. Replaceable.
  static Future<String> Function(Tier tier, {required Mode mode}) maker = _make;

  static Future<String> _make(Tier tier, {required Mode mode}) =>
      switch (mode) {
        Mode.detective => RandomCases.inBackground(tier),
        Mode.cat => RandomCases.catInBackground(tier),
        Mode.christmas => RandomCases.christmasInBackground(tier),
      };

  /// Makes one case among a filter's places and sizes:
  /// `RandomCases.filteredInBackground`, looked up at each call.
  /// Replaceable.
  static Future<String> Function(
    Tier tier, {
    required Mode mode,
    required Set<String> places,
    required Set<String> sizes,
  })
  filteredMaker = _makeFiltered;

  static Future<String> _makeFiltered(
    Tier tier, {
    required Mode mode,
    required Set<String> places,
    required Set<String> sizes,
  }) => RandomCases.filteredInBackground(
    tier,
    mode: mode,
    places: places,
    sizes: sizes,
  );

  /// The filter of `mode`'s list, read at each request. Replaceable.
  static CaseFilter Function(Mode mode) filterOf = _filterOf;

  static CaseFilter _filterOf(Mode mode) => ListFilters.of(mode).value;

  /// The places and sizes [mode]'s filter asks for; null when it asks for
  /// none (its Book field is no matter here: a case made on request is
  /// never a book's).
  static CaseFilter? _wish(Mode mode) {
    final f = filterOf(mode);
    if (f.places.isEmpty && f.sizes.isEmpty) return null;
    return CaseFilter(places: f.places, sizes: f.sizes);
  }

  /// Ends the case being made, whoever asked for it. Replaceable.
  static void Function() stopper = RandomCases.cancel;

  /// The levels to have ready, in the order they are made: the story on
  /// show, easiest first (they take a second, so most are ready soon).
  /// Replaceable.
  static List<(Tier, Mode)> Function() wanted = _wanted;

  static List<(Tier, Mode)> _wanted() {
    final mode = Progress.mode.value;
    return <(Tier, Mode)>[for (final tier in tiersOf(mode)) (tier, mode)];
  }

  /// How long the making ahead waits before it starts and between cases.
  static Duration delay = const Duration(seconds: 2);

  static bool _on = false;
  static bool _paused = false;

  /// A request is being made or waited for: nothing is made ahead.
  static bool _asked = false;

  /// What is being made ahead now, and its future.
  static (Tier, Mode)? _making;
  static Future<String>? _job;

  /// The request took over the case being made ahead.
  static bool _claimed = false;

  /// Levels that gave no case; not tried again until a resume.
  static final Set<(Tier, Mode)> _failed = <(Tier, Mode)>{};

  static Timer? _timer;

  /// True when a case of [tier] is ready.
  static bool isReady(Tier tier, {required Mode mode}) =>
      _ready.containsKey((tier, mode));

  /// What is being made ahead, or null.
  static (Tier, Mode)? get making => _making;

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
    maker = _make;
    filteredMaker = _makeFiltered;
    filterOf = _filterOf;
    wanted = _wanted;
    stopper = RandomCases.cancel;
    delay = const Duration(seconds: 2);
  }

  /// The case of [tier] made ahead, taken, or null when none is ready or
  /// the one ready does not pass the mode's filter (it is then kept).
  static String? take(Tier tier, {required Mode mode}) {
    final key = (tier, mode);
    final ready = _ready[key];
    if (ready == null) return null;
    final wish = _wish(mode);
    if (wish != null && !wish.passes(readHeader(ready))) return null;
    _ready.remove(key);
    changes.value++;
    _later();
    return ready;
  }

  /// A case of [tier]: the one made ahead when there is one (and it passes
  /// the mode's filter), the one being made ahead when it is that level
  /// and no filter is on, else one made now, among the filter's places and
  /// sizes when it has any. Ends with
  /// a [StateError] of [RandomCases.givenUp] when it is cancelled.
  static Future<String> make(Tier tier, {required Mode mode}) async {
    final ready = take(tier, mode: mode);
    if (ready != null) return ready;
    final key = (tier, mode);
    _asked = true;
    _timer?.cancel();
    try {
      final wish = _wish(mode);
      if (_making == key && _job != null && wish == null) {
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
      return wish == null
          ? await maker(tier, mode: mode)
          : await filteredMaker(
              tier,
              mode: mode,
              places: wish.places,
              sizes: wish.sizes,
            );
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
    (Tier, Mode)? next;
    for (final key in wanted()) {
      if (!_ready.containsKey(key) && !_failed.contains(key)) {
        next = key;
        break;
      }
    }
    if (next == null) return;
    _making = next;
    _claimed = false;
    final job = _job = maker(next.$1, mode: next.$2);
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
