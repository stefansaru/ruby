// Exploratory campaign E (2026-12-08): everything around the cases. The
// main page and its doors, the three-dots menu and every entry (heads or
// letters, grid numbers, sound, vibration, language, glossary with every
// card, licences, About), the lists with their tabs and ticks, a solved
// card and "Next case", "Generate a random case" and "Generate another",
// the cards of the shaded words of a case (areas, objects, terms). A picture
// at every step, the words of every step written down. Runs only when
// RUBY_EXPLORE is set:
//
//   $env:RUBY_EXPLORE=1; flutter test test/exploratory/e_app_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/person_card.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/random_case.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/doors.dart';
import '../support/fonts.dart';
import '../support/languages.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

String outRoot() =>
    Platform.environment['RUBY_E_OUT'] ?? 'output/explore_campaign/E';

class Run {
  const Run(this.language, this.mode, this.size, {this.full = true});
  final Language language;
  final Mode mode;
  final Size size;

  /// The whole tour; false for the main page, the menu and one case only.
  final bool full;

  String get name =>
      '${language.code}_${mode.name}_${size.width.toInt()}x${size.height.toInt()}';
}

const _phone = Size(412, 915);
const _small = Size(360, 780);
const _land = Size(915, 412);

final runs = <Run>[
  const Run(Language.enGb, Mode.detective, _phone),
  const Run(Language.ro, Mode.cat, _phone),
  const Run(Language.de, Mode.christmas, _phone),
  const Run(Language.enGb, Mode.christmas, _small),
  const Run(Language.ro, Mode.detective, _small, full: false),
  const Run(Language.de, Mode.cat, _small, full: false),
  const Run(Language.enGb, Mode.cat, _land),
  const Run(Language.ro, Mode.christmas, _land, full: false),
  const Run(Language.de, Mode.detective, _land, full: false),
];

void main() {
  tearDown(dropTestWordings);
  final explore = Platform.environment['RUBY_EXPLORE'];
  final pick = Platform.environment['RUBY_E_RUN'];
  for (final run in runs) {
    if (pick != null && !run.name.contains(pick)) continue;
    testWidgets('E app ${run.name}, when RUBY_EXPLORE is set', (
      WidgetTester tester,
    ) async {
      if (explore == null) return;
      final normal = RandomCases.inBackground;
      final cats = RandomCases.catInBackground;
      final xmas = RandomCases.christmasInBackground;
      addTearDown(() {
        RandomCases.inBackground = normal;
        RandomCases.catInBackground = cats;
        RandomCases.christmasInBackground = xmas;
      });
      RandomCases.inBackground = (t) async => RandomCases.make(t, 11);
      RandomCases.catInBackground = (t) async =>
          RandomCases.make(t, 12, mode: Mode.cat);
      RandomCases.christmasInBackground = (t) async =>
          RandomCases.make(t, 13, christmas: true);
      await _tour(tester, run);
    }, timeout: const Timeout(Duration(minutes: 30)));
  }
}

Future<void> _tour(WidgetTester tester, Run run) async {
  final dir = '${outRoot()}/app/${run.name}';
  final log = StringBuffer()..writeln('# app ${run.name}');
  var n = 0;
  PackageInfo.setMockInitialValues(
    appName: 'ruby',
    packageName: 'solutions.jini.ruby',
    version: '1.0.0',
    buildNumber: '2',
    buildSignature: '',
  );
  await tester.runAsync(Art.load);
  await loadGameFonts(tester);
  tester.view.physicalSize = run.size * 2;
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);
  Progress.init(MemoryStore());
  speak(run.language);
  Progress.language.value = run.language;

  Future<void> settle() async {
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();
  }

  final seen = <String>{};
  void words0(String head) {
    final lines = <String>[];
    for (final w in tester.widgetList<RichText>(find.byType(RichText))) {
      final s = w.text.toPlainText().trim();
      if (s.isEmpty || seen.contains(s)) continue;
      seen.add(s);
      lines.add(s.replaceAll('\n', ' / '));
    }
    log.writeln('- $head: ${lines.join(' | ')}');
  }

  Future<void> save(String step) async {
    n++;
    final name = '${n.toString().padLeft(3, '0')}_$step';
    await tester.runAsync(() async {
      final boundary =
          _boundary.currentContext!.findRenderObject()!
              as RenderRepaintBoundary;
      final image = await boundary.toImage();
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      File('$dir/$name.png')
        ..createSync(recursive: true)
        ..writeAsBytesSync(bytes!.buffer.asUint8List());
    });
    words0(name);
  }

  NavigatorState nav() =>
      tester.state<NavigatorState>(find.byType(Navigator).first);

  Future<void> scrollShots(
    Finder scrollable,
    String step, {
    int most = 30,
  }) async {
    final state = tester.state<ScrollableState>(
      find
          .descendant(
            of: scrollable,
            matching: find.byType(Scrollable),
            matchRoot: true,
          )
          .first,
    );
    var at = 0.0;
    var k = 0;
    while (true) {
      state.position.jumpTo(at.clamp(0, state.position.maxScrollExtent));
      await settle();
      await save('${step}_${k++}');
      if (at >= state.position.maxScrollExtent || k >= most) break;
      at += state.position.viewportDimension * 0.85;
    }
    state.position.jumpTo(0);
    await settle();
  }

  Finder vertical(Finder of) => find
      .descendant(
        of: of,
        matching: find.byWidgetPredicate(
          (Widget w) =>
              w is Scrollable && w.axisDirection == AxisDirection.down,
        ),
      )
      .first;

  Future<void> menu(String value) async {
    await tester.tap(find.byType(AppMenu).last);
    await settle();
    final item = find.byWidgetPredicate(
      (Widget w) =>
          (w is PopupMenuItem<String> && w.value == value) ||
          (w is CheckedPopupMenuItem<String> && w.value == value),
    );
    await tester.tap(item.first);
    await settle();
  }

  // Every shaded word on the cards: areas, objects, terms.
  Future<void> terms(String tag) async {
    final taps = <String, TapGestureRecognizer>{};
    final cardList = find
        .ancestor(
          of: find.byType(PersonCard).first,
          matching: find.byType(Scrollable),
        )
        .first;
    for (final w in tester.widgetList<RichText>(
      find.descendant(of: cardList, matching: find.byType(RichText)),
    )) {
      w.text.visitChildren((InlineSpan span) {
        if (span is TextSpan &&
            span.recognizer is TapGestureRecognizer &&
            span.text != null) {
          taps.putIfAbsent(
            span.text!.trim(),
            () => span.recognizer! as TapGestureRecognizer,
          );
        }
        return true;
      });
    }
    log.writeln('## shaded words: ${taps.keys.join(' | ')}');
    var t = 0;
    for (final entry in taps.entries) {
      if (t >= 10) break;
      entry.value.onTap!();
      await settle();
      await save(
        '${tag}_term_${t++}_${entry.key.replaceAll(RegExp('[^A-Za-z0-9]'), '_')}',
      );
      await nav().maybePop();
      await settle();
    }
  }

  // The main page.
  await tester.pumpWidget(
    RepaintBoundary(key: _boundary, child: const DetectiveSudokuApp()),
  );
  await settle();
  await scrollShots(find.byKey(const ValueKey<String>('home-scroll')), 'home');

  // The menu, and each entry.
  await tester.tap(find.byType(AppMenu).last);
  await settle();
  await save('menu');
  await tester.tapAt(const Offset(4, 4));
  await settle();
  await menu('letters');
  await tester.tap(find.byType(AppMenu).last);
  await settle();
  await save('menu_letters');
  await tester.tapAt(const Offset(4, 4));
  await settle();
  await menu('numbers');
  await menu('sound');
  await menu('vibration');
  await tester.tap(find.byType(AppMenu).last);
  await settle();
  await save('menu_all_off');
  await tester.tapAt(const Offset(4, 4));
  await settle();
  // A case seen with letters and without numbers.
  await openDoor(tester, run.mode);
  await settle();
  final firstEasy = parseCase(packsFor(run.mode)['easy']!.first);
  final rowEasy = find.byKey(ValueKey<String>(firstEasy.id));
  await tester.tap(rowEasy);
  await settle();
  await save('case_letters_no_numbers');
  await terms('easy');
  nav().pop();
  await settle();
  nav().pop();
  await settle();
  await menu('heads');
  await menu('numbers');
  await menu('sound');
  await menu('vibration');
  await menu('language');
  await save('languages');
  final list = find.byKey(const ValueKey<String>('language-list'));
  if (list.evaluate().isNotEmpty) {
    await scrollShots(
      vertical(find.byKey(const ValueKey<String>('languages'))),
      'languages_scroll',
      most: 4,
    );
  }
  final mine = find.byKey(ValueKey<String>('language-${run.language.code}'));
  await tester.ensureVisible(mine);
  await settle();
  await tester.tap(mine);
  await settle();
  await save('languages_closed');

  // The glossary, every card.
  await menu('glossary');
  await save('glossary');
  await scrollShots(find.byType(Scrollable).last, 'glossary', most: 60);
  nav().pop();
  await settle();

  if (run.full) {
    await menu('licenses');
    await save('licences');
    await scrollShots(find.byType(Scrollable).last, 'licences', most: 3);
    nav().pop();
    await settle();
  }
  await menu('about');
  await save('about');
  final close = find.byKey(const ValueKey<String>('about-close'));
  if (close.evaluate().isNotEmpty) {
    await tester.tap(close);
  } else {
    await nav().maybePop();
  }
  await settle();

  // The doors: each mode's list, each tab.
  for (final mode in run.full ? Mode.values : <Mode>[run.mode]) {
    await openDoor(tester, mode);
    await settle();
    await save('list_${mode.name}');
    final tabs = find.descendant(
      of: find.byType(TabBar),
      matching: find.byType(Tab),
    );
    final count = tabs.evaluate().length;
    for (var i = 0; i < count; i++) {
      await tester.ensureVisible(tabs.at(i));
      await settle();
      await tester.tap(tabs.at(i));
      await settle();
      await save('list_${mode.name}_tab$i');
    }
    nav().pop();
    await settle();
  }
  await openDoor(tester, run.mode);
  await settle();

  CaseSession session() => tester
      .widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')))
      .session;

  Future<void> solve(String step) async {
    final s = session();
    final c = s.c;
    final sol = c.solution!;
    // The last by taps, so the screen sees it.
    final last = c.people.length - 1 == c.silent
        ? c.people.length - 2
        : c.people.length - 1;
    for (var p = 0; p < c.people.length; p++) {
      if (p != last) s.place(p, sol[p]);
    }
    final card = find.byKey(ValueKey<String>('person-${c.people[last].id}'));
    await tester.ensureVisible(card);
    await settle();
    await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
    await settle();
    await tapSquare(tester, c, sol[last]);
    await settle();
    await tester.pump(const Duration(seconds: 3));
    await settle();
    log.writeln('  solved ${c.id}: ${s.solved}');
    await save(step);
  }

  // The first case of Very easy: shaded words, solved, "Next case".
  final veryEasy = find.descendant(
    of: find.byType(TabBar),
    matching: find.text(tierLabel(Tier.tutorial)),
  );
  await tester.ensureVisible(veryEasy.first);
  await tester.tap(veryEasy.first);
  await settle();
  final pack = packsFor(run.mode)['tutorial']!;
  final c0 = parseCase(pack.first);
  await tester.tap(find.byKey(ValueKey<String>(c0.id)));
  await settle();
  await save('case_open');

  await terms('vez');

  await solve('solved_first');
  final next = find.byKey(const ValueKey<String>('solved-next'));
  if (next.evaluate().isNotEmpty) {
    await tester.ensureVisible(next);
    await tester.tap(next);
    await settle();
    await save('next_case');
  }
  nav().pop();
  await settle();
  await save('list_after_solve_tick');

  if (run.full) {
    // The last case of Easy: "Generate another".
    final easyTab = find.descendant(
      of: find.byType(TabBar),
      matching: find.text(tierLabel(Tier.easy)),
    );
    await tester.ensureVisible(easyTab.first);
    await tester.tap(easyTab.first);
    await settle();
    final easy = packsFor(run.mode)['easy']!;
    final cl = parseCase(easy.last);
    final rowLast = find.byKey(ValueKey<String>(cl.id));
    await tester.scrollUntilVisible(
      rowLast,
      2000,
      scrollable: vertical(find.byType(TabBarView)),
    );
    await settle();
    await save('list_easy_end');
    final random = find.byKey(const ValueKey<String>('random-easy'));
    if (random.evaluate().isNotEmpty) {
      await tester.ensureVisible(random);
      await settle();
      await save('list_easy_random_button');
    }
    await tester.tap(rowLast);
    await settle();
    await solve('solved_last_easy');
    final another = find.byKey(const ValueKey<String>('solved-another'));
    if (another.evaluate().isNotEmpty) {
      await tester.ensureVisible(another);
      await tester.tap(another);
      await settle();
      await save('generated_another');
      await solve('generated_another_solved');
    }
    nav().pop();
    await settle();
    await save('list_after_random');
    if (random.evaluate().isNotEmpty) {
      await tester.scrollUntilVisible(
        random,
        2000,
        scrollable: vertical(find.byType(TabBarView)),
      );
      await tester.tap(random);
      await settle();
      await save('generated_from_list');
      nav().pop();
      await settle();
    }
  }
  File('$dir/log.md')
    ..createSync(recursive: true)
    ..writeAsStringSync(log.toString());
  expect(tester.takeException(), isNull);
}
