/// What moves on the case screen's board, with its sounds: the board drawn
/// "From the nearest edge" when the screen opens and the solved celebration
/// (owner, 2026-12-04, night; APP-UX-020); the magnifying glass and the
/// pulse of the found piece (APP-GAM-016). Taken out of
/// `case_screen.dart`, which holds one of these, so that file stays under
/// its 2000 lines.
library;

import 'package:flutter/animation.dart';
import 'package:flutter/widgets.dart';

import '../engine/model.dart';
import '../services/sounds.dart';
import '../widgets/board_motion.dart';

class CaseMotion {
  CaseMotion(TickerProvider vsync, CaseDef c)
    : entrance = BoardEntrance.of(c),
      boardIn = AnimationController(vsync: vsync),
      celebrate = AnimationController(
        vsync: vsync,
        duration: Celebration.total,
      ),
      glassPop = AnimationController(
        vsync: vsync,
        duration: const Duration(milliseconds: 250),
        reverseDuration: const Duration(milliseconds: 200),
      ),
      glassArrive = AnimationController(
        vsync: vsync,
        duration: glassArrival,
        value: 1,
      ),
      targetPulse = AnimationController(
        vsync: vsync,
        duration: const Duration(milliseconds: 1600),
      ),
      objectSheet = AnimationController(
        vsync: vsync,
        duration: const Duration(milliseconds: 250),
        reverseDuration: const Duration(milliseconds: 200),
      ) {
    boardIn
      ..duration = entrance.total
      ..addListener(_boardPops);
    celebrate.addListener(_celebrationSound);
  }

  /// The turns of the objects as the board is drawn.
  final BoardEntrance entrance;

  /// The board being drawn: floors and walls sweep in, then the objects
  /// fly in from the nearest edge, in 1 to 2 s at most. The pieces and
  /// statements work from the first frame.
  final AnimationController boardIn;

  /// The solved celebration: sparkles (snow, paw prints) burst from the
  /// find as the glass settles over it.
  final AnimationController celebrate;

  /// The magnifying glass popping in (forward) and out (reverse)
  /// (APP-GAM-016; moved here from `case_screen.dart` on 2026-12-04).
  final AnimationController glassPop;
  late final Animation<double> glassSize = CurvedAnimation(
    parent: glassPop,
    curve: Curves.easeOutBack,
    reverseCurve: Curves.easeIn,
  );

  /// The glass arriving over the find of the solved board: slowly, easing
  /// out, the find zooming out inside the lens on the same clock (owner,
  /// 2026-12-04, problem 68; APP-GAM-016). At rest it is 1: a board solved
  /// before the screen opened shows the glass at once.
  final AnimationController glassArrive;
  late final Animation<double> glassArriving = CurvedAnimation(
    parent: glassArrive,
    curve: Curves.easeOutCubic,
  );

  /// How long the glass takes to arrive over the find (APP-GAM-016: "the
  /// motion of the magnifying glass should be slower").
  static const Duration glassArrival = Duration(milliseconds: 1400);

  /// One slow pulse of the found piece.
  final AnimationController targetPulse;

  /// The sheet of an object's card coming up and going (Material's
  /// timings for a bottom sheet): the grey with the object's squares cut
  /// out of it follows it (owner, 2026-12-04, problem 72; APP-UX-004).
  final AnimationController objectSheet;

  /// Pops closer than this are one: when many objects land at once they
  /// are heard as a few clean pops, each let ring out, not a rattle
  /// (owner, 2026-12-05, "Few clean pops"; APP-UX-030). 90 ms until that
  /// day, when each pop cut the last one off.
  static const double popGapMs = 250;

  /// At most this many pops per board (APP-UX-030).
  static const int maxPops = 4;

  /// The objects whose landing was seen, how many pops were heard, and
  /// when the last pop was.
  int _landed = 0;
  int _popped = 0;
  double _lastPop = double.negativeInfinity;
  bool _sparkled = true;
  bool _started = false;

  /// Starts the drawing of the board once, when the screen is first built:
  /// with reduced motion [still], the board is simply there.
  void start({required bool still}) {
    if (_started) return;
    _started = true;
    if (still) {
      boardIn.value = 1;
    } else {
      boardIn.forward();
    }
  }

  void _boardPops() {
    if (!boardIn.isAnimating) return;
    final ms = boardIn.value * entrance.totalMs;
    var heard = false;
    while (_landed < entrance.count && ms >= entrance.landsAt(_landed)) {
      _landed++;
      if (!heard && _popped < maxPops && ms - _lastPop >= popGapMs) {
        heard = true;
        _popped++;
        _lastPop = ms;
        Sounds.play(Sfx.boardLand);
      }
    }
  }

  /// The case is solved: the celebration plays, its sparkle heard once.
  void celebrateFind() {
    _sparkled = false;
    celebrate.forward(from: 0);
  }

  /// Undo or Start again took the solved board away.
  void forgetFind() {
    celebrate
      ..stop()
      ..value = 0;
  }

  void _celebrationSound() {
    if (_sparkled || !celebrate.isAnimating) return;
    if (Celebration.burst(celebrate.value) < 0) return;
    _sparkled = true;
    Sounds.play(Sfx.sparkle);
  }

  /// A touch finishes what is moving on the board.
  void finish() {
    for (final motion in <AnimationController>[boardIn, celebrate]) {
      if (motion.isAnimating) {
        motion
          ..stop()
          ..value = 1;
      }
    }
  }

  void dispose() {
    for (final c in <AnimationController>[
      boardIn,
      celebrate,
      glassPop,
      glassArrive,
      targetPulse,
      objectSheet,
    ]) {
      c.dispose();
    }
  }
}
