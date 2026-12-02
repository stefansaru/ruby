import 'dart:async';

import 'package:flutter/material.dart';

import '../engine/case_text.dart';
import '../engine/clue.dart';
import '../engine/glossary.dart';
import '../engine/hint_story.dart';
import '../engine/lesson.dart';
import '../engine/model.dart';
import '../engine/session.dart';
import '../engine/tier.dart';
import '../engine/wording.dart';
import '../lessons/telling.dart';
import '../services/progress.dart';
import '../services/random_case.dart';
import '../services/ready_cases.dart';
import '../services/sounds.dart';
import '../theme/faces.dart';
import '../theme/mode_look.dart';
import '../theme/palette.dart';
import '../widgets/art.dart';
import '../widgets/bar_title.dart';
import '../widgets/case_grid.dart';
import '../widgets/clue_text.dart';
import '../widgets/piece.dart';
import '../widgets/pixel_undo.dart';
import '../widgets/term_picture.dart';
import '../widgets/ui_art.dart';
import '../widgets/walkthrough.dart';
import '../widgets/zoom_view.dart';
import 'app_menu.dart';

/// The level and the story of a case made on request.
typedef RandomRequest = ({Tier tier, bool christmas});

/// Plays one pack: shows case [index] and moves on to the next when asked.
///
/// The screen decides nothing about the game. What a tap does, who is
/// next, how a statement stands and what a hint says all come from
/// [CaseSession] and the wording; this file lays them out.
class CaseScreen extends StatefulWidget {
  const CaseScreen({
    required this.pack,
    required this.index,
    this.random,
    super.key,
  }) : lessons = null,
       assert(index >= 0 && index < pack.length, 'no such case in the pack');

  /// Plays lesson [index] of [lessons] with its walkthrough
  /// (docs/features/Tutorial.md).
  const CaseScreen.lesson({
    required List<Lesson> this.lessons,
    required this.index,
    super.key,
  }) : pack = const <String>[],
       random = null,
       assert(index >= 0 && index < lessons.length, 'no such lesson');

  /// The cases of one tier, in the text format.
  final List<String> pack;
  final int index;

  /// The lessons of the Tutorial tab, when this screen plays one of them.
  final List<Lesson>? lessons;

  /// What the case was made from when it was made on request (the
  /// "Generate a random case" button): its solved card then offers
  /// another like it (owner, 2026-12-01; GEN-037). Null for a shipped
  /// case and a lesson.
  final RandomRequest? random;

  @override
  State<CaseScreen> createState() => _CaseScreenState();
}

class _CaseScreenState extends State<CaseScreen> with TickerProviderStateMixin {
  /// The lesson being played, or null for an ordinary case.
  late final Lesson? lesson = widget.lessons?[widget.index];

  /// The steps its walkthrough leads through; its tips are said by the
  /// solved card instead (owner, 2026-12-02: one card at the end).
  late final List<LessonStep> walkSteps = lesson?.walk ?? const <LessonStep>[];

  /// How often a tap has missed what the step lights: each one makes the
  /// lit place pulse and the card shake (owner, 2026-12-02; APP-GAM-008).
  int missed = 0;

  /// The player has done something in the lesson that Back would lose: a
  /// step read or a piece placed. Back then asks first (owner,
  /// 2026-12-02; APP-GAM-008).
  bool get _lessonUnderway =>
      lesson != null &&
      !(session.complete && session.solved) &&
      (!session.empty || (step ?? 1) > 0);

  late final CaseSession session = CaseSession(
    lesson == null
        ? parseCase(widget.pack[widget.index])
        : lessonCase(lesson!, Progress.mode.value),
  );

  /// The step of the walkthrough on screen; null when there is none, or
  /// it has ended or been skipped.
  int? step;

  /// What the step lights, in the coordinates of the whole screen.
  List<Rect> holes = const <Rect>[];

  final GlobalKey screenKey = GlobalKey();
  final GlobalKey cardsKey = GlobalKey();
  final GlobalKey hintKey = GlobalKey();
  final GlobalKey restartKey = GlobalKey();
  final GlobalKey messageKey = GlobalKey();
  final GlobalKey hintBarKey = GlobalKey();

  /// The hint being told on the grid, and which of its steps is shown;
  /// null when none is open (docs/features/Hints.md).
  HintWalk? walk;
  int walkAt = 0;

  /// Makes the one green mark of a hint swell and settle three times. It
  /// runs once and stops: a mark that pulsed for ever would never let the
  /// screen come to rest.
  late final AnimationController pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  );

  /// How long nobody touches the screen before the magnifying glass
  /// shows the last square (owner, 2026-12-01; APP-GAM-016).
  static const Duration idleBeforeGlass = Duration(seconds: 5);

  /// How long the glass stays over the piece it found before it goes.
  static const Duration glassLingers = Duration(milliseconds: 450);

  /// How often the found piece pulses: about a minute of it, then it
  /// rests. (An animation without end would keep the phone drawing a
  /// solved board for as long as it is left open.)
  static const int pulsesWhenFound = 38;

  /// The square the magnifying glass is over, or -1.
  int glassAt = -1;

  /// The person who pulses on the solved board, or -1.
  int found = -1;

  /// The device asked for no animations when the case was solved: the
  /// found piece has a steady ring instead of a pulse.
  bool steady = false;

  /// The grids are enlarged: the bar offers the way back.
  bool zoomed = false;

  Timer? _idle;
  Timer? _lingers;

  /// The glass popping in (forward) and out (reverse).
  late final AnimationController glassPop = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 250),
    reverseDuration: const Duration(milliseconds: 200),
  );
  late final Animation<double> glassSize = CurvedAnimation(
    parent: glassPop,
    curve: Curves.easeOutBack,
    reverseCurve: Curves.easeIn,
  );

  /// One slow pulse of the found piece.
  late final AnimationController targetPulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );

  /// Starts the wait for the glass again, if there is a square it could
  /// show. Called after everything that changes the board or counts as
  /// the player doing something.
  void _restartIdle() {
    _idle?.cancel();
    _idle = null;
    if (_step != null || walk != null || session.lastSquare < 0) return;
    _idle = Timer(idleBeforeGlass, _showGlass);
  }

  /// Five seconds of nothing: the glass pops in over the one square left,
  /// if the session still says there is one and nothing is wrong.
  void _showGlass() {
    _idle = null;
    if (!mounted || _step != null || walk != null) return;
    final at = session.lastSquare;
    if (at < 0) return;
    setState(() => glassAt = at);
    Sounds.play(Sfx.magnifierPop);
    if (MediaQuery.disableAnimationsOf(context)) {
      glassPop.value = 1;
    } else {
      glassPop.forward(from: 0);
    }
  }

  /// Takes the glass away at once. Called inside or outside a `setState`.
  void _hideGlass() {
    _lingers?.cancel();
    _lingers = null;
    if (glassAt < 0) return;
    glassPop
      ..stop()
      ..value = 0;
    if (mounted) setState(() => glassAt = -1);
  }

  /// A finger went down anywhere on the screen: the wait starts over.
  void _touched() => _idle?.cancel();

  /// The finger came up, and whatever it did has been done: the glass
  /// goes (unless that very tap solved the case: then it has its exit)
  /// and the wait starts over.
  void _released() {
    scheduleMicrotask(() {
      if (!mounted) return;
      if (!(session.complete && session.solved)) _hideGlass();
      _restartIdle();
    });
  }

  /// The last piece is on its square: the glass, if it was there, stays a
  /// moment and pops out; then the piece pulses slowly.
  void _targetFound(int person) {
    final reduced = MediaQuery.disableAnimationsOf(context);
    void pulse() {
      if (!mounted) return;
      setState(() {
        glassAt = -1;
        found = person;
        steady = reduced;
      });
      if (reduced) return;
      var done = 0;
      void again(AnimationStatus status) {
        if (status != AnimationStatus.completed) return;
        if (++done < pulsesWhenFound && mounted) {
          targetPulse.forward(from: 0);
        } else {
          targetPulse.removeStatusListener(again);
        }
      }

      targetPulse
        ..addStatusListener(again)
        ..forward(from: 0);
    }

    if (glassAt < 0) {
      pulse();
      return;
    }
    _lingers?.cancel();
    _lingers = Timer(glassLingers, () {
      _lingers = null;
      if (!mounted) return;
      Sounds.play(Sfx.magnifierOut);
      if (reduced) {
        glassPop.value = 0;
        pulse();
      } else {
        glassPop.reverse().whenComplete(pulse);
      }
    });
  }

  /// The numbers round the grid: as the menu says, and always in a
  /// lesson, which explains them (APP-UX-010).
  bool get numbers => lesson != null || Progress.gridNumbers.value;
  final GlobalKey solvedKey = GlobalKey();

  /// The grids can be enlarged with two fingers (docs/features/Screens.md).
  final GlobalKey<ZoomViewState> zoomKey = GlobalKey<ZoomViewState>();
  late final List<GlobalKey> gridKeys = <GlobalKey>[
    for (final _ in c.grids) GlobalKey(),
  ];
  late final List<GlobalKey> moreKeys = <GlobalKey>[
    for (final _ in c.people) GlobalKey(),
  ];
  final ScrollController cardsScroll = ScrollController();
  late final List<GlobalKey> cardKeys = <GlobalKey>[
    for (final _ in c.people) GlobalKey(),
  ];

  /// How many extra statements each person has open. A lesson always
  /// starts with none and saves none: one of its steps is the "+" button.
  late final List<int> extrasShown = lesson == null
      ? Progress.extrasShown(c.id, c.people.length)
      : List<int>.filled(c.people.length, 0);

  @override
  void initState() {
    super.initState();
    cardsScroll.addListener(_measure);
    Progress.mode.addListener(_retold);
    Progress.heads.addListener(_retold);
    Progress.gridNumbers.addListener(_retold);
    Progress.language.addListener(_respoken);
    if (walkSteps.isNotEmpty) {
      step = 0;
      _enterStep();
    }
  }

  @override
  void dispose() {
    Progress.mode.removeListener(_retold);
    Progress.heads.removeListener(_retold);
    Progress.gridNumbers.removeListener(_retold);
    Progress.language.removeListener(_respoken);
    _idle?.cancel();
    _lingers?.cancel();
    glassPop.dispose();
    targetPulse.dispose();
    pulse.dispose();
    cardsScroll.dispose();
    tipsScroll.dispose();
    super.dispose();
  }

  /// The menu changed the story, how people are shown or the numbers
  /// round the grid: draw again. A hint on the grid was told in the story
  /// before, so it goes.
  void _retold() {
    if (!mounted) return;
    setState(() {
      if (walk != null && hintModeOf != mode) _endWalk();
    });
    // The menu was used: that is the player doing something.
    if (!(session.complete && session.solved)) _hideGlass();
    _restartIdle();
  }

  /// The story the open hint was told in.
  Mode? hintModeOf;

  /// The menu changed the language: everything is said again. A notice or
  /// a hint on screen was written in the language before, so it goes.
  void _respoken() {
    if (!mounted) return;
    setState(() {
      _clearMessage();
      _endWalk();
    });
  }

  /// Puts the hint on the grid away. Called inside a `setState`.
  void _endWalk() {
    walk = null;
    walkAt = 0;
    pulse.stop();
  }

  /// True when the player may do [act] now: always outside a walkthrough,
  /// and inside one only what the step on screen waits for. A step lights
  /// more than one thing at times, and a tap on the other must not undo
  /// the lesson.
  bool _allowed(Act act, [Act? or]) {
    final now = _step;
    return now == null || now.act == act || now.act == or;
  }

  LessonStep? get _step => step == null ? null : walkSteps[step!];

  /// Gets the board ready for the step now on screen.
  void _enterStep() {
    final now = _step;
    if (now == null) return;
    final spot = now.spot;
    final letter = now.person.isNotEmpty
        ? now.person
        : (spot != null &&
                  (spot.kind == SpotKind.card || spot.kind == SpotKind.more)
              ? spot.name
              : '');
    final person = letter.isEmpty ? -1 : lessonPerson(c, letter);
    // The step says whose square it is, so that person is the one placed.
    if (now.act == Act.place && person >= 0) session.select(person);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final card = person < 0 ? null : cardKeys[person].currentContext;
      if (card != null && card.mounted && now.act != Act.place) {
        Scrollable.ensureVisible(card, alignment: 0.05);
      }
      _measure();
    });
  }

  /// The player did [act] (to [person]): the step moves on when that is
  /// what it was waiting for.
  void _did(Act act, [int person = -1]) {
    final now = _step;
    if (now == null || now.act != act) return;
    final p = now.person.isEmpty ? -1 : lessonPerson(c, now.person);
    final done = switch (act) {
      Act.next || Act.hint || Act.hintNext || Act.restart => true,
      Act.place => session.pos[p] == lessonSquare(c, now.square),
      Act.lift => session.pos[p] < 0,
      Act.select => session.selected == p,
      Act.more => person == p,
    };
    if (done) _nextStep();
  }

  void _nextStep() {
    Sounds.play(Sfx.lessonNext);
    setState(() {
      final next = step! + 1;
      step = next < walkSteps.length ? next : null;
      holes = const <Rect>[];
      _enterStep();
    });
  }

  void _skipSteps() => setState(() => step = null);

  /// A tap missed what the step waits for: the lit place pulses and the
  /// card shakes, with no words (owner, 2026-12-02; APP-GAM-008).
  void _miss() => setState(() => missed++);

  /// Back in a lesson that is under way asks first (owner, 2026-12-02;
  /// APP-GAM-008): leaving starts the lesson again from its beginning.
  Future<void> _back() async {
    _idle?.cancel();
    Sounds.play(Sfx.menuOpen);
    final leave = await askLeaveLesson(context);
    if (!mounted) return;
    if (!leave) {
      Sounds.play(Sfx.menuClose);
      _restartIdle();
      return;
    }
    Navigator.of(context).pop();
  }

  /// Finds what the step lights on the screen as it is laid out now.
  void _measure() {
    if (!mounted) return;
    final found = _step == null ? const <Rect>[] : _lit(_step!);
    var same = found.length == holes.length;
    for (var i = 0; same && i < found.length; i++) {
      same =
          (found[i].topLeft - holes[i].topLeft).distance < 0.5 &&
          (found[i].bottomRight - holes[i].bottomRight).distance < 0.5;
    }
    if (!same) setState(() => holes = found);
  }

  List<Rect> _lit(LessonStep now) {
    final screen = screenKey.currentContext?.findRenderObject();
    if (screen is! RenderBox) return const <Rect>[];
    Rect? of(GlobalKey key) {
      final box = key.currentContext?.findRenderObject();
      if (box is! RenderBox || !box.hasSize) return null;
      return box.localToGlobal(Offset.zero, ancestor: screen) & box.size;
    }

    List<Rect> one(GlobalKey key) {
      final rect = of(key);
      return rect == null ? const <Rect>[] : <Rect>[rect];
    }

    List<Rect> squares(List<int> cells) {
      final out = <Rect>[];
      for (final cell in cells) {
        if (cell < 0) continue;
        final x = c.cells[cell];
        final box = of(gridKeys[x.grid]);
        if (box == null) continue;
        final geometry = GridGeometry(
          c.grids[x.grid],
          box.size,
          numbers: numbers,
        );
        out.add(geometry.rectOf(x.row, x.col).shift(box.topLeft));
      }
      return out;
    }

    final person = now.person.isEmpty ? -1 : lessonPerson(c, now.person);
    switch (now.act) {
      case Act.place:
        final cell = lessonSquare(c, now.square);
        // With a hint open the marks and the bar are part of the step:
        // the whole grid and the bar stay lit, and the green mark says
        // which square.
        if (walk != null && cell >= 0) {
          return <Rect>[
            ...one(gridKeys[c.cells[cell].grid]),
            ...one(hintBarKey),
          ];
        }
        return squares(<int>[cell]);
      case Act.hintNext:
        return <Rect>[
          ...one(hintKey),
          for (final key in gridKeys) ...one(key),
          ...one(hintBarKey),
        ];
      case Act.lift:
        return squares(<int>[session.pos[person]]);
      case Act.select:
        return one(cardKeys[person]);
      case Act.more:
        return one(moreKeys[person]);
      case Act.hint:
        return one(hintKey);
      case Act.restart:
        return one(restartKey);
      case Act.next:
        break;
    }
    final spot = now.spot;
    if (spot == null) return const <Rect>[];
    switch (spot.kind) {
      case SpotKind.grid:
        return one(gridKeys[spot.grid]);
      case SpotKind.squares:
      case SpotKind.area:
      case SpotKind.row:
      case SpotKind.column:
        return squares(spotSquares(c, spot) ?? const <int>[]);
      case SpotKind.cards:
        return one(cardsKey);
      case SpotKind.card:
        return one(cardKeys[lessonPerson(c, spot.name)]);
      case SpotKind.more:
        return one(moreKeys[lessonPerson(c, spot.name)]);
      case SpotKind.hint:
        return one(hintKey);
      case SpotKind.restart:
        return one(restartKey);
      case SpotKind.message:
        return one(messageKey);
    }
  }

  String? message;

  CaseDef get c => session.c;

  /// The story follows the case: a Christmas case is always told as
  /// one, and no other case ever is.
  Mode get mode {
    if (c.lost != null) return Mode.christmas;
    final chosen = Progress.mode.value;
    return chosen == Mode.christmas ? Mode.detective : chosen;
  }

  /// Brings the selected person's card into view once the frame is built.
  void _showSelected() {
    final person = session.selected;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final card = cardKeys[person].currentContext;
      if (card == null || !card.mounted) return;
      Scrollable.ensureVisible(
        card,
        alignment: 0.05,
        duration: const Duration(milliseconds: 250),
      );
    });
  }

  void _clearMessage() {
    message = null;
  }

  /// Once the solved card has taken its room above the list, no card is
  /// left cut by the top of the list: one that is cut is scrolled down
  /// whole into view. Cut there, under the solved card, a card looked as
  /// if the solved card lay over it (owner, 2026-12-02, "She was in the
  /// Hall" half hidden). One cut at the bottom of the list reads as more
  /// to come, and stays.
  void _snapList() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !cardsScroll.hasClients) return;
      final view = cardsKey.currentContext?.findRenderObject();
      if (view is! RenderBox || !view.attached) return;
      final top = view.localToGlobal(Offset.zero).dy;
      for (final key in cardKeys) {
        final box = key.currentContext?.findRenderObject();
        if (box is! RenderBox || !box.attached) continue;
        final start = box.localToGlobal(Offset.zero).dy;
        final end = start + box.size.height;
        if (start < top - 0.5 && end > top + 0.5) {
          // Its top to the top of the list, with the list's own padding.
          final to = (cardsScroll.offset - (top - start) - 4).clamp(
            0.0,
            cardsScroll.position.maxScrollExtent,
          );
          cardsScroll.jumpTo(to);
          return;
        }
      }
    });
  }

  void _tapCell(int cell) {
    // A step that asks for a square takes that square only, and a step
    // that asks for something else takes no square.
    final now = _step;
    if (!_allowed(Act.place, Act.lift)) return;
    if (now != null &&
        now.act == Act.place &&
        cell != lessonSquare(c, now.square)) {
      _miss();
      return;
    }
    _placeOrLift(cell);
    _did(Act.place);
    _did(Act.lift);
  }

  /// A long press on a square starts a stroke of the player's own crosses
  /// (APP-GAM-017; owner, 2026-12-02): it crosses the square, or takes
  /// its cross away, and the finger moved on does the same to every
  /// square it passes. The session says what each square takes. Not
  /// while a walkthrough leads: no step asks for it.
  void _noteCell(int cell) {
    if (_step != null) return;
    var changed = false;
    setState(() {
      _clearMessage();
      changed = session.startNotes(cell);
    });
    if (changed) Sounds.play(Sfx.tap);
  }

  /// The finger of a stroke of crosses passed over [cell].
  void _strokeCell(int cell) {
    if (session.stroke == null) return;
    var changed = false;
    setState(() => changed = session.strokeNote(cell));
    if (changed) Sounds.play(Sfx.tap);
  }

  /// The finger came up: the stroke is one action for Undo.
  void _endStroke() {
    if (session.stroke == null) return;
    setState(session.endNotes);
  }

  /// The undo arrow (owner, 2026-12-02; APP-GAM-005): takes back the last
  /// action, as the session keeps them. Off while a walkthrough leads (no
  /// step asks for it) and when there is nothing to take back.
  void _undo() {
    if (_step != null || !session.canUndo) return;
    Sounds.play(Sfx.button);
    targetPulse.stop();
    setState(() {
      found = -1;
      steady = false;
      session.undo();
      _clearMessage();
      _endWalk();
      _showSelected();
    });
  }

  void _placeOrLift(int cell) {
    // What the tap is about to do to the glass: the last piece put on
    // the square the glass shows is the piece being found.
    final last = session.lastPiece;
    final shown = glassAt >= 0 && glassAt == cell && session.selected == last;
    setState(() {
      _clearMessage();
      final outcome = session.tap(cell);
      final solved = session.complete && session.solved;
      for (final sfx in effectsOfTap(
        outcome,
        wrong:
            outcome == TapOutcome.placed &&
            session.misplaced(session.personAt(cell)),
        solved: outcome == TapOutcome.placed && solved,
        target: outcome == TapOutcome.placed && solved && shown,
      )) {
        Sounds.play(sfx);
      }
      switch (outcome) {
        case TapOutcome.ignored:
          return;
        case TapOutcome.refused:
          message = noticeBlocked;
          return;
        case TapOutcome.lifted:
          _endWalk();
          _showSelected();
        case TapOutcome.placed:
          // Whatever was placed, the hint was about the board before.
          _endWalk();
          // On a wrong square the selection stays where it is and
          // nothing scrolls: the player looks at the piece that turned
          // red (owner, 2026-12-01; APP-GAM-015).
          if (!session.misplaced(session.selected)) _showSelected();
      }
      if (!session.complete) return;
      if (session.solved) {
        // The whole grid is seen when the case is solved.
        zoomKey.currentState?.reset();
        _snapList();
        Progress.markSolved(c.id);
        // The piece that was placed last is the one that pulses.
        _targetFound(session.personAt(cell));
      } else {
        message = noticeMisfit;
      }
    });
  }

  /// The lamp: opens a hint on the grid at its first step, and with one
  /// open shows its next step (docs/features/Hints.md).
  void _hint() {
    if (!_allowed(Act.hint, Act.hintNext)) return;
    if (walk != null) {
      _nextHint();
      return;
    }
    final hint = session.hint();
    if (hint == null) {
      setState(() => message = noticeSolved);
      _did(Act.hint);
      return;
    }
    Sounds.play(Sfx.hintOpen);
    _hideGlass();
    _idle?.cancel();
    setState(() {
      _clearMessage();
      session.select(hint.person);
      // Somebody on a wrong square is on the grid, where the player is
      // looking: the list stays where it is.
      if (!hint.wrong) _showSelected();
      walk = hintWalk(c, session.pos, hint, mode: mode);
      hintModeOf = mode;
      walkAt = 0;
      _pulseIfLast();
    });
    _did(Act.hint);
  }

  /// The next step of the open hint; nothing at its last.
  void _nextHint() {
    final open = walk;
    if (open == null || walkAt + 1 >= open.steps.length) return;
    if (!_allowed(Act.hintNext)) return;
    _showHintStep(walkAt + 1);
    _did(Act.hintNext);
  }

  /// The step before, with its marks exactly as they were (owner,
  /// 2026-12-01, problem 27); nothing at the first.
  void _previousHint() {
    final open = walk;
    if (open == null || walkAt == 0 || _step != null) return;
    _showHintStep(walkAt - 1);
  }

  /// Straight to the last step of a long hint.
  void _lastHint() {
    final open = walk;
    if (open == null || _step != null) return;
    _showHintStep(open.steps.length - 1);
  }

  void _showHintStep(int at) {
    final open = walk!;
    setState(() {
      walkAt = at;
      _pulseIfLast();
    });
    final last = at + 1 == open.steps.length;
    Sounds.play(
      last && !open.wrong && open.steps[at].left.length == 1
          ? Sfx.hintOneLeft
          : Sfx.hintStep,
    );
  }

  /// One mark left: it pulses, unless the device asks for no animations.
  void _pulseIfLast() {
    final open = walk;
    if (open == null ||
        open.wrong ||
        open.steps[walkAt].left.length != 1 ||
        MediaQuery.disableAnimationsOf(context)) {
      pulse.stop();
      return;
    }
    pulse.forward(from: 0);
  }

  void _closeHint() {
    if (_step != null) return;
    setState(_endWalk);
  }

  /// What the open hint shows on the grids at its step, or null.
  GridMarks? get _marks {
    final open = walk;
    if (open == null) return null;
    final at = open.steps[walkAt];
    final find = findOf(c, mode);
    String letter(int p) => pieceLetter(c.people[p], find);
    return GridMarks(
      letter: letter(open.person),
      left: at.left,
      // The first reason starts from every free square: what it leaves
      // is the picture, and a struck mark on all the others would bury
      // it (owner: "simply show the grid around the boat").
      removed: at.before.length == open.start.length
          ? const <int>{}
          : at.removed,
      lines: at.lines,
      objects: at.objects,
      others: <String, Set<int>>{
        for (final MapEntry<int, Set<int>>(key: q, value: squares)
            in at.others.entries)
          letter(q): squares,
      },
      gone: <String, Set<int>>{
        for (final MapEntry<int, Set<int>>(key: q, value: squares)
            in at.gone.entries)
          letter(q): squares,
      },
      squares: at.squares,
      areas: at.areas,
      spot: at.spot,
    );
  }

  /// Start again: the board is cleared at once, with no question, and one
  /// Undo brings it back (owner, 2026-12-02: "No question, Undo is
  /// enough"; APP-GAM-005). From 2026-12-01 it asked "Clear the board?"
  /// first (docs/History.md).
  void _restart() {
    if (!_allowed(Act.restart)) return;
    Sounds.play(Sfx.button);
    targetPulse.stop();
    setState(() {
      found = -1;
      steady = false;
      session.clear();
      _clearMessage();
      _endWalk();
      _showSelected();
    });
    _did(Act.restart);
  }

  /// The case is drawn in the look of its own mode (APP-UX-015): the same
  /// as the menu's today, but a Christmas case is always told as one.
  @override
  Widget build(BuildContext context) {
    final look = lookFor(mode, Art.loaded.value);
    if (ModeLook.of(context) == look) return _page(context);
    return Theme(
      data: withLook(Theme.of(context), look),
      child: Builder(builder: _page),
    );
  }

  Widget _page(BuildContext context) {
    final marks = _marks;
    // Two grids of the same shape stand edge to edge and show the row
    // numbers between them once, in the middle of the gap (owner,
    // 2026-12-02; APP-UX-010): not "1 1".
    final share =
        numbers &&
        c.grids.length == 2 &&
        c.grids[0].rows == c.grids[1].rows &&
        c.grids[0].cols == c.grids[1].cols;
    final board = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        for (var g = 0; g < c.grids.length; g++)
          Expanded(
            child: Align(
              alignment: !share
                  ? Alignment.topCenter
                  : (g == 0 ? Alignment.topRight : Alignment.topLeft),
              heightFactor: 1,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  if (c.grids.length > 1)
                    Text(
                      words.name(NameKind.grid, c.grids[g].label),
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  // Flexible: the grid also shrinks to the height it is
                  // given, so a wide or short screen never clips its rows.
                  Flexible(
                    child: KeyedSubtree(
                      key: gridKeys[g],
                      child: CaseGrid(
                        key: ValueKey<String>('grid-$g'),
                        session: session,
                        gridIndex: g,
                        onTapCell: _tapCell,
                        onLongPressCell: _noteCell,
                        onLongPressMoveCell: _strokeCell,
                        onLongPressEnd: _endStroke,
                        mode: mode,
                        heads: Progress.heads.value,
                        numbers: numbers,
                        marks: marks,
                        pulse: pulse,
                        glass: glassAt,
                        glassPop: glassSize,
                        target: found,
                        targetPulse: targetPulse,
                        steady: steady,
                        joined: !share
                            ? null
                            : (g == 0 ? Side.east : Side.west),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
    // Both grids are enlarged and moved as one. Not while a walkthrough
    // leads: its steps light squares where they are at the normal size.
    final grids = ZoomView(
      key: zoomKey,
      enabled: _step == null,
      onZoomed: (bool now) {
        if (!mounted || now == zoomed) return;
        Sounds.play(now ? Sfx.zoomIn : Sfx.zoomOut);
        setState(() => zoomed = now);
      },
      child: board,
    );
    // Messages stay pinned above the list so they are never scrolled away.
    final notices = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (_tipsShown)
            Flexible(child: _solvedCard(context))
          else if (session.complete && session.solved)
            _solvedCard(context),
          if (message != null) _messageCard(context),
        ],
      ),
    );
    final list = SingleChildScrollView(
      key: cardsKey,
      controller: cardsScroll,
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          for (final rule in describeRules(c, mode))
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
              child: ClueText(describeRuleLine(rule)),
            ),
          for (final clue in c.clues)
            if (clue.subject == null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
                child: _statement(
                  describeClue(c, clue, mode),
                  session.markOf(clue),
                  clue: clue,
                ),
              ),
          for (var p = 0; p < c.people.length; p++) _personCard(context, p),
        ],
      ),
    );

    final cards = LayoutBuilder(
      builder: (context, box) => Column(
        children: <Widget>[
          // A long hint scrolls inside its share of the screen, so it can
          // never push the statements off it. A solved case has more room:
          // its card with the stamp and two buttons is what matters then,
          // and in a long language it would not fit in less (2026-12-01).
          // The bar of a hint shares it with any notice: its sentence
          // scrolls inside it and its buttons stay where the thumb is.
          ConstrainedBox(
            constraints: BoxConstraints(
              // A solved lesson with tips takes what it needs, up to the
              // whole of the room under the grid: its tips are above
              // "Next lesson", which must be seen (owner, 2026-12-02).
              maxHeight: _tipsShown
                  ? box.maxHeight
                  : MediaQuery.sizeOf(context).height *
                        (session.complete && session.solved
                            ? 0.42
                            : walk != null
                            ? 0.34
                            : 0.3),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                if (walk != null)
                  Flexible(
                    flex: 3,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      // On a low screen the share is too small for the count
                      // and the buttons: then the whole bar scrolls.
                      child: LayoutBuilder(
                        builder: (context, box) => box.maxHeight < 200
                            ? SingleChildScrollView(
                                child: _hintBar(context, roomy: false),
                              )
                            : _hintBar(context),
                      ),
                    ),
                  ),
                // Only when there is one: an empty share would take room
                // from the bar.
                if (message != null || (session.complete && session.solved))
                  Flexible(
                    child: _tipsShown
                        ? notices
                        : SingleChildScrollView(child: notices),
                  ),
              ],
            ),
          ),
          Expanded(child: list),
        ],
      ),
    );

    final now = _step;
    // The layout may have moved what the step lights: look again.
    if (now != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
    }
    // The icons of the bar: drawn when the art has them (APP-UX-012), at
    // 28 pixels on the dark wood; the buttons round them, their tooltips
    // and their 48 pixels of touch are Material's.
    const barIcon = 28.0;
    // The bar, as the owner laid it out (2026-12-02; APP-UX-012):
    // [back][start again] title ... [undo][hint][menu]. Start again
    // beside the back arrow, away from the hint and the undo arrow the
    // thumb uses most.
    final back = ModalRoute.of(context)?.impliesAppBarDismissal ?? false;
    final restart = IconButton(
      key: restartKey,
      tooltip: words.restartButton,
      icon: const UiIcon(
        UiArt.restart,
        fallback: Icons.restart_alt,
        size: barIcon,
      ),
      onPressed: _restart,
    );
    final canUndo = session.canUndo && now == null;
    final screen = Scaffold(
      backgroundColor: Colors.transparent,
      appBar: PixelAppBar(
        look: ModeLook.of(context),
        leading: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[if (back) const BackButton(), restart],
        ),
        leadingWidth: back ? 96 : 48,
        // Whole, on two lines when it is long: never cut with "…".
        title: BarTitle(words.caseTitle(c.id, c.title)),
        titleSpacing: 4,
        actions: <Widget>[
          // While the grids are enlarged: the way back to the whole of
          // them, here in the bar, where it covers no square.
          if (zoomed)
            IconButton(
              key: const ValueKey<String>('zoom-reset'),
              tooltip: words.zoomResetButton,
              icon: const UiIcon(
                UiArt.zoomReset,
                fallback: Icons.zoom_out_map,
                size: barIcon,
              ),
              onPressed: () => zoomKey.currentState?.reset(),
            ),
          // Faint and dead when there is nothing to take back.
          IconButton(
            key: const ValueKey<String>('undo'),
            tooltip: words.undoButton,
            icon: Opacity(
              opacity: canUndo ? 1 : 0.35,
              child: const UiIcon(
                UiArt.undo,
                fallback: null,
                fallbackWidget: PixelUndo(size: barIcon),
                size: barIcon,
              ),
            ),
            onPressed: canUndo ? _undo : null,
          ),
          IconButton(
            key: hintKey,
            tooltip: words.hintButton,
            icon: const UiIcon(
              UiArt.hint,
              fallback: Icons.lightbulb_outline,
              size: barIcon,
            ),
            onPressed: _hint,
          ),
          // A lesson is told in the story it was opened in, and while its
          // walkthrough leads, only the lit control answers.
          AppMenu(
            modes: lesson != null || c.lost != null
                ? const <Mode>[]
                : const <Mode>[Mode.detective, Mode.cat],
            story: mode,
            enabled: now == null,
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, box) {
            if (box.maxWidth > box.maxHeight) {
              return Row(
                children: <Widget>[
                  Expanded(
                    flex: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: grids,
                      ),
                    ),
                  ),
                  Expanded(flex: 2, child: cards),
                ],
              );
            }
            return Column(
              children: <Widget>[
                ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: box.maxHeight * 0.58),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: grids,
                  ),
                ),
                Expanded(child: cards),
              ],
            );
          },
        ),
      ),
    );
    final page = Stack(
      key: screenKey,
      children: <Widget>[
        // Every finger on the screen is the player doing something: the
        // wait for the magnifying glass starts over.
        Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: (_) => _touched(),
          onPointerUp: (_) => _released(),
          onPointerCancel: (_) => _released(),
          onPointerSignal: (_) => _released(),
          // On paper, as every screen (APP-UX-012).
          child: PaperBackground(child: screen),
        ),
        if (now != null)
          Positioned.fill(
            child: WalkthroughOverlay(
              holes: holes,
              open: now.act != Act.next,
              title: lessonText(now.title, c, mode),
              text: lessonText(now.text, c, mode),
              count: '${step! + 1} / ${walkSteps.length}',
              last: step! + 1 == walkSteps.length,
              missed: missed,
              onMiss: _miss,
              onNext: now.act == Act.next ? _nextStep : null,
              onSkip: _skipSteps,
            ),
          ),
      ],
    );
    // Back, the phone's or the bar's, asks first in a lesson under way.
    return PopScope(
      canPop: !_lessonUnderway,
      onPopInvokedWithResult: (bool didPop, Object? _) {
        if (!didPop) unawaited(_back());
      },
      child: page,
    );
  }

  /// The bar of a hint on the grid, laid out as the owner asked
  /// (2026-12-01, problem 27):
  ///
  ///     Step n of m
  ///     the sentence of the step      [Last step] [Close]
  ///     [<- Previous] [-> Next]
  ///
  /// Previous is there but off on the first step; Next is not there on the
  /// last. With the last step of a hint that leaves one square it also
  /// says so; the player taps that square themselves.
  Widget _hintBar(BuildContext context, {bool roomy = true}) {
    final open = walk!;
    final at = open.steps[walkAt];
    final last = walkAt + 1 == open.steps.length;
    final theme = Theme.of(context);
    // A pinned note of the art (APP-UX-012), else the card of before;
    // the mode's ornaments on its top corners (APP-UX-015).
    return CornerOrnaments(
      left: OrnamentSpot.noteLeft,
      right: OrnamentSpot.noteRight,
      child: NineSlice(
        UiArt.panelHint,
        key: hintBarKey,
        padding: const EdgeInsets.fromLTRB(2, 8, 4, 2),
        margin: const EdgeInsets.symmetric(vertical: 4),
        fallback: (context, child) =>
            Card(color: theme.colorScheme.secondaryContainer, child: child),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 4, 6),
          child: Column(
            key: const ValueKey<String>('hint-bar'),
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  words.hintStepOf(walkAt + 1, open.steps.length),
                  key: const ValueKey<String>('hint-count'),
                  style: theme.textTheme.labelMedium,
                ),
              ),
              _scrollsIf(
                roomy,
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 4, right: 4),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            ClueText(
                              at.marked,
                              onTerm: _onTerm,
                              key: const ValueKey<String>('hint-text'),
                            ),
                            if (last && open.closing.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: ClueText(
                                  open.closing,
                                  key: const ValueKey<String>('hint-closing'),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    // A long hint can be cut short: straight to what it
                    // leaves. Not in a lesson, which walks step by step.
                    if (_step == null && open.steps.length - walkAt > 3)
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 104),
                        child: TextButton(
                          key: const ValueKey<String>('hint-last'),
                          onPressed: _lastHint,
                          child: Text(
                            words.hintLastButton,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    IconButton(
                      key: const ValueKey<String>('hint-close'),
                      tooltip: words.closeButton,
                      icon: const UiIcon(
                        UiArt.close,
                        fallback: Icons.close,
                        size: 28,
                      ),
                      onPressed: _closeHint,
                    ),
                  ],
                ),
              ),
              // A Wrap: on a narrow phone, or in a language with long
              // words, Next goes under Previous instead of out of the card.
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Wrap(
                  spacing: 12,
                  runSpacing: 6,
                  children: <Widget>[
                    PixelButton(
                      key: const ValueKey<String>('hint-previous'),
                      onPressed: walkAt == 0 || _step != null
                          ? null
                          : _previousHint,
                      label: words.hintPreviousButton,
                      icon: UiArt.back,
                      fallbackIcon: Icons.arrow_back,
                      tonal: true,
                    ),
                    if (!last)
                      PixelButton(
                        key: const ValueKey<String>('hint-next'),
                        onPressed: _nextHint,
                        label: words.walkNext,
                        icon: UiArt.next,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// [child] in a share of what is left that scrolls when [scrolls], else
  /// as it is (in a bar that scrolls as a whole).
  static Widget _scrollsIf(bool scrolls, Widget child) =>
      scrolls ? Flexible(child: SingleChildScrollView(child: child)) : child;

  /// A notice, with a button to put it away.
  Widget _messageCard(BuildContext context) => CornerOrnaments(
    left: OrnamentSpot.noteLeft,
    right: OrnamentSpot.noteRight,
    child: NineSlice(
      UiArt.panelHint,
      key: messageKey,
      padding: const EdgeInsets.fromLTRB(2, 8, 4, 2),
      margin: const EdgeInsets.symmetric(vertical: 4),
      fallback: (context, child) => Card(
        color: Theme.of(context).colorScheme.secondaryContainer,
        child: child,
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 4, 4, 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: ClueText(
                  message!,
                  key: const ValueKey<String>('message'),
                ),
              ),
            ),
            IconButton(
              tooltip: words.closeButton,
              icon: const UiIcon(UiArt.close, fallback: Icons.close, size: 24),
              onPressed: () => setState(_clearMessage),
            ),
          ],
        ),
      ),
    ),
  );

  /// One line of a checklist: a tick when the placements fit the
  /// statement, a cross when they contradict it, an empty ring until then.
  ///
  /// The words of a statement that the glossary explains are links to
  /// their page. Not while a lesson's walkthrough is leading: there a tap
  /// on a card must be the tap the step waits for.
  /// Opens the card of a word of the glossary or of an object, with the
  /// drawings this grid shows of it (owner, 2026-12-02). Null while a
  /// lesson's walkthrough leads.
  ValueChanged<String>? get _onTerm => step != null
      ? null
      : (String id) => showTerm(context, id, mode, numbers: numbers, c: c);

  Widget _statement(String text, ClueMark mark, {Clue? clue}) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(top: 1, right: 6),
          // The drawn marks of the art when there are any (`UiArt.markMet`
          // ...), at 20 pixels, where the empty ring still reads on pale
          // paper; else the icons of before, at 18.
          child: UiIcon(
            switch (mark) {
              ClueMark.met => UiArt.markMet,
              ClueMark.broken => UiArt.markBroken,
              ClueMark.open => UiArt.markOpen,
            },
            imageKey: ValueKey<String>('mark-${mark.name}'),
            size: 20,
            fallbackSize: 18,
            fallback: switch (mark) {
              ClueMark.met => Icons.check_circle,
              ClueMark.broken => Icons.cancel,
              ClueMark.open => Icons.radio_button_unchecked,
            },
            color: switch (mark) {
              ClueMark.met => Colors.green,
              ClueMark.broken => Colors.red,
              ClueMark.open => Colors.black38,
            },
            semanticLabel: switch (mark) {
              ClueMark.met => words.fitsMark,
              ClueMark.broken => words.doesNotFitMark,
              ClueMark.open => null,
            },
          ),
        ),
        Expanded(
          child: clue == null
              ? ClueText(text, onTerm: _onTerm)
              : ClueText.linked(linkedClue(c, clue, mode), onTerm: _onTerm),
        ),
      ],
    ),
  );

  Widget _personCard(BuildContext context, int p) {
    final person = c.people[p];
    final placed = session.pos[p] >= 0;
    final isSelected = p == session.selected;
    final find = findOf(c, mode);
    // A thing has no hat: only somebody shows what they wear.
    final traits = person.traits.isEmpty || !(find.named || !person.isVictim)
        ? ''
        : words.traitsNote(person.traits);
    final where = placed ? '  ·  ${words.square(c, session.pos[p])}' : '';
    final done = placed && !session.misplaced(p);
    // The card is a panel of the art when there is one (APP-UX-012): the
    // pale card, a red frame when selected, grey when its person is on
    // their square; else the Material card of before.
    final panel = isSelected
        ? UiArt.panelCardSelected
        : (done ? UiArt.panelCardDone : UiArt.panelCard);
    final drawn = hasPanel(panel);
    return Opacity(
      key: cardKeys[p],
      // A placed person's card steps back; the ticks stay readable. Not
      // when they are on a wrong square: that card is not done. The drawn
      // card is already grey, so it steps back less.
      opacity: done && !isSelected ? (drawn ? 0.8 : 0.55) : 1,
      child: NineSlice(
        panel,
        key: ValueKey<String>('person-${person.id}'),
        padding: EdgeInsets.zero,
        margin: const EdgeInsets.symmetric(vertical: 3),
        fallback: (context, child) => Card(
          color: done ? Theme.of(context).colorScheme.surfaceDim : null,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              width: isSelected ? 3 : 1,
              color: isSelected
                  ? Theme.of(context).colorScheme.primary
                  : Colors.black26,
            ),
          ),
          child: child,
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(drawn ? 4 : 12),
            onTap: () {
              if (!_allowed(Act.select)) return;
              Sounds.play(Sfx.tap);
              setState(() {
                session.select(p);
                _clearMessage();
              });
              _did(Act.select);
            },
            child: Padding(
              // Inside the drawn card's frame, which is wider when selected.
              padding: drawn
                  ? const EdgeInsets.fromLTRB(12, 10, 6, 12)
                  : const EdgeInsets.fromLTRB(10, 8, 4, 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  ValueListenableBuilder<Art?>(
                    valueListenable: Art.loaded,
                    builder: (context, art, _) {
                      final piece = pieceOf(
                        art,
                        person,
                        mode,
                        find,
                        heads: Progress.heads.value,
                      );
                      return PieceView(
                        piece: piece,
                        // A letter on a card is black, never of a person's
                        // colour (owner, 2026-12-01); a head several people
                        // share keeps its colour to be told apart.
                        colour: piece.image == null
                            ? letterBlack
                            : personColor(p),
                        letter: pieceLetter(person, find),
                        size: 48,
                        // Once placed, the card shows what the grid shows:
                        // green or red, and a cross when wrong
                        // (APP-GAM-015).
                        standing: !placed
                            ? Standing.waiting
                            : (session.misplaced(p)
                                  ? Standing.wrong
                                  : Standing.right),
                        badge: art?.ui_(UiArt.badgeWrong),
                      );
                    },
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          '${pieceTitle(c, p, mode)}$traits$where',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        if (person.isVictim)
                          _statement(
                            // With its links: "its area" opens the card
                            // of an area (owner, 2026-12-02).
                            words.victimLine(c, mode),
                            session.victimMark,
                          )
                        else
                          for (final clue in session.statementsOf(
                            p,
                            shown: extrasShown[p],
                          ))
                            _statement(
                              describeClue(c, clue, mode),
                              session.markOf(clue),
                              clue: clue,
                            ),
                        // On a wrong square: said as the last line of the
                        // list, with a cross.
                        if (session.misplaced(p))
                          Padding(
                            key: ValueKey<String>('misplaced-${person.id}'),
                            padding: const EdgeInsets.symmetric(vertical: 2),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                const Padding(
                                  padding: EdgeInsets.only(top: 1, right: 6),
                                  child: UiIcon(
                                    UiArt.markWrongPlace,
                                    fallback: Icons.cancel,
                                    size: 20,
                                    fallbackSize: 18,
                                    color: Colors.red,
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    // One line in every story: "Wrong
                                    // square: " and the hint's first
                                    // reason (owner, 2026-12-02).
                                    noticeWrongSquare(c, session.pos, p, mode),
                                    style: boldOf(
                                      Theme.of(context).textTheme.bodyMedium,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (extrasShown[p] < session.extrasOf(p).length)
                    IconButton(
                      key: moreKeys[p],
                      tooltip: words.moreButton,
                      // The lightbulb, as the bar's hint has (owner,
                      // 2026-12-01: "please use the lightbulb instead of
                      // plus sign for the panels"); same action, same words.
                      icon: const UiIcon(
                        UiArt.hint,
                        fallback: Icons.lightbulb_outline,
                        size: 26,
                      ),
                      onPressed: () {
                        if (!_allowed(Act.more)) return;
                        Sounds.play(Sfx.button);
                        setState(() {
                          extrasShown[p]++;
                          if (lesson == null) {
                            Progress.setExtrasShown(c.id, extrasShown);
                          }
                        });
                        _did(Act.more, p);
                      },
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// The level a case like this one is being made for (the solved card's
  /// "Generate another"), or null.
  Tier? making;

  /// Makes another case like this one, made on request, and puts it in
  /// this one's place: the wait, Cancel and the notice of the home
  /// screen's button (owner, 2026-12-01; GEN-037).
  Future<void> _another(RandomRequest order) async {
    if (making != null) return;
    Sounds.play(Sfx.randomStart);
    // Made ahead while this case was played (APP-GAM-018): at once.
    var text = ReadyCases.take(order.tier, christmas: order.christmas);
    var given = false;
    if (text == null) {
      setState(() => making = order.tier);
      try {
        text = await ReadyCases.make(order.tier, christmas: order.christmas);
      } on Object catch (e) {
        debugPrint('no random case: $e');
        given = e is StateError && e.message == RandomCases.givenUp;
      }
      if (!mounted) return;
      setState(() => making = null);
    }
    if (given) return;
    Sounds.play(text == null ? Sfx.errorBlocked : Sfx.randomReady);
    if (text == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(noticeNoRandomCase)));
      return;
    }
    final made = text;
    await Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) =>
            CaseScreen(pack: <String>[made], index: 0, random: order),
      ),
    );
  }

  /// A solved lesson with tips: its solved card holds them, and its
  /// button stays in view (owner, 2026-12-02: one card at the end).
  /// The tips of a solved lesson, when they must scroll.
  final ScrollController tipsScroll = ScrollController();

  bool get _tipsShown =>
      session.complete && session.solved && (lesson?.tips.isNotEmpty ?? false);

  Widget _solvedCard(BuildContext context) {
    final lessons = widget.lessons;
    final order = widget.random;
    final busy = making != null;
    final hasNext =
        widget.index + 1 <
        (lessons == null ? widget.pack.length : lessons.length);
    // The framed card of the art with its stamp, rosette and star burst
    // (APP-UX-012), else the card of before with the words as its title.
    return CornerOrnaments(
      left: OrnamentSpot.solvedLeft,
      right: OrnamentSpot.solvedRight,
      child: NineSlice(
        UiArt.panelSolved,
        key: solvedKey,
        padding: const EdgeInsets.all(6),
        margin: const EdgeInsets.symmetric(vertical: 4),
        fallback: (context, child) => Card(
          color: Theme.of(context).colorScheme.primaryContainer,
          child: child,
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              SolvedStamp(words.caseSolved),
              const SizedBox(height: 4),
              ClueText(describeSolved(c, c.solution!, mode)),
              // A lesson's tips, in the card that ends it, above "Next
              // lesson" (owner, 2026-12-02: one card at the end).
              // They scroll, if they must, and the button stays in view.
              if (_tipsShown)
                Flexible(
                  child: Scrollbar(
                    controller: tipsScroll,
                    thumbVisibility: true,
                    child: SingleChildScrollView(
                      controller: tipsScroll,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          for (final tip in lesson!.tips)
                            Padding(
                              key: ValueKey<String>('solved-tip-${tip.title}'),
                              padding: const EdgeInsets.only(top: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    lessonText(tip.title, c, mode),
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall,
                                  ),
                                  const SizedBox(height: 2),
                                  ClueText(
                                    lessonText(tip.text, c, mode),
                                    onTerm: _onTerm,
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: 8),
              // One button the width of the card: "Next case", or for a case
              // made on request "Generate another". No "Back to the list":
              // the back arrow of the bar does that (owner, 2026-12-01,
              // problem 31; APP-UX-012).
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  if (hasNext && order == null)
                    PixelButton(
                      key: const ValueKey<String>('solved-next'),
                      icon: UiArt.next,
                      label: lessons == null
                          ? words.nextCase
                          : words.nextLesson,
                      onPressed: () => Navigator.of(context).pushReplacement(
                        MaterialPageRoute<void>(
                          builder: (_) => lessons == null
                              ? CaseScreen(
                                  pack: widget.pack,
                                  index: widget.index + 1,
                                )
                              : CaseScreen.lesson(
                                  lessons: lessons,
                                  index: widget.index + 1,
                                ),
                        ),
                      ),
                    ),
                  // A case made on request has no next one: it offers
                  // another like it instead.
                  if (order != null && isRandomId(c.id))
                    PixelButton(
                      key: const ValueKey<String>('solved-another'),
                      onPressed: busy ? null : () => _another(order),
                      leading: busy
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : null,
                      icon: UiArt.dice,
                      fallbackIcon: Icons.casino_outlined,
                      label: !busy
                          ? words.randomAnother
                          : making == Tier.huge
                          ? randomMakingLong
                          : randomMaking,
                    ),
                  if (busy)
                    Center(
                      child: TextButton(
                        key: const ValueKey<String>('solved-another-cancel'),
                        onPressed: RandomCases.cancel,
                        child: Text(randomCancel),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// "Leave the lesson? You will start it again from the beginning." with
/// "Stay" and "Leave" (owner, 2026-12-02; APP-GAM-008): true when the
/// player chose Leave. On the card of the art as the language list is
/// drawn (APP-UX-012), else Material's dialog.
Future<bool> askLeaveLesson(BuildContext context) => _ask(
  context,
  key: 'lesson-leave',
  question: words.lessonLeaveAsk,
  no: words.lessonStay,
  yes: words.lessonLeave,
);

/// A small question with two answers, on the card of the art when there is
/// one (APP-UX-012), else Material's dialog: true when the player chose
/// [yes]. The dialog's key is `<key>-ask`; its buttons' keys are [noKey]
/// and [yesKey], `<key>-no` and `<key>-yes` when not given.
Future<bool> _ask(
  BuildContext context, {
  required String key,
  required String question,
  required String no,
  required String yes,
  String? noKey,
  String? yesKey,
}) async {
  final answer = await showDialog<bool>(
    context: context,
    builder: (context) {
      void answer(bool chosen) => Navigator.of(context).pop(chosen);
      final drawn = hasPanel(UiArt.panelCard);
      final cancel = TextButton(
        key: ValueKey<String>(noKey ?? '$key-no'),
        style: drawn
            ? TextButton.styleFrom(foregroundColor: ModeLook.of(context).ink)
            : null,
        onPressed: () => answer(false),
        child: Text(no),
      );
      final confirm = PixelButton(
        key: ValueKey<String>(yesKey ?? '$key-yes'),
        label: yes,
        onPressed: () => answer(true),
      );
      final title = Text(question);
      if (!drawn) {
        return AlertDialog(
          key: ValueKey<String>('$key-ask'),
          title: title,
          actions: <Widget>[cancel, confirm],
        );
      }
      return Dialog(
        key: ValueKey<String>('$key-ask'),
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
        elevation: 0,
        child: NineSlice(
          UiArt.panelCard,
          extra: const EdgeInsets.fromLTRB(12, 12, 12, 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              DefaultTextStyle(
                style: Theme.of(context).textTheme.headlineSmall!
                    .copyWith(color: ModeLook.of(context).ink),
                child: title,
              ),
              const SizedBox(height: 16),
              Wrap(
                alignment: WrapAlignment.end,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                runSpacing: 4,
                children: <Widget>[cancel, confirm],
              ),
            ],
          ),
        ),
      );
    },
  );
  return answer ?? false;
}
