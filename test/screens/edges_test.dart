// The screens at their edges (audit of 2026-11-25): wide and short
// viewports, a board that is finished, a random case that cannot be made,
// starting the app with and without storage, and the parts of a case the
// first three play-throughs never show.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart' as app;
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/screens/loading_cover.dart';
import 'package:ruby/screens/person_card.dart' show nbsp, unbroken;
import 'package:ruby/screens/solved_card.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/random_case.dart';
import 'package:ruby/services/ready_cases.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_life.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/doors.dart';
import '../support/sentences.dart';

void main() {
  setUp(() => Progress.init(MemoryStore()));

  void screen(WidgetTester tester, Size logical) {
    tester.view.physicalSize = logical * 2;
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
  }

  Future<void> tapCell(WidgetTester tester, CaseDef c, int cell) async {
    final x = c.cells[cell];
    final box = tester.getRect(find.byKey(ValueKey<String>('grid-${x.grid}')));
    final g = GridGeometry(c.grids[x.grid], box.size);
    await tester.tapAt(box.topLeft + g.rectOf(x.row, x.col).center);
    await tester.pumpAndSettle();
  }

  Future<CaseDef> open(
    WidgetTester tester,
    String tier,
    bool Function(CaseDef c) want, {
    Size size = const Size(360, 780),
  }) async {
    screen(tester, size);
    final pack = casePacks[tier]!;
    final index = pack.indexWhere((String t) => want(parseCase(t)));
    expect(index, isNonNegative, reason: 'no such $tier case');
    await tester.pumpWidget(
      MaterialApp(
        home: CaseScreen(pack: pack, index: index),
      ),
    );
    return parseCase(pack[index]);
  }

  Future<void> solve(WidgetTester tester, CaseDef c) async {
    for (var p = 0; p < c.people.length; p++) {
      await tester.ensureVisible(
        find.byKey(ValueKey<String>('person-${c.people[p].id}')),
      );
      await tester.pumpAndSettle();
      // On the token, not the middle of the card: a key word of a statement
      // there is a link to the glossary, and where it falls depends on the
      // case.
      await tester.tapAt(
        tester.getTopLeft(
              find.byKey(ValueKey<String>('person-${c.people[p].id}')),
            ) +
            const Offset(30, 30),
      );
      await tester.pumpAndSettle();
      await tapCell(tester, c, c.solution![p]);
    }
  }

  for (final size in const <Size>[
    Size(780, 360), // a phone on its side
    Size(700, 760), // a short, wide window
    Size(320, 568), // a small phone
    Size(1024, 768), // a tablet on its side
  ]) {
    testWidgets('nothing overflows at ${size.width.round()} by '
        '${size.height.round()}, and every square can be tapped', (
      tester,
    ) async {
      for (final (tier, want) in <(String, bool Function(CaseDef))>[
        ('tutorial', (CaseDef c) => true),
        ('hard', (CaseDef c) => c.grids.length == 2),
        ('expert', (CaseDef c) => c.grids.first.rows == 9),
      ]) {
        final c = await open(tester, tier, want, size: size);
        expect(tester.takeException(), isNull, reason: '$tier $size');
        // The whole grid is on screen: its last row is inside the window.
        for (var g = 0; g < c.grids.length; g++) {
          final box = tester.getRect(find.byKey(ValueKey<String>('grid-$g')));
          expect(box.bottom, lessThanOrEqualTo(size.height), reason: tier);
          expect(box.right, lessThanOrEqualTo(size.width), reason: tier);
          expect(box.height, greaterThan(60), reason: tier);
        }
        // The victim goes on the last square of the solution.
        final last = c.solution!.last;
        await tester.tap(
          find.byKey(ValueKey<String>('person-${c.people.last.id}')),
          warnIfMissed: false,
        );
        await tester.pumpAndSettle();
        await tapCell(tester, c, last);
        expect(tester.takeException(), isNull, reason: '$tier $size');
        await tester.pumpWidget(const SizedBox());
      }
    });
  }

  testWidgets('a solved board no longer changes, and the hint says so', (
    tester,
  ) async {
    final c = await open(tester, 'tutorial', (CaseDef c) => true);
    await solve(tester, c);
    expect(find.byType(SolvedCard), findsOneWidget);
    final empty = c.cells.indexWhere(
      (Cell x) => c.canOccupy(x.index) && !c.solution!.contains(x.index),
    );
    await tapCell(tester, c, empty);
    await tapCell(tester, c, c.solution!.first);
    expect(find.byType(SolvedCard), findsOneWidget);
    await tester.tap(find.byTooltip('Hint'));
    await tester.pumpAndSettle();
    expect(find.text(noticeSolved), findsOneWidget);
  });

  testWidgets('everyone placed but wrong: a notice, no solved card', (
    tester,
  ) async {
    final c = await open(tester, 'tutorial', (CaseDef c) => true);
    // Two suspects on each other\'s squares.
    final pos = List<int>.of(c.solution!);
    final swap = pos[0];
    pos[0] = pos[1];
    pos[1] = swap;
    for (var p = 0; p < c.people.length; p++) {
      // Chosen by their card: after a wrong placement the game does not
      // move on to the next person by itself (APP-GAM-015).
      final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
      await tester.ensureVisible(card);
      await tester.pumpAndSettle();
      await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
      await tester.pumpAndSettle();
      await tapCell(tester, c, pos[p]);
    }
    expect(find.text(noticeMisfit), findsOneWidget);
    expect(find.byType(SolvedCard), findsNothing);
    expect(Progress.solved.value, isEmpty);
  });

  testWidgets('APP-UX-012 "Next case" is one button across the solved card '
      'and opens the next one; there is no "Back to the list", the back '
      'arrow leaves', (tester) async {
    screen(tester, const Size(360, 780));
    final pack = casePacks['tutorial']!.take(2).toList();
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => CaseScreen(pack: pack, index: 0),
              ),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    final first = parseCase(pack[0]);
    final second = parseCase(pack[1]);
    await solve(tester, first);
    // The width of the card, less its frame (owner, 2026-12-01, problem 31).
    final next = find.byKey(const ValueKey<String>('solved-next'));
    expect(tester.getSize(next).width, greaterThan(360 - 24 - 2 * 20 - 1));
    expect(find.text('Back to the list'), findsNothing);
    await tester.tap(find.text('Next case'));
    await tester.pumpAndSettle();
    // The title shows under the bar only on a tap since the owner's "Only
    // on tap" (2026-12-04, `showTitleOnOpen` false).
    {
      final top = tester.getRect(
        find.byKey(const ValueKey<String>('case-bar-top')),
      );
      await tester.tapAt(Offset(top.center.dx, top.top + 2));
      await tester.pump();
    }
    // The second case's number and level (APP-UX-022 since 2026-12-05).
    expect(find.text(words.caseLine(2, Tier.tutorial)), findsOneWidget);
    expect(second.id, endsWith('-002'));
    await solve(tester, second);
    // The last case of a pack has nowhere to go on to.
    expect(find.text('Next case'), findsNothing);
    expect(find.text('Back to the list'), findsNothing);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('open'), findsOneWidget);
  });

  testWidgets('rules, general clues, traits, doors and two-grid squares '
      'are all shown', (tester) async {
    final liar = await open(tester, 'expert', (CaseDef c) => c.liar);
    expect(liar.liar, isTrue);
    // A plain sentence behind the lightbulb, no "Rule:" (APP-UX-027).
    expect(find.textContaining('Exactly one statement'), findsOneWidget);
    expect(find.textContaining('Rule:'), findsNothing);
    await tester.pumpWidget(const SizedBox());

    final general = await open(
      tester,
      'hard',
      (CaseDef c) =>
          c.clues.any((Clue x) => x.subject == null) &&
          c.people.any((Person p) => p.traits.isNotEmpty),
    );
    final clue = general.clues.firstWhere((Clue x) => x.subject == null);
    expect(
      findSentence(describeClue(general, clue).replaceAll('**', '')),
      findsOneWidget,
    );
    final withTrait = general.people.firstWhere(
      (Person p) => p.traits.isNotEmpty,
    );
    expect(
      find.textContaining('${withTrait.name} (${withTrait.traits.first}'),
      findsOneWidget,
    );
    await tester.pumpWidget(const SizedBox());

    final doors = await open(
      tester,
      'normal',
      (CaseDef c) => c.openings.isNotEmpty,
    );
    expect(doors.openings, isNotEmpty);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());

    final two = await open(tester, 'hard', (CaseDef c) => c.grids.length == 2);
    await tapCell(tester, two, two.solution![0]);
    expect(
      find.textContaining(
        '${two.people[0].name}$nbsp$nbsp·  ${unbroken(words.square(two, two.solution![0]))}',
      ),
      findsOneWidget,
    );
  });

  testWidgets('a random case that cannot be made frees the button and '
      'says so', (tester) async {
    final normal = RandomCases.inBackground;
    addTearDown(() => RandomCases.inBackground = normal);
    var calls = 0;
    RandomCases.inBackground = (Tier tier) async {
      calls++;
      throw StateError('no case');
    };
    await tester.pumpWidget(const app.DetectiveSudokuApp());
    await tester.pumpAndSettle();
    await openDoor(tester, Mode.detective);
    // The lessons are the first tab; the cases start on the second.
    await tester.tap(find.text('Very easy'));
    await tester.pumpAndSettle();
    final button = find.byKey(const ValueKey<String>('random-tutorial'));
    await tester.scrollUntilVisible(
      button,
      3000,
      scrollable: find.descendant(
        of: find.byType(ListView),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(find.text(noticeNoRandomCase), findsOneWidget);
    expect(find.byType(CaseGrid), findsNothing);
    expect(find.text('Generate a random case'), findsOneWidget);
    // The button works again.
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(calls, 2);
  });

  testWidgets('GEN-037 the real background maker returns a sound case', (
    tester,
  ) async {
    final text = await tester.runAsync(
      () => RandomCases.inBackground(Tier.tutorial),
    );
    final c = parseCase(text!);
    expect(isRandomId(c.id), isTrue);
    expect(c.solution, isNotNull);
  });

  testWidgets('GEN-037 a seed that takes too long is given up for the next, '
      'and the wait ends', (tester) async {
    // Only "Very hard" has a limit in the game: half a minute a seed.
    expect(RandomCases.seedLimit(Tier.huge), const Duration(seconds: 30));
    for (final tier in Tier.values) {
      if (tier != Tier.huge) expect(RandomCases.seedLimit(tier), isNull);
    }
    final normal = RandomCases.seedLimit;
    addTearDown(() => RandomCases.seedLimit = normal);
    // A generous limit: the first seed is in time and its case comes back.
    RandomCases.seedLimit = (Tier tier) => const Duration(minutes: 5);
    final text = await tester.runAsync(
      () => RandomCases.inBackground(Tier.tutorial),
    );
    expect(isRandomId(parseCase(text!).id), isTrue);
    // No time at all: every seed is given up, one after the other, and
    // the wait ends with an error instead of going on for ever.
    RandomCases.seedLimit = (Tier tier) => Duration.zero;
    final error = await tester.runAsync(() async {
      try {
        await RandomCases.inBackground(Tier.tutorial);
        return null;
      } on StateError catch (e) {
        return e.message;
      }
    });
    expect(error, startsWith('no tutorial case in 40 seeds from '));
    // Giving up by hand ends it at once, whatever the limit.
    RandomCases.seedLimit = (Tier tier) => const Duration(minutes: 5);
    final given = await tester.runAsync(() async {
      final wait = RandomCases.inBackground(Tier.expert);
      await Future<void>.delayed(Duration.zero);
      RandomCases.cancel();
      try {
        await wait;
        return null;
      } on StateError catch (e) {
        return e.message;
      }
    });
    expect(given, RandomCases.givenUp);
  });

  testWidgets('APP-UX-017 the app starts from what the device has saved', (
    tester,
  ) async {
    final first = readHeader(casePacks['tutorial']!.first);
    SharedPreferences.setMockInitialValues(<String, Object>{
      'solved': first.id,
      'mode': 'cat',
    });
    await app.main();
    // The app lets the boards live (`main`); the doors' scenes would then
    // never settle (2026-12-14): still here, as in every other test.
    BoardLife.allowed.value = false;
    // The app makes cases ahead (APP-GAM-018); not here, where no
    // second isolate runs: test/services/ready_cases_test.dart.
    ReadyCases.reset();
    // The art does not finish loading in a test's clock: the first frame
    // and the doors wait for it, four seconds at most (APP-UX-021).
    expect(Art.loading.value, isTrue);
    await tester.pump(HomeScreen.artWait);
    // "Loading…" stands over the page until the art has loaded, at most
    // LoadingCover.most (owner, 2026-12-13 evening).
    expect(find.byKey(const ValueKey<String>('loading')), findsOneWidget);
    await tester.pump(LoadingCover.most);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey<String>('loading')), findsNothing);
    // The main page, whatever mode was saved (APP-UX-017); the tick of
    // before, saved without a mode, names a Detective case: it is behind
    // the Detective door only (owner, 2026-12-03: "Drop the old ticks").
    // (By its doors: the test's 800x600 is landscape, where the title is
    // written along the side bar only when it fits, and in the test's
    // font it does not; APP-UX-033.)
    expect(
      find.byKey(const ValueKey<String>('door-detective')),
      findsOneWidget,
    );
    expect(Progress.mode.value, Mode.detective);
    for (final mode in <Mode>[Mode.cat, Mode.detective]) {
      await openDoor(tester, mode);
      await tester.tap(find.text('Very easy'));
      await tester.pumpAndSettle();
      expect(
        Progress.solved.value,
        mode == Mode.detective ? <String>{first.id} : isEmpty,
      );
      // Since 2026-12-02 the Cats door has cases of its own (GEN-061): the
      // old tick names a Detective case, so only that list shows it.
      expect(
        find.byIcon(Icons.check_circle),
        mode == Mode.detective ? findsOneWidget : findsNothing,
      );
      await tester.pageBack();
      await tester.pumpAndSettle();
    }

    // What is done now is written back to the device, in its mode.
    final store = await app.openStore();
    expect(store, isA<PrefsStore>());
    Progress.markSolved('tutorial-002');
    await tester.pump();
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('solved.detective'), contains('tutorial-002'));
    expect(prefs.getString('solved.cat'), isNot(contains('tutorial-002')));
  });

  test(
    'with no storage the game starts and keeps progress in memory',
    () async {
      final store = await app.openStore(
        open: () => Future<KeyValueStore>.error(StateError('no plugin')),
      );
      expect(store, isA<MemoryStore>());
    },
  );

  test(
    'GEN-037 a tier that yields nothing is an error, not an endless wait',
    () {
      expect(
        () => RandomCases.make(Tier.easy, 5, tries: 0),
        throwsA(
          isA<StateError>().having(
            (StateError e) => e.message,
            'message',
            'no easy case in 0 seeds from 5',
          ),
        ),
      );
    },
  );

  test('a store that fails to save does not stop the game', () async {
    Progress.init(_BrokenStore());
    Progress.markSolved('easy-001');
    Progress.setMode(Mode.cat);
    Progress.setExtrasShown('easy-001', <int>[1]);
    await Future<void>.delayed(Duration.zero);
    expect(Progress.mode.value, Mode.cat);
    expect(Progress.solved.value, isEmpty);
    Progress.setMode(Mode.detective);
    expect(Progress.solved.value, <String>{'easy-001'});
  });

  test('saved numbers that make no sense are read as nothing opened', () {
    final store = MemoryStore()..write('extras.easy-001', '-1,x,99,');
    Progress.init(store);
    expect(Progress.extrasShown('easy-001', 5), <int>[0, 0, 99, 0, 0]);
  });

  test('the grid knows its own size', () {
    final c = parseCase(casePacks['tutorial']!.first);
    final g = GridGeometry(c.grids.first, const Size(460, 460));
    expect(g.size.width, closeTo(460, 0.01));
    expect(g.cellAt(const Offset(1, 1)), -1);
    expect(g.cellAt(g.rectOf(0, 0).center), c.grids.first.cellAt[0][0]);
    expect(g.cellAt(const Offset(4000, 4000)), -1);
  });
}

class _BrokenStore implements KeyValueStore {
  @override
  String? read(String key) => null;

  @override
  Future<void> write(String key, String value) =>
      Future<void>.error(StateError('disk full'));

  @override
  Future<void> remove(String key) =>
      Future<void>.error(StateError('disk full'));
}
