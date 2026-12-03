import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'progress.dart';

/// How strongly the phone answers a touch (owner, 2026-12-03; APP-UX-018):
/// "very light on taps, light on a correct placement, a stronger short one
/// on a wrong placement (not long, more intense)".
enum Buzz {
  /// A tap: a square, a person's card, a button, a menu entry.
  tick,

  /// A piece placed on its own square (and the placement that solves).
  light,

  /// A piece placed on a wrong square.
  strong,
}

/// What makes the phone buzz. The game's own is [PlatformBuzzer]; a test
/// puts one in that only writes down what it was asked for.
abstract class Buzzer {
  Future<void> buzz(Buzz buzz);
}

/// Flutter's own `HapticFeedback`, no package (the agent's decision,
/// 2026-12-03): each buzz is one of the phone's short system effects.
///
/// Android (what each call is on Android 10 and later): the tick is
/// `selectionClick` (CLOCK_TICK, the faintest "texture tick"); the light
/// one is `lightImpact` (VIRTUAL_KEY, a "click"); the strong one is
/// `vibrate` (LONG_PRESS, a "heavy click": short, the strongest of the
/// short effects). Not `heavyImpact`: on Android it is CONTEXT_CLICK, a
/// "tick", weaker than the light one.
///
/// iOS: `selectionClick`, `lightImpact`, `heavyImpact`. Not `vibrate`:
/// on iOS it is the long buzz of an alert, and the owner asked for a short
/// one.
///
/// The phone's own setting for touch vibration is the platform's to
/// honour: with it off, Android gives none of these.
class PlatformBuzzer implements Buzzer {
  const PlatformBuzzer();

  @override
  Future<void> buzz(Buzz buzz) => switch (buzz) {
    Buzz.tick => HapticFeedback.selectionClick(),
    Buzz.light => HapticFeedback.lightImpact(),
    Buzz.strong =>
      defaultTargetPlatform == TargetPlatform.iOS
          ? HapticFeedback.heavyImpact()
          : HapticFeedback.vibrate(),
  };
}

/// The one place the game asks for a buzz. Static, like `Sounds`: one per
/// app. Nothing here ever throws or waits.
abstract final class Haptics {
  /// What buzzes; a test replaces it.
  static Buzzer buzzer = const PlatformBuzzer();

  /// Two buzzes asked for within this time are one: a tap that plays two
  /// effects (a choice in the menu, then the menu closing) buzzes once, the
  /// stronger of the two winning.
  static const Duration together = Duration(milliseconds: 80);

  static Buzz? _last;
  static DateTime? _at;

  /// The clock; a test replaces it.
  @visibleForTesting
  static DateTime Function() now = DateTime.now;

  /// Buzzes [buzz] when vibration is on (the menu's "Vibration").
  static void feel(Buzz buzz) {
    if (!Progress.vibration.value) return;
    final t = now();
    final last = _last;
    final at = _at;
    if (last != null &&
        at != null &&
        t.difference(at) < together &&
        buzz.index <= last.index) {
      return;
    }
    _last = buzz;
    _at = t;
    try {
      unawaited(buzzer.buzz(buzz).catchError(_failed));
    } on Object catch (e) {
      _failed(e);
    }
  }

  /// Forgets the last buzz and puts the phone's buzzer back: for tests.
  @visibleForTesting
  static void reset() {
    _last = null;
    _at = null;
    buzzer = const PlatformBuzzer();
    now = DateTime.now;
  }
}

void _failed(Object error) {
  if (kDebugMode) debugPrint('haptics: $error');
}
