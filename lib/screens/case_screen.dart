import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../engine/case_text.dart';
import '../engine/glossary.dart';
import '../engine/hint_story.dart';
import '../engine/lesson.dart';
import '../engine/model.dart';
import '../engine/objects.dart' show catWaterSquares;
import '../engine/session.dart';
import '../engine/tier.dart';
import '../engine/wording.dart';
import '../lessons/telling.dart';
import '../services/book_cases.dart';
import '../services/packs.dart';
import '../services/progress.dart';
import '../services/random_case.dart';
import '../services/ready_cases.dart';
import '../services/recent.dart';
import '../services/sounds.dart';
import '../theme/mode_look.dart';
import '../widgets/art.dart';
import '../widgets/case_grid.dart';
import '../widgets/grid_headroom.dart';
import '../widgets/pixel_undo.dart';
import '../widgets/side_bar.dart';
import '../widgets/spotlight.dart';
import '../widgets/term_picture.dart';
import '../widgets/ui_art.dart';
import '../widgets/walkthrough.dart';
import '../widgets/x_drag.dart';
import '../widgets/zoom_view.dart';
import 'app_menu.dart';
import 'ask_dialog.dart';
import 'board_keeper.dart';
import 'book_mark.dart';
import 'book_screen.dart';
import 'case_bar.dart';
import 'case_layout.dart';
import 'case_motion.dart';
import 'hint_bar.dart';
import 'lesson_focus.dart';
import 'lesson_page.dart';
import 'lesson_spots.dart';
import 'person_card.dart';
import 'solved_card.dart';
import 'statement_list.dart';

/// The level and the story of a case made on request.
typedef RandomRequest = ({Tier tier, Mode mode});

/// The size of a person's head (or lettered disc) on their card under the
/// grid, in logical pixels: 68, about 40% larger than the 48 it was
/// (owner, 2026-12-04: "please also increase the head sizes of the
/// portraits in the bottom half of the screen, they are currently too
/// small"; APP-UX-014).
const double cardPieceSize = 68;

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
    this.book,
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
       book = null,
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

  /// A case of a printed book, in its own story, ticked by code (APP-UX-035).
  final BookCase? book;

  /// One pulse of a piece just placed (owner, 2026-12-03; APP-GAM-015):
  /// twice on its square, once on a wrong one.
  static const Duration placePulse = Duration(milliseconds: 350);

  @override
  State<CaseScreen> createState() => _CaseScreenState();
}

class _CaseScreenState extends State<CaseScreen> with TickerProviderStateMixin {
  /// The lesson being played, or null for an ordinary case.
  late final Lesson? lesson = widget.lessons?[widget.index];

  /// The steps its walkthrough leads through; its tips are said by the
  /// solved card instead (owner, 2026-12-02: one card at the end).
  late final List<LessonStep> walkSteps = lesson?.walk ?? const <LessonStep>[];

  /// The printed book this case is in, for the book icon on the bar (owner,
  /// 2026-12-09, TODO 285; APP-UX-036): the one it was opened as by code,
  /// else the one whose text it has, so that a case opened from a
  /// level list shows it too; null on a case of no book and on a lesson.
  /// Only the icon reads it: the bar's line, the mode and the solved tick
  /// follow `widget.book`, the way the case was opened (APP-UX-035).
  late final BookCase? inBook =
      widget.book ??
      (lesson != null ? null : BookCases.ofText(widget.pack[widget.index]));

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

  /// Keeps the board of a case left half done, which comes back with no
  /// word said (APP-GAM-012); none in a lesson (APP-GAM-008).
  late final BoardKeeper? keeper = lesson == null
      ? BoardKeeper.of(c.id, mode, widget.book?.code, widget.pack[widget.index])
      : null;

  /// The step of the walkthrough on screen; null when there is none, or
  /// it has ended or been closed.
  int? step;

  /// The step the X closed the walkthrough on, or null when it was not
  /// closed (it ended, or is on screen): "Resume tutorial" reopens it
  /// there (owner, 2026-12-03; APP-GAM-008).
  int? closedAt;

  /// The page as it was when each step was entered: Previous and
  /// "Resume tutorial" put it back (owner, 2026-12-03).
  late final List<_StepState?> stepStates = List<_StepState?>.filled(
    walkSteps.length,
    null,
  );

  /// The strip of the step under the top bar, and the page that scrolls
  /// under it while a walkthrough leads (owner, 2026-12-03: "Top bar
  /// instead of card").
  final GlobalKey stripKey = GlobalKey();
  final GlobalKey lessonViewKey = GlobalKey();
  final ScrollController lessonScroll = ScrollController();

  /// Where the strip is, in the coordinates of the whole screen.
  Rect? strip;

  /// The most the strip may take on this step, when what the step lights
  /// needs the room; null: 60% of the page.
  double? stripCap;

  /// The strip's words a little smaller on this step: what it lights
  /// needs the room (first try; then [stripCap]).
  bool stripCompact = false;

  /// The least the strip keeps of its text when it gives up room: a line.
  static const double oneLine = 26;

  /// The least the strip takes when its text's room is not known.
  static const double minStrip = 160;

  /// The strip's state, which knows its text's room.
  final GlobalKey<WalkthroughStripState> stripState =
      GlobalKey<WalkthroughStripState>();

  /// The piece just placed, which pulses (owner, 2026-12-03; APP-GAM-015),
  /// or -1.
  int placed = -1;

  /// Twice for a piece on its square, once for one on a wrong square.
  int placedPulses = 2;

  /// One run of [placedPulses] pulses, 0 to 1.
  late final AnimationController placedPulse = AnimationController(
    vsync: this,
    duration: CaseScreen.placePulse,
  );

  /// What the step lights, in the coordinates of the whole screen.
  List<Rect> holes = const <Rect>[];

  final GlobalKey screenKey = GlobalKey();
  final GlobalKey cardsKey = GlobalKey();
  final GlobalKey hintKey = GlobalKey();
  final GlobalKey restartKey = GlobalKey();
  final GlobalKey messageKey = GlobalKey();
  final GlobalKey hintBarKey = GlobalKey();

  /// The rule lines and the statements about everyone, above the cards:
  /// what a lesson's step lights when it speaks of them (2026-12-03).
  final GlobalKey rulesKey = GlobalKey();
  final GlobalKey generalKey = GlobalKey();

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

  /// How often the found piece pulses: about a minute of it, then it
  /// rests. (An animation without end would keep the phone drawing a
  /// solved board for as long as it is left open.)
  static const int pulsesWhenFound = 38;

  /// The square the magnifying glass is over, or -1.
  int glassAt = -1;

  /// The person who pulses on the solved board, or -1.
  int found = -1;

  /// The device asked for no animations when the case was solved: the
  /// found piece lies still under the glass of the solved board, no pulse
  /// (no ring since 2026-12-03, APP-GAM-016).
  bool steady = false;

  /// The grids are enlarged: the bar offers the way back.
  bool zoomed = false;

  /// Two fingers are changing the grid's size now: the bar's zoom button
  /// pulses (APP-UX-031).
  bool zooming = false;

  /// X mode (owner, 2026-12-04; APP-GAM-017): a tap on the grid puts or
  /// takes away a cross and a drag paints them; off by itself once the
  /// case is solved. [xWobbles] counts the crosses it changed: each makes
  /// the X button wobble.
  bool xMode = false;
  int xWobbles = 0;

  /// The case's title is shown under the bar (APP-UX-022), until [_title]
  /// runs out.
  bool titleShown = false;
  Timer? _title;

  /// Shows the title for [titleToastFor]. Called outside a `setState`, or
  /// from `initState` with [now] false (no build to ask for yet).
  void _showTitle({bool now = true}) {
    _title?.cancel();
    if (now) {
      setState(() => titleShown = true);
    } else {
      titleShown = true;
    }
    _title = Timer(titleToastFor, _hideTitle);
  }

  void _hideTitle() {
    _title?.cancel();
    _title = null;
    if (mounted && titleShown) setState(() => titleShown = false);
  }

  /// The X button: X mode on or off. Not while a walkthrough leads.
  void _toggleX() {
    if (_step != null) return;
    Sounds.play(Sfx.button);
    setState(() {
      session.endNotes();
      xMode = !xMode && !(session.complete && session.solved);
    });
  }

  Timer? _idle;

  /// How large the glass is as it starts to arrive: its size when the
  /// idle glass was already over the square, else a quarter.
  double arriveFrom = 1;

  /// What moves on the board, and its sounds (APP-UX-020).
  late final CaseMotion motion = CaseMotion(this, c);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    motion.start(still: MediaQuery.disableAnimationsOf(context), mode: mode);
  }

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
      motion.glassPop.value = 1;
    } else {
      motion.glassPop.forward(from: 0);
    }
  }

  /// Takes the glass away at once, because the player did something (a
  /// tap, a scroll, the menu, the lamp, the walkthrough): it is heard
  /// going, `magnifier_out` (owner, 2026-12-03: "Find a use for it";
  /// APP-GAM-016, APP-UX-011). The glass that goes when its square is
  /// filled and the case solved is not taken here: that one is heard as
  /// the find. Called inside or outside a `setState`.
  void _hideGlass() {
    if (glassAt < 0) return;
    Sounds.play(Sfx.magnifierOut);
    motion.glassPop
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

  /// The last piece is on its square: the grid keeps the glass over the
  /// find (owner, 2026-12-03, problem 46; no pop-out), and the piece
  /// pulses slowly.
  void _targetFound(int person) {
    final reduced = MediaQuery.disableAnimationsOf(context);
    // The glass grows in from a quarter of its size, or stays at its size
    // when the idle glass was already over the square, while the find
    // zooms out inside it (APP-GAM-016, 2026-12-04).
    arriveFrom = glassAt >= 0 && motion.glassPop.value > 0.5
        ? 1
        : glassArriveFrom;
    if (reduced) {
      motion.glassArrive.value = 1;
    } else {
      motion.glassArrive.forward(from: 0);
    }
    motion.glassPop
      ..stop()
      ..value = 0;
    glassAt = -1;
    found = person;
    steady = reduced;
    if (reduced) return;
    motion.celebrateFind();
    var done = 0;
    void again(AnimationStatus status) {
      if (status != AnimationStatus.completed) return;
      if (++done < pulsesWhenFound && mounted) {
        motion.targetPulse.forward(from: 0);
      } else {
        motion.targetPulse.removeStatusListener(again);
      }
    }

    motion.targetPulse
      ..addStatusListener(again)
      ..forward(from: 0);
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
    lessonScroll.addListener(_measure);
    Progress.mode.addListener(_retold);
    Progress.heads.addListener(_retold);
    Progress.gridNumbers.addListener(_retold);
    Progress.language.addListener(_respoken);
    if (keeper?.resume(session) ?? false) _showSelected();
    _noteOpened();
    if (walkSteps.isNotEmpty) {
      step = 0;
      _enterStep();
    }
    // Once, as the case opens, so that the player learns where the title
    // went (APP-UX-022). Not in a lesson: its strip is under the bar.
    if (showTitleOnOpen && lesson == null) _showTitle(now: false);
  }

  @override
  void dispose() {
    Progress.mode.removeListener(_retold);
    Progress.heads.removeListener(_retold);
    Progress.gridNumbers.removeListener(_retold);
    Progress.language.removeListener(_respoken);
    keeper?.keep(session);
    _idle?.cancel();
    _title?.cancel();
    pulse.dispose();
    placedPulse.dispose();
    motion.dispose();
    cardsScroll.dispose();
    lessonScroll.dispose();
    tipsScroll.dispose();
    sentenceScroll.dispose();
    super.dispose();
  }

  /// The menu changed how people are shown or the numbers round the grid,
  /// or the mode changed (no longer from the menu since APP-UX-017, only
  /// by the doors of the main page): draw again. A hint on the grid was
  /// told in the story before, so it goes.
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
    stepStates[step!] = _StepState(this);
    stripCap = null;
    stripCompact = false;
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
    // Once laid out: the page under the strip scrolls what the step
    // lights into view (owner, 2026-12-03).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (lessonScroll.hasClients) {
        _showLit();
      } else {
        // Side by side (a screen wider than high): the list brings the
        // step's card into view, as before 2026-12-03.
        final card = person < 0 ? null : cardKeys[person].currentContext;
        if (card != null && card.mounted && now.act != Act.place) {
          Scrollable.ensureVisible(card, alignment: 0.05);
        }
      }
      _measure();
    });
  }

  /// Scrolls the page under the strip so that what the step lights is in
  /// view below it: all of it when it fits, else its top (the whole list
  /// of cards). What is lit in the top bar (the lamp, Start again) is
  /// always in view.
  void _showLit() {
    final now = _step;
    if (now == null) return;
    final view = _viewRect();
    if (view == null) return;
    Rect? lit;
    final bar = _barRects();
    for (final rect in _lit(now, clip: false)) {
      // In the top bar: nothing to scroll.
      if (bar.contains(rect)) continue;
      lit = lit == null ? rect : lit.expandToInclude(rect);
    }
    // With what is lit, the tags of the areas the text names and then the
    // whole map, as far as they fit (owner, 2026-12-03, A1).
    const margin = 8.0;
    final want = focusOf(
      lit: lit,
      tags: spots.namedTags(now),
      map: spots.map(),
      room: view.height,
    );
    if (want == null) return;
    lit ??= want;
    // Too tall for the page under the strip (lesson 2's hint steps on a
    // small phone light the map and the hint's bar): the strip gives up
    // the room, down to its least, and its text scrolls inside it.
    // (A lit thing may touch the strip's edge: 2 pixels, not 8.)
    final over = lit.height + 4 - view.height;
    final band = _stripRect();
    final room =
        stripState.currentState?.textRoom ?? (band?.height ?? 0) - minStrip;
    // First the strip's words a little smaller; then, if still needed,
    // the strip gives up room and its text scrolls (2026-12-03). Neither
    // when nothing would make it fit (the list of all the cards).
    if (over > 0.5 && band != null && !stripCompact && over <= room) {
      setState(() => stripCompact = true);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _showLit();
        _measure();
      });
      return;
    }
    // Only when giving up room makes it fit, and never for the list of
    // all the cards, which may show its top: the strip keeps its text.
    if (over > 0.5 &&
        band != null &&
        stripCap == null &&
        now.spot?.kind != SpotKind.cards &&
        over <= room - oneLine) {
      setState(() => stripCap = band.height - over);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _showLit();
        _measure();
      });
      return;
    }
    // What fits of the tags and the map with it, else what is lit.
    final shown = want.height + 4 <= view.height ? want : lit;
    double by;
    if (shown.height + 2 * margin > view.height ||
        shown.top < view.top + margin) {
      by =
          shown.top -
          view.top -
          math.min(margin, math.max(2, (view.height - shown.height) / 2));
    } else if (shown.bottom > view.bottom - margin) {
      by = shown.bottom - view.bottom + margin;
    } else {
      return;
    }
    final position = lessonScroll.position;
    final to = (position.pixels + by).clamp(
      position.minScrollExtent,
      position.maxScrollExtent,
    );
    if ((to - position.pixels).abs() < 0.5) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      lessonScroll.jumpTo(to);
    } else {
      unawaited(
        lessonScroll.animateTo(
          to,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        ),
      );
    }
  }

  /// The page under the strip, in the coordinates of the whole screen, or
  /// null when no walkthrough is laid out.
  Rect? _viewRect() => rectIn(screenKey, lessonViewKey);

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
      walkEnded = step == null;
      closedAt = null;
      holes = const <Rect>[];
      _enterStep();
    });
  }

  /// The step before, with the page as it was then: a move the step
  /// waited for is taken back (owner, 2026-12-03; APP-GAM-008).
  void _previousStep() {
    final at = step;
    if (at == null || at == 0) return;
    Sounds.play(Sfx.button);
    setState(() => _openStep(at - 1));
  }

  /// The X: the walkthrough closes, and the button at the bottom can
  /// open it again (owner, 2026-12-03).
  void _closeSteps() {
    Sounds.play(Sfx.button);
    setState(() {
      closedAt = step;
      step = null;
      holes = const <Rect>[];
    });
  }

  /// "Resume tutorial" or "Start tutorial": the walkthrough again, at the
  /// step it was closed on, or from its first step, with the page as it
  /// was then (the agent's decision, 2026-12-03).
  void _reopenSteps() {
    Sounds.play(Sfx.lessonNext);
    _idle?.cancel();
    _hideGlass();
    setState(() {
      _openStep(closedAt ?? 0);
      closedAt = null;
    });
  }

  /// Shows step [at] with the page as it was when it was first entered.
  /// Called inside a `setState`.
  void _openStep(int at) {
    stepStates[at]?.restore(this);
    step = at;
    walkEnded = false;
    holes = const <Rect>[];
    _enterStep();
  }

  /// The label of the button that opens a closed walkthrough again.
  /// "Replay the lesson" once the walkthrough ran to its end (owner,
  /// 2026-12-03, A7).
  String get _reopenLabel => (closedAt ?? 0) > 0
      ? words.walkResume
      : walkEnded
      ? words.replayLesson
      : words.walkStart;

  /// The walkthrough ran to its last step's end (not closed by the X).
  bool walkEnded = false;

  /// The button is there once the walkthrough is closed or over, until
  /// the lesson is solved.
  bool get _canReopen =>
      lesson != null &&
      walkSteps.isNotEmpty &&
      step == null &&
      !(session.complete && session.solved);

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
    final band = _step == null ? null : _stripRect();
    // The tags over the dim and the outline (R45), as far as the page
    // under the strip shows them.
    final view = _viewRect();
    final tags = <Rect>[
      if (_step != null)
        for (final t in spots.tagRects())
          if (view == null) t else if (t.overlaps(view)) t.intersect(view),
    ];
    if (!same || band != strip || !sameRects(tags, tagHoles)) {
      setState(() {
        holes = found;
        strip = band;
        tagHoles = tags;
      });
    }
  }

  /// The tabs of the area names while a step leads, on the screen.
  List<Rect> tagHoles = const <Rect>[];

  /// The strip of the step, in the coordinates of the whole screen.
  Rect? _stripRect() => rectIn(screenKey, stripKey);

  /// What [now] lights, in the coordinates of the whole screen. With
  /// [clip], what lies on the page under the strip is lit as far as it is
  /// seen there: never under the strip (owner, 2026-12-03).
  List<Rect> _lit(LessonStep now, {bool clip = true}) {
    final all = _litWhole(now);
    return clipRects(all, clip ? _viewRect() : null, keep: _barRects());
  }

  /// The holes of [ObjectSpotlight]: the lit squares on the screen, at any
  /// zoom, each cut to the window the grids are seen through, so that a
  /// square zoomed out of sight opens no hole over the cards (owner,
  /// 2026-12-05, problem 107; APP-UX-004).
  List<Rect> _objectHoles() {
    final all = spots.cellRects(objectLit.toList());
    final box = zoomKey.currentContext?.findRenderObject();
    final window = box is RenderBox && box.hasSize
        ? spots.onScreen(box, Offset.zero & box.size)
        : null;
    return clipRects(all, window);
  }

  /// Where what a step speaks of is on the screen (`LessonSpots`).
  late final LessonSpots spots = LessonSpots(
    screenKey: screenKey,
    gridKeys: gridKeys,
    cardKeys: cardKeys,
    moreKeys: moreKeys,
    hintKey: hintKey,
    restartKey: restartKey,
    hintBarKey: hintBarKey,
    cardsKey: cardsKey,
    messageKey: messageKey,
    rulesKey: rulesKey,
    generalKey: generalKey,
    caseOf: () => c,
    numbers: () => numbers,
    hintOpen: () => walk != null,
    posOf: () => session.pos,
    modeOf: () => mode,
  );

  List<Rect> _barRects() => spots.barRects();
  List<Rect> _litWhole(LessonStep now) => spots.litWhole(now);

  String? message;

  CaseDef get c => session.c;

  /// The story follows the case: a Christmas case is always told as
  /// one, and no other case ever is.
  Mode get mode {
    if (widget.book case final BookCase b) return b.mode; // APP-UX-035
    if (c.lost != null) return Mode.christmas;
    final chosen = Progress.mode.value;
    return chosen == Mode.christmas ? Mode.detective : chosen;
  }

  /// Brings the selected person's card into view once the frame is built.
  /// Not while a lesson's walkthrough leads: its steps scroll the page to
  /// what they light, and two scrolls would fight (2026-12-03).
  void _showSelected() {
    if (_step != null) return;
    final person = session.selected;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final card = cardKeys[person].currentContext;
      if (card == null || !card.mounted) return;
      Scrollable.ensureVisible(
        card,
        alignment: 0.05,
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 250),
      );
    });
  }

  /// Counts the pulses of placed pieces: a pulse cut short by another
  /// placement, an undo or a step put back scrolls nothing at its end.
  int _placedRun = 0;

  /// The piece just placed pulses: twice on its square, and then the list
  /// shows the next person to place; once on a wrong square, and nothing
  /// scrolls (owner, 2026-12-03; APP-GAM-015). With reduced motion nothing
  /// pulses and the list goes to the next card at once. Called inside a
  /// `setState`.
  void _pulsePlaced(int person, {required bool right}) {
    _stopPlaced();
    final run = _placedRun;
    if (MediaQuery.disableAnimationsOf(context)) {
      if (right) _showSelected();
      return;
    }
    placed = person;
    placedPulses = right ? 2 : 1;
    placedPulse.duration = CaseScreen.placePulse * placedPulses;
    placedPulse.forward(from: 0).whenCompleteOrCancel(() {
      if (!mounted || run != _placedRun) return;
      setState(() => placed = -1);
      if (right) _showSelected();
    });
  }

  /// Ends the pulse of a placed piece, if one is running. Called inside or
  /// outside a `setState`.
  void _stopPlaced() {
    _placedRun++;
    placed = -1;
    placedPulse.stop();
  }

  void _clearMessage() {
    message = null;
    chosen = null;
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
    // X mode: the tap puts or takes away the player's cross, and places
    // nobody (owner, 2026-12-04; APP-GAM-017).
    if (xMode && now == null) {
      var changed = false;
      setState(() {
        _clearMessage();
        changed = session.toggleNote(cell);
        if (changed) xWobbles++;
      });
      if (changed) Sounds.play(Sfx.tap);
      keeper?.keep(session);
      return;
    }
    _placeOrLift(cell);
    _did(Act.place);
    _did(Act.lift);
  }

  /// A tap on the name of area [area] on the grid opens the area's card,
  /// in every mode, and never places a piece (owner, 2026-12-09, R15;
  /// APP-UX-026); when a rule keeps the selected piece out of that room, a
  /// note says that one line (R47, [barredForSelected]). While a
  /// walkthrough leads the tap is the square's under the name.
  bool _tapAreaName(int area) {
    if (_step != null) return false;
    final lines = barredForSelected(c, area, session.selected, mode);
    Sounds.play(Sfx.tap);
    setState(() => message = lines.isEmpty ? null : lines.join('\n'));
    unawaited(_showTerm(areaLinkOf(area)));
    return true;
  }

  /// A long press on a square opens the card of the object on it, any
  /// object, with every object of its kind lit (owner, 2026-12-04: "when
  /// longpressing on any cell of the grid we should describe what the
  /// object in that cell is, if there is an object, if not then nothing
  /// should happen"; APP-UX-004); on one with none, of its door or window
  /// (owner, 2026-12-11). Else nothing, except in X mode, where the press
  /// held is the start of a stroke as a touch is ([_startStroke]): a slow
  /// drag paints too. Not while a walkthrough leads: no step asks for it.
  /// Until 2026-12-04 a long press put the player's cross (docs/History.md).
  void _noteCell(int cell) {
    if (_step != null) return;
    final object = objectLinkAt(c, cell) ?? openingLinkAt(c, cell);
    if (object != null) {
      session.endNotes();
      setState(_clearMessage);
      unawaited(_showTerm(object));
      return;
    }
    if (xMode) _startStroke(cell);
  }

  /// In X mode a finger put on [cell] and moved starts a stroke of the
  /// player's own crosses (APP-GAM-017; owner, 2026-12-02): it crosses
  /// the square, or takes its cross away, and the finger moved on does
  /// the same to every square it passes. The session says what each
  /// square takes.
  void _startStroke(int cell) {
    if (_step != null || !xMode) return;
    var changed = false;
    setState(() {
      _clearMessage();
      changed = session.startNotes(cell);
      if (changed) xWobbles++;
    });
    if (changed) Sounds.play(Sfx.tap);
  }

  /// The finger of a stroke of crosses passed over [cell].
  void _strokeCell(int cell) {
    if (session.stroke == null) return;
    var changed = false;
    setState(() {
      changed = session.strokeNote(cell);
      if (changed) xWobbles++;
    });
    if (changed) Sounds.play(Sfx.tap);
  }

  /// The finger came up: the stroke is one action for Undo.
  void _endStroke() {
    if (session.stroke == null) return;
    setState(session.endNotes);
    keeper?.keep(session);
  }

  /// The undo arrow (owner, 2026-12-02; APP-GAM-005): takes back the last
  /// action, as the session keeps them. Off while a walkthrough leads (no
  /// step asks for it) and when there is nothing to take back.
  void _undo() {
    if (_step != null || !session.canUndo) return;
    Sounds.play(Sfx.button);
    motion.targetPulse.stop();
    motion.forgetFind();
    setState(() {
      found = -1;
      steady = false;
      session.undo();
      // An undo can put back the move that solved it: X mode goes.
      if (session.complete && session.solved) xMode = false;
      _stopPlaced();
      _clearMessage();
      _endWalk();
      _showSelected();
    });
    keeper?.keep(session);
  }

  /// This case in the Recent list, put there when it is opened
  /// (APP-UX-042; owner, 2026-12-13 morning).
  RecentCase? _played;

  /// Opened: first in the Recent door's list, after the first frame so that
  /// a list on show under this screen is not rebuilt during a build
  /// (owner, 2026-12-13 morning: "opening a map should push it to the last
  /// played queue"; APP-UX-042). Not a lesson.
  void _noteOpened() {
    if (lesson != null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _played = Recent.note(
        c,
        widget.pack[widget.index],
        mode,
        book: widget.book?.code,
        tier: widget.random?.tier,
      );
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
          // In a Cats case the water says its rule, a blocked square that
          // no cat can take (owner, 2026-12-05, problem 97: "instead of
          // 'Nobody can stand there' perhaps we should say something like
          // 'No cats are there'"; "Say the rule"; GEN-070, APP-UX-032).
          // An object holding water, and a duck in the pond, say it too
          // (owner, 2026-12-12, input/8, GEN-101).
          message = mode != Mode.cat
              ? noticeBlocked
              : (catWaterSquares(c).contains(cell)
                    ? words.catsWaterRule
                    : words.noticeNoCat);
          return;
        case TapOutcome.lifted:
          _endWalk();
          _showSelected();
        case TapOutcome.placed:
          // Whatever was placed, the hint was about the board before.
          _endWalk();
          // The piece pulses; on its square the list then shows the
          // next person. On a wrong square the selection stays where it
          // is and nothing scrolls: the player looks at the piece that
          // turned red (owner, 2026-12-01 and 2026-12-03; APP-GAM-015).
          // The move that solves the case has its own pulse.
          final who = session.personAt(cell);
          if (!(session.complete && session.solved)) {
            _pulsePlaced(who, right: !session.misplaced(who));
          } else {
            _stopPlaced();
          }
      }
      if (!session.complete) return;
      if (session.solved) {
        // The whole grid is seen when the case is solved.
        zoomKey.currentState?.reset();
        // X mode goes by itself (owner, 2026-12-04; APP-GAM-017).
        xMode = false;
        _snapList();
        Progress.markSolved(c.id, book: widget.book?.code);
        if (_played case final RecentCase p) Recent.solved(p);
        // The piece that was placed last is the one that pulses.
        _targetFound(session.personAt(cell));
      } else {
        message = noticeMisfit;
      }
    });
    keeper?.keep(session);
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

  /// What the open hint shows on the grids at its step, or the squares of
  /// the person whose card was long pressed ([chosen]), or null.
  GridMarks? get _marks {
    final open = walk;
    if (open != null) return hintMarks(c, open, walkAt, mode);
    final who = chosen;
    return who == null ? null : chosenMarks(c, session, who, mode);
  }

  /// The person whose squares a long press on their card shows (owner,
  /// 2026-12-11, batch 9), or null. Put away with the notice that says it.
  int? chosen;

  /// A long press on [p]'s card: every square they can still be on, as
  /// the marks of a hint, and "**Cora** can still be on these squares."
  /// in the notice, with its Close. Nothing is placed, nothing explained.
  /// Not while a lesson's walkthrough leads.
  void _showChosen(int p) {
    if (step != null) return;
    Sounds.play(Sfx.hintOpen);
    _hideGlass();
    setState(() {
      _endWalk();
      session.select(p);
      chosen = p;
      message = words.hintCanStillBe(c, p, mode);
    });
  }

  /// The squares of the objects whose card is up (APP-UX-004; owner,
  /// 2026-12-04, problems 67 and 72): every object of that kind on the
  /// grid, seen through the grey while the card is open ([ObjectSpotlight]),
  /// with no border. Empty when no object's card is.
  Set<int> objectLit = const <int>{};

  /// Start again: the board is cleared at once, with no question, and one
  /// Undo brings it back (owner, 2026-12-02: "No question, Undo is
  /// enough"; APP-GAM-005). From 2026-12-01 it asked "Clear the board?"
  /// first (docs/History.md).
  void _restart() {
    if (!_allowed(Act.restart)) return;
    Sounds.play(Sfx.button);
    motion.targetPulse.stop();
    motion.forgetFind();
    setState(() {
      found = -1;
      steady = false;
      session.clear();
      _stopPlaced();
      _clearMessage();
      _endWalk();
      _showSelected();
    });
    keeper?.keep(session);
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
    // How far the tallest drawing of a first row rises over the grid's box,
    // the same room above every grid so that two stay level.
    final rise = headroomOf(c, Art.loaded.value, numbers: numbers);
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
                    // Room above the grid for a tall drawing of its first
                    // row, which rises whole over the column numbers
                    // (owner, 2026-12-13 morning).
                    child: GridHeadroom(
                      grid: c.grids[g],
                      share: rise,
                      numbers: numbers,
                      child: KeyedSubtree(
                        key: gridKeys[g],
                        // The drag of X mode round the grid (APP-GAM-017).
                        child: XDrag(
                          key: ValueKey<String>('x-drag-$g'),
                          grid: c.grids[g],
                          on: xMode && _step == null,
                          numbers: numbers,
                          onStart: _startStroke,
                          onMove: _strokeCell,
                          onEnd: _endStroke,
                          child: CaseGrid(
                            key: ValueKey<String>('grid-$g'),
                            session: session,
                            gridIndex: g,
                            onTapCell: _tapCell,
                            onLongPressCell: _noteCell,
                            onLongPressMoveCell: _strokeCell,
                            onLongPressEnd: _endStroke,
                            onTapAreaName: _tapAreaName,
                            mode: mode,
                            heads: Progress.heads.value,
                            numbers: numbers,
                            marks: marks,
                            pulse: pulse,
                            glass: glassAt,
                            glassPop: motion.glassSize,
                            glassArrive: motion.glassArriving,
                            arriveFrom: arriveFrom,
                            target: found,
                            targetPulse: motion.targetPulse,
                            steady: steady,
                            placed: placed,
                            placedPulses: placedPulses,
                            placedPulse: placedPulse,
                            boardIn: motion.boardIn,
                            celebrate: motion.celebrate,
                            life: motion.life,
                            onTapCritter: () => Sounds.play(Sfx.critter),
                            joined: !share
                                ? null
                                : (g == 0 ? Side.east : Side.west),
                          ),
                        ),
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
      onScaling: (bool now) {
        if (mounted && now != zooming) setState(() => zooming = now);
      },
      child: board,
    );
    // Messages stay pinned above the list so they are never scrolled away;
    // the solved card keeps its button in its room (APP-UX-033).
    final solvedNow = session.complete && session.solved;
    // In landscape no notice beside an open hint: the hint says the same
    // step by step, and needs the column (owner, 2026-12-09, R05).
    final notice = walk != null && barOnSide(context) ? null : message;
    final notices = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (solvedNow) Flexible(flex: 3, child: _solvedCard(context)),
          if (notice != null && solvedNow)
            Flexible(child: SingleChildScrollView(child: _messageCard(context)))
          else if (notice != null)
            _messageCard(context),
        ],
      ),
    );
    // The case rules as their own group above the statements (batch 10,
    // item 157; `StatementList`, lib/screens/statement_list.dart).
    final listColumn = StatementList(
      c: c,
      session: session,
      mode: mode,
      rulesKey: rulesKey,
      generalKey: generalKey,
      onTerm: _onTerm,
      card: _personCard,
    );
    const listPadding = EdgeInsets.fromLTRB(12, 4, 12, 24);
    final list = SingleChildScrollView(
      key: cardsKey,
      controller: cardsScroll,
      padding: listPadding,
      child: listColumn,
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
              // Never more than the room under the grid: a taller bar (a
              // drawn mode top or place strip, 2026-12-04) leaves less.
              maxHeight: _tipsShown
                  ? box.maxHeight
                  : solvedNow
                  ? SolvedCard.room(context, box.maxHeight)
                  : HintBar.room(context, box.maxHeight, hint: walk != null),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                if (walk != null)
                  Flexible(
                    flex: 3,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      // Too low for the count and buttons: it all scrolls.
                      child: LayoutBuilder(
                        builder: (context, box) =>
                            box.maxHeight < HintBar.roomyLeast(context)
                            ? SingleChildScrollView(
                                child: _hintBar(context, roomy: false),
                              )
                            : _hintBar(context),
                      ),
                    ),
                  ),
                // Only when there is one: an empty share would take room
                // from the bar.
                if (notice != null || solvedNow)
                  Flexible(
                    child: solvedNow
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
    const barIcon = barIconSize;
    // The bar, as the owner laid it out (2026-12-04; APP-UX-012): no
    // title, and back, start again, X, undo, hint, menu at equal
    // distances (`CaseBar`). A tap on the rest of it shows the title.
    final back = ModalRoute.of(context)?.impliesAppBarDismissal ?? false;
    final canUndo = session.canUndo && now == null;
    // The strip of the case's place on top of the bar, in place of the
    // mode's top (owner, 2026-12-04, "Case screen only, per place";
    // docs/Art.md 12.41); the mode's top while the place has none.
    final placeTop = placeTopOf(Art.loaded.value, c.setting);
    final barLook = caseBarLook(
      ModeLook.of(context),
      placeTop,
      MediaQuery.sizeOf(context).width,
    );
    // The bar across the top, or on the left in landscape (APP-UX-033).
    final side = barOnSide(context);
    final screen = BarScaffold(
      bar: CaseBar(
        look: barLook,
        placeTop: placeTop,
        onTapTop: _showTitle,
        // While the grids are enlarged: the way back to the whole of them,
        // in the bar, where it covers no square; in its middle, between X
        // and undo, the others moving aside for it (owner, 2026-12-05;
        // APP-UX-031).
        middle: IconButton(
          key: const ValueKey<String>('zoom-reset'),
          tooltip: words.zoomResetButton,
          icon: const UiIcon(
            UiArt.zoomReset,
            fallback: Icons.zoom_out_map,
            size: barIcon,
          ),
          onPressed: () => zoomKey.currentState?.reset(),
        ),
        middleAt: back ? 3 : 2,
        middleShown: zoomed,
        middlePulsing: zooming,
        // The book icon on a case of a printed book (APP-UX-036); none
        // while a lesson's walkthrough leads.
        bookMark: inBook == null || now != null
            ? null
            : BookMark(book: inBook!, onOpen: _bookCard),
        buttons: <Widget>[
          if (back) const BackButton(),
          IconButton(
            key: restartKey,
            tooltip: words.restartButton,
            icon: const UiIcon(
              UiArt.restart,
              fallback: Icons.restart_alt,
              size: barIcon,
            ),
            onPressed: _restart,
          ),
          // Left of the undo arrow (owner, 2026-12-04; APP-GAM-017).
          XModeButton(
            on: xMode,
            wobbles: xWobbles,
            onPressed: now == null ? _toggleX : null,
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
          // The menu has no mode: a case is told in the mode of its door
          // (APP-UX-017). While a lesson's walkthrough leads, only the lit
          // control answers.
          AppMenu(story: mode, enabled: now == null, onBookCode: _bookCard),
        ],
      ),
      // Once the walkthrough is closed or over: the way back into it, the
      // width of the screen at the bottom (owner, 2026-12-03).
      bottomNavigationBar: !_canReopen
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 6, 12, 8),
                child: SizedBox(
                  width: double.infinity,
                  child: PixelButton(
                    key: const ValueKey<String>('walkthrough-reopen'),
                    onPressed: _reopenSteps,
                    label: _reopenLabel,
                    tonal: true,
                  ),
                ),
              ),
            ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, box) {
            if (now != null) {
              return _lessonLayout(
                context,
                box,
                now,
                grids: grids,
                cards: cards,
                list: Padding(
                  padding: listPadding,
                  child: KeyedSubtree(key: cardsKey, child: listColumn),
                ),
              );
            }
            // Side by side in landscape, the grids' column as wide as the
            // grids (R09).
            return CasePage(
              box: box,
              c: c,
              numbers: numbers,
              grids: grids,
              cards: cards,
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
          onPointerDown: (_) {
            _touched();
            motion.finish();
          },
          onPointerUp: (_) => _released(),
          onPointerCancel: (_) => _released(),
          onPointerSignal: (_) => _released(),
          // On paper, as every screen (APP-UX-012).
          child: PaperBackground(child: screen),
        ),
        // The title, under the bar, for a few seconds (APP-UX-022).
        if (titleShown && now == null)
          Positioned(
            top:
                MediaQuery.paddingOf(context).top +
                (side ? 0 : PixelAppBar(look: barLook).preferredSize.height) +
                6,
            // Beside the bar in landscape (APP-UX-033).
            left: side
                ? sideBarWidth + MediaQuery.paddingOf(context).left + 16
                : 16,
            right: 16,
            // "Case 26 · Easy" and its app code (APP-UX-039).
            child: TitleToast(
              caseBarLine(
                c,
                widget.index,
                lesson: lesson != null,
                code: inBook?.code,
              ),
            ),
          ),
        if (now != null)
          Positioned.fill(
            child: WalkthroughOverlay(
              holes: holes,
              clear: strip,
              tags: tagHoles,
              open: now.act != Act.next,
              missed: missed,
              onMiss: _miss,
            ),
          ),
        if (objectLit.isNotEmpty)
          Positioned.fill(
            child: ObjectSpotlight(
              key: const ValueKey<String>('object-spotlight'),
              lit: objectLit,
              shown: motion.objectSheet,
              holes: _objectHoles,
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

  /// The page while a lesson's walkthrough leads (`LessonPage`,
  /// lib/screens/lesson_page.dart; owner, 2026-12-03).
  Widget _lessonLayout(
    BuildContext context,
    BoxConstraints box,
    LessonStep now, {
    required Widget grids,
    required Widget cards,
    required Widget list,
  }) {
    final at = step!;
    final solved = session.complete && session.solved;
    return LessonPage(
      box: box,
      stripMax: math.min(box.maxHeight * 0.6, stripCap ?? double.infinity),
      strip: KeyedSubtree(
        key: stripKey,
        child: WalkthroughStrip(
          key: stripState,
          title: lessonText(now.title, c, mode),
          text: lessonText(now.text, c, mode),
          count: '${at + 1} / ${walkSteps.length}',
          last: at + 1 == walkSteps.length,
          missed: missed,
          compact: stripCompact,
          onNext: now.act == Act.next ? _nextStep : null,
          onPrevious: at == 0 ? null : _previousStep,
          onClose: _closeSteps,
        ),
      ),
      viewKey: lessonViewKey,
      scroll: lessonScroll,
      grids: grids,
      cards: cards,
      list: list,
      under: <Widget>[
        if (walk != null) _hintBar(context, roomy: false),
        // (The move that solves a lesson ends its walkthrough: no tips
        // are shown here.)
        if (solved && !_tipsShown) _solvedCard(context),
        if (message != null) _messageCard(context),
      ],
    );
  }

  /// The bar of the open hint (`HintBar`, lib/screens/hint_bar.dart).
  Widget _hintBar(BuildContext context, {bool roomy = true}) => HintBar(
    walk: walk!,
    at: walkAt,
    barKey: hintBarKey,
    roomy: roomy,
    inLesson: _step != null,
    onTerm: _onTerm,
    onPrevious: _previousHint,
    onNext: _nextHint,
    onLast: _lastHint,
    onClose: _closeHint,
  );

  /// A notice, with a button to put it away.
  Widget _messageCard(BuildContext context) => NoticeCard(
    message!,
    cardKey: messageKey,
    onClose: () => setState(_clearMessage),
  );

  /// Opens the card of a word of the glossary or of an object, with the
  /// drawings this grid shows of it (owner, 2026-12-02). Null while a
  /// lesson's walkthrough leads.
  ValueChanged<String>? get _onTerm => step != null ? null : _showTerm;

  /// Opens the card of [id]; an object's card lights every object of its
  /// kind on the grid through its grey while it is up (APP-UX-004), an
  /// area's card the squares of that area (owner, 2026-12-07, problem
  /// 111: "Objects and areas").
  Future<void> _showTerm(String id) async {
    final lit = <int>{...objectSquares(c, id), ...areaSquares(c, id)};
    if (lit.isNotEmpty) setState(() => objectLit = lit);
    final sheet = lit.isEmpty ? null : motion.objectSheet;
    await showTerm(context, id, mode, numbers: numbers, c: c, spotlight: sheet);
    if (!mounted || lit.isEmpty) return;
    setState(() => objectLit = const <int>{});
  }

  /// A person's card (`PersonCard`, lib/screens/person_card.dart).
  Widget _personCard(BuildContext context, int p) => PersonCard(
    c: c,
    session: session,
    p: p,
    mode: mode,
    cardKey: cardKeys[p],
    moreKey: moreKeys[p],
    shown: extrasShown[p],
    onTerm: _onTerm,
    onLongPress: step != null ? null : () => _showChosen(p),
    onSelect: () {
      if (!_allowed(Act.select)) return;
      Sounds.play(Sfx.tap);
      setState(() {
        session.select(p);
        _clearMessage();
      });
      _did(Act.select);
    },
    onMore: () {
      if (!_allowed(Act.more)) return;
      Sounds.play(Sfx.button);
      setState(() {
        extrasShown[p]++;
        if (lesson == null) Progress.setExtrasShown(c.id, extrasShown);
      });
      _did(Act.more, p);
    },
  );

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
    var text = ReadyCases.take(order.tier, mode: order.mode);
    var given = false;
    if (text == null) {
      setState(() => making = order.tier);
      try {
        text = await ReadyCases.make(order.tier, mode: order.mode);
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

  /// The sentence of a solved card too short for it (APP-UX-033).
  final ScrollController sentenceScroll = ScrollController();
  bool get _tipsShown =>
      session.complete && session.solved && (lesson?.tips.isNotEmpty ?? false);

  /// The level of this shipped case, told in the story on screen
  /// ([levelOfPack]); null for a pack of no level (a test's) and for a case
  /// opened from the Book door or by code (`widget.book`): the solved card
  /// then offers only "Back" (APP-UX-035), although the same case also
  /// stands in a level's pack since GEN-085 (2026-12-09).
  RandomRequest? _levelOrder() => widget.book != null
      ? null
      : levelOfPack(widget.pack, widget.pack[widget.index], mode);

  /// The book icon's card, also the menu's "Book code" here (APP-UX-039):
  /// "Play a grid from a book" asks, then goes to the Book door's page.
  Future<void> _bookCard() async {
    final play = await showBookMarkCard(
      context,
      inBook,
      name: caseName(c, widget.index, lesson: lesson != null),
      askQuit: (BuildContext card) => askQuitCase(card, session),
    );
    if (play && mounted) {
      await BookScreen.open(context, focus: true, replace: true);
    }
  }

  Widget _solvedCard(BuildContext context) {
    final lessons = widget.lessons;
    final order = widget.random;
    final hasNext =
        widget.index + 1 <
        (lessons == null ? widget.pack.length : lessons.length);
    // "Generate another": a case made on request, and the last case of a
    // level, which has no next one (owner, 2026-12-03, problem 65: "Instead
    // of 'Next case' should be 'Generate another'"); either takes the case
    // made ahead (APP-GAM-018).
    final another = order != null
        ? (isRandomId(c.id) ? order : null)
        : lessons == null && !hasNext
        ? _levelOrder()
        : null;
    return SolvedCard(
      cardKey: solvedKey,
      // The session says the line (TODO 156), once solved.
      text: session.solvedLine(mode) ?? '',
      tips: <(String, String)>[
        if (_tipsShown)
          for (final tip in lesson!.tips)
            (lessonText(tip.title, c, mode), lessonText(tip.text, c, mode)),
      ],
      tipIds: <String>[
        if (_tipsShown)
          for (final tip in lesson!.tips) tip.title,
      ],
      tipsScroll: tipsScroll,
      sentenceScroll: sentenceScroll,
      onTerm: _onTerm,
      nextLabel: lessons == null ? words.nextCase : words.nextLesson,
      onNext: !hasNext || order != null
          ? null
          : () => Navigator.of(context).pushReplacement(
              MaterialPageRoute<void>(
                builder: (_) => lessons == null
                    ? CaseScreen(pack: widget.pack, index: widget.index + 1)
                    : CaseScreen.lesson(
                        lessons: lessons,
                        index: widget.index + 1,
                      ),
              ),
            ),
      onAnother: another == null ? null : () => _another(another),
      making: making,
      // After the last lesson (owner, 2026-12-03, B7).
      endLine: lessons != null && !hasNext ? words.lastLessonLine : null,
      // A book case: only "Back", to the Book door (APP-UX-035).
      backLabel: widget.book == null ? null : words.bookBack,
      onBack: (lessons != null || widget.book != null) && !hasNext
          ? () => Navigator.of(context).maybePop()
          : null,
    );
  }
}

/// The page of a lesson as it was when one step of its walkthrough was
/// entered: the board with its undo history, the hint on the grid, the
/// extra statements shown and the notice. Previous and "Resume tutorial"
/// put it back (owner, 2026-12-03; APP-GAM-008).
class _StepState {
  _StepState(_CaseScreenState s)
    : board = s.session.snapshot(),
      walk = s.walk,
      walkAt = s.walkAt,
      hintModeOf = s.hintModeOf,
      extras = List<int>.of(s.extrasShown),
      message = s.message;

  final SessionSnapshot board;
  final HintWalk? walk;
  final int walkAt;
  final Mode? hintModeOf;
  final List<int> extras;
  final String? message;

  /// Called inside a `setState`.
  void restore(_CaseScreenState s) {
    s.session.restore(board);
    s
      ..walk = walk
      ..walkAt = walkAt
      ..hintModeOf = hintModeOf
      ..message = message
      ..found = -1
      ..steady = false
      .._stopPlaced();
    s.extrasShown.setAll(0, extras);
    s.motion.targetPulse.stop();
    s.pulse.stop();
  }
}
