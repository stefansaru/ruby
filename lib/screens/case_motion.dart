/// What moves on the case screen's board, with its sounds: the board drawn
/// "From the nearest edge" when the screen opens and the solved celebration
/// (owner, 2026-12-04, night; APP-UX-020); the magnifying glass and the
/// pulse of the found piece (APP-GAM-016). Taken out of
/// `case_screen.dart`, which holds one of these, so that file stays under
/// its 2000 lines.
library;

import 'package:flutter/animation.dart';
import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/widgets.dart';

import '../engine/model.dart';
import '../engine/wording.dart' show Mode;
import '../services/sounds.dart';
import '../widgets/board_life.dart';
import '../widgets/board_motion.dart';

class CaseMotion {
  CaseMotion(this._vsync, this._case)
    : entrance = BoardEntrance.of(_case),
      boardIn = AnimationController(vsync: _vsync),
      celebrate = AnimationController(
        vsync: _vsync,
        duration: Celebration.total,
      ),
      glassPop = AnimationController(
        vsync: _vsync,
        duration: const Duration(milliseconds: 250),
        reverseDuration: const Duration(milliseconds: 200),
      ),
      glassArrive = AnimationController(
        vsync: _vsync,
        duration: glassArrival,
        value: 1,
      ),
      targetPulse = AnimationController(
        vsync: _vsync,
        duration: const Duration(milliseconds: 1600),
      ),
      objectSheet = AnimationController(
        vsync: _vsync,
        duration: const Duration(milliseconds: 250),
        reverseDuration: const Duration(milliseconds: 200),
      ) {
    boardIn
      ..duration = entrance.total
      ..addListener(_boardPops);
    celebrate.addListener(_celebrationSound);
  }

  final TickerProvider _vsync;
  final CaseDef _case;

  /// The turns of the objects as the board is drawn.
  final BoardEntrance entrance;

  /// The board's life (docs/ArtStyle.md 11, `board_life.dart`): its clock
  /// once [start] has started it, null for a still board (reduced motion,
  /// APP-UX-020; [BoardLife.allowed] off, as in the tests; a case with
  /// nothing that moves).
  ValueListenable<double>? get life => _life;
  BoardClock? _life;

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

  /// The objects whose landing was seen: each has had its click.
  int _landed = 0;
  bool _sparkled = true;
  bool _started = false;

  /// Starts the drawing of the board once, when the screen is first built:
  /// with reduced motion [still], the board is simply there.
  void start({required bool still, Mode mode = Mode.detective}) {
    if (_started) return;
    _started = true;
    final step = lifeStep(_case, mode);
    if (!still && BoardLife.allowed.value && step != null) {
      _life = BoardClock(_vsync, step)..start();
    }
    if (still) {
      boardIn.value = 1;
    } else {
      boardIn.forward();
    }
  }

  /// One soft click per object, in the frame its landing time is passed,
  /// however many objects (owner, 2026-12-07, "One click per object, in
  /// step"; APP-UX-011). From 2026-12-05 to 2026-12-07 the pops were at
  /// least 250 ms apart and at most four a board, which on most boards was
  /// heard as two clicks (docs/History.md).
  void _boardPops() {
    if (!boardIn.isAnimating) return;
    final ms = boardIn.value * entrance.totalMs;
    while (_landed < entrance.count && ms >= entrance.landsAt(_landed)) {
      _landed++;
      Sounds.play(Sfx.boardLand);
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
    _life?.dispose();
  }
}
