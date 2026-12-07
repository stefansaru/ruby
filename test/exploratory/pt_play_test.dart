// Exploratory play of the Portuguese wordings (owner, 2026-12-07: "test ...
// in the highest difficulty ... and every language"): the Very hard case
// of each mode with the most kinds of statement, played through the real
// screens from the main page at phone size, in pt-BR and pt-PT, with a
// picture at every step and the words of each step written beside it.
// Written only when RUBY_EXPLORE is set, so the suite stays fast:
//
//   RUBY_EXPLORE=1 flutter test test/exploratory/pt_play_test.dart
//
// Pictures: output/exploratory/<lang>/<mode>_<nn>_<step>.png (and .txt);
// the engine's words of each case in en-GB, pt-BR and pt-PT side by side:
// output/exploratory/<lang>/<mode>_words.txt.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/lang/catalogue.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart'
    show describeClue, describeRules, describeSilent, describeSolved,
        noticeWrongSquare, pieceTitle;
import 'package:ruby/main.dart';
import 'package:ruby/screens/about_card.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/clue_text.dart';

import '../support/fonts.dart';
import '../support/languages.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

/// The Very hard case of [pack] with the most kinds of statement (clues
/// and extras), the lowest id on a tie.
String pickCase(List<String> pack) {
  String? best;
  var most = -1;
  String? bestId;
  for (final text in pack) {
    final c = parseCase(text);
    final kinds = <String>{
      for (final clue in <Clue>[...c.clues, ...c.extras]) kindOf(clue),
    };
    if (kinds.length > most ||
        (kinds.length == most && c.id.compareTo(bestId!) < 0)) {
      most = kinds.length;
      best = text;
      bestId = c.id;
    }
  }
  return best!;
}

Map<Mode, String> chosenCases() => <Mode, String>{
  Mode.detective: pickCase(casePacks['huge']!),
  Mode.cat: pickCase(catPacks['huge']!),
  Mode.christmas: pickCase(christmasPacks['huge']!),
};

String _name(Mode m) => switch (m) {
  Mode.detective => 'detective',
  Mode.cat => 'cats',
  Mode.christmas => 'christmas',
};

/// The words of [c] told in [mode]: rules, statements, extras, the silent
/// line, every hint of a solve from an empty board, some wrong squares and
/// the solved line.
String engineWords(CaseDef c, Mode mode) {
  final b = StringBuffer();
  b.writeln('## ${c.id}  (${activeLanguage.code})');
  b.writeln('-- rules');
  for (final r in describeRules(c, mode)) {
    b.writeln('  $r');
  }
  b.writeln('-- statements');
  for (final clue in c.clues) {
    final who = clue.subject == null
        ? '(general)'
        : pieceTitle(c, clue.subject!, mode);
    b.writeln('  [${kindOf(clue)}] $who: ${describeClue(c, clue, mode)}');
  }
  b.writeln('-- extras');
  for (final clue in c.extras) {
    final who = clue.subject == null
        ? '(general)'
        : pieceTitle(c, clue.subject!, mode);
    b.writeln('  [${kindOf(clue)}] $who: ${describeClue(c, clue, mode)}');
  }
  b.writeln('-- silent: ${describeSilent(c, mode)}');
  b.writeln('-- wrong squares (person 0..2, first wrong squares)');
  for (var p = 0; p < c.people.length && p < 3; p++) {
    var n = 0;
    for (final x in c.cells) {
      if (n >= 3) break;
      if (!c.canOccupy(x.index) || x.index == c.solution![p]) continue;
      final pos = List<int>.filled(c.people.length, -1);
      pos[p] = x.index;
      final line = noticeWrongSquare(c, pos, p, mode);
      if (line.isEmpty) continue;
      b.writeln('  ${pieceTitle(c, p, mode)} @${x.index}: $line');
      n++;
    }
  }
  b.writeln('-- hints from an empty board');
  final s = CaseSession(c);
  for (var guard = 0; guard < 40; guard++) {
    final h = s.hint();
    if (h == null) break;
    final walk = hintWalk(c, s.pos, h, mode: mode);
    b.writeln('  hint for ${pieceTitle(c, h.person, mode)}:');
    for (final step in walk.steps) {
      b.writeln('    - ${step.text}');
    }
    if (walk.closing.isNotEmpty) b.writeln('    = ${walk.closing}');
    s.place(h.person, h.cell);
  }
  b.writeln('-- solved: ${describeSolved(c, c.solution!, mode)}');
  return b.toString();
}

void main() {
  tearDown(dropTestWordings);
  readVersion = () async => ('1.0.0', '1');
  final explore = Platform.environment['RUBY_EXPLORE'] != null;
  const root = 'output/exploratory';
  final cases = chosenCases();

  test('the cases chosen, when RUBY_EXPLORE is set', () {
    if (!explore) return;
    final b = StringBuffer();
    for (final MapEntry(key: mode, value: text) in cases.entries) {
      final c = parseCase(text);
      final kinds = <String>{
        for (final clue in <Clue>[...c.clues, ...c.extras]) kindOf(clue),
      };
      b.writeln('${_name(mode)} ${c.id} ${kinds.length} kinds: '
          '${kinds.join(' | ')}');
    }
    File('$root/pt_cases.txt')
      ..createSync(recursive: true)
      ..writeAsStringSync(b.toString());
    for (final language in <Language>[
      Language.enGb,
      Language.ptBr,
      Language.ptPt,
    ]) {
      speak(language);
      for (final MapEntry(key: mode, value: text) in cases.entries) {
        final c = parseCase(text);
        File('$root/pt_words/${language.code}_${_name(mode)}.txt')
          ..createSync(recursive: true)
          ..writeAsStringSync(engineWords(c, mode));
      }
    }
  });

  for (final language in <Language>[Language.ptBr, Language.ptPt]) {
    for (final mode in Mode.values) {
      for (final wide in <bool>[false, true]) {
        testWidgets('play ${language.code} ${_name(mode)} '
            '${wide ? '411' : '360'}, when RUBY_EXPLORE is set', (
          WidgetTester tester,
        ) async {
          if (!explore) return;
          final text = cases[mode]!;
          final c = parseCase(text);
          await tester.runAsync(Art.load);
          await loadGameFonts(tester);
          if (wide) {
            tester.view.physicalSize = const Size(411 * 2.625, 914 * 2.625);
            tester.view.devicePixelRatio = 2.625;
          } else {
            tester.view.physicalSize = const Size(1080, 2340);
            tester.view.devicePixelRatio = 3;
          }
          addTearDown(tester.view.reset);
          Progress.init(MemoryStore());
          speak(language);
          Progress.language.value = language;
          final dir = '$root/${language.code}';
          final prefix = '${_name(mode)}${wide ? '_w' : ''}';
          var n = 0;

          List<String> shownTexts() => <String>[
            for (final r in tester.widgetList<RichText>(find.byType(RichText)))
              r.text.toPlainText(),
          ];

          Future<void> save(String step, {bool words = false}) async {
            n++;
            final name = '${prefix}_${n.toString().padLeft(2, '0')}_$step';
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
            if (words) {
              File('$dir/$name.txt').writeAsStringSync(
                shownTexts()
                    .map((String t) => t.replaceAll('\n', ' / '))
                    .join('\n'),
              );
            }
          }

          Future<void> pop() async {
            tester.state<NavigatorState>(find.byType(Navigator).last).pop();
            await tester.pumpAndSettle();
          }

          await tester.pumpWidget(
            RepaintBoundary(
              key: _boundary,
              child: MaterialApp(
                debugShowCheckedModeBanner: false,
                theme: themeFor(),
                locale: Locale(language.languageCode, language.countryCode),
                supportedLocales: <Locale>[
                  for (final l in Language.values)
                    Locale(l.languageCode, l.countryCode),
                ],
                localizationsDelegates: GlobalMaterialLocalizations.delegates,
                home: const HomeScreen(),
              ),
            ),
          );
          await tester.pumpAndSettle();
          if (!wide) await save('home', words: true);

          // Through the door, to the Very hard tab and the case.
          await tester.tap(
            find.byKey(ValueKey<String>('door-${mode.name}')),
          );
          await tester.pumpAndSettle();
          final tab = find.text(words.tierLabel(Tier.huge)).last;
          await tester.ensureVisible(tab);
          await tester.pumpAndSettle();
          await tester.tap(tab);
          await tester.pumpAndSettle();
          if (!wide) await save('list', words: true);
          final row = find.byKey(ValueKey<String>(c.id));
          await tester.scrollUntilVisible(
            row,
            300,
            scrollable: find
                .descendant(
                  of: find.byType(ListView).last,
                  matching: find.byType(Scrollable),
                )
                .first,
          );
          await tester.pumpAndSettle();
          if (!wide) await save('list_row');
          await tester.tap(row);
          await tester.pumpAndSettle();
          await save('case', words: true);

          final list = find
              .byWidgetPredicate(
                (Widget w) => w is SingleChildScrollView && w.controller != null,
              )
              .last;
          final scroll = tester
              .widget<SingleChildScrollView>(list)
              .controller!;
          Future<void> scrollTo(double at) async {
            scroll.jumpTo(at.clamp(0, scroll.position.maxScrollExtent));
            await tester.pumpAndSettle();
          }

          // Every statement and rule line, page by page.
          final page = scroll.position.viewportDimension * 0.9;
          var pages = 0;
          for (var at = 0.0; ; at += page) {
            await scrollTo(at);
            await save('statements_$pages');
            pages++;
            if (at >= scroll.position.maxScrollExtent || pages > 30) break;
            if (wide && pages > 1) break;
          }
          await scrollTo(0);

          // The shaded words: a glossary term, objects and areas.
          final terms = <String, ValueChanged<String>>{};
          for (final w in tester.widgetList<ClueText>(find.byType(ClueText))) {
            final on = w.onTerm;
            if (on == null) continue;
            final spans =
                w.spans ?? (w.text.contains('[[') ? plainSpans(w.text) : null);
            for (final s in spans ?? const <ClueSpan>[]) {
              if (s.term != null) terms.putIfAbsent(s.term!, () => on);
            }
          }
          File('$dir/${prefix}_terms.txt').writeAsStringSync(
            terms.keys.join('\n'),
          );
          final termList = terms.keys.toList();
          for (var i = 0; i < termList.length && i < (wide ? 2 : 40); i++) {
            terms[termList[i]]!(termList[i]);
            await tester.pumpAndSettle();
            await save('term_${termList[i].replaceAll(RegExp('[^a-zA-Z0-9]'), '-')}', words: true);
            await pop();
          }

          Future<void> placeAt(int p, int cell) async {
            final card = find.byKey(
              ValueKey<String>('person-${c.people[p].id}'),
            );
            await tester.ensureVisible(card);
            await tester.pumpAndSettle();
            await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
            await tester.pumpAndSettle();
            await tapSquare(tester, c, cell);
            await tester.pumpAndSettle();
          }

          final answer = c.solution!;
          final s = CaseSession(c);
          if (!wide) {
            // One right, then a wrong one in the row of the right one, then
            // one on a wrong square that is free.
            await placeAt(0, answer[0]);
            s.place(0, answer[0]);
            await save('right_0', words: true);
            final clash = c.cells.firstWhere(
              (Cell x) =>
                  c.canOccupy(x.index) &&
                  x.index != answer[1] &&
                  x.index != answer[0] &&
                  c.clash(x.index, answer[0]),
            );
            await placeAt(1, clash.index);
            await tester.ensureVisible(
              find.byKey(ValueKey<String>('person-${c.people[1].id}')),
            );
            await tester.pumpAndSettle();
            await save('wrong_clash', words: true);
            final free = c.cells.firstWhere(
              (Cell x) =>
                  c.canOccupy(x.index) &&
                  x.index != answer[2] &&
                  !c.clash(x.index, answer[0]) &&
                  !c.clash(x.index, clash.index),
            );
            await placeAt(2, free.index);
            await tester.ensureVisible(
              find.byKey(ValueKey<String>('person-${c.people[2].id}')),
            );
            await tester.pumpAndSettle();
            await save('wrong_free', words: true);

            // A hint now names a wrong placement first.
            await tester.tap(find.byTooltip(words.hintButton));
            await tester.pumpAndSettle();
            await save('hint_wrong', words: true);
            await tester.tap(find.byKey(const ValueKey<String>('hint-close')));
            await tester.pumpAndSettle();

            // X mode: a cross on two free squares.
            await setXMode(tester, on: true);
            final crossOn = c.cells
                .where(
                  (Cell x) =>
                      c.canOccupy(x.index) &&
                      !c.clash(x.index, answer[0]) &&
                      x.index != free.index &&
                      x.index != clash.index,
                )
                .take(2)
                .toList();
            for (final x in crossOn) {
              await tapSquare(tester, c, x.index);
              await tester.pumpAndSettle();
            }
            await save('x_mode');
            await setXMode(tester, on: false);

            // Undo twice, then start again.
            await tester.tap(find.byKey(const ValueKey<String>('undo')));
            await tester.pumpAndSettle();
            await tester.tap(find.byKey(const ValueKey<String>('undo')));
            await tester.pumpAndSettle();
            await save('undo_twice');
            await tester.tap(find.byTooltip(words.restartButton));
            await tester.pumpAndSettle();
            await save('restart', words: true);
          }

          // A whole hint, step by step.
          await tester.tap(find.byTooltip(words.hintButton));
          await tester.pumpAndSettle();
          await save('hint_1', words: true);
          for (var i = 2; i < 40; i++) {
            final next = find.byKey(const ValueKey<String>('hint-next'));
            if (next.evaluate().isEmpty) break;
            final b = tester.widget<Widget>(next);
            if (b is ButtonStyleButton && b.onPressed == null) break;
            await tester.tap(next);
            await tester.pumpAndSettle();
            await save('hint_$i', words: true);
            if (wide) break;
          }
          await tester.tap(find.byKey(const ValueKey<String>('hint-close')));
          await tester.pumpAndSettle();

          // The extra statements.
          if (!wide) {
            for (var i = 0; i < 6; i++) {
              final more = find.byTooltip(words.moreButton);
              if (more.evaluate().isEmpty) break;
              await tester.ensureVisible(more.first);
              await tester.pumpAndSettle();
              await tester.tap(more.first);
              await tester.pumpAndSettle();
              await save('extra_$i', words: true);
            }
          }

          // Solve it.
          for (var p = 0; p < c.people.length; p++) {
            await placeAt(p, answer[p]);
          }
          await save('solved', words: true);
          await scrollTo(scroll.position.maxScrollExtent);
          await save('solved_cards');

          // The menu and what it opens.
          await tester.tap(find.byType(AppMenu).last);
          await tester.pumpAndSettle();
          await save('menu', words: true);
          if (wide) return;
          await tester.tap(find.text(words.languageLabel).last);
          await tester.pumpAndSettle();
          await save('languages', words: true);
          await pop();
          for (final m in Mode.values) {
            await tester.tap(find.byType(AppMenu).last);
            await tester.pumpAndSettle();
            await tester.tap(find.byKey(ValueKey<String>('menu-rules-${m.name}')));
            await tester.pumpAndSettle();
            await save('rules_${m.name}', words: true);
            await pop();
          }
          await tester.tap(find.byType(AppMenu).last);
          await tester.pumpAndSettle();
          await tester.tap(find.text(words.glossaryLabel).last);
          await tester.pumpAndSettle();
          await save('glossary', words: true);
          final g = tester.state<ScrollableState>(find.byType(Scrollable).last);
          g.position.jumpTo(g.position.maxScrollExtent / 2);
          await tester.pumpAndSettle();
          await save('glossary_mid');
          g.position.jumpTo(g.position.maxScrollExtent);
          await tester.pumpAndSettle();
          await save('glossary_end');
          await pop();
          await tester.tap(find.byType(AppMenu).last);
          await tester.pumpAndSettle();
          await tester.tap(find.text(words.licensesLabel).last);
          await tester.pumpAndSettle();
          await save('licences', words: true);
          await pop();
          await tester.tap(find.byType(AppMenu).last);
          await tester.pumpAndSettle();
          await tester.tap(find.text(words.aboutLabel).last);
          await tester.pumpAndSettle();
          await save('about', words: true);
          await pop();
          expect(tester.takeException(), isNull);
        });
      }
    }
  }
}
