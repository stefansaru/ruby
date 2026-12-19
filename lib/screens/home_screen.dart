import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../engine/book_code.dart' show formatBookCode;
import '../engine/case_text.dart';
import '../engine/lesson.dart';
import '../engine/tier.dart';
import '../engine/wording.dart';
import '../lessons/telling.dart';
import '../services/book_cases.dart';
import '../services/list_filter.dart';
import '../services/packs.dart';
import '../services/progress.dart';
import '../services/random_case.dart';
import '../services/ready_cases.dart';
import '../services/recent.dart';
import '../services/saved_boards.dart';
import '../services/sounds.dart';
import '../theme/mode_look.dart';
import '../theme/scale.dart';
import '../widgets/art.dart';
import '../widgets/case_picture.dart';
import '../widgets/door_route.dart';
import '../widgets/door_scene.dart';
import '../widgets/mode_door.dart';
import '../widgets/mode_rules.dart';
import '../widgets/motion.dart';
import '../widgets/side_bar.dart';
import '../widgets/ui_art.dart';
import 'app_menu.dart';
import 'app_theme.dart';
import 'book_screen.dart';
import 'case_screen.dart';
import 'filter_sheet.dart';
import 'recent_screen.dart';
import 'splash_screen.dart';

/// The main page (APP-UX-017; owner, 2026-12-02: "3 big doors"): the
/// game's name, the menu, and a door for each mode, Detective, Cats and
/// Christmas, each in its own look, with the mode's rules under its drawn
/// door (owner, 2026-12-08:"the panels should contain the rules inline below
/// the characters and the whole page should be swipeable up and down to
/// see all the modes"). A door opens its mode's list. The page itself
/// wears the Detective look, the kit as it is: it is no mode's.
///
/// The doors land when the page first shows (owner, 2026-12-04, night:
/// "the 3 panels land gradually from left and right (randomly) in 1 sec";
/// APP-UX-020) and a door opens into its list ([DoorRoute]).
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  /// The doors, top to bottom.
  static const List<Mode> doors = <Mode>[
    Mode.detective,
    Mode.cat,
    Mode.christmas,
  ];

  /// The room between two doors, and above the first and below the last
  /// (owner, 2026-12-03, problem 63: "Bigger gap"; 28 since then). From
  /// 2026-12-04 to 2026-12-08 the gaps took all the room the doors left
  /// ("Spread to fill the screen"); since the rules stand on the doors
  /// (owner, 2026-12-08) the page scrolls and the gaps are this.
  static const double doorGap = 28;

  /// The page's room at the sides of the doors.
  static const EdgeInsets margin = EdgeInsets.symmetric(horizontal: 16);

  /// The widest a door is drawn (the agent's choice, 2026-12-08, by
  /// looking at pictures at 914x411): on a phone on its side or a tablet
  /// the doors stand one under the other in the middle of the page, and a
  /// rule line is no longer than a reader's line.
  static const double doorWidth = 600;

  /// The seed of the doors' sides, chosen once per launch (APP-UX-020:
  /// "randomly"); a test sets it.
  static int landingSeed = DateTime.now().microsecondsSinceEpoch;

  /// The side each door comes in from, top to bottom: -1 the left, 1 the
  /// right, from [seed].
  static List<int> landingSides(int seed) {
    final random = math.Random(seed);
    return <int>[
      for (final _ in doors)
        if (random.nextBool()) 1 else -1,
    ];
  }

  /// The doors' landing: each starts [landingGap] after the one above and
  /// takes [landingEach]; all are in by [landingTotal] (owner: "in 1 sec").
  static const Duration landingGap = Duration(milliseconds: 180);
  static const Duration landingEach = Duration(milliseconds: 600);
  static Duration get landingTotal =>
      landingGap * (doors.length - 1) + landingEach;

  /// The settle: a door runs a little past its place and comes back.
  static const Curve settle = Cubic(0.2, 0.9, 0.3, 1.12);

  /// The most the doors wait for their art (APP-UX-021): it loads in about
  /// a second on a phone; a load that hangs must not keep the page empty.
  static const Duration artWait = Duration(seconds: 4);

  /// How far door [index] still is from its place, as a share of the
  /// screen's width (1 off the screen, 0 in place, a little below 0 in the
  /// settle), [t] of [landingTotal] after the page showed.
  static double landing(int index, double t) {
    final ms = t * landingTotal.inMilliseconds;
    final local =
        ((ms - index * landingGap.inMilliseconds) / landingEach.inMilliseconds)
            .clamp(0.0, 1.0);
    return 1 - settle.transform(local);
  }

  /// When door [index] touches its place first, as a share of
  /// [landingTotal]: its pop is heard then.
  static double landedAt(int index) =>
      (index * landingGap.inMilliseconds + 0.55 * landingEach.inMilliseconds) /
      landingTotal.inMilliseconds;

  /// The least time between two doors' pops: half the time between their
  /// landings. A long frame that passes two landing times at once gives
  /// one pop, and the next this long after it, never two together (owner,
  /// 2026-12-07: the doors' sounds "pile up / clip"; APP-UX-030 rule 7).
  static const Duration popSpacing = Duration(milliseconds: 90);

  /// What each mode's door shows: a tiny board scene in the game's own art,
  /// drawn by the board, showing the rule printed under it (owner,
  /// 2026-12-14; `DoorScene`, `data/door_scenes.dart`; APP-UX-017). From
  /// 2026-12-12 a drawn door (`ui/door_detective`, `ui/door_cats`,
  /// `ui/door_christmas`); from 2026-12-04 five heads of the mode's cast
  /// (owner, 2026-12-04, problem 64), three before.
  static Widget doorPicture(Mode mode) =>
      DoorScene(mode: mode, heads: Progress.heads.value);

  /// The pictures on the Book door, the last door (APP-UX-035): drawings
  /// of the existing art, a bookshelf and the three stories' first finds,
  /// until the owner's own art exists (owner, 2026-12-08 night).
  static const List<String> bookHeads = <String>[
    'objects/bookshelf',
    'things/ruby',
    'things/wool',
    'christmas/lost_star',
    'objects/bookshelf_2',
  ];

  /// Goes through the door of [mode]: its list, its ticks, its look. The
  /// list grows out of the door at [from] (APP-UX-020), when given.
  static Future<void> open(BuildContext context, Mode mode, {Rect? from}) {
    Progress.setMode(mode);
    // A player new to the mode starts on its lessons (owner, 2026-12-19,
    // on the testers' report: "Tutorial first for new players";
    // APP-UX-017); then the tab last shown, as before.
    if (Progress.isNewIn(mode)) Progress.setLastTab(mode, lessonsTab);
    Sounds.play(effectOfMode(mode));
    Widget list(BuildContext _) => ModeListScreen(mode: mode);
    return Navigator.of(context).push(
      from == null
          ? MaterialPageRoute<void>(builder: list)
          : DoorRoute<void>(builder: list, from: from, still: stillAt(context)),
    );
  }

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController landing =
      AnimationController(vsync: this, duration: HomeScreen.landingTotal)
        ..addListener(_pops)
        ..addStatusListener((AnimationStatus s) {
          if (s.isCompleted) _popLater();
        });
  late final List<int> sides = HomeScreen.landingSides(HomeScreen.landingSeed);
  final List<GlobalKey> doorKeys = <GlobalKey>[
    for (final _ in HomeScreen.doors) GlobalKey(),
  ];
  bool started = false;

  /// The phone asks for no animations: the doors are simply there.
  bool still = false;

  /// The doors have begun to land (or are there, [still]).
  bool begun = false;

  /// The art took longer than [HomeScreen.artWait]: the doors land anyway.
  bool waitedEnough = false;
  Timer? _artCap;

  /// The doors may show (owner, 2026-12-04, problem 71: "3 blank boxes";
  /// APP-UX-021): no splash is up, and the art has loaded (or failed, or
  /// was waited for long enough). Never a door without its drawings.
  bool get ready =>
      !SplashScreen.showing.value && (waitedEnough || !Art.loading.value);

  @override
  void initState() {
    super.initState();
    SplashScreen.showing.addListener(_changed);
    Art.loading.addListener(_changed);
    if (Art.loading.value) {
      _artCap = Timer(HomeScreen.artWait, () {
        waitedEnough = true;
        _changed();
      });
    }
  }

  void _changed() {
    if (!mounted) return;
    setState(() {});
    _land();
  }

  /// Lands the doors once, when they may show.
  void _land() {
    if (begun || !started || !ready) return;
    begun = true;
    _artCap?.cancel();
    if (still) {
      // Nothing lands: no pops.
      _noPops();
      landing.value = 1;
      return;
    }
    // After the frame that shows the doors away: the page may be built in
    // the app's warm-up frame, whose time is not the clock's the ticker
    // would then count from.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) landing.forward();
    });
  }

  /// The doors whose pop was heard.
  int popped = 0;

  /// When the last pop was asked for, on the landing's clock (ms).
  int? _lastPop;

  /// Plays the pops still owed once the landing has ended.
  Timer? _later;

  /// One pop at most a frame: the next door's, once the landing has passed
  /// its time and [HomeScreen.popSpacing] has passed since the last one.
  void _pops() {
    if (popped >= HomeScreen.doors.length ||
        landing.value < HomeScreen.landedAt(popped)) {
      return;
    }
    // The landing's clock; at its end (the controller has forgotten it)
    // its length.
    final at =
        landing.lastElapsedDuration?.inMilliseconds ??
        (landing.value * HomeScreen.landingTotal.inMilliseconds).round();
    final last = _lastPop;
    if (last != null && at - last < HomeScreen.popSpacing.inMilliseconds) {
      return;
    }
    _lastPop = at;
    _pop();
  }

  /// The landing has ended with pops still owed (a long frame passed
  /// their times): each follows [HomeScreen.popSpacing] after the last.
  void _popLater() {
    if (popped >= HomeScreen.doors.length || _later != null) return;
    _later = Timer.periodic(HomeScreen.popSpacing, (Timer t) {
      if (!mounted || popped >= HomeScreen.doors.length) {
        t.cancel();
        return;
      }
      _pop();
    });
  }

  void _pop() {
    popped++;
    Sounds.play(Sfx.doorLand);
    // The last door's pop asked for: the other effects may get ready.
    if (popped == HomeScreen.doors.length) Sounds.startHeard();
  }

  /// Nothing is seen landing: no pops, and nothing more to wait for.
  void _noPops() {
    popped = HomeScreen.doors.length;
    _later?.cancel();
    Sounds.startHeard();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (started) return;
    started = true;
    // Once per page, not again on the way back from a list (APP-UX-020);
    // once the art and the splash allow (APP-UX-021).
    still = stillAt(context);
    _land();
  }

  @override
  void dispose() {
    SplashScreen.showing.removeListener(_changed);
    Art.loading.removeListener(_changed);
    _artCap?.cancel();
    _later?.cancel();
    landing.dispose();
    super.dispose();
  }

  void _open(BuildContext context, int i) {
    final box = doorKeys[i].currentContext?.findRenderObject() as RenderBox?;
    final from = box == null || !box.hasSize
        ? null
        : box.localToGlobal(Offset.zero) & box.size;
    HomeScreen.open(context, HomeScreen.doors[i], from: from);
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    // Said again when the language changes; drawn again when the art
    // arrives (the looks know which ornaments are drawn), and when the menu
    // turns heads into letters (the doors' scenes).
    listenable: Listenable.merge(<Listenable>[
      Progress.language,
      Art.loaded,
      Progress.heads,
    ]),
    builder: (context, _) {
      final art = Art.loaded.value;
      return Theme(
        data: themeFor(lookFor(Mode.detective, art)),
        child: Builder(
          builder: (context) => PaperBackground(
            child: BarScaffold(
              bar: PixelAppBar(
                look: ModeLook.of(context),
                title: Text(words.appTitle),
                actions: const <Widget>[AppMenu(story: Mode.detective)],
              ),
              body: TapFinishes(
                motion: landing,
                // Nothing was seen landing: no pops.
                onFinished: _noPops,
                child: SafeArea(
                  // Laid out all along, shown once they may (APP-UX-021).
                  child: Offstage(
                    offstage: !ready,
                    child: LayoutBuilder(
                      builder: (context, room) =>
                          _doors(context, art, room.maxWidth),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    },
  );

  /// One door of the page, [i], in its mode's look, landing from its side.
  Widget _door(BuildContext context, Art? art, int i, double away) {
    final mode = HomeScreen.doors[i];
    return AnimatedBuilder(
      animation: landing,
      builder: (context, child) => PaintShift(
        shift: Offset(
          sides[i] * away * HomeScreen.landing(i, landing.value),
          0,
        ),
        child: child,
      ),
      child: Theme(
        data: themeFor(lookFor(mode, art)),
        child: KeyedSubtree(
          key: doorKeys[i],
          child: ModeDoor(
            key: ValueKey<String>('door-${mode.name}'),
            label: words.modeLabel(mode),
            picture: HomeScreen.doorPicture(mode),
            // One rule of the mode under its drawn door (owner, 2026-12-10:
            // "only one bullet, for perspective only"; every rule from
            // 2026-12-08; APP-UX-017, APP-UX-028).
            rules: ModeRules(
              mode: mode,
              lines: <(String, String)>[words.doorRule(mode)],
            ),
            onPressed: () => _open(context, i),
          ),
        ),
      ),
    );
  }

  /// The Recent door, first, above Detective (owner, 2026-12-12: "a
  /// history / last played mode at the beginning before the detective
  /// mode"; named "Recent", History being a mode to come; APP-UX-042): in
  /// the main page's own look, its bar and one line, nothing drawn, so that
  /// the page stays short; it lands with the first door of the modes from
  /// the other side, without a pop of its own.
  Widget _recentDoor(BuildContext context, double away) => AnimatedBuilder(
    animation: landing,
    builder: (context, child) => PaintShift(
      shift: Offset(-sides[0] * away * HomeScreen.landing(0, landing.value), 0),
      child: child,
    ),
    child: ModeDoor(
      key: const ValueKey<String>('door-recent'),
      label: words.recentDoorLabel,
      rules: Text(
        words.recentDoorLine,
        key: const ValueKey<String>('door-recent-line'),
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
          color: ModeLook.of(context).ink,
          height: ModeRules.lineHeight,
        ),
      ),
      onPressed: () {
        Sounds.play(Sfx.button);
        RecentScreen.open(context);
      },
    ),
  );

  /// The Book door, last, under Christmas (owner, 2026-12-08 night;
  /// APP-UX-035): in the main page's own look, landing with the last door
  /// of the modes from the other side, without a pop of its own.
  Widget _bookDoor(BuildContext context, Art? art, double away) {
    final last = HomeScreen.doors.length - 1;
    return AnimatedBuilder(
      animation: landing,
      builder: (context, child) => PaintShift(
        shift: Offset(
          -sides[last] * away * HomeScreen.landing(last, landing.value),
          0,
        ),
        child: child,
      ),
      child: ModeDoor(
        key: const ValueKey<String>('door-book'),
        label: words.bookDoorLabel,
        heads: HomeScreen.bookHeads,
        rules: Text(
          words.bookDoorLine,
          key: const ValueKey<String>('door-book-line'),
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: ModeLook.of(context).ink,
            height: ModeRules.lineHeight,
          ),
        ),
        onPressed: () {
          Sounds.play(Sfx.button);
          BookScreen.open(context);
        },
      ),
    );
  }

  /// The three doors one under the other, the page scrolling up and down
  /// (owner, 2026-12-08: "the whole page should be swipeable up and down
  /// to see all the modes"), upright and on its side alike (until then
  /// side by side on its side, APP-UX-033): no wider than
  /// [HomeScreen.doorWidth], in the middle of the page.
  Widget _doors(BuildContext context, Art? art, double width) {
    // Off the screen: the page's width.
    final away = width;
    return SingleChildScrollView(
      key: const ValueKey<String>('home-scroll'),
      padding: HomeScreen.margin.add(
        const EdgeInsets.symmetric(vertical: HomeScreen.doorGap),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: HomeScreen.doorWidth),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              _recentDoor(context, away),
              for (final (int i, _) in HomeScreen.doors.indexed) ...<Widget>[
                const SizedBox(height: HomeScreen.doorGap),
                _door(context, art, i, away),
              ],
              const SizedBox(height: HomeScreen.doorGap),
              _bookDoor(context, art, away),
            ],
          ),
        ),
      ),
    );
  }
}

/// The list behind one door (APP-UX-017): the Tutorial tab and the levels
/// of [mode], easiest first, and the cases inside each, in [mode]'s look.
class ModeListScreen extends StatefulWidget {
  const ModeListScreen({required this.mode, super.key});

  final Mode mode;

  @override
  State<ModeListScreen> createState() => _ModeListScreenState();
}

class _ModeListScreenState extends State<ModeListScreen> {
  Mode get mode => widget.mode;

  /// The levels that have cases, easiest first.
  late final List<Tier> tiers = tiersOf(mode);

  /// The tier a random case is being made for.
  Tier? making;

  Future<void> _makeRandom(Tier tier) async {
    if (making != null) return;
    Sounds.play(Sfx.randomStart);
    // Made ahead while the player played (APP-GAM-018): opened at once,
    // without the line that says a case is being made.
    var text = ReadyCases.take(tier, mode: mode);
    var given = false;
    if (text == null) {
      setState(() => making = tier);
      try {
        text = await ReadyCases.make(tier, mode: mode);
      } on Object catch (e) {
        debugPrint('no random case: $e');
        given = e is StateError && e.message == RandomCases.givenUp;
      }
      if (!mounted) return;
      setState(() => making = null);
    }
    // Given up by the player: nothing to say.
    if (given) return;
    Sounds.play(text == null ? Sfx.errorBlocked : Sfx.randomReady);
    if (text == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(noticeNoRandomCase)));
      return;
    }
    final made = text;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CaseScreen(
          pack: <String>[made],
          index: 0,
          random: (tier: tier, mode: mode),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    // Everything on this screen is said again when the language changes.
    listenable: Listenable.merge(<Listenable>[Progress.language, Art.loaded]),
    builder: (context, _) {
      // In the mode's look, whatever the app's theme is at that moment.
      // Always wrapped, also when the app's theme is already this look (it
      // becomes so while the door opens): a tree that changed shape would
      // build the list again and its rows would slide in twice.
      final look = lookFor(mode, Art.loaded.value);
      return Theme(
        data: themeFor(look),
        child: Builder(builder: _tabs),
      );
    },
  );

  Widget _tabs(BuildContext context) {
    final packs = packsFor(mode);
    return DefaultTabController(
      length: tiers.length + 1,
      initialIndex: openingTab(mode, tiers),
      // On paper, under the wooden bar and its tabs (APP-UX-012).
      child: PaperBackground(
        child: BarScaffold(
          bar: PixelAppBar(
            look: ModeLook.of(context),
            title: Text(words.modeLabel(mode)),
            actions: <Widget>[
              // The filter of the levels' lists (owner, 2026-12-12;
              // APP-UX-040), its dot on while a filter is on.
              Builder(
                builder: (context) => ValueListenableBuilder<CaseFilter>(
                  valueListenable: ListFilters.of(mode),
                  builder: (context, filter, _) => FilterButton(
                    on: filter.isOn,
                    onPressed: () => _openFilter(context),
                  ),
                ),
              ),
              AppMenu(story: mode),
            ],
            bottom: PixelTabBar(
              labels: <String>[
                lessonsLabel,
                for (final tier in tiers) tierLabel(tier),
              ],
            ),
          ),
          body: _TabMemory(
            mode: mode,
            tiers: tiers,
            child: TabBarView(
              children: <Widget>[
                _LessonList(lessons: lessonsFor(mode), mode: mode),
                for (final tier in tiers)
                  _PackList(pack: packs[tier.name]!, mode: mode),
              ],
            ),
          ),
          // Under every level's list (owner, 2026-12-01): it makes a case
          // of the tab on show. Not under the Tutorial tab (owner,
          // 2026-12-03: "tutorial should not have a Generate random
          // case"; APP-GAM-008), unless a case is being made: its Cancel
          // stays in reach.
          bottomNavigationBar: Builder(
            builder: (context) {
              final tabs = DefaultTabController.of(context);
              return ListenableBuilder(
                listenable: tabs,
                builder: (context, _) {
                  final made = making;
                  if (tabs.index == 0) {
                    return made == null
                        ? const SizedBox.shrink()
                        : _randomBar(made);
                  }
                  return _randomBar(tiers[tabs.index - 1]);
                },
              );
            },
          ),
        ),
      ),
    );
  }

  /// The filter sheet of the list (APP-UX-040): the places and the sizes
  /// of the level on show (of every level on the Tutorial tab), and any
  /// chosen ones that level lacks, so that they can be let go.
  void _openFilter(BuildContext context) {
    final tabs = DefaultTabController.maybeOf(context);
    final at = tabs == null ? 0 : tabs.index;
    final packs = packsFor(mode);
    final shown = at == 0
        ? <String>[for (final t in tiers) ...packs[t.name]!]
        : packs[tiers[at - 1].name]!;
    final filter = ListFilters.of(mode);
    showFilterSheet(
      context,
      listenable: filter,
      hideGrids: true,
      onClear: () => ListFilters.setFilter(mode, CaseFilter.none),
      fields: () {
        final now = filter.value;
        final headers = headersOf(shown);
        final places = <String>{
          for (final h in headers) h.setting,
          ...now.places,
        };
        final sizes = <String>{
          for (final h in headers) CaseFilter.sizeOf(h),
          ...now.sizes,
        };
        final placeChips = placeChoices(places);
        return <FilterField>[
          // Under "Hide grids" (owner, 2026-12-13: "the filter should be
          // able to filter based on 'From book' check, similar to hide
          // grids"; three choices, Any by default).
          FilterField(
            id: 'book',
            title: words.filterBook,
            choices: <FilterChoice>[
              (key: BookOrigin.any.saved, label: words.filterAnyBook),
              (key: BookOrigin.printed.saved, label: words.filterFromBook),
              (
                key: BookOrigin.notPrinted.saved,
                label: words.filterNotFromBook,
              ),
            ],
            chosen: <String>{now.origin.saved},
            none: BookOrigin.any.saved,
            onToggle: (key) => ListFilters.setFilter(
              mode,
              now.copyWith(origin: BookOrigin.read(key)),
            ),
          ),
          FilterField(
            id: 'place',
            title: words.filterLocation,
            choices: placeChips,
            chosen: chosenPlaces(placeChips, now.places),
            onToggle: (key) => ListFilters.setFilter(
              mode,
              now.copyWith(places: togglePlaces(now.places, key)),
            ),
          ),
          FilterField(
            id: 'size',
            title: words.filterSize,
            choices: <FilterChoice>[
              for (final size in sortedSizes(sizes)) (key: size, label: size),
            ],
            chosen: now.sizes,
            onToggle: (key) => ListFilters.setFilter(
              mode,
              now.copyWith(sizes: toggled(now.sizes, key)),
            ),
          ),
        ];
      },
    );
  }

  Widget _randomBar(Tier tier) {
    final busy = making != null;
    // On the wooden bar, as the bar at the top; without it, as before.
    final onWood = hasPanel(UiArt.panelBar);
    return NineSlice(
      UiArt.panelBar,
      padding: EdgeInsets.zero,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16, onWood ? 10 : 8, 16, 10),
          child: Row(
            children: <Widget>[
              Expanded(
                child: PixelButton(
                  key: ValueKey<String>('random-${tier.name}'),
                  tonal: true,
                  onPressed: busy ? null : () => _makeRandom(tier),
                  leading: busy
                      ? SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: onWood
                                ? ModeLook.of(context).buttonInk
                                : null,
                          ),
                        )
                      : null,
                  icon: UiArt.dice,
                  fallbackIcon: Icons.casino_outlined,
                  label: !busy
                      ? randomLabel
                      : making == Tier.huge
                      ? randomMakingLong
                      : randomMaking,
                ),
              ),
              if (busy)
                TextButton(
                  key: const ValueKey<String>('random-cancel'),
                  style: onWood
                      ? TextButton.styleFrom(foregroundColor: UiArt.cream)
                      : null,
                  onPressed: RandomCases.cancel,
                  child: Text(randomCancel),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The end of a row of a list (owner, 2026-12-05: "Instead of the medal
/// with green tick, we should put the image of the actual object that was
/// found in the level select windows"; APP-UX-025): a solved case shows
/// the drawing of its find, [find] told in [mode] (the stolen thing, the
/// cats' find, what was lost at Christmas); an unsolved one nothing. While
/// the drawing is not loaded, the drawn seal of before (or the green tick).
/// 40 pixels: the seal was 32, and a find is a whole figure. A case left
/// half done and not solved ([started], a board kept, APP-GAM-012) shows
/// [StartedMark] in the find's place (owner, 2026-12-13); the case played
/// last ([last], first of [Recent]) shows it with the magnifying glass over
/// the question mark (owner, 2026-12-16).
Widget? caseRowEnd({
  required bool solved,
  required Find find,
  required Mode mode,
  bool started = false,
  bool last = false,
}) {
  if (!solved) return started ? StartedMark(last: last) : null;
  return ValueListenableBuilder<Art?>(
    valueListenable: Art.loaded,
    builder: (context, art, _) {
      final name = findDrawing(find, mode);
      final image = art?.drawing(name);
      if (image == null) {
        return UiIcon(
          UiArt.markSolved,
          fallback: Icons.check_circle,
          color: Colors.green,
          size: 32,
          semanticLabel: words.solvedMark,
        );
      }
      return Semantics(
        label: words.solvedMark,
        image: true,
        child: RawImage(
          key: ValueKey<String>('found-$name'),
          image: image,
          width: findRowSize,
          height: findRowSize,
          filterQuality: artFilter,
        ),
      );
    },
  );
}

/// The size of the find's drawing at the end of a solved row.
const double findRowSize = 40;

/// The mark of a case left half done at the end of its row (owner,
/// 2026-12-13: "a pulsating hourglass over a question mark" in the place
/// of the found icon; APP-GAM-012): `ui/mark_started`, [findRowSize]
/// square, pulsing gently (its size from 88% to 100% and back in
/// [StartedMark.period]); still under reduced motion (APP-UX-020). While
/// the art is not loaded, Material's hourglass. The case played last
/// ([last]) shows `ui/mark_last` instead, a magnifying glass over the
/// question mark, pulsing the same way (owner, 2026-12-16: "only the last
/// played, but pulsating magnifying glass over the question mark").
class StartedMark extends StatefulWidget {
  const StartedMark({super.key, this.last = false});

  /// The case played last: the magnifying glass instead of the hourglass.
  final bool last;

  /// One breath of the pulse, in and out.
  static const Duration period = Duration(milliseconds: 1600);

  /// The smallest size of the pulse, of [findRowSize].
  static const double least = 0.88;

  @override
  State<StartedMark> createState() => _StartedMarkState();
}

class _StartedMarkState extends State<StartedMark>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: StartedMark.period,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _pulse
        ..stop()
        ..value = 1;
    } else if (!_pulse.isAnimating) {
      _pulse.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SizedBox.square(
    key: ValueKey<String>(widget.last ? 'last-mark' : 'started-mark'),
    dimension: findRowSize,
    child: AnimatedBuilder(
      animation: _pulse,
      builder: (context, child) => Transform.scale(
        scale:
            StartedMark.least +
            (1 - StartedMark.least) *
                Curves.easeInOut.transform(
                  MediaQuery.disableAnimationsOf(context) ? 1 : _pulse.value,
                ),
        child: child,
      ),
      child: UiIcon(
        widget.last ? UiArt.markLast : UiArt.markStarted,
        fallback: widget.last ? Icons.search : Icons.hourglass_bottom,
        size: findRowSize,
        fallbackSize: 32,
      ),
    ),
  );
}

/// The number of a row: on paper a disc of the mode's accent (the tabs'
/// tan; ginger for the cats, ice at Christmas; APP-UX-015) with its ink,
/// so it belongs to the wood and paper round it; without the art the
/// theme's disc of before.
Widget _rowNumber(BuildContext context, int n) {
  final drawn = hasPanel(UiArt.panelTab);
  final look = ModeLook.of(context);
  return CircleAvatar(
    backgroundColor: drawn ? look.accent : null,
    foregroundColor: drawn ? look.ink : null,
    child: Text('$n'),
  );
}

/// The name the Tutorial tab is saved under; a level's tab is saved under
/// the level's name.
const String lessonsTab = 'lessons';

/// The tab [mode]'s list opens on (owner, 2026-12-03: "Easy, then
/// remember"; APP-UX-017): the one last shown in that mode, else Easy
/// (else the first level). Since 2026-12-19 a door opened by a player new
/// to its mode saves the Tutorial tab first ([HomeScreen.open],
/// [Progress.isNewIn]), so the list opens there. Index 0 is the
/// Tutorial tab, then [tiers] in order. With no level at all (a pack left
/// empty), the Tutorial tab, the only one (2026-12-13, stage 5: index 1
/// would be past the tabs).
int openingTab(Mode mode, List<Tier> tiers) {
  final last = Progress.lastTab(mode);
  if (last == lessonsTab || tiers.isEmpty) return 0;
  final at = tiers.indexWhere((Tier t) => t.name == last);
  if (at >= 0) return at + 1;
  final easy = tiers.indexOf(Tier.easy);
  return (easy < 0 ? 0 : easy) + 1;
}

/// Saves the tab on show in [mode] each time it changes, so that the list
/// opens on it the next time ([openingTab]).
class _TabMemory extends StatefulWidget {
  const _TabMemory({
    required this.mode,
    required this.tiers,
    required this.child,
  });

  final Mode mode;
  final List<Tier> tiers;
  final Widget child;

  @override
  State<_TabMemory> createState() => _TabMemoryState();
}

class _TabMemoryState extends State<_TabMemory> {
  TabController? tabs;

  void _changed() {
    final t = tabs;
    if (t == null || t.indexIsChanging) return;
    final i = t.index;
    Progress.setLastTab(
      widget.mode,
      i == 0 ? lessonsTab : widget.tiers[i - 1].name,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final now = DefaultTabController.of(context);
    if (now == tabs) return;
    tabs?.removeListener(_changed);
    tabs = now..addListener(_changed);
  }

  @override
  void dispose() {
    tabs?.removeListener(_changed);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// The rows of a list, one under the other on a phone; on a wider screen
/// tiles in two or three columns (owner, 2026-12-09, R23 a: "2-3 columns
/// of case tiles above ~700 px wide"; APP-UX-017): on a 1280x800 tablet one
/// column of short rows left about 70% of each row empty. A tile is the
/// row on the card's paper with the mode's ink round it ([listColumns]
/// says how many). [tile] builds the row of the case at an index.
class _Tiles extends StatelessWidget {
  const _Tiles({required this.count, required this.tile});

  final int count;

  /// The row of the case at index `i`; `tiled` when it stands in a tile.
  /// A tile's row is made as tall as the others of its line, so it must
  /// not measure its width as it is laid out ([PackLine] does).
  final Widget Function(BuildContext context, int i, bool tiled) tile;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final columns = listColumns(box.maxWidth);
      if (columns == 1) {
        return ListView.builder(
          itemCount: count,
          itemBuilder: (context, i) =>
              SlideInRows.row(i, tile(context, i, false)),
        );
      }
      final look = ModeLook.of(context);
      final drawn = hasPanel(UiArt.panelCard);
      final lines = (count + columns - 1) ~/ columns;
      return ListView.builder(
        key: ValueKey<String>('tiles-$columns'),
        padding: const EdgeInsets.all(10),
        itemCount: lines,
        itemBuilder: (context, line) => SlideInRows.row(
          line,
          // The tiles of a line as tall as the tallest: a lesson's line
          // under its title runs to one, two or three lines.
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                for (var k = 0; k < columns; k++)
                  Expanded(
                    child: line * columns + k >= count
                        ? const SizedBox.shrink()
                        : Padding(
                            padding: const EdgeInsets.all(6),
                            child: Material(
                              color: drawn
                                  ? UiArt.card
                                  : Theme.of(context).colorScheme.surface,
                              shape: RoundedRectangleBorder(
                                side: BorderSide(color: look.ink, width: 2),
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(3),
                                ),
                              ),
                              clipBehavior: Clip.antiAlias,
                              // At the top, so the places of a line stand
                              // level when one tile has a line more under
                              // it (its app code), as the count of people
                              // no longer evens them (2026-12-12).
                              child: Align(
                                alignment: Alignment.topCenter,
                                child: tile(context, line * columns + k, true),
                              ),
                            ),
                          ),
                  ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

/// The line of a row of a level's list: the place and its size, without
/// the count of people ("School at Christmas · 6x6"; owner, 2026-12-12,
/// the gameplay audit A-16: "drop the 'N characters' count everywhere",
/// [packLineWithoutCount]), drawn a little smaller only when it does not
/// fit. From 2026-12-09 (R25 a) until then the count was dropped only from
/// a row whose whole line did not fit, and some rows kept it while others
/// did not; until 2026-12-09 the whole line was shrunk to fit, to about
/// 70% of its neighbours at 360 wide (the campaign report, R25).
class PackLine extends StatelessWidget {
  const PackLine(this.line, {super.key});

  /// The line, the place and its size.
  final String line;

  @override
  Widget build(BuildContext context) => FittedBox(
    fit: BoxFit.scaleDown,
    alignment: AlignmentDirectional.centerStart,
    child: Text(line, key: const ValueKey<String>('pack-line'), maxLines: 1),
  );
}

/// The Tutorial tab: the lessons told in [mode], in order.
class _LessonList extends StatelessWidget {
  const _LessonList({required this.lessons, required this.mode});

  final List<Lesson> lessons;

  /// The story the list is told in: a lesson's line follows it.
  final Mode mode;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Set<String>>(
    valueListenable: Progress.solved,
    builder: (context, _, _) {
      final solved = Progress.solvedIn(mode);
      return SlideInRows(
        child: _Tiles(
          count: lessons.length,
          tile: (context, i, _) {
            final c = readHeader(lessons[i].text);
            final told = lessonCase(lessons[i], mode);
            return ListTile(
              key: ValueKey<String>(c.id),
              leading: _rowNumber(context, i + 1),
              // A lesson keeps its title: it names what the lesson
              // teaches, and is no made-up case title (APP-UX-025).
              title: Text(words.caseTitle(c.id, c.title)),
              subtitle: Text(lessonText(lessons[i].teaches, told, mode)),
              trailing: caseRowEnd(
                solved: solved.contains(c.id),
                find: findOf(told, mode),
                mode: mode,
              ),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => CaseScreen.lesson(lessons: lessons, index: i),
                ),
              ),
            );
          },
        ),
      );
    },
  );
}

/// [sizes] smallest first: by the squares of their first grid, then by
/// how they are written ("6x6" before "6x6 + 6x6").
List<String> sortedSizes(Iterable<String> sizes) {
  int squares(String size) {
    final first = size.split(' + ').first.split('x');
    return first.length == 2
        ? (int.tryParse(first[0]) ?? 0) * (int.tryParse(first[1]) ?? 0)
        : 0;
  }

  return sizes.toList()..sort((a, b) {
    final by = squares(a).compareTo(squares(b));
    return by != 0 ? by : a.compareTo(b);
  });
}

/// The side of a board picture in a row with "Hide grids" off
/// (APP-UX-040): a little less than the Book page's card (112), so that a
/// phone's row keeps room for its line.
const double rowPictureSize = 80;

/// One level's cases, ticked as solved in [mode], through [mode]'s filter
/// (APP-UX-040): the rows it lets through keep their numbers; when it lets
/// none through, a line and Clear. With "Hide grids" off each row shows
/// its board, solved once solved.
class _PackList extends StatelessWidget {
  const _PackList({required this.pack, required this.mode});

  final List<String> pack;
  final Mode mode;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge(<Listenable>[
      Progress.solved,
      SavedBoards.changes,
      Recent.cases,
      ListFilters.of(mode),
      ListFilters.hideGrids,
      Progress.heads,
    ]),
    builder: (context, _) {
      final solved = Progress.solvedIn(mode);
      final filter = ListFilters.of(mode).value;
      final headers = headersOf(pack);
      final shown = <int>[
        for (final (i, h) in headers.indexed)
          if (filter.passes(h, printed: BookCases.ofText(pack[i]) != null)) i,
      ];
      if (shown.isEmpty) {
        return NoMatch(
          onClear: () => ListFilters.setFilter(mode, CaseFilter.none),
        );
      }
      final pictures = !ListFilters.hideGrids.value;
      return SlideInRows(
        // Built again when the rows change, so that they slide in again.
        key: ValueKey<String>('rows-${filter.save()}-$pictures'),
        child: _Tiles(
          count: shown.length,
          tile: (context, k, tiled) {
            final i = shown[k];
            final c = headers[i];
            final size = CaseFilter.sizeOf(c);
            // The line without its count ("School at Christmas · 6x6"),
            // in a row and in a tile alike (owner, 2026-12-12, the gameplay
            // audit A-16: "drop the 'N characters' count everywhere"; from
            // 2026-12-09, R25 a, dropped only where the line did not fit).
            final line = packLineWithoutCount(
              words.packLine(c.setting, size, c.people, mode),
            );
            // In a tile, the place over its size (R23 a).
            final (place, rest) = packLineParts(line);
            // A case of a printed book says its app code under its line
            // (owner, 2026-12-11: "the Case number and the difficulty level
            // and the App Code"; APP-UX-039): the number is the row's, the
            // level the tab's.
            final book = BookCases.ofText(pack[i]);
            final code = book == null
                ? null
                : words.appCodeLine(formatBookCode(book.code));
            final isSolved = solved.contains(c.id);
            void open() => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => CaseScreen(pack: pack, index: i),
              ),
            );
            final end = caseRowEnd(
              solved: isSolved,
              find: findFor(c.id, c.lost, mode),
              mode: mode,
              started: SavedBoards.has(SavedBoards.keyOf(mode: mode, id: c.id)),
              last: Recent.isLast(mode, c.id),
            );
            if (pictures) {
              return _PictureRow(
                key: ValueKey<String>(c.id),
                number: i + 1,
                picture: CasePicture(
                  key: ValueKey<String>('row-picture-${c.id}'),
                  text: pack[i],
                  mode: mode,
                  solved: isSolved,
                  // A case left half done shows its pieces (F2, 2026-12-16).
                  board: SavedBoards.read(
                    SavedBoards.keyOf(mode: mode, id: c.id),
                  ),
                  heads: Progress.heads.value,
                ),
                title: tiled
                    ? Text(place, key: const ValueKey<String>('tile-place'))
                    : Text(place),
                subtitle: code == null ? rest : '$rest\n$code',
                trailing: end,
                onTap: open,
              );
            }
            return ListTile(
              key: ValueKey<String>(c.id),
              // No title (owner, 2026-12-05: "please remove the level
              // titles, they are nonsense anyway"; ruled "Number only";
              // APP-UX-025): the number, the line under it, and the
              // find once solved.
              leading: _rowNumber(context, i + 1),
              title: tiled
                  ? Text(place, key: const ValueKey<String>('tile-place'))
                  : PackLine(line),
              subtitle: tiled
                  ? Text(code == null ? rest : '$rest\n$code')
                  : code == null
                  ? null
                  : Text(code, key: ValueKey<String>('row-code-${c.id}')),
              trailing: end,
              onTap: open,
            );
          },
        ),
      );
    },
  );
}

/// A row of a level's list with its board picture (APP-UX-040; "as on
/// the book page"): the number, the board, the place over the size and
/// count (and the app code of a book case), and the find once solved.
class _PictureRow extends StatelessWidget {
  const _PictureRow({
    required this.number,
    required this.picture,
    required this.title,
    required this.subtitle,
    required this.trailing,
    required this.onTap,
    super.key,
  });

  final int number;
  final Widget picture;
  final Widget title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ink = ModeLook.of(context).ink;
    final end = trailing;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: <Widget>[
            _rowNumber(context, number),
            const SizedBox(width: 12),
            SizedBox.square(dimension: rowPictureSize, child: picture),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  DefaultTextStyle.merge(
                    style: theme.textTheme.titleMedium?.copyWith(color: ink),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    child: title,
                  ),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodyMedium?.copyWith(color: ink),
                  ),
                ],
              ),
            ),
            if (end != null) ...<Widget>[const SizedBox(width: 8), end],
          ],
        ),
      ),
    );
  }
}
