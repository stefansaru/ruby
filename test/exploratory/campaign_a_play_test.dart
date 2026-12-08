// Exploratory campaign A (owner, 2026-12-08: "Improve the gameplay
// experience for the end user. Find any irregularities, any logical
// issues, any graphical UI-related issue, and anything wrong or incorrect
// in the text"): the Detective mode, every level and a case made on
// request, in English (UK), English (US) and Romanian, on the owner's
// Pixel (412 x 915) and a small phone (360 x 780), upright and on its side.
//
// Each game goes in through the main page's door, picks its case from the
// level's tab and plays it as a player would: a wrong piece and its line,
// the hint of a wrong piece, undo, the right piece, X mode by tap and by
// drag, start again, a whole hint, the extra statements, a long press on
// an object, an area's name, a glossary word, the menu (letters, grid
// numbers, language, glossary), the certified solution, the solved card
// upright and on its side, and "Next case". A picture at every step and a
// log of the words on screen, the truth of every statement on the answer
// and the hint's walk go to output/explore_campaign/A/<game>/. Runs only
// when RUBY_EXPLORE is set, so the suite stays fast:
//
//   $env:RUBY_EXPLORE=1; flutter test test/exploratory/campaign_a_play_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/lang/catalogue.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/about_card.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/hint_bar.dart';
import 'package:ruby/screens/person_card.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/random_case.dart';
import 'package:ruby/services/ready_cases.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/theme/faces.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/doors.dart';
import '../support/fonts.dart';
import '../support/languages.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

/// One game of the campaign.
typedef Game = ({
  String name,
  Language lang,
  Tier tier,
  int index, // -1: a case made on request
  Size size,
});

const Size _p412 = Size(412, 915);
const Size _l412 = Size(915, 412);
const Size _p360 = Size(360, 780);
const Size _l360 = Size(780, 360);

final List<Game> games = <Game>[
  (
    name: 'G01',
    lang: Language.enGb,
    tier: Tier.tutorial,
    index: 3,
    size: _p412,
  ),
  (name: 'G02', lang: Language.enGb, tier: Tier.easy, index: 21, size: _l412),
  (name: 'G03', lang: Language.enGb, tier: Tier.normal, index: 38, size: _p360),
  (name: 'G04', lang: Language.enGb, tier: Tier.hard, index: 55, size: _l360),
  (name: 'G05', lang: Language.enGb, tier: Tier.expert, index: 99, size: _p412),
  (name: 'G06', lang: Language.enGb, tier: Tier.huge, index: 12, size: _l412),
  (
    name: 'G07',
    lang: Language.enUs,
    tier: Tier.tutorial,
    index: 47,
    size: _p360,
  ),
  (name: 'G08', lang: Language.enUs, tier: Tier.easy, index: 64, size: _l360),
  (name: 'G09', lang: Language.enUs, tier: Tier.normal, index: 81, size: _p412),
  (name: 'G10', lang: Language.enUs, tier: Tier.hard, index: 7, size: _l412),
  (name: 'G11', lang: Language.enUs, tier: Tier.expert, index: 30, size: _p360),
  (name: 'G12', lang: Language.enUs, tier: Tier.huge, index: 66, size: _l360),
  (name: 'G13', lang: Language.ro, tier: Tier.tutorial, index: 90, size: _l412),
  (name: 'G14', lang: Language.ro, tier: Tier.easy, index: 5, size: _p412),
  (name: 'G15', lang: Language.ro, tier: Tier.normal, index: 44, size: _l360),
  (name: 'G16', lang: Language.ro, tier: Tier.hard, index: 77, size: _p360),
  (name: 'G17', lang: Language.ro, tier: Tier.expert, index: 18, size: _l412),
  (name: 'G18', lang: Language.ro, tier: Tier.huge, index: 93, size: _p360),
  (name: 'G19', lang: Language.ro, tier: Tier.normal, index: -1, size: _p412),
  (name: 'G20', lang: Language.enUs, tier: Tier.hard, index: -1, size: _l360),
  (name: 'G21', lang: Language.enGb, tier: Tier.huge, index: 99, size: _p360),
];

String _tag(Size s) =>
    '${s.width.toInt()}x${s.height.toInt()}${s.width > s.height ? 'L' : 'P'}';

const double _top = 24;

void _screen(WidgetTester tester, Size size) {
  tester.view.physicalSize = size * 2;
  tester.view.devicePixelRatio = 2;
  const pad = FakeViewPadding(top: _top * 2);
  tester.view.padding = pad;
  tester.view.viewPadding = pad;
}

void main() {
  tearDown(dropTestWordings);
  final on = Platform.environment['RUBY_EXPLORE'] != null;
  final only = Platform.environment['RUBY_GAMES'];

  for (final game in games) {
    testWidgets('campaign A ${game.name} ${game.lang.code} ${game.tier.name} '
        '${game.index} ${_tag(game.size)}', (WidgetTester tester) async {
      if (!on) return;
      if (only != null && !only.split(',').contains(game.name)) return;
      const mode = Mode.detective;
      final readBefore = readVersion;
      readVersion = () async => ('1.0.0', '1');
      addTearDown(() => readVersion = readBefore);
      final dir =
          'output/explore_campaign/A/${game.name}_${game.lang.code}_'
          '${game.tier.name}_${_tag(game.size)}';
      await tester.runAsync(Art.load);
      await loadGameFonts(tester);
      _screen(tester, game.size);
      addTearDown(tester.view.reset);
      Progress.init(MemoryStore());
      speak(game.lang);
      Progress.language.value = game.lang;

      // A case made on request: made here, from a fixed seed, and handed
      // to the screen as the background maker would.
      String? made;
      if (game.index < 0) {
        made = RandomCases.make(game.tier, 4242 + game.name.hashCode % 97);
        final text = made;
        ReadyCases.maker = (_, {required Mode mode}) async => text;
      }

      final log = StringBuffer()..writeln('# ${game.name} $dir');
      var n = 0;
      Future<void> save(String step) async {
        n++;
        final name = '${n.toString().padLeft(2, '0')}_$step';
        log.writeln('\n## $name');
        final error = tester.takeException();
        if (error != null) log.writeln('  EXCEPTION $error');
        final seen = <String>{};
        for (final w in tester.widgetList<RichText>(find.byType(RichText))) {
          final t = w.text.toPlainText().trim();
          if (t.isNotEmpty && seen.add(t)) log.writeln('  | $t');
        }
        await tester.runAsync(() async {
          final boundary =
              _boundary.currentContext!.findRenderObject()!
                  as RenderRepaintBoundary;
          final image = await boundary.toImage(pixelRatio: 1.5);
          final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
          File('$dir/$name.png')
            ..createSync(recursive: true)
            ..writeAsBytesSync(bytes!.buffer.asUint8List());
        });
      }

      void note(String s) => log.writeln('  NOTE $s');

      CaseGrid grid() =>
          tester.widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')));

      Future<void> back() async {
        tester.state<NavigatorState>(find.byType(Navigator).first).pop();
        await tester.pumpAndSettle();
      }

      Future<void> menu(String label) async {
        await tester.tap(find.byType(AppMenu).last);
        await tester.pumpAndSettle();
        if (label.isEmpty) return;
        final item = find.text(label).last;
        await tester.ensureVisible(item);
        await tester.pumpAndSettle();
        await tester.tap(item);
        await tester.pumpAndSettle();
      }

      await tester.pumpWidget(
        RepaintBoundary(key: _boundary, child: const DetectiveSudokuApp()),
      );
      await tester.pumpAndSettle();
      await save('home');
      await openDoor(tester, mode);
      final tab = find.text(tierLabel(game.tier));
      await tester.ensureVisible(tab);
      await tester.pumpAndSettle();
      await tester.tap(tab, warnIfMissed: false);
      await tester.pumpAndSettle();
      await save('list_${game.tier.name}');

      late CaseDef c;
      final firstRow = find.byKey(
        ValueKey<String>(readHeader(packsFor(mode)[game.tier.name]!.first).id),
      );
      // Held once: the first row leaves the tree as the list scrolls.
      final listElement = find
          .ancestor(of: firstRow, matching: find.byType(Scrollable))
          .evaluate()
          .first;
      final listScroll = find.byElementPredicate(
        (Element e) => identical(e, listElement),
      );
      if (game.index >= 0) {
        c = parseCase(packsFor(mode)[game.tier.name]![game.index]);
        final row = find.byKey(ValueKey<String>(c.id));
        final list = (listElement as StatefulElement).state as ScrollableState;
        for (var i = 0; i < 200 && row.evaluate().isEmpty; i++) {
          list.position.jumpTo(
            (list.position.pixels + 200).clamp(
              0,
              list.position.maxScrollExtent,
            ),
          );
          await tester.pump();
        }
        await tester.ensureVisible(row);
        await tester.pumpAndSettle();
        await save('list_row');
        await tester.tap(row);
        await tester.pumpAndSettle();
      } else {
        c = parseCase(made!);
        final button = find.byKey(ValueKey<String>('random-${game.tier.name}'));
        if (button.hitTestable().evaluate().isEmpty) {
          await tester.scrollUntilVisible(button, 3000, scrollable: listScroll);
          await tester.pumpAndSettle();
        }
        await save('list_random_button');
        await tester.tap(button);
        await tester.pump();
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)),
        );
        await tester.pumpAndSettle();
      }
      await save('case_open');
      final answer = c.solution!;
      log.writeln(
        '\ncase ${c.id} ${c.grids.map((g) => '${g.rows}x${g.cols}').join('+')} '
        'people ${c.people.length} liar ${c.liar}',
      );

      // Every line, with its truth on the certified answer.
      log.writeln('\n## all lines');
      for (final r in describeRules(c, mode)) {
        log.writeln('  RULE ${stripLinks(r)}');
      }
      for (final clue in c.clues) {
        final who = clue.subject == null
            ? '(all)'
            : c.people[clue.subject!].name;
        log.writeln(
          '  ${clue.holds(c, answer) ? 'T' : 'F!'} [${kindOf(clue)}] '
          '$who: ${describeClue(c, clue, mode)}',
        );
      }
      for (final clue in c.extras) {
        final who = clue.subject == null
            ? '(all)'
            : c.people[clue.subject!].name;
        log.writeln(
          '  EXTRA ${clue.holds(c, answer) ? 'T' : 'F!'} [${kindOf(clue)}] '
          '$who: ${describeClue(c, clue, mode)}',
        );
      }
      for (var a = 0; a < c.areas.length; a++) {
        final lines = barredHereLines(c, a, mode);
        if (lines.isNotEmpty) log.writeln('  AREA $a ${lines.join(' / ')}');
      }
      log.writeln('  SOLVED ${describeSolved(c, answer, mode)}');

      // The list of cards, screen by screen.
      final cardsView = find.descendant(
        of: find.byType(Scaffold).last,
        matching: find.byType(SingleChildScrollView),
      );
      ScrollableState? list;
      if (cardsView.evaluate().isNotEmpty) {
        list = tester.state<ScrollableState>(
          find
              .descendant(of: cardsView.last, matching: find.byType(Scrollable))
              .first,
        );
        for (var i = 0; i < 8; i++) {
          if (list.position.pixels >= list.position.maxScrollExtent) break;
          list.position.jumpTo(
            (list.position.pixels + list.position.viewportDimension * 0.85)
                .clamp(0, list.position.maxScrollExtent),
          );
          await tester.pumpAndSettle();
          await save('cards_${i + 1}');
        }
        list.position.jumpTo(0);
        await tester.pumpAndSettle();
      } else {
        note('no card list found');
      }

      Future<void> select(int p) async {
        if (grid().session.selected == p) return;
        final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
        await tester.ensureVisible(card);
        await tester.pumpAndSettle();
        await tester.tapAt(tester.getTopLeft(card) + const Offset(12, 12));
        await tester.pump();
      }

      Future<void> place(int p, int cell) async {
        await select(p);
        final g = find.byKey(ValueKey<String>('grid-${c.cells[cell].grid}'));
        await tester.ensureVisible(g);
        await tester.pumpAndSettle();
        await tapSquare(tester, c, cell);
        await tester.pumpAndSettle();
      }

      // A wrong piece, its line and its hint.
      final first = List<int>.generate(
        c.people.length,
        (i) => i,
      ).firstWhere((int p) => !c.people[p].isSilent);
      final wrong = c.cells
          .map((Cell x) => x.index)
          .firstWhere(
            (int x) =>
                x != answer[first] &&
                c.canOccupy(x) &&
                c.cells[x].row != c.cells[answer[first]].row &&
                c.cells[x].col != c.cells[answer[first]].col,
          );
      await place(first, wrong);
      await save('wrong_piece');
      final mis = find.byKey(
        ValueKey<String>('misplaced-${c.people[first].id}'),
      );
      if (mis.evaluate().isNotEmpty) {
        await tester.ensureVisible(mis);
        await tester.pumpAndSettle();
        await save('wrong_square_line');
        log.writeln(
          '  WRONG-LINE ${noticeWrongSquare(c, grid().session.pos, first, mode)}',
        );
      } else {
        note('no wrong-square line for ${c.people[first].name}');
      }
      await tester.tap(find.byTooltip(words.hintButton));
      await tester.pumpAndSettle();
      await save('hint_wrong');
      final next = find.byKey(const ValueKey<String>('hint-next'));
      for (var i = 0; i < 6 && next.evaluate().isNotEmpty; i++) {
        await tester.tap(next);
        await tester.pumpAndSettle();
        await save('hint_wrong_${i + 2}');
      }
      {
        final bar = tester.widget<HintBar>(find.byType(HintBar));
        log.writeln('\n## wrong hint walk');
        for (final s in bar.walk.steps) {
          log.writeln('  - ${s.text}');
        }
        log.writeln('  closing: ${bar.walk.closing}');
      }
      await tester.tap(find.byKey(const ValueKey<String>('hint-close')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey<String>('undo')));
      await tester.pumpAndSettle();
      if (grid().session.pos[first] >= 0) {
        note('undo left ${c.people[first].name} on the board');
      }
      await save('undo');
      await place(first, answer[first]);
      await save('right_piece');

      // X mode: a tap and a drag.
      await setXMode(tester, on: true);
      final free = c.cells
          .map((Cell x) => x.index)
          .where(
            (int x) =>
                c.cells[x].grid == 0 &&
                c.canOccupy(x) &&
                grid().session.personAt(x) < 0,
          )
          .toList();
      await tapSquare(tester, c, free.first);
      await tester.pumpAndSettle();
      final row = free
          .where(
            (int x) =>
                c.cells[x].row == c.cells[free.last].row && x != free.last,
          )
          .take(3)
          .toList();
      await dragCrosses(tester, c, free.last, row);
      await save('x_mode');
      await setXMode(tester, on: false);
      await tester.tap(find.byKey(const ValueKey<String>('undo')));
      await tester.pumpAndSettle();
      await save('x_undo_stroke');

      // A long press on an object.
      final objectCell = c.cells
          .map((Cell x) => x.index)
          .firstWhere((int x) => objectLinkAt(c, x) != null, orElse: () => -1);
      if (objectCell >= 0) {
        await tester.longPressAt(squareCentre(tester, c, objectCell));
        await tester.pumpAndSettle();
        await save('long_press_object');
        await back();
      } else {
        note('no object on the grid');
      }

      // An area's name with a rule, else the first one.
      {
        final (geometry, box) = gridOnScreen(tester, c, 0);
        final tabs = areaTabs(c, geometry, tinyFace);
        final barred = tabs.where(
          (AreaTab t) => barredHereLines(c, t.area, mode).isNotEmpty,
        );
        if (barred.isNotEmpty) {
          await tester.tapAt(box.topLeft + barred.first.box.center);
          await tester.pumpAndSettle();
          await save('area_tag');
        } else {
          note('no area with a rule');
        }
      }

      // Links: a glossary word, an object, an area, from the statements.
      final ids = <String>{};
      for (final clue in c.clues) {
        for (final s in linkedClue(c, clue, mode)) {
          if (s.term != null) ids.add(s.term!);
        }
      }
      log.writeln('\n## link ids: $ids');
      for (final prefix in <String>['', 'obj:', 'area:']) {
        final id = ids.firstWhere(
          (String i) =>
              prefix.isEmpty ? !i.contains(':') : i.startsWith(prefix),
          orElse: () => '',
        );
        if (id.isEmpty) continue;
        tester.widget<StatementLine>(find.byType(StatementLine).first).onTerm!(
          id,
        );
        await tester.pumpAndSettle();
        await save('link_${id.replaceAll(':', '_').replaceAll(' ', '_')}');
        await back();
      }

      // The rule's lightbulb, where there is one.
      final ruleBulb = find.byKey(const ValueKey<String>('rule-bulb'));
      if (ruleBulb.evaluate().isNotEmpty) {
        await tester.ensureVisible(ruleBulb.first);
        await tester.pumpAndSettle();
        await tester.tap(ruleBulb.first, warnIfMissed: false);
        await tester.pumpAndSettle();
        await save('rule_bulb');
      }

      // Start again.
      await tester.tap(find.byTooltip(words.restartButton));
      await tester.pumpAndSettle();
      if (!grid().session.empty) note('start again left someone on the board');
      await save('start_again');

      // A whole hint from an empty board.
      await tester.tap(find.byTooltip(words.hintButton));
      await tester.pumpAndSettle();
      await save('hint_1');
      for (var i = 0; i < 40 && next.evaluate().isNotEmpty; i++) {
        await tester.tap(next);
        await tester.pumpAndSettle();
        if (i < 5) await save('hint_${i + 2}');
      }
      {
        final bar = tester.widget<HintBar>(find.byType(HintBar));
        log.writeln(
          '\n## hint walk (${bar.walk.steps.length} steps) about '
          '${c.people[bar.walk.person].name}',
        );
        for (final s in bar.walk.steps) {
          log.writeln('  - ${s.text}');
        }
        log.writeln('  closing: ${bar.walk.closing}');
        final left = bar.walk.steps.last.left;
        if (left.length != 1 || left.first != answer[bar.walk.person]) {
          note('HINT does not lead to the answer: left $left');
        }
      }
      await save('hint_last');
      await tester.tap(find.byKey(const ValueKey<String>('hint-close')));
      await tester.pumpAndSettle();

      // The per-card lightbulbs: one, twice.
      final more = find.byTooltip(words.moreButton);
      for (var i = 0; i < 2 && more.evaluate().isNotEmpty; i++) {
        await tester.ensureVisible(more.first);
        await tester.pumpAndSettle();
        await tester.tap(more.first);
        await tester.pumpAndSettle();
        await save('extra_${i + 1}');
      }
      if (more.evaluate().isEmpty) note('lightbulbs used up or none');

      // The menu: letters, no grid numbers, then back.
      await menu('');
      await save('menu');
      await tester.tapAt(const Offset(5, 300));
      await tester.pumpAndSettle();
      await menu(words.lettersLabel);
      await tester.tapAt(const Offset(5, 300));
      await tester.pumpAndSettle();
      await menu(words.gridNumbersLabel);
      await tester.tapAt(const Offset(5, 300));
      await tester.pumpAndSettle();
      await place(first, answer[first]);
      await save('letters_no_numbers');
      await menu(words.headsLabel);
      await tester.tapAt(const Offset(5, 300));
      await tester.pumpAndSettle();
      await menu(words.gridNumbersLabel);
      await tester.tapAt(const Offset(5, 300));
      await tester.pumpAndSettle();
      Progress.heads.value = true;
      Progress.gridNumbers.value = true;
      await tester.pumpAndSettle();
      if (game.index == 3 || game.index == 47 || game.index == 90) {
        await menu(words.languageLabel);
        await save('languages');
        final mine = find.byKey(ValueKey<String>('language-${game.lang.code}'));
        await tester.ensureVisible(mine);
        await tester.pumpAndSettle();
        await tester.tap(mine);
        await tester.pumpAndSettle();
        await menu(words.glossaryLabel);
        await save('glossary');
        final g = tester.state<ScrollableState>(find.byType(Scrollable).last);
        for (var i = 0; i < 4; i++) {
          if (g.position.pixels >= g.position.maxScrollExtent) break;
          g.position.jumpTo(
            (g.position.pixels + g.position.viewportDimension * 0.9).clamp(
              0,
              g.position.maxScrollExtent,
            ),
          );
          await tester.pumpAndSettle();
          await save('glossary_${i + 2}');
        }
        await back();
      }

      // Solved with the certified answer.
      for (var p = 0; p < c.people.length; p++) {
        if (grid().session.pos[p] != answer[p]) await place(p, answer[p]);
      }
      await tester.pumpAndSettle();
      await save('solved');
      if (!grid().session.solved) note('NOT SOLVED after the solution');
      final s = grid().session;
      for (final clue in c.clues) {
        if (s.markOf(clue).name != 'met') {
          note('mark ${s.markOf(clue).name} on ${describeClue(c, clue, mode)}');
        }
      }
      // The other way round.
      final turned = Size(game.size.height, game.size.width);
      _screen(tester, turned);
      await tester.pumpAndSettle();
      await save('solved_turned_${_tag(turned)}');
      _screen(tester, game.size);
      await tester.pumpAndSettle();
      final nextCase = find.byKey(const ValueKey<String>('solved-next'));
      final another = find.byKey(const ValueKey<String>('solved-another'));
      if (nextCase.evaluate().isNotEmpty) {
        await tester.tapAt(tester.getCenter(nextCase));
        await tester.pumpAndSettle();
        await save('next_case');
      } else if (another.evaluate().isNotEmpty) {
        final text = RandomCases.make(game.tier, 777);
        ReadyCases.maker = (_, {required Mode mode}) async => text;
        await tester.tapAt(tester.getCenter(another));
        await tester.pump();
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)),
        );
        await tester.pumpAndSettle();
        await save('generate_another');
      } else {
        note('no next and no another on the solved card');
      }
      await back();
      await save('list_after');

      File('$dir/log.txt')
        ..createSync(recursive: true)
        ..writeAsStringSync(log.toString());
      final error = tester.takeException();
      if (error != null) {
        File(
          '$dir/log.txt',
        ).writeAsStringSync('EXCEPTION AT END $error\n', mode: FileMode.append);
      }
      await tester.pumpWidget(const SizedBox());
    });
  }
}
