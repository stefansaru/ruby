import 'package:flutter/material.dart';

import '../engine/case_text.dart';
import '../engine/lesson.dart';
import '../engine/tier.dart';
import '../engine/wording.dart';
import '../lessons/telling.dart';
import '../services/packs.dart';
import '../services/progress.dart';
import '../services/random_case.dart';
import '../services/ready_cases.dart';
import '../services/sounds.dart';
import '../theme/mode_look.dart';
import '../widgets/art.dart';
import '../widgets/mode_door.dart';
import '../widgets/ui_art.dart';
import 'app_menu.dart';
import 'app_theme.dart';
import 'case_screen.dart';

/// The main page (APP-UX-017; owner, 2026-12-02: "3 big doors"): the
/// game's name, the menu, and a door for each mode, Detective, Cats and
/// Christmas, each in its own look. A door opens its mode's list. The page
/// itself wears the Detective look, the kit as it is: it is no mode's.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  /// The doors, top to bottom.
  static const List<Mode> doors = <Mode>[
    Mode.detective,
    Mode.cat,
    Mode.christmas,
  ];

  /// The room between two doors (owner, 2026-12-03, problem 63: "Bigger
  /// gap between Detective / Cat / Christmas modes buttons"; about double
  /// the 14 of before; APP-UX-017).
  static const double doorGap = 28;

  /// The heads on each door, by the name of their drawing: a few of the
  /// cast the mode's cases are told with, never a find (APP-UX-015).
  static const Map<Mode, List<String>> doorHeads = <Mode, List<String>>{
    Mode.detective: <String>[
      'people_heads/anna',
      'people_heads/ben',
      'people_heads/cora',
    ],
    Mode.cat: <String>[
      'cats_heads/woman_01',
      'cats_heads/man_03',
      'cats_heads/woman_06',
    ],
    Mode.christmas: <String>[
      'christmas_heads/santa',
      'christmas_heads/mrs_claus',
      'christmas_heads/dasher',
    ],
  };

  /// Goes through the door of [mode]: its list, its ticks, its look.
  static Future<void> open(BuildContext context, Mode mode) {
    Progress.setMode(mode);
    Sounds.play(effectOfMode(mode));
    return Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => ModeListScreen(mode: mode)));
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    // Said again when the language changes; drawn again when the art
    // arrives (the looks know which ornaments are drawn).
    listenable: Listenable.merge(<Listenable>[Progress.language, Art.loaded]),
    builder: (context, _) {
      final art = Art.loaded.value;
      return Theme(
        data: themeFor(lookFor(Mode.detective, art)),
        child: Builder(
          builder: (context) => PaperBackground(
            child: Scaffold(
              backgroundColor: Colors.transparent,
              appBar: PixelAppBar(
                look: ModeLook.of(context),
                title: Text(words.appTitle),
                actions: const <Widget>[AppMenu(story: Mode.detective)],
              ),
              body: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 15, 16, 19),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      for (final (int i, Mode mode)
                          in doors.indexed) ...<Widget>[
                        if (i > 0) const SizedBox(height: doorGap),
                        Expanded(
                          child: Theme(
                            data: themeFor(lookFor(mode, art)),
                            child: ModeDoor(
                              key: ValueKey<String>('door-${mode.name}'),
                              label: words.modeLabel(mode),
                              heads: doorHeads[mode]!,
                              onPressed: () => open(context, mode),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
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
      final look = lookFor(mode, Art.loaded.value);
      if (ModeLook.of(context) == look) return _tabs(context);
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
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: PixelAppBar(
            look: ModeLook.of(context),
            title: Text(words.modeLabel(mode)),
            actions: <Widget>[AppMenu(story: mode)],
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

/// The end of a row of a list: the drawn seal of a solved case, or an
/// arrow; without the art, the green tick and the chevron of before. 32
/// pixels: smaller, the seal's tick is lost (docs/Art.md 12.10).
Widget _rowEnd({required bool solved}) => solved
    ? UiIcon(
        UiArt.markSolved,
        fallback: Icons.check_circle,
        color: Colors.green,
        size: 32,
        semanticLabel: words.solvedMark,
      )
    : const UiIcon(UiArt.next, fallback: Icons.chevron_right, size: 20);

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
/// (else the first level); never Tutorial by default. Index 0 is the
/// Tutorial tab, then [tiers] in order.
int openingTab(Mode mode, List<Tier> tiers) {
  final last = Progress.lastTab(mode);
  if (last == lessonsTab) return 0;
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
      return ListView.builder(
        itemCount: lessons.length,
        itemBuilder: (context, i) {
          final c = readHeader(lessons[i].text);
          return ListTile(
            key: ValueKey<String>(c.id),
            leading: _rowNumber(context, i + 1),
            title: Text(words.caseTitle(c.id, c.title)),
            subtitle: Text(
              lessonText(
                lessons[i].teaches,
                lessonCase(lessons[i], mode),
                mode,
              ),
            ),
            trailing: _rowEnd(solved: solved.contains(c.id)),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => CaseScreen.lesson(lessons: lessons, index: i),
              ),
            ),
          );
        },
      );
    },
  );
}

/// One level's cases, ticked as solved in [mode].
class _PackList extends StatelessWidget {
  const _PackList({required this.pack, required this.mode});

  final List<String> pack;
  final Mode mode;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Set<String>>(
    valueListenable: Progress.solved,
    builder: (context, _, _) {
      final solved = Progress.solvedIn(mode);
      return ListView.builder(
        itemCount: pack.length,
        itemBuilder: (context, i) {
          // Only the header is read here; the case is checked when opened.
          final c = readHeader(pack[i]);
          final size = c.sizes
              .map(((int, int) g) => '${g.$1}x${g.$2}')
              .join(' + ');
          return ListTile(
            leading: _rowNumber(context, i + 1),
            title: Text(words.caseTitle(c.id, c.title)),
            subtitle: Text(words.packLine(c.setting, size, c.people, mode)),
            trailing: _rowEnd(solved: solved.contains(c.id)),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => CaseScreen(pack: pack, index: i),
              ),
            ),
          );
        },
      );
    },
  );
}
