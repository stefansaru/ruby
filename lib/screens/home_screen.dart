import 'package:flutter/material.dart';

import '../data/cases.dart';
import '../engine/case_text.dart';
import '../engine/lesson.dart';
import '../engine/tier.dart';
import '../engine/wording.dart';
import '../lessons/telling.dart';
import '../services/progress.dart';
import '../services/random_case.dart';
import '../services/ready_cases.dart';
import '../services/sounds.dart';
import '../theme/mode_look.dart';
import '../widgets/ui_art.dart';
import 'app_menu.dart';
import 'case_screen.dart';

/// The packs, easiest first, and the cases inside each.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  /// The tiers that have a pack, easiest first.
  final List<Tier> tiers = <Tier>[
    for (final tier in Tier.values)
      if (casePacks.containsKey(tier.name)) tier,
  ];

  /// The levels of the Christmas pack, easiest first.
  final List<Tier> christmasTiers = <Tier>[
    for (final tier in Tier.values)
      if (christmasPacks[tier.name]?.isNotEmpty ?? false) tier,
  ];

  /// The tier a random case is being made for.
  Tier? making;

  Future<void> _makeRandom(Tier tier, {required bool christmas}) async {
    if (making != null) return;
    Sounds.play(Sfx.randomStart);
    // Made ahead while the player played (APP-GAM-018): opened at once,
    // without the line that says a case is being made.
    var text = ReadyCases.take(tier, christmas: christmas);
    var given = false;
    if (text == null) {
      setState(() => making = tier);
      try {
        text = await ReadyCases.make(tier, christmas: christmas);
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
          random: (tier: tier, christmas: christmas),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    // Everything on this screen is said again when the language changes.
    listenable: Listenable.merge(<Listenable>[
      Progress.mode,
      Progress.language,
    ]),
    // Christmas mode has a pack of its own, with fewer levels: the tabs
    // are built anew when the mode changes between it and the others.
    builder: (context, _) => Progress.mode.value == Mode.christmas
        ? _tabs(
            key: const ValueKey<String>('christmas-tabs'),
            title: christmasTitleBar,
            tiers: christmasTiers,
            packs: christmasPacks,
            christmas: true,
          )
        : _tabs(
            key: const ValueKey<String>('tier-tabs'),
            title: words.appTitle,
            tiers: tiers,
            packs: casePacks,
            christmas: false,
          ),
  );

  Widget _tabs({
    required Key key,
    required String title,
    required List<Tier> tiers,
    required Map<String, List<String>> packs,
    required bool christmas,
  }) => DefaultTabController(
    key: key,
    length: tiers.length + 1,
    // The lessons come first. Someone who has done them all starts on
    // the easiest cases instead.
    initialIndex: _lessonsDone(christmas) ? 1 : 0,
    // On paper, under the wooden bar and its tabs (APP-UX-012).
    child: PaperBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: PixelAppBar(
          look: ModeLook.of(context),
          title: Text(title),
          actions: const <Widget>[AppMenu()],
          bottom: PixelTabBar(
            labels: <String>[
              lessonsLabel,
              for (final tier in tiers) tierLabel(tier),
            ],
          ),
        ),
        body: TabBarView(
          children: <Widget>[
            _LessonList(
              lessons: lessonsFor(
                christmas ? Mode.christmas : Progress.mode.value,
              ),
              mode: christmas ? Mode.christmas : Progress.mode.value,
            ),
            for (final tier in tiers) _PackList(pack: packs[tier.name]!),
          ],
        ),
        // Always on screen, under every list (owner, 2026-12-01): it makes a
        // case of the tab on show; on the Tutorial tab, a very easy one.
        bottomNavigationBar: Builder(
          builder: (context) {
            final tabs = DefaultTabController.of(context);
            return ListenableBuilder(
              listenable: tabs,
              builder: (context, _) => _randomBar(
                tabs.index == 0 ? Tier.tutorial : tiers[tabs.index - 1],
                christmas: christmas,
              ),
            );
          },
        ),
      ),
    ),
  );

  Widget _randomBar(Tier tier, {required bool christmas}) {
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
                  onPressed: busy
                      ? null
                      : () => _makeRandom(tier, christmas: christmas),
                  leading: busy
                      ? SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: onWood ? UiArt.cream : null,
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

bool _lessonsDone(bool christmas) {
  final solved = Progress.solved.value;
  return lessonsFor(christmas ? Mode.christmas : Mode.detective)
      .every((Lesson l) => solved.contains(readHeader(l.text).id));
}

/// The Tutorial tab: the lessons of the chosen story, in order.
class _LessonList extends StatelessWidget {
  const _LessonList({required this.lessons, required this.mode});

  final List<Lesson> lessons;

  /// The story the list is told in: a lesson's line follows it.
  final Mode mode;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Set<String>>(
    valueListenable: Progress.solved,
    builder: (context, solved, _) => ListView.builder(
      itemCount: lessons.length,
      itemBuilder: (context, i) {
        final c = readHeader(lessons[i].text);
        return ListTile(
          key: ValueKey<String>(c.id),
          leading: _rowNumber(context, i + 1),
          title: Text(words.caseTitle(c.id, c.title)),
          subtitle: Text(
            lessonText(lessons[i].teaches, lessonCase(lessons[i], mode), mode),
          ),
          trailing: _rowEnd(solved: solved.contains(c.id)),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => CaseScreen.lesson(lessons: lessons, index: i),
            ),
          ),
        );
      },
    ),
  );
}

class _PackList extends StatelessWidget {
  const _PackList({required this.pack});

  final List<String> pack;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Set<String>>(
    valueListenable: Progress.solved,
    builder: (context, solved, _) => ListView.builder(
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
          subtitle: Text(
            words.packLine(c.setting, size, c.people, Progress.mode.value),
          ),
          trailing: _rowEnd(solved: solved.contains(c.id)),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => CaseScreen(pack: pack, index: i),
            ),
          ),
        );
      },
    ),
  );
}
