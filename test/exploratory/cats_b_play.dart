// Exploratory campaign B (owner, 2026-12-08: "Improve the gameplay
// experience for the end user"): Cats mode, every level and a case made on
// request, in German, French and Italian, on a foldable phone folded
// (344 x 882) and unfolded (673 x 841), upright and on its side. Each game
// is opened from the main page through the Cats door and played as a
// player would: a wrong piece, a right one, a clash, the player's crosses
// (taps and a drag), undo, Start again, the hint, the lightbulbs, a long
// press on an object, a tap on an area's tag and on the water, the
// shaded words, the menu, the solved card in both orientations and "Next
// case". A picture at every step and the words of the screen go to
// output/explore_campaign/B/games/<game>/ in the main checkout. The three
// cats_b_<lang>_play_test.dart files run it only when RUBY_EXPLORE is set.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/lang/catalogue.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/objects.dart' show holdsWater;
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/app_menu.dart';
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

/// A case with an object that holds water (the bath line went 2026-12-12).
bool hasBath(CaseDef c) => c.cells.any((x) => holdsWater(c, x.kind));

const String outRoot = '../../../output/explore_campaign/B/games';

final GlobalKey _boundary = GlobalKey();

/// The four screens of a foldable phone.
enum Screen {
  foldedUp('folded-portrait', Size(344, 882)),
  openUp('unfolded-portrait', Size(673, 841)),
  foldedSide('folded-landscape', Size(882, 344)),
  openSide('unfolded-landscape', Size(841, 673));

  const Screen(this.label, this.size);
  final String label;
  final Size size;

  /// The same phone turned.
  Screen get turned => switch (this) {
    foldedUp => foldedSide,
    foldedSide => foldedUp,
    openUp => openSide,
    openSide => openUp,
  };
}

/// One game of the campaign.
class Game {
  const Game(this.language, this.tier, this.screen, {this.random = false});
  final Language language;
  final Tier tier;
  final Screen screen;
  final bool random;
  String get name =>
      '${language.code}_${random ? 'random-' : ''}${tier.name}_${screen.label}';
}

/// The games of [language]: every level, and one case made on request.
List<Game> gamesOf(Language language) {
  final shift = <Language, int>{Language.de: 0, Language.fr: 1, Language.it: 2}[
      language]!;
  final out = <Game>[];
  for (var t = 0; t < Tier.values.length; t++) {
    out.add(Game(language, Tier.values[t],
        Screen.values[(t + shift) % Screen.values.length]));
  }
  out.add(Game(
    language,
    <Language, Tier>{
      Language.de: Tier.easy,
      Language.fr: Tier.tutorial,
      Language.it: Tier.normal,
    }[language]!,
    Screen.values[(shift + 2) % Screen.values.length],
    random: true,
  ));
  return out;
}

/// The case of a game: German takes one with a bathtub, French one with
/// water and the last of Expert (for "Generate another"), Italian the one
/// with the most kinds of statement.
String pickCase(Game g) {
  final pack = packsFor(Mode.cat)[g.tier.name]!;
  if (g.language == Language.fr && g.tier == Tier.expert) return pack.last;
  String? best;
  var most = -1;
  for (final t in pack) {
    final c = parseCase(t);
    final kinds = {for (final x in <Clue>[...c.clues, ...c.extras]) kindOf(x)};
    final water = c.areas.any((AreaDef a) => a.closed);
    final score = switch (g.language) {
      Language.de => (hasBath(c) ? 100 : 0) + kinds.length,
      Language.fr => (water ? 100 : 0) + (c.climb.isNotEmpty ? 50 : 0) +
          kinds.length,
      _ => kinds.length,
    };
    if (score > most) {
      most = score;
      best = t;
    }
  }
  return best!;
}

Future<void> playGame(WidgetTester tester, Game g) async {
  final dir = '$outRoot/${g.name}';
  final log = StringBuffer('# ${g.name}\n');
  final seen = <String>{};
  final errors = <String>[];
  var n = 0;
  var step = 'start';
  var screen = g.screen;

  final oldError = FlutterError.onError;
  FlutterError.onError = (FlutterErrorDetails d) {
    errors.add('$step: ${d.exceptionAsString().split('\n').take(3).join(' ')}');
  };
  try {
    PackageInfo.setMockInitialValues(
      appName: 'ruby',
      packageName: 'solutions.jini.ruby',
      version: '0.1.0',
      buildNumber: '1',
      buildSignature: '',
    );
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    void setScreen(Screen s) {
      screen = s;
      tester.view.physicalSize = s.size * 3;
      tester.view.devicePixelRatio = 3;
    }

    setScreen(g.screen);
    addTearDown(tester.view.reset);
    Progress.init(MemoryStore());
    final here = speak(g.language);
    Progress.language.value = g.language;
    ReadyCases.wanted = () => <(Tier, Mode)>[];
    ReadyCases.maker = (Tier tier, {required Mode mode}) async =>
        RandomCases.make(tier, 11, mode: mode);
    RandomCases.catInBackground = (Tier tier) async =>
        RandomCases.make(tier, 11, mode: Mode.cat);

    void dump(String name) {
      final lines = <String>[];
      for (final w in tester.widgetList<RichText>(find.byType(RichText))) {
        final s = w.text.toPlainText().trim();
        if (s.isEmpty || seen.contains(s)) continue;
        seen.add(s);
        lines.add(s.replaceAll('\n', ' / '));
      }
      log.writeln('## $name');
      for (final l in lines) {
        log.writeln('- $l');
      }
    }

    Future<void> save(String name) async {
      step = name;
      n++;
      final file = '${n.toString().padLeft(3, '0')}_${name}_${screen.label}';
      final shrink = screen.size.width > 600 || screen.size.height > 600
          ? 1.0
          : 1.25;
      await tester.runAsync(() async {
        final boundary = _boundary.currentContext!.findRenderObject()!
            as RenderRepaintBoundary;
        final image = await boundary.toImage(pixelRatio: shrink);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        File('$dir/$file.png')
          ..createSync(recursive: true)
          ..writeAsBytesSync(bytes!.buffer.asUint8List());
      });
      dump(file);
    }

    Future<void> settle() async {
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pumpAndSettle();
    }

    Future<void> pop() async {
      await tester.state<NavigatorState>(find.byType(Navigator).first)
          .maybePop();
      await settle();
    }

    Future<void> turn(String name) async {
      setScreen(screen.turned);
      await settle();
      await save('${name}_turned');
      setScreen(screen.turned);
      await settle();
    }

    final first = g.tier == Tier.tutorial && !g.random;

    // The main page and its doors with their rules.
    await tester.pumpWidget(
      RepaintBoundary(key: _boundary, child: const DetectiveSudokuApp()),
    );
    await settle();
    await save('home');
    if (first) {
      final home = find.byKey(const ValueKey<String>('home-scroll'));
      if (home.evaluate().isNotEmpty) {
        final st = tester.state<ScrollableState>(find
            .descendant(of: home, matching: find.byType(Scrollable))
            .first);
        var k = 0;
        while (st.position.pixels < st.position.maxScrollExtent && k < 8) {
          st.position.jumpTo((st.position.pixels +
                  st.position.viewportDimension * 0.8)
              .clamp(0, st.position.maxScrollExtent));
          await settle();
          await save('home_scroll_${k++}');
        }
        st.position.jumpTo(0);
        await settle();
      }
      await turn('home');
    }
    await openDoor(tester, Mode.cat);
    await settle();
    await save('list');
    final tab = find.descendant(
      of: find.byType(TabBar),
      matching: find.text(tierLabel(g.tier)),
    );
    await tester.ensureVisible(tab.first);
    await settle();
    await tester.tap(tab.first);
    await settle();
    await save('list_${g.tier.name}');
    final listScroll = find
        .descendant(
          of: find.byType(TabBarView),
          matching: find.byWidgetPredicate(
            (Widget w) =>
                w is Scrollable && w.axisDirection == AxisDirection.down,
          ),
        )
        .first;
    if (g.random) {
      final button = find.byKey(ValueKey<String>('random-${g.tier.name}'));
      await tester.scrollUntilVisible(button, 300, scrollable: listScroll);
      await settle();
      await save('list_random_button');
      await tester.tap(button);
      await tester.pump();
      await settle();
    } else {
      final id = parseCase(pickCase(g)).id;
      final row = find.byKey(ValueKey<String>(id));
      await tester.scrollUntilVisible(row, 200, scrollable: listScroll);
      await settle();
      await save('list_row');
      await tester.tap(row);
      await settle();
    }
    CaseSession session() => tester
        .widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')))
        .session;
    final c = session().c;
    log.writeln('## case ${c.id} "${c.title}" ${c.grids.length} grid(s), '
        'bath=${hasBath(c)}, water=${c.areas.any((AreaDef a) => a.closed)}, '
        'climb=${c.climb.map((int k) => c.kinds[k].name).toList()}');
    await save('case');
    await turn('case');

    // The words in English beside the language's.
    final en = wordings[Language.enGb]!;
    log.writeln('## statements, English | ${g.language.code}');
    for (final clue in <Clue>[...c.clues, ...c.extras]) {
      final who = clue.subject == null ? '-' : c.people[clue.subject!].name;
      log
        ..writeln('- [$who] ${kindOf(clue)}')
        ..writeln('  EN: ${en.clue(c, clue, Mode.cat)}')
        ..writeln('  ${g.language.code}: ${here.clue(c, clue, Mode.cat)}');
    }
    useTestWording(en);
    final rulesEn = describeRules(c, Mode.cat);
    useTestWording(here);
    final rulesHere = describeRules(c, Mode.cat);
    for (var i = 0; i < rulesHere.length; i++) {
      log
        ..writeln('- rule')
        ..writeln('  EN: ${i < rulesEn.length ? rulesEn[i] : '?'}')
        ..writeln('  ${g.language.code}: ${rulesHere[i]}');
    }

    // The title, from a tap on the bar.
    final top = find.byKey(const ValueKey<String>('case-bar-top'));
    if (top.evaluate().isNotEmpty) {
      await tester.tap(top.first, warnIfMissed: false);
      await tester.pump(const Duration(milliseconds: 300));
      await save('title');
      await settle();
    }

    Finder list() => find
        .ancestor(
            of: find.byType(PersonCard).first,
            matching: find.byType(Scrollable))
        .first;

    Future<void> scrollShots(String name) async {
      final state = tester.state<ScrollableState>(list());
      final view = state.position.viewportDimension;
      var at = 0.0;
      var k = 0;
      while (true) {
        state.position.jumpTo(at.clamp(0, state.position.maxScrollExtent));
        await settle();
        await save('${name}_${k++}');
        if (at >= state.position.maxScrollExtent || k > 10) break;
        at += view * 0.85;
      }
      state.position.jumpTo(0);
      await settle();
    }

    await scrollShots('statements');

    // A tap on each area's tag, and on the water; a long press on objects.
    final (geometry, box) = gridOnScreen(tester, c, 0);
    final tabs = areaTabs(c, geometry, tinyFace);
    log.writeln('## tags: ${[
      for (final t in tabs)
        [
          t.name,
          if (t.turned) '(turned)',
          if (t.bottom) '(bottom)',
          if (t.most != null) '(cut)',
        ].join(' '),
    ]}');
    if (tabs.isNotEmpty) {
      await tester.tapAt(box.topLeft + tabs.first.box.center);
      await settle();
      await save('tag_tap');
    }
    final water = <int>[
      for (var x = 0; x < c.cells.length; x++)
        if (c.cells[x].grid == 0 && c.isClosed(x)) x,
    ];
    if (water.isNotEmpty) {
      await tapSquare(tester, c, water.first);
      await settle();
      await save('water_tap');
    }
    final objects = <int, int>{};
    for (var x = 0; x < c.cells.length; x++) {
      final k = c.cells[x].kind;
      if (k >= 0 && c.cells[x].grid == 0) objects.putIfAbsent(k, () => x);
    }
    var lp = 0;
    for (final e in objects.entries) {
      if (lp >= 3 && c.kinds[e.key].name != 'bathtub') continue;
      await tester.longPressAt(squareCentre(tester, c, e.value));
      await settle();
      await save('object_${c.kinds[e.key].name.replaceAll(' ', '-')}');
      await pop();
      lp++;
    }

    // The shaded words.
    final taps = <String, TapGestureRecognizer>{};
    for (final w in tester.widgetList<RichText>(
      find.descendant(of: list(), matching: find.byType(RichText)),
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
      if (t >= (first ? 8 : 3)) break;
      entry.value.onTap!();
      await settle();
      await save('term_${t++}');
      await pop();
    }

    // Pieces: one wrong, one on a bath or other object closed to cats, one
    // right, one in its row.
    final sol = c.solution!;
    bool free(int x) =>
        c.canOccupy(x) && !session().pos.contains(x);
    Future<void> place(int p, int cell) async {
      final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
      await tester.ensureVisible(card);
      await settle();
      await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
      await settle();
      await tapSquare(tester, c, cell);
      await settle();
    }

    final speakers = <int>[
      for (var p = 0; p < c.people.length; p++)
        if (p != c.silent) p,
    ];
    final a = speakers[0];
    final b = speakers[1 % speakers.length];
    final d = speakers[2 % speakers.length];
    final blocked = <int>[
      for (var x = 0; x < c.cells.length; x++)
        if (c.cells[x].grid == 0 &&
            c.cells[x].kind >= 0 &&
            !c.canOccupy(x))
          x,
    ];
    blocked.sort((int x, int y) =>
        (c.kinds[c.cells[y].kind].name == 'bathtub' ? 1 : 0) -
        (c.kinds[c.cells[x].kind].name == 'bathtub' ? 1 : 0));
    if (blocked.isNotEmpty) {
      await place(a, blocked.first);
      await save('blocked_${c.kinds[c.cells[blocked.first].kind].name.replaceAll(' ', '-')}');
    }
    final wrong = List<int>.generate(c.cells.length, (int i) => i).firstWhere(
      (int x) =>
          c.cells[x].grid == c.cells[sol[a]].grid &&
          free(x) &&
          x != sol[a] &&
          c.cells[x].area != c.cells[sol[a]].area,
    );
    await place(a, wrong);
    log.writeln('## placed ${c.people[a].name} wrongly on '
        '${c.cells[wrong].row},${c.cells[wrong].col}; '
        'misplaced=${session().misplaced(a)}');
    await save('wrong_piece');
    final card = find.byKey(ValueKey<String>('person-${c.people[a].id}'));
    await tester.ensureVisible(card);
    await settle();
    await save('wrong_piece_card');
    await tester.tap(find.byTooltip(words.hintButton));
    await settle();
    await save('hint_wrong');
    final toLast = find.byKey(const ValueKey<String>('hint-last'));
    if (toLast.evaluate().isNotEmpty) {
      await tester.ensureVisible(toLast);
      await tester.tap(toLast);
      await settle();
      await save('hint_wrong_last');
    }
    final close = find.byKey(const ValueKey<String>('hint-close'));
    if (close.evaluate().isNotEmpty) {
      await tester.tap(close);
      await settle();
    }
    await place(b, sol[b]);
    await save('right_piece');
    final clash = List<int>.generate(c.cells.length, (int i) => i).firstWhere(
      (int x) =>
          free(x) && c.cells[x].row == c.cells[sol[b]].row &&
          c.cells[x].grid == c.cells[sol[b]].grid && x != sol[d],
      orElse: () => -1,
    );
    if (clash >= 0 && d != b) {
      await place(d, clash);
      await save('clash_piece');
    }
    await scrollShots('marks');
    await turn('marks');

    // X mode: two taps, then a drag over a row.
    await setXMode(tester, on: true);
    await save('x_mode_on');
    final empty = <int>[
      for (var x = 0; x < c.cells.length; x++)
        if (c.cells[x].grid == 0 && free(x) && c.cells[x].kind < 0) x,
    ];
    if (empty.length > 2) {
      await tapSquare(tester, c, empty[empty.length ~/ 2]);
      await settle();
      await tapSquare(tester, c, empty.last);
      await settle();
      await save('x_taps');
    }
    final row0 = <int>[
      for (var x = 0; x < c.cells.length; x++)
        if (c.cells[x].grid == 0 && c.cells[x].row == c.grids[0].rows - 1) x,
    ];
    if (row0.length > 2) {
      await dragCrosses(tester, c, row0.first, row0.sublist(1));
      await settle();
      await save('x_drag');
    }
    await setXMode(tester, on: false);
    await settle();

    // Undo, start again, undo the start again.
    await tester.tap(find.byTooltip(words.undoButton));
    await settle();
    await save('undo');
    await tester.tap(find.byTooltip(words.restartButton));
    await settle();
    await save('restart');
    await tester.tap(find.byTooltip(words.undoButton));
    await settle();
    await save('restart_undone');
    await tester.tap(find.byTooltip(words.restartButton));
    await settle();

    // A whole hint, step by step, from the empty board.
    final s0 = session();
    final h = s0.hint()!;
    final walk = hintWalk(c, s0.pos, h);
    log.writeln('## hint: ${c.people[walk.person].name} -> cell ${walk.cell} '
        '(solution ${sol[walk.person]}), ${walk.steps.length} steps');
    await tester.tap(find.byTooltip(words.hintButton));
    await settle();
    await save('hint_0');
    var k = 1;
    while (true) {
      final next = find.byKey(const ValueKey<String>('hint-next'));
      if (next.evaluate().isEmpty || k > 20) break;
      await tester.ensureVisible(next);
      await tester.tap(next);
      await settle();
      await save('hint_$k');
      k++;
    }
    if (close.evaluate().isNotEmpty) {
      await tester.tap(close);
      await settle();
    }
    await place(walk.person, sol[walk.person]);
    await save('hint_followed');

    // The lightbulbs of the cards: every extra statement.
    var opened = 0;
    while (opened < 30) {
      final more = find.byTooltip(words.moreButton);
      if (more.evaluate().isEmpty) break;
      await tester.ensureVisible(more.first);
      await settle();
      await tester.tap(more.first);
      await settle();
      opened++;
      if (opened == 1) await save('extra_first');
    }
    log.writeln('## extras opened: $opened');
    if (opened > 0) await scrollShots('extras');

    // The menu.
    Future<void> menu(String value, String name, {String? closeKey}) async {
      await tester.tap(find.byType(AppMenu).last);
      await settle();
      final item = find.byWidgetPredicate(
        (Widget w) =>
            (w is PopupMenuItem<String> && w.value == value) ||
            (w is CheckedPopupMenuItem<String> && w.value == value),
      );
      // On a low screen on its side the menu scrolls.
      await tester.ensureVisible(item.first);
      await settle();
      await tester.tap(item.first);
      await settle();
      await save(name);
      if (closeKey == null) return;
      if (find.byKey(ValueKey<String>(closeKey)).evaluate().isNotEmpty) {
        await tester.tap(find.byKey(ValueKey<String>(closeKey)));
        await settle();
      } else if (closeKey == 'pop') {
        await pop();
      }
    }

    await tester.tap(find.byType(AppMenu).last);
    await settle();
    await save('menu');
    await tester.tapAt(const Offset(5, 5));
    await settle();
    await menu('letters', 'letters');
    await menu('heads', 'heads');
    if (first) {
      await menu('numbers', 'numbers_toggled');
      await menu('numbers', 'numbers_back');
      await menu('language', 'menu_languages', closeKey: 'pop');
      await menu('glossary', 'glossary', closeKey: 'pop');
      await menu('about', 'about', closeKey: 'about-close');
    }

    // Solved: everybody but the last by the session, the last by a tap.
    final s = session();
    final last = speakers.last;
    for (var p = 0; p < c.people.length; p++) {
      if (p != last) s.place(p, sol[p]);
    }
    await place(last, sol[last]);
    await settle();
    final unticked = <String>[
      for (final clue in <Clue>[...c.clues, ...c.extras])
        if (s.markOf(clue) != ClueMark.met) here.clue(c, clue, Mode.cat),
    ];
    log.writeln('## solved=${s.solved}; finder ${c.people[s.answer].name}; '
        'not ticked: $unticked');
    await tester.pump(const Duration(seconds: 3));
    await settle();
    await save('solved');
    await turn('solved');
    await tester.pump(const Duration(seconds: 6));
    await settle();
    await save('solved_idle');
    final next = find.byKey(const ValueKey<String>('solved-next'));
    final another = find.byKey(const ValueKey<String>('solved-another'));
    if (next.evaluate().isNotEmpty) {
      await tester.ensureVisible(next);
      await tester.tap(next);
      await settle();
      await save('next_case');
    } else if (another.evaluate().isNotEmpty) {
      log.writeln('## "Generate another" offered');
      await tester.ensureVisible(another);
      await tester.tap(another);
      await tester.pump();
      await settle();
      await save('another_case');
    }
  } finally {
    FlutterError.onError = oldError;
    ReadyCases.reset();
    log.writeln('## errors (${errors.length})');
    for (final e in errors) {
      log.writeln('- $e');
    }
    File('$dir/words.md')
      ..createSync(recursive: true)
      ..writeAsStringSync(log.toString());
  }
}

void runGames(Language language) {
  tearDown(dropTestWordings);
  final explore = Platform.environment['RUBY_EXPLORE'];
  final only = Platform.environment['RUBY_B_ONLY'];
  for (final g in gamesOf(language)) {
    testWidgets('explore B ${g.name}, when RUBY_EXPLORE is set', (
      WidgetTester tester,
    ) async {
      if (explore == null) return;
      if (only != null && !g.name.contains(only)) return;
      await playGame(tester, g);
    });
  }
}
