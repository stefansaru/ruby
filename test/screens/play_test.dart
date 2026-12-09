import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/person_card.dart' show nbsp;
import 'package:ruby/screens/solved_card.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/random_case.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/term_picture.dart';

import '../support/doors.dart';
import '../support/sentences.dart';

String plain(String s) => s.replaceAll('**', '');

void main() {
  setUp(() => Progress.init(MemoryStore()));

  void tallPhone(WidgetTester tester) {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
  }

  /// Taps the square of [cell] on the grid that holds it.
  Future<void> tapCell(WidgetTester tester, CaseDef c, int cell) async {
    final x = c.cells[cell];
    final finder = find.byKey(ValueKey<String>('grid-${x.grid}'));
    final box = tester.getRect(finder);
    final g = GridGeometry(c.grids[x.grid], box.size);
    await tester.tapAt(box.topLeft + g.rectOf(x.row, x.col).center);
    await tester.pumpAndSettle();
  }

  Finder card(String id) => find.byKey(ValueKey<String>('person-$id'));

  Future<void> tapPerson(WidgetTester tester, String id) async {
    await tester.ensureVisible(card(id));
    await tester.pumpAndSettle();
    // On the token, not the middle of the card: a key word of a statement
    // there is a link to the glossary.
    await tester.tapAt(tester.getTopLeft(card(id)) + const Offset(30, 30));
    await tester.pumpAndSettle();
  }

  Finder inCard(String id, IconData icon) =>
      find.descendant(of: card(id), matching: find.byIcon(icon));

  Future<CaseDef> open(
    WidgetTester tester,
    String tier, [
    int index = 0,
  ]) async {
    tallPhone(tester);
    final pack = casePacks[tier]!;
    await tester.pumpWidget(
      MaterialApp(
        home: CaseScreen(pack: pack, index: index),
      ),
    );
    return parseCase(pack[index]);
  }

  testWidgets('the app opens on the packs and into a case', (tester) async {
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    await openDoor(tester, Progress.mode.value);
    // The lessons are the first tab; the cases start on the second.
    await tester.tap(find.text('Very easy'));
    await tester.pumpAndSettle();
    expect(find.text(words.modeLabel(Mode.detective)), findsOneWidget);
    expect(find.text('Tutorial'), findsOneWidget);
    expect(find.text('Very easy'), findsOneWidget);
    expect(find.text('Expert'), findsOneWidget);
    final first = parseCase(casePacks['tutorial']!.first);
    await tester.tap(find.byKey(ValueKey<String>(first.id)));
    await tester.pumpAndSettle();
    expect(find.byType(CaseGrid), findsOneWidget);
    // The silent piece's card: a thing is lost (GEN-059; stolen until
    // 2026-12-07, owner, problems 109 and 110).
    expect(find.textContaining('The lost ruby'), findsOneWidget);
  });

  testWidgets('APP-UX-025 a solved case shows its find in the list, the '
      'green tick only while the art is not loaded; an unsolved one nothing '
      'at its end', (tester) async {
    final first = parseCase(casePacks['tutorial']!.first);
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    await openDoor(tester, Progress.mode.value);
    // The lessons are the first tab; the cases start on the second.
    await tester.tap(find.text('Very easy'));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.check_circle), findsNothing);
    expect(find.byIcon(Icons.chevron_right), findsNothing);
    final row = tester.widget<ListTile>(find.byKey(ValueKey<String>(first.id)));
    expect(row.trailing, isNull);
    Progress.markSolved(first.id);
    await tester.pump();
    final tick = tester.widget<Icon>(find.byIcon(Icons.check_circle));
    expect(tick.color, Colors.green);
    expect(tick.semanticLabel, 'Solved');
  });

  testWidgets('APP-UX-017 the menu switches to letters and back, and is '
      'the same in a case; the Cats door tells the cases as cats', (
    tester,
  ) async {
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    await openDoor(tester, Mode.cat);
    // The lessons are the first tab; the cases start on the second.
    await tester.tap(find.text('Very easy'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    // "How to play" left the menu on 2026-12-01: the lessons teach it.
    expect(find.text('How to play'), findsNothing);
    expect(find.text('Glossary'), findsOneWidget);
    expect(Progress.heads.value, isTrue);
    await tester.tap(find.text('Letters'));
    await tester.pumpAndSettle();
    expect(Progress.heads.value, isFalse);

    expect(Progress.mode.value, Mode.cat);
    // The Cats door has its own cases since 2026-12-02 (GEN-061).
    final first = parseCase(catPacks['tutorial']!.first);
    await tester.tap(find.byKey(ValueKey<String>(first.id)));
    await tester.pumpAndSettle();
    expect(find.textContaining('The hidden mouse'), findsOneWidget);
    expect(find.textContaining('murderer'), findsNothing);
    // The same menu inside the case: heads again, and on to the glossary.
    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Heads'));
    await tester.pumpAndSettle();
    expect(Progress.heads.value, isTrue);
    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Glossary'));
    await tester.pumpAndSettle();
    expect(find.byType(GlossaryScreen), findsOneWidget);
  });

  testWidgets("APP-GAM-008 the random case button is under every level's "
      'list and not under the Tutorial tab (owner, 2026-12-03)', (
    WidgetTester tester,
  ) async {
    tallPhone(tester);
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    await openDoor(tester, Progress.mode.value);
    // Not on the Tutorial tab: "tutorial should not have a Generate random
    // case". (The list opens on Easy since 2026-12-03, APP-UX-017.)
    await tester.ensureVisible(find.text('Tutorial'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tutorial'));
    await tester.pumpAndSettle();
    expect(find.text('The First Case'), findsOneWidget);
    expect(find.byKey(const ValueKey<String>('random-tutorial')), findsNothing);
    expect(find.text(randomLabel), findsNothing);
    for (final (label, tier) in <(String, String)>[
      ('Very easy', 'tutorial'),
      ('Easy', 'easy'),
      ('Normal', 'normal'),
      ('Hard', 'hard'),
    ]) {
      // The tabs scroll sideways on a narrow phone.
      await tester.ensureVisible(find.text(label));
      await tester.pumpAndSettle();
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
      final button = find.byKey(ValueKey<String>('random-$tier'));
      expect(button, findsOne, reason: label);
      // Pinned: on screen without scrolling the hundred cases above it.
      expect(
        tester.getRect(button).bottom,
        lessThanOrEqualTo(
          tester.view.physicalSize.height / tester.view.devicePixelRatio,
        ),
        reason: label,
      );
    }
  });

  testWidgets('GEN-042 Christmas mode has its own cases and its own story', (
    tester,
  ) async {
    tallPhone(tester);
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    await openDoor(tester, Mode.christmas);
    expect(Progress.mode.value, Mode.christmas);
    // The Christmas pack in place of the tier packs, with its six levels:
    // "Very hard" too since the cast is twelve (the evening of 2026-12-01).
    expect(find.text(words.modeLabel(Mode.christmas)), findsOneWidget);
    for (final level in <String>[
      'Tutorial',
      'Very easy',
      'Easy',
      'Normal',
      'Hard',
      'Expert',
      'Very hard',
    ]) {
      expect(find.text(level), findsOneWidget);
    }
    await tester.tap(find.text('Very easy'));
    await tester.pumpAndSettle();

    final c = parseCase(christmasPackCases.first);
    await tester.tap(find.byKey(ValueKey<String>(c.id)));
    await tester.pumpAndSettle();
    final lost = lostName(c.lost!);
    expect(find.textContaining('The lost $lost'), findsOneWidget);
    for (var p = 0; p < c.people.length; p++) {
      await tapPerson(tester, c.people[p].id);
      await tapCell(tester, c, c.solution![p]);
    }
    expect(find.byType(SolvedCard), findsOneWidget);
    expect(find.textContaining('found the $lost '), findsOneWidget);
    expect(find.textContaining('murderer'), findsNothing);
    expect(find.textContaining('victim'), findsNothing);
    expect(Progress.solved.value, contains(c.id));
  });

  testWidgets('APP-UX-017 GEN-042 the mode is a door, not a setting, and a '
      'tier case is never told as Christmas', (tester) async {
    final store = MemoryStore();
    Progress.init(store);
    Progress.setMode(Mode.christmas);
    await tester.pump();
    Progress.init(store);
    expect(Progress.mode.value, Mode.detective);
    Progress.setMode(Mode.christmas);
    // A tier case opened while Christmas is chosen is a detective case.
    await open(tester, 'tutorial');
    await tester.pumpAndSettle();
    // The detective's ruby and its people (a lost ruby since 2026-12-07),
    // never a Christmas character.
    expect(find.textContaining('The lost ruby'), findsOneWidget);
    expect(find.textContaining('Exactly one person'), findsWidgets);
    expect(find.textContaining('character'), findsNothing);
  });

  testWidgets('GEN-042 a level of the Christmas pack makes a random '
      'Christmas case', (tester) async {
    final normal = RandomCases.christmasInBackground;
    addTearDown(() => RandomCases.christmasInBackground = normal);
    RandomCases.christmasInBackground = (tier) async =>
        RandomCases.make(tier, 7, christmas: true);
    Progress.setMode(Mode.christmas);
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    await openDoor(tester, Progress.mode.value);
    // The lessons are the first tab; the cases start on the second.
    await tester.tap(find.text('Very easy'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Easy'));
    await tester.pumpAndSettle();
    final button = find.byKey(const ValueKey<String>('random-easy'));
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
    expect(find.byType(CaseGrid), findsOneWidget);
    expect(find.textContaining('The lost'), findsOneWidget);
  });

  testWidgets('GEN-043 a case in its turn is about a wallet, and about a '
      'kitten for the cats', (tester) async {
    tallPhone(tester);
    final pack = casePacks['tutorial']!;
    final c = parseCase(pack[1]);
    expect(findOf(c).key, 'wallet');
    await tester.pumpWidget(
      MaterialApp(home: CaseScreen(pack: pack, index: 1)),
    );
    expect(find.textContaining('The lost wallet'), findsOneWidget);
    // The title shows under the bar only on a tap since the owner's "Only
    // on tap" (2026-12-04, `showTitleOnOpen` false).
    {
      final top = tester.getRect(
        find.byKey(const ValueKey<String>('case-bar-top')),
      );
      await tester.tapAt(Offset(top.center.dx, top.top + 2));
      await tester.pump();
    }
    // Its piece; the bar's line says its number and level, no title since
    // 2026-12-05 (owner; APP-UX-025).
    expect(find.textContaining('Wallet'), findsOneWidget);
    expect(find.text('Case 2 · Very easy'), findsOneWidget);
    expect(find.textContaining(c.people[c.silent].name), findsNothing);
    for (var p = 0; p < c.people.length; p++) {
      await tapPerson(tester, c.people[p].id);
      await tapCell(tester, c, c.solution![p]);
    }
    expect(find.byType(SolvedCard), findsOneWidget);
    expect(find.textContaining('found the wallet '), findsOneWidget);
    expect(find.textContaining('murderer'), findsNothing);

    Progress.setMode(Mode.cat);
    await tester.pumpWidget(
      MaterialApp(
        home: CaseScreen(
          key: const ValueKey<String>('cat'),
          pack: pack,
          index: 1,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('The lost kitten'), findsOneWidget);
    expect(find.textContaining('wallet'), findsNothing);
  });

  testWidgets('APP-GAM-015 someone on a wrong square is told so on their '
      'card in one line, which is not dimmed', (tester) async {
    // Owner, 2026-12-01. The first easy case in which the first person has
    // a wrong square that every statement of theirs allows, and one that a
    // statement rules out.
    final pack = casePacks['easy']!;
    int? fits;
    int? breaks;
    var index = -1;
    late CaseDef c;
    for (var i = 0; i < pack.length && (fits == null || breaks == null); i++) {
      c = parseCase(pack[i]);
      index = i;
      fits = null;
      breaks = null;
      for (final cell in c.cells) {
        final x = cell.index;
        if (!c.canOccupy(x) || x == c.solution![0]) continue;
        final s = CaseSession(c)..place(0, x);
        if (s.fitsButMisplaced(0)) {
          fits ??= x;
        } else {
          breaks ??= x;
        }
      }
    }
    expect(fits, isNotNull);
    expect(breaks, isNotNull);
    tallPhone(tester);
    await tester.pumpWidget(
      MaterialApp(
        home: CaseScreen(pack: pack, index: index),
      ),
    );
    final id = c.people[0].id;
    final line = find.byKey(ValueKey<String>('misplaced-$id'));
    double opacity() => tester
        .widget<Opacity>(
          find.ancestor(of: card(id), matching: find.byType(Opacity)).first,
        )
        .opacity;
    expect(line, findsNothing);

    // A square a statement rules out: "Wrong square: " and the reason the
    // hint would give first (owner, 2026-12-02; APP-GAM-015).
    await tapPerson(tester, id);
    await tapCell(tester, c, breaks!);
    expect(line, findsOneWidget);
    final broken = (CaseSession(c)..place(0, breaks)).pos;
    final told = noticeWrongSquare(c, broken, 0);
    expect(told, startsWith('Wrong square'));
    expect(
      find.descendant(of: line, matching: find.text(told)),
      findsOneWidget,
    );
    expect(opacity(), 1);
    // Somebody else is chosen: the card still does not step back.
    await tapPerson(tester, c.people[1].id);
    expect(opacity(), 1);
    expect(line, findsOneWidget);

    // A square every statement allows: the same one line, never the
    // long "Place on a different square" any more.
    await tapPerson(tester, id);
    await tapCell(tester, c, fits!);
    final fitting = (CaseSession(c)..place(0, fits)).pos;
    expect(
      find.descendant(
        of: line,
        matching: find.text(noticeWrongSquare(c, fitting, 0)),
      ),
      findsOneWidget,
    );
    expect(find.textContaining('Place on a different'), findsNothing);
    await tapPerson(tester, c.people[1].id);
    expect(opacity(), 1);

    // The right square: the line is gone and the card steps back.
    await tapPerson(tester, id);
    await tapCell(tester, c, c.solution![0]);
    expect(line, findsNothing);
    await tapPerson(tester, c.people[1].id);
    expect(opacity(), lessThan(1));
    expect(find.textContaining('Wrong square'), findsNothing);
  });

  testWidgets('GEN-037 the button under a pack makes and opens a new case', (
    tester,
  ) async {
    final normal = RandomCases.inBackground;
    addTearDown(() => RandomCases.inBackground = normal);
    RandomCases.inBackground = (tier) async => RandomCases.make(tier, 7);
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    await openDoor(tester, Progress.mode.value);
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
    expect(find.byType(CaseGrid), findsOneWidget);
    expect(find.byTooltip('Hint'), findsOneWidget);
  });

  testWidgets('statements are a checklist: tick, cross, one more with +', (
    tester,
  ) async {
    // The first very easy case whose first person says where she was and
    // has one more statement to give. (Not "the first case": the packs
    // are made again now and then.)
    final index = casePacks['tutorial']!.indexWhere((String t) {
      final c = parseCase(t);
      return c.extras.any((Clue x) => x.subject == 0) &&
          c.clues.firstWhere((Clue x) => x.subject == 0) is Is;
    });
    final c = await open(tester, 'tutorial', index);
    final answer = c.solution!;
    final anna = c.people[0];
    expect(inCard(anna.id, Icons.check_circle), findsNothing);
    expect(inCard(anna.id, Icons.cancel), findsNothing);

    // On the right square every statement of hers gets a tick.
    await tapCell(tester, c, answer[0]);
    expect(inCard(anna.id, Icons.check_circle), findsWidgets);
    expect(inCard(anna.id, Icons.cancel), findsNothing);
    expect(find.textContaining('${anna.name}$nbsp$nbsp·  '), findsOneWidget);

    // Tapping her on the grid lifts her, even with someone else selected.
    await tapPerson(tester, c.people[1].id);
    await tapCell(tester, c, answer[0]);
    expect(find.textContaining('${anna.name}$nbsp$nbsp·  '), findsNothing);
    expect(inCard(anna.id, Icons.check_circle), findsNothing);

    // On a square that breaks her first statement there is a red cross.
    final first = c.clues.firstWhere((Clue x) => x.subject == 0) as Is;
    final wrong = c.cells.indexWhere(
      (x) => c.canOccupy(x.index) && !first.test.test(c, x.index),
    );
    await tapPerson(tester, anna.id);
    await tapCell(tester, c, wrong);
    expect(inCard(anna.id, Icons.cancel), findsWidgets);

    // The + shows one more true statement of hers.
    final extra = c.extras.firstWhere((Clue x) => x.subject == 0);
    final sentence = find.descendant(
      of: card(anna.id),
      matching: findSentence(plain(describeClue(c, extra))),
    );
    expect(sentence, findsNothing);
    await tester.ensureVisible(card(anna.id));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: card(anna.id),
        matching: find.byTooltip('One more statement'),
      ),
    );
    await tester.pumpAndSettle();
    expect(sentence, findsOneWidget);
    expect(Progress.extrasShown(c.id, c.people.length)[0], 1);
  });

  testWidgets('a placed card is greyed and the next person is selected', (
    tester,
  ) async {
    final c = await open(tester, 'easy');
    double opacityOf(int p) => tester
        .widget<Opacity>(
          find.ancestor(
            of: card(c.people[p].id),
            matching: find.byType(Opacity),
          ),
        )
        .opacity;
    expect(opacityOf(0), 1);
    await tapCell(tester, c, c.solution![0]);
    expect(opacityOf(0), lessThan(1));
    expect(opacityOf(1), 1);
    // The second suspect is now the one a tap places.
    await tapCell(tester, c, c.solution![1]);
    expect(
      find.textContaining('${c.people[1].name}$nbsp$nbsp·  '),
      findsOneWidget,
    );
  });

  testWidgets('APP-GAM-006 a hint opens no page: it is told on the grid, '
      'in a bar above the cards, and Close puts it away', (tester) async {
    await open(tester, 'easy');
    await tester.tap(find.byTooltip('Hint'));
    await tester.pumpAndSettle();
    expect(find.byType(CaseScreen), findsOneWidget);
    final bar = find.byKey(const ValueKey<String>('hint-bar'));
    expect(bar, findsOneWidget);
    expect(find.textContaining(RegExp(r'^Step 1 of \d+$')), findsOneWidget);
    final grid = find.byKey(const ValueKey<String>('grid-0'));
    expect(tester.widget<CaseGrid>(grid).marks, isNotNull);
    await tester.tap(find.byKey(const ValueKey<String>('hint-close')));
    await tester.pumpAndSettle();
    expect(bar, findsNothing);
    expect(tester.widget<CaseGrid>(grid).marks, isNull);
  });

  for (final tier in <String>['tutorial', 'easy', 'hard']) {
    testWidgets('a $tier case can be played to "Case solved"', (tester) async {
      // The first hard case with two grids.
      final index = tier == 'hard'
          ? casePacks[tier]!.indexWhere(
              (String t) => parseCase(t).grids.length == 2,
            )
          : 0;
      final c = await open(tester, tier, index);
      expect(find.byType(SolvedCard), findsNothing);

      // A blocked square is refused with a message.
      final blocked = c.cells.indexWhere((x) => !c.canOccupy(x.index));
      if (blocked >= 0) {
        await tapCell(tester, c, blocked);
        expect(find.text('Nobody can stand there.'), findsOneWidget);
      }

      // Put the first person on a wrong square, then ask for a hint.
      final answer = c.solution!;
      await tapPerson(tester, c.people[0].id);
      await tapCell(tester, c, answer[1]);
      // The hint is about the wrong piece and ends by telling the player
      // to take it off; it places and lifts nothing.
      await tester.tap(find.byTooltip('Hint'));
      await tester.pumpAndSettle();
      final next = find.byKey(const ValueKey<String>('hint-next'));
      for (var i = 0; i < 40 && next.evaluate().isNotEmpty; i++) {
        await tester.tap(next);
        await tester.pumpAndSettle();
      }
      expect(
        find.textContaining('off this square and place', findRichText: true),
        findsOneWidget,
      );
      expect(
        find.textContaining('${c.people[0].name}$nbsp$nbsp·  '),
        findsOneWidget,
      );
      // Start again puts the hint away with everything else, at once:
      // no question (owner, 2026-12-02; APP-GAM-005).
      await tester.tap(find.byTooltip('Start again'));
      await tester.pumpAndSettle();
      expect(find.text('Clear the board?'), findsNothing);
      expect(find.byKey(const ValueKey<String>('hint-bar')), findsNothing);

      // On an empty board the hint walks to one green mark, and the
      // player taps it: nothing is placed for them.
      await tester.tap(find.byTooltip('Hint'));
      await tester.pumpAndSettle();
      for (var i = 0; i < 40 && next.evaluate().isNotEmpty; i++) {
        await tester.tap(next);
        await tester.pumpAndSettle();
      }
      expect(
        find.textContaining('One square is left for', findRichText: true),
        findsOneWidget,
      );
      expect(find.textContaining('$nbsp$nbsp·  '), findsNothing);
      await tester.tap(find.byKey(const ValueKey<String>('hint-close')));
      await tester.pumpAndSettle();

      for (var p = 0; p < c.people.length; p++) {
        await tapPerson(tester, c.people[p].id);
        await tapCell(tester, c, answer[p]);
      }
      expect(find.byType(SolvedCard), findsOneWidget);
      // What the case is about takes turns (GEN-043, GEN-059): a thing
      // somebody found (took until 2026-12-07).
      final about = findOf(c);
      expect(
        // "Cora found the ruby in the Hall." (GEN-075, 2026-12-05)
        find.textContaining('${about.did} the ${about.name} '),
        findsOneWidget,
      );
      expect(find.byIcon(Icons.cancel), findsNothing);
      expect(Progress.solved.value, contains(c.id));
    });
  }

  testWidgets('cat mode tells the same case as cats and a hidden mouse', (
    tester,
  ) async {
    Progress.setMode(Mode.cat);
    final c = await open(tester, 'tutorial');
    for (var p = 0; p < c.people.length; p++) {
      await tapPerson(tester, c.people[p].id);
      await tapCell(tester, c, c.solution![p]);
    }
    expect(find.byType(SolvedCard), findsOneWidget);
    expect(find.textContaining('found the mouse '), findsOneWidget);
    expect(find.textContaining('murderer'), findsNothing);
  });
}
