// Exploratory campaign C (2026-12-08): the Christmas door, every level and a
// random case, in es, pt-BR, pt-PT and pl, on a phablet of 480 by 1040
// (portrait and landscape), played through the real screens with a picture
// at every step and the words of each step written beside it. Written only
// when RUBY_EXPLORE is set, so the suite stays fast:
//
//   RUBY_EXPLORE=1 flutter test test/exploratory/c_christmas_play_test.dart
//
// Pictures: $RUBY_SHOTS (default output/explore_campaign/C/shots)
// /<lang>/<nn>_<tier>_<step>.png (and .txt).
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart' show barredHereLines;
import 'package:ruby/main.dart';
import 'package:ruby/screens/about_card.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/random_case.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/theme/faces.dart';
import 'package:ruby/widgets/area_tabs.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/clue_text.dart';

import '../support/fonts.dart';
import '../support/languages.dart';
import '../support/taps.dart';
import 'pt_play_test.dart' as pt;

final GlobalKey _boundary = GlobalKey();

const List<Language> _languages = <Language>[
  Language.es,
  Language.ptBr,
  Language.ptPt,
  Language.pl,
];

/// A case of [tier] for language number [li]: one with a reindeer or
/// Frosty rule when the level has any, a different one per language.
String pickCase(Tier tier, int li) {
  final pack = christmasPacks[tier.name]!;
  final barred = <String>[
    for (final t in pack)
      if (parseCase(t).barred.isNotEmpty) t,
  ];
  final from = barred.length >= 4 ? barred : pack;
  return from[(li * 7 + tier.index * 3 + 2) % from.length];
}

void main() {
  tearDown(dropTestWordings);
  readVersion = () async => ('1.0.0', '1');
  final explore = Platform.environment['RUBY_EXPLORE'] != null;
  final root =
      Platform.environment['RUBY_SHOTS'] ?? 'output/explore_campaign/C/shots';

  test('the engine words of the chosen cases, when RUBY_EXPLORE is set', () {
    if (!explore) return;
    for (var li = 0; li < _languages.length; li++) {
      speak(_languages[li]);
      final b = StringBuffer();
      for (final tier in Tier.values) {
        final c = parseCase(pickCase(tier, li));
        b.writeln(pt.engineWords(c, Mode.christmas));
        b.writeln('-- barred here');
        for (var a = 0; a < c.areas.length; a++) {
          final lines = barredHereLines(c, a, Mode.christmas);
          if (lines.isNotEmpty) b.writeln('  ${c.areas[a].name}: $lines');
        }
      }
      File('$root/${_languages[li].code}/words.txt')
        ..createSync(recursive: true)
        ..writeAsStringSync(b.toString());
    }
  });

  for (var li = 0; li < _languages.length; li++) {
    final language = _languages[li];
    for (final tier in <Tier?>[...Tier.values, null]) {
      final random = tier == null;
      final name = random ? 'random' : tier.name;
      testWidgets('play ${language.code} christmas $name, '
          'when RUBY_EXPLORE is set', (WidgetTester tester) async {
        if (!explore) return;
        // The random case: a level per language, made here without a
        // second isolate, played in landscape from start to end.
        final randomTier = Tier.values[li];
        String? made;
        if (random) {
          final real = RandomCases.christmasInBackground;
          addTearDown(() => RandomCases.christmasInBackground = real);
          made = RandomCases.make(randomTier, 1000 + li, mode: Mode.christmas);
          RandomCases.christmasInBackground = (Tier t) async => made!;
        }
        final text = random ? made! : pickCase(tier, li);
        final c = parseCase(text);
        await tester.runAsync(Art.load);
        await loadGameFonts(tester);
        const portrait = Size(480 * 2.5, 1040 * 2.5);
        const landscape = Size(1040 * 2.5, 480 * 2.5);
        tester.view.physicalSize = random ? landscape : portrait;
        tester.view.devicePixelRatio = 2.5;
        addTearDown(tester.view.reset);
        Progress.init(MemoryStore());
        Progress.mode.value = Mode.christmas;
        speak(language);
        Progress.language.value = language;
        final dir = '$root/${language.code}';
        final prefix = '${random ? 6 : tier.index}_$name';
        var n = 0;
        final log = StringBuffer('${c.id}  "${c.title}"\n');

        List<String> shownTexts() => <String>[
          for (final r in tester.widgetList<RichText>(find.byType(RichText)))
            r.text.toPlainText(),
        ];

        Future<void> save(String step, {bool words = true}) async {
          n++;
          final file = '${prefix}_${n.toString().padLeft(2, '0')}_$step';
          await tester.runAsync(() async {
            final boundary =
                _boundary.currentContext!.findRenderObject()!
                    as RenderRepaintBoundary;
            final image = await boundary.toImage(pixelRatio: 1);
            final bytes = await image.toByteData(
              format: ui.ImageByteFormat.png,
            );
            File('$dir/$file.png')
              ..createSync(recursive: true)
              ..writeAsBytesSync(bytes!.buffer.asUint8List());
          });
          if (words) {
            File('$dir/$file.txt').writeAsStringSync(
              shownTexts()
                  .map((String t) => t.replaceAll('\n', ' / '))
                  .join('\n'),
            );
          }
          final e = tester.takeException();
          if (e != null) log.writeln('EXCEPTION at $file: $e');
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
        if (tier == Tier.tutorial || random) await save('home');

        final door = find.byKey(const ValueKey<String>('door-christmas'));
        await tester.ensureVisible(door);
        await tester.pump();
        await tester.tap(door);
        await tester.pumpAndSettle();
        final tab = find.text(words.tierLabel(random ? randomTier : tier)).last;
        await tester.ensureVisible(tab);
        await tester.pumpAndSettle();
        await tester.tap(tab);
        await tester.pumpAndSettle();
        await save('list');
        final listScroll = find
            .descendant(
              of: find.byType(ListView).last,
              matching: find.byType(Scrollable),
            )
            .first;
        if (random) {
          final button = find.byKey(
            ValueKey<String>('random-${randomTier.name}'),
          );
          await tester.scrollUntilVisible(button, 3000, scrollable: listScroll);
          await tester.pumpAndSettle();
          await save('random_button');
          await tester.tap(button);
          await tester.pumpAndSettle();
        } else {
          final row = find.byKey(ValueKey<String>(c.id));
          await tester.scrollUntilVisible(row, 300, scrollable: listScroll);
          await tester.pumpAndSettle();
          await save('list_row');
          await tester.tap(row);
          await tester.pumpAndSettle();
        }
        await save('case');

        final list = find
            .byWidgetPredicate(
              (Widget w) => w is SingleChildScrollView && w.controller != null,
            )
            .last;
        final scroll = tester.widget<SingleChildScrollView>(list).controller!;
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
          if (at >= scroll.position.maxScrollExtent || pages > 8) break;
        }
        await scrollTo(0);

        // The shaded words: an area, an object and a glossary word.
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
        log.writeln('terms: ${terms.keys.join(', ')}');
        final areaIds = <String>{for (final a in c.areas) a.name};
        final chosen = <String>[
          ...terms.keys.where(areaIds.contains).take(1),
          ...terms.keys.where((String t) => !areaIds.contains(t)).take(2),
        ];
        for (final t in chosen) {
          terms[t]!(t);
          await tester.pumpAndSettle();
          await save('term_${t.replaceAll(RegExp('[^a-zA-Z0-9]'), '-')}');
          await pop();
        }

        Future<void> showGrid(int g) async {
          await tester.ensureVisible(find.byKey(ValueKey<String>('grid-$g')));
          await tester.pumpAndSettle();
        }

        // A tap on a barred area's name: the note of its rule.
        for (var g = 0; g < c.grids.length; g++) {
          await showGrid(g);
          final (geometry, box) = gridOnScreen(tester, c, g);
          final tabs = areaTabs(c, geometry, tinyFace).where(
            (AreaTab t) =>
                barredHereLines(c, t.area, Mode.christmas).isNotEmpty,
          );
          if (tabs.isEmpty) continue;
          await tester.tapAt(box.topLeft + tabs.first.box.center);
          await tester.pumpAndSettle();
          await save('area_name_tap');
          break;
        }

        // A long press on a square with an object: its card.
        final objectCell = c.cells.firstWhere(
          (Cell x) => objectLinkAt(c, x.index) != null,
          orElse: () => c.cells.first,
        );
        if (objectLinkAt(c, objectCell.index) != null) {
          await showGrid(objectCell.grid);
          await tester.longPressAt(squareCentre(tester, c, objectCell.index));
          await tester.pumpAndSettle();
          await save('long_press_object');
          await pop();
        }

        Future<void> placeAt(int p, int cell) async {
          final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
          await tester.ensureVisible(card);
          await tester.pumpAndSettle();
          await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
          await tester.pumpAndSettle();
          await showGrid(c.cells[cell].grid);
          await tapSquare(tester, c, cell);
          await tester.pumpAndSettle();
        }

        final answer = c.solution!;
        // One right, then a wrong one in the row of the right one, then
        // one on a wrong square that is free.
        await placeAt(0, answer[0]);
        await save('right_0');
        final clash = c.cells.firstWhere(
          (Cell x) =>
              c.canOccupy(x.index) &&
              x.index != answer[1] &&
              x.index != answer[0] &&
              c.clash(x.index, answer[0]),
        );
        await placeAt(1, clash.index);
        await save('wrong_clash');
        final free = c.cells.firstWhere(
          (Cell x) =>
              c.canOccupy(x.index) &&
              x.index != answer[2] &&
              !c.clash(x.index, answer[0]) &&
              !c.clash(x.index, clash.index),
        );
        await placeAt(2, free.index);
        await save('wrong_free');

        // A hint now names a wrong placement first.
        await tester.tap(find.byTooltip(words.hintButton));
        await tester.pumpAndSettle();
        await save('hint_wrong');
        await tester.tap(find.byKey(const ValueKey<String>('hint-close')));
        await tester.pumpAndSettle();

        // X mode: two crosses tapped, a stroke of three dragged.
        await setXMode(tester, on: true);
        final crossOn = c.cells
            .where(
              (Cell x) =>
                  x.grid == 0 &&
                  c.canOccupy(x.index) &&
                  !c.clash(x.index, answer[0]) &&
                  !c.clash(x.index, clash.index) &&
                  !c.clash(x.index, free.index) &&
                  x.index != free.index &&
                  x.index != clash.index,
            )
            .toList();
        await showGrid(0);
        for (final x in crossOn.take(2)) {
          await tapSquare(tester, c, x.index);
          await tester.pumpAndSettle();
        }
        if (crossOn.length >= 5) {
          await dragCrosses(tester, c, crossOn[2].index, <int>[
            crossOn[3].index,
            crossOn[4].index,
          ]);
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
        await save('restart');

        // Two placements right, then a whole hint, step by step.
        await placeAt(0, answer[0]);
        await tester.tap(find.byTooltip(words.hintButton));
        await tester.pumpAndSettle();
        await save('hint_1');
        for (var i = 2; i < 14; i++) {
          final next = find.byKey(const ValueKey<String>('hint-next'));
          if (next.evaluate().isEmpty) break;
          final b = tester.widget<Widget>(next);
          if (b is ButtonStyleButton && b.onPressed == null) break;
          await tester.tap(next);
          await tester.pumpAndSettle();
          await save('hint_$i');
        }
        await tester.tap(find.byKey(const ValueKey<String>('hint-close')));
        await tester.pumpAndSettle();

        // The extra statements, from the cards' lightbulbs.
        for (var i = 0; i < 3; i++) {
          final more = find.byTooltip(words.moreButton);
          if (more.evaluate().isEmpty) break;
          await tester.ensureVisible(more.first);
          await tester.pumpAndSettle();
          await tester.tap(more.first);
          await tester.pumpAndSettle();
          await save('extra_$i');
        }

        // Solve it.
        // The first is already on their square: a second tap would lift.
        for (var p = 1; p < c.people.length; p++) {
          await placeAt(p, answer[p]);
        }
        await save('solved');
        await scrollTo(scroll.position.maxScrollExtent);
        await save('solved_cards');

        // Turned the other way.
        tester.view.physicalSize = random ? portrait : landscape;
        await tester.pumpAndSettle();
        await save('solved_turned');
        await scrollTo(scroll.position.maxScrollExtent);
        await save('solved_turned_end');
        tester.view.physicalSize = random ? landscape : portrait;
        await tester.pumpAndSettle();
        await scrollTo(scroll.position.maxScrollExtent);

        // Next case (or "Generate another" on a random one).
        final nextCase = find.byKey(const ValueKey<String>('solved-next'));
        if (nextCase.evaluate().isNotEmpty) {
          await tester.ensureVisible(nextCase);
          await tester.pumpAndSettle();
          await tester.tap(nextCase);
          await tester.pumpAndSettle();
          await save('next_case');
        } else {
          log.writeln('no Next case button');
        }

        // The menu, and the glossary once per language.
        if (tier == Tier.normal || random) {
          await tester.tap(find.byType(AppMenu).last);
          await tester.pumpAndSettle();
          await save('menu');
          await tester.tap(find.text(words.glossaryLabel).last);
          await tester.pumpAndSettle();
          await save('glossary');
          final g = tester.state<ScrollableState>(find.byType(Scrollable).last);
          g.position.jumpTo(g.position.maxScrollExtent / 2);
          await tester.pumpAndSettle();
          await save('glossary_mid');
          g.position.jumpTo(g.position.maxScrollExtent);
          await tester.pumpAndSettle();
          await save('glossary_end');
          await pop();
        }
        File('$dir/${prefix}_log.txt').writeAsStringSync(log.toString());
      });
    }
  }
}
