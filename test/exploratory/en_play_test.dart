// Exploratory play in English (UK) and English (US) (owner, 2026-12-07:
// "exploratory testing ... 3 Very hard cases, one per mode, in every
// language"). Drives the real screens at phone size, in the game's fonts
// and art, from the main page through a mode's door to its Very hard case
// with the most kinds of statement, and plays it: links, wrong and right
// placements, X mode, undo, start again, hints, extra statements, solved,
// the menu. Writes a picture at every step and a log of every text on
// screen to output/exploratory/<lang>/. Only when RUBY_EXPLORE is set, so
// the suite stays fast:
//
//   RUBY_EXPLORE=1 flutter test test/exploratory/en_play_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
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
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/doors.dart';
import '../support/fonts.dart';
import '../support/languages.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

/// The Very hard case of [mode] with the most distinct statement kinds
/// (`kindOf`, over its clues and its extra statements, as the other
/// testers counted); ties to the lowest id.
(int, CaseDef) chosenCase(Mode mode) {
  final pack = packsFor(mode)[Tier.huge.name]!;
  var best = -1;
  CaseDef? bestCase;
  var bestKinds = -1;
  for (var i = 0; i < pack.length; i++) {
    final c = parseCase(pack[i]);
    final kinds = <String>{
      for (final clue in <Clue>[...c.clues, ...c.extras]) kindOf(clue),
    }.length;
    if (kinds > bestKinds ||
        (kinds == bestKinds && c.id.compareTo(bestCase!.id) < 0)) {
      best = i;
      bestCase = c;
      bestKinds = kinds;
    }
  }
  return (best, bestCase!);
}

void main() {
  tearDown(dropTestWordings);
  final on = Platform.environment['RUBY_EXPLORE'] != null;

  for (final language in <Language>[Language.enGb, Language.enUs]) {
    for (final mode in Mode.values) {
      testWidgets('exploratory play, ${language.code}, ${mode.name}', (
        WidgetTester tester,
      ) async {
        if (!on) return;
        final readBefore = readVersion;
        readVersion = () async => ('1.0.0', '1');
        addTearDown(() => readVersion = readBefore);
        final dir = 'output/exploratory/${language.code}';
        await tester.runAsync(Art.load);
        await loadGameFonts(tester);
        tester.view.physicalSize = const Size(1080, 2340);
        tester.view.devicePixelRatio = 3;
        addTearDown(tester.view.reset);
        Progress.init(MemoryStore());
        speak(language);
        Progress.language.value = language;

        final (index, c) = chosenCase(mode);
        final log = StringBuffer()
          ..writeln(
            '# ${language.code} ${mode.name} case ${c.id} '
            '(index $index, ${c.grids.map((g) => '${g.rows}x${g.cols}').join('+')})',
          )
          ..writeln(
            'kinds: ${<String>{
              for (final x in <Clue>[...c.clues, ...c.extras]) kindOf(x),
            }.length}',
          );
        var n = 0;
        Future<void> save(String step) async {
          n++;
          final name = '${mode.name}_${n.toString().padLeft(2, '0')}_$step';
          log.writeln('\n## $name');
          final seen = <String>{};
          for (final w in tester.widgetList<RichText>(find.byType(RichText))) {
            final t = w.text.toPlainText().trim();
            if (t.isNotEmpty && seen.add(t)) log.writeln('  | $t');
          }
          await tester.runAsync(() async {
            final boundary =
                _boundary.currentContext!.findRenderObject()!
                    as RenderRepaintBoundary;
            final image = await boundary.toImage(pixelRatio: 2);
            final bytes = await image.toByteData(
              format: ui.ImageByteFormat.png,
            );
            File('$dir/$name.png')
              ..createSync(recursive: true)
              ..writeAsBytesSync(bytes!.buffer.asUint8List());
          });
        }

        void note(String s) => log.writeln('  NOTE $s');

        CaseGrid grid() => tester.widget<CaseGrid>(
          find.byKey(const ValueKey<String>('grid-0')),
        );

        Future<void> back() async {
          tester.state<NavigatorState>(find.byType(Navigator).first).pop();
          await tester.pumpAndSettle();
        }

        Future<void> place(int p, int cell) async {
          if (grid().session.selected != p) {
            final card = find.byKey(
              ValueKey<String>('person-${c.people[p].id}'),
            );
            await tester.ensureVisible(card);
            await tester.pumpAndSettle();
            await tester.tapAt(tester.getTopLeft(card) + const Offset(12, 12));
            await tester.pump();
          }
          await tapSquare(tester, c, cell);
          await tester.pumpAndSettle();
        }

        await tester.pumpWidget(
          RepaintBoundary(key: _boundary, child: const DetectiveSudokuApp()),
        );
        await tester.pumpAndSettle();
        await save('home');
        await openDoor(tester, mode);
        await save('list');
        final tab = find.text(tierLabel(Tier.huge));
        await tester.ensureVisible(tab);
        await tester.pumpAndSettle();
        await tester.tap(tab, warnIfMissed: false);
        await tester.pumpAndSettle();
        await save('list_very_hard');
        final row = find.byKey(ValueKey<String>(c.id));
        await tester.scrollUntilVisible(
          row,
          300,
          scrollable: find
              .descendant(
                of: find.byType(ListView).hitTestable().first,
                matching: find.byType(Scrollable),
              )
              .first,
        );
        await tester.pumpAndSettle();
        await save('list_row');
        await tester.tap(row);
        await tester.pumpAndSettle();
        await save('case_open');

        // Every statement and rule, as text, with the solution's truth.
        log.writeln('\n## all lines');
        for (final r in describeRules(c, mode)) {
          log.writeln('  RULE ${stripLinks(r)}');
        }
        for (final clue in c.clues) {
          final who = clue.subject == null
              ? '(all)'
              : c.people[clue.subject!].name;
          log.writeln(
            '  ${clue.holds(c, c.solution!) ? 'T' : 'F!'} '
            '$who: ${describeClue(c, clue, mode)}',
          );
        }
        for (final clue in c.extras) {
          final who = clue.subject == null
              ? '(all)'
              : c.people[clue.subject!].name;
          log.writeln(
            '  EXTRA ${clue.holds(c, c.solution!) ? 'T' : 'F!'} '
            '$who: ${describeClue(c, clue, mode)}',
          );
        }

        // Read the list of cards, screen by screen.
        final cards = find
            .descendant(
              of: find.byType(Scaffold).last,
              matching: find.byType(SingleChildScrollView),
            )
            .last;
        final list = tester.state<ScrollableState>(
          find.descendant(of: cards, matching: find.byType(Scrollable)).first,
        );
        for (var i = 0; i < 12; i++) {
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

        // The links: a glossary word, an object, an area, a rule's word.
        final ids = <String>{};
        for (final clue in c.clues) {
          for (final s in linkedClue(c, clue, mode)) {
            if (s.term != null) ids.add(s.term!);
          }
        }
        final rules = <String>{
          for (final r in describeRules(c, mode))
            for (final s in spansOf(r))
              if (s.term != null) s.term!,
        };
        log.writeln('\n## link ids: $ids; rule ids: $rules');
        final glossaryId = ids.firstWhere(
          (String i) => !i.contains(':'),
          orElse: () => '',
        );
        final objectId = ids.firstWhere(
          (String i) => i.startsWith('obj:'),
          orElse: () => '',
        );
        final areaId = ids.firstWhere(
          (String i) => i.startsWith('area:'),
          orElse: () => '',
        );
        final tapped = <String>[
          for (final i in <String>[glossaryId, objectId, areaId])
            if (i.isNotEmpty) i,
          if (rules.isNotEmpty) rules.first,
        ];
        final someLine = find.byType(StatementLine).first;
        for (final id in tapped) {
          final line = rules.contains(id) && !ids.contains(id)
              ? tester.widget<RuleLine>(find.byType(RuleLine).first).onTerm
              : tester.widget<StatementLine>(someLine).onTerm;
          line!(id);
          await tester.pumpAndSettle();
          await save('link_${id.replaceAll(':', '_').replaceAll(' ', '_')}');
          await back();
        }

        // A wrong placement, then a right one.
        final answer = c.solution!;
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
                  c.cells[x].row != c.cells[answer[first]].row,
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
        } else {
          note('no wrong-square line for ${c.people[first].name}');
        }
        // The hint of a wrong placement.
        await tester.tap(find.byTooltip(words.hintButton));
        await tester.pumpAndSettle();
        await save('hint_wrong');
        final next = find.byKey(const ValueKey<String>('hint-next'));
        for (var i = 0; i < 6 && next.evaluate().isNotEmpty; i++) {
          await tester.tap(next);
          await tester.pumpAndSettle();
          await save('hint_wrong_${i + 2}');
        }
        await tester.tap(find.byKey(const ValueKey<String>('hint-close')));
        await tester.pumpAndSettle();
        // Undo takes the wrong one back.
        await tester.tap(find.byKey(const ValueKey<String>('undo')));
        await tester.pumpAndSettle();
        if (grid().session.pos[first] >= 0) {
          note('undo left ${c.people[first].name} on the board');
        }
        await save('undo');
        await place(first, answer[first]);
        await save('right_piece');
        // X mode: two crosses of the player's.
        await setXMode(tester, on: true);
        final free = c.cells
            .map((Cell x) => x.index)
            .where((int x) => c.canOccupy(x) && grid().session.personAt(x) < 0)
            .take(2)
            .toList();
        for (final x in free) {
          await tapSquare(tester, c, x);
          await tester.pumpAndSettle();
        }
        await save('x_mode');
        await setXMode(tester, on: false);
        // Start again clears the board.
        await tester.tap(find.byTooltip(words.restartButton));
        await tester.pumpAndSettle();
        if (!grid().session.empty) {
          note('start again left someone on the board');
        }
        await save('start_again');

        // A whole hint, every step, and where it leads.
        await tester.tap(find.byTooltip(words.hintButton));
        await tester.pumpAndSettle();
        await save('hint_1');
        for (var i = 0; i < 40 && next.evaluate().isNotEmpty; i++) {
          await tester.tap(next);
          await tester.pumpAndSettle();
          if (i < 14) await save('hint_${i + 2}');
        }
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
          note(
            'HINT does not lead to the answer: left $left, '
            'answer ${answer[bar.walk.person]}',
          );
        }
        await save('hint_last');
        await tester.tap(find.byKey(const ValueKey<String>('hint-close')));
        await tester.pumpAndSettle();

        // Extra statements, where offered.
        final more = find.byTooltip(words.moreButton);
        if (more.evaluate().isNotEmpty) {
          await tester.ensureVisible(more.first);
          await tester.pumpAndSettle();
          await tester.tap(more.first);
          await tester.pumpAndSettle();
          await save('extra_statement');
        } else {
          note('no extra statement offered');
        }

        // Solved with the solution.
        for (var p = 0; p < c.people.length; p++) {
          await place(p, answer[p]);
        }
        await save('solved');
        if (!grid().session.solved) note('NOT SOLVED after the solution');
        log.writeln('  solved line: ${describeSolved(c, answer, mode)}');
        // The statements' marks once solved.
        final s = grid().session;
        for (final clue in c.clues) {
          if (s.markOf(clue).name != 'met') {
            note(
              'mark ${s.markOf(clue).name} on ${describeClue(c, clue, mode)}',
            );
          }
        }
        list.position.jumpTo(list.position.maxScrollExtent);
        await tester.pumpAndSettle();
        await save('solved_cards_end');
        list.position.jumpTo(0);
        await tester.pumpAndSettle();

        // The wider phone.
        tester.view.physicalSize = const Size(1233, 2742);
        await tester.pumpAndSettle();
        await save('w411_solved');
        await tester.tap(find.byTooltip(words.restartButton));
        await tester.pumpAndSettle();
        await save('w411_case_open');
        await tester.tap(find.byTooltip(words.hintButton));
        await tester.pumpAndSettle();
        await save('w411_hint');
        await tester.tap(find.byKey(const ValueKey<String>('hint-close')));
        await tester.pumpAndSettle();
        tester.view.physicalSize = const Size(1080, 2340);
        await tester.pumpAndSettle();

        // The menu: languages, the mode's rules, glossary, licences, about.
        Future<void> menu(String label) async {
          await tester.tap(find.byType(AppMenu));
          await tester.pumpAndSettle();
          if (label.isEmpty) return;
          await tester.tap(find.text(label).last);
          await tester.pumpAndSettle();
        }

        await menu('');
        await save('menu');
        await tester.tapAt(const Offset(5, 400));
        await tester.pumpAndSettle();
        await menu(words.languageLabel);
        await save('languages');
        await tester.tap(
          find.byKey(ValueKey<String>('language-${language.code}')),
        );
        await tester.pumpAndSettle();
        await menu(words.rulesMenuLabel(mode));
        await save('rules_card');
        final rulesClose = find.byKey(const ValueKey<String>('rules-close'));
        if (rulesClose.evaluate().isNotEmpty) {
          await tester.tap(rulesClose);
          await tester.pumpAndSettle();
        }
        await menu(words.glossaryLabel);
        await save('glossary');
        final g = tester.state<ScrollableState>(find.byType(Scrollable).last);
        for (var i = 0; i < 3; i++) {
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
        await menu(words.licensesLabel);
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 300)),
        );
        await tester.pumpAndSettle();
        await save('licences');
        await back();
        await menu(words.aboutLabel);
        await save('about');
        final close = find.byKey(const ValueKey<String>('about-close'));
        if (close.evaluate().isNotEmpty) {
          await tester.tap(close);
          await tester.pumpAndSettle();
        }
        await save('back_in_case');
        // Back to the list: the row shows the find.
        await back();
        await save('list_solved_row');

        File('$dir/${mode.name}_log.txt')
          ..createSync(recursive: true)
          ..writeAsStringSync(log.toString());
        expect(tester.takeException(), isNull);
      });
    }
  }
}
