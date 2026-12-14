// The rules of each mode on its door of the main page, and the page
// scrolling up and down (owner, 2026-12-08: "the main page with 3 modes
// (detective cat and christmas) should contain the rules that currently
// appear in the three dot menu. I mean the panels should contain the rules
// inline below the characters and the whole page should be swipeable up
// and down to see all the modes"; APP-UX-017, APP-UX-028). The menu has no
// rules entries since. Pictures of the main page, scrolled to its top, its
// middle and its foot, upright and on its side, in English, German, Polish
// and Portuguese, are written when RUBY_SHOTS names a folder:
//
//   RUBY_SHOTS=output/home_rules flutter test test/screens/home_rules_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/mode_rules.dart';

import '../support/doors.dart';
import '../support/fonts.dart';
import '../support/languages.dart';

final GlobalKey _boundary = GlobalKey();
final Finder _scroll = find.byKey(const ValueKey<String>('home-scroll'));

void _screen(WidgetTester tester, Size logical, double ratio) {
  tester.view.physicalSize = logical * ratio;
  tester.view.devicePixelRatio = ratio;
}

Future<void> _home(WidgetTester tester, Language language) async {
  speak(language);
  Progress.language.value = language;
  await tester.pumpWidget(
    RepaintBoundary(
      key: _boundary,
      child: DetectiveSudokuApp(key: ValueKey<String>(language.code)),
    ),
  );
  await tester.pumpAndSettle();
}

ScrollPosition _position(WidgetTester tester) => tester
    .state<ScrollableState>(
      find.descendant(of: _scroll, matching: find.byType(Scrollable)),
    )
    .position;

Future<void> _save(WidgetTester tester, String dir, String name) async {
  await tester.runAsync(() async {
    final boundary =
        _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(
      pixelRatio: tester.view.devicePixelRatio,
    );
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    File('$dir/$name.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

void main() {
  setUp(() => Progress.init(MemoryStore()));
  tearDown(() {
    dropTestWordings();
    Progress.language.value = Language.enGb;
  });

  for (final language in Language.values) {
    testWidgets('APP-UX-017 the main page in ${language.code}: each door '
        'shows its one rule under its heads, a head beside the line, '
        'nothing overflows upright or on its side', (tester) async {
      addTearDown(tester.view.reset);
      for (final size in <Size>[
        const Size(360, 780),
        const Size(411, 914),
        const Size(914, 411),
        const Size(640, 360),
      ]) {
        _screen(tester, size, 1);
        await _home(tester, language);
        final why = '${language.code} $size';
        expect(tester.takeException(), isNull, reason: why);
        for (final mode in HomeScreen.doors) {
          // One line per door since 2026-12-10 (APP-UX-028).
          final rules = <(String, String)>[words.doorRule(mode)];
          final heads = tester.getRect(
            find.descendant(
              of: door(mode),
              // The scene since 2026-12-14, the drawn door from 2026-12-12,
              // the heads before.
              matching: find.byKey(const ValueKey<String>('door-picture')),
            ),
          );
          for (final (int i, (String line, String about)) in rules.indexed) {
            final row = find.descendant(
              of: door(mode),
              matching: find.byKey(ValueKey<String>('rule-${mode.name}-$i')),
            );
            expect(row, findsOneWidget, reason: '$why ${mode.name} $i');
            final text = find.descendant(of: row, matching: find.text(line));
            expect(text, findsOneWidget, reason: '$why $line');
            // Under the heads; the head (here the stand-in icon: no art is
            // loaded) on the left of the words.
            expect(tester.getRect(row).top, greaterThan(heads.bottom));
            final head = find.descendant(
              of: row,
              matching: find.byKey(ValueKey<String>('rule-icon-$about')),
            );
            expect(head, findsOneWidget, reason: '$why $line');
            expect(
              tester.getRect(head).right,
              lessThan(tester.getRect(text).left),
            );
            // Inside its door.
            expect(
              tester
                  .getRect(door(mode))
                  .inflate(0.5)
                  .contains(tester.getRect(text).bottomRight),
              isTrue,
              reason: '$why $line',
            );
          }
        }
        // One under the other, never wider than a reader's line.
        for (var i = 1; i < HomeScreen.doors.length; i++) {
          final above = tester.getRect(door(HomeScreen.doors[i - 1]));
          final below = tester.getRect(door(HomeScreen.doors[i]));
          expect(
            below.top - above.bottom,
            closeTo(HomeScreen.doorGap, 0.01),
            reason: why,
          );
          expect(below.width, lessThanOrEqualTo(HomeScreen.doorWidth));
          expect(below.center.dx, closeTo(above.center.dx, 0.01));
        }
      }
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('APP-UX-017 the page scrolls up and down to the last door, '
      'and a tap anywhere on a door, its rules too, opens its mode', (
    tester,
  ) async {
    addTearDown(tester.view.reset);
    // A short phone: with one rule per door (2026-12-10, APP-UX-028) the
    // three doors fit 360x780 in English, so 360x560 to have a scroll.
    _screen(tester, const Size(360, 560), 1);
    await _home(tester, Language.enGb);
    // Longer than the screen: the Christmas door's foot below it.
    expect(tester.getRect(door(Mode.christmas)).bottom, greaterThan(560));
    expect(_position(tester).maxScrollExtent, greaterThan(0));
    await tester.drag(_scroll, const Offset(0, -2000));
    await tester.pumpAndSettle();
    // At the foot of the page, the last door's foot on the screen.
    final christmas = tester.getRect(door(Mode.christmas));
    expect(christmas.bottom, lessThanOrEqualTo(560 - HomeScreen.doorGap));
    // A tap on the rule line of Christmas opens Christmas.
    final rules = <(String, String)>[words.doorRule(Mode.christmas)];
    await tester.tap(
      find.descendant(
        of: door(Mode.christmas),
        matching: find.text(rules.last.$1),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(ModeListScreen), findsOneWidget);
    expect(Progress.mode.value, Mode.christmas);
    await tester.pageBack();
    await tester.pumpAndSettle();
    // Back up, and a tap on the Detective door's name opens Detective.
    await tester.drag(_scroll, const Offset(0, 2000));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: door(Mode.detective),
        matching: find.text(words.modeLabel(Mode.detective)),
      ),
    );
    await tester.pumpAndSettle();
    expect(Progress.mode.value, Mode.detective);
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-UX-028 the menu has no rules entries any more, on the '
      'main page or a list', (tester) async {
    addTearDown(tester.view.reset);
    _screen(tester, const Size(411, 914), 1);
    await _home(tester, Language.enGb);
    Future<void> noRules(String where) async {
      await tester.tap(find.byType(AppMenu).last);
      await tester.pumpAndSettle();
      expect(find.text(words.glossaryLabel), findsOneWidget, reason: where);
      for (final mode in Mode.values) {
        expect(
          find.text(words.rulesMenuLabel(mode)),
          findsNothing,
          reason: '$where ${mode.name}',
        );
      }
      Navigator.of(tester.element(find.text(words.glossaryLabel))).pop();
      await tester.pumpAndSettle();
    }

    await noRules('the main page');
    await openDoor(tester, Mode.cat);
    await noRules('the cats list');
  });

  testWidgets('APP-UX-028 each door shows one rule only: the row rule for '
      'the detectives, the water for the cats, Frosty at Christmas; no '
      'other rule anywhere on the page', (tester) async {
    _screen(tester, const Size(411, 914), 1);
    await _home(tester, Language.enGb);
    const shown = <Mode, String>{
      Mode.detective: 'Never two people in one row or one column.',
      Mode.cat: "Cats don't go in the water.",
      Mode.christmas: 'Frosty never goes indoors or into vehicles.',
    };
    for (final mode in Mode.values) {
      expect(words.doorRule(mode).$1, shown[mode], reason: mode.name);
      for (final (String line, _) in words.modeRules(mode)) {
        await tester.scrollUntilVisible(
          door(mode),
          200,
          scrollable: find.descendant(
            of: _scroll,
            matching: find.byType(Scrollable),
          ),
        );
        expect(
          find.text(line),
          line == shown[mode] ? findsOneWidget : findsNothing,
          reason: '${mode.name}: $line',
        );
      }
    }
    // In every language the door's row is the right one.
    for (final w in wordings.values) {
      expect(w.doorRule(Mode.detective), w.modeRules(Mode.detective).first);
      expect(w.doorRule(Mode.cat).$1, w.catsWaterRule, reason: w.language.name);
      expect(w.doorRule(Mode.christmas).$2, 'frosty', reason: w.language.name);
    }
  });

  test('APP-UX-028 every rule of every mode is about somebody the door can '
      'draw, and the first drawing named for each is in assets/art/', () {
    const known = <String>{
      'person',
      'cat',
      'mouse',
      'reindeer',
      'frosty',
      'friend',
      'character',
      'thing',
    };
    for (final language in Language.values) {
      final w = wordings[language]!;
      for (final mode in Mode.values) {
        for (final (String line, String about) in w.modeRules(mode)) {
          expect(known, contains(about), reason: '${language.code} $line');
          final heads = rulesHeads(about, mode);
          expect(heads, isNotEmpty, reason: about);
          expect(
            File('assets/art/${heads.first}.png').existsSync(),
            isTrue,
            reason: '$about in ${mode.name}: ${heads.first}',
          );
        }
      }
    }
    // The find of each mode: the ruby, the mouse, the present.
    expect(rulesHeads('thing', Mode.detective), <String>['things/ruby']);
    expect(rulesHeads('thing', Mode.cat), <String>['cats/victim']);
    expect(rulesHeads('thing', Mode.christmas), <String>[
      'christmas/lost_present',
    ]);
  });

  testWidgets('APP-UX-017 pictures of the main page with its rules, '
      'scrolled, upright and on its side, with RUBY_SHOTS', (tester) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await loadGameFonts(tester);
    WidgetsApp.debugAllowBannerOverride = false;
    addTearDown(() => WidgetsApp.debugAllowBannerOverride = true);
    addTearDown(tester.view.reset);
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    for (final language in <Language>[
      Language.enGb,
      Language.de,
      Language.pl,
      Language.ptBr,
    ]) {
      for (final (String tag, Size size, double ratio)
          in <(String, Size, double)>[
            ('portrait', const Size(412, 915), 2.6),
            ('landscape', const Size(914, 411), 2.6),
          ]) {
        _screen(tester, size, ratio);
        await _home(tester, language);
        expect(tester.takeException(), isNull, reason: '${language.code} $tag');
        // The height of each door, written beside the pictures.
        File('$dir/heights.txt')
          ..createSync(recursive: true)
          ..writeAsStringSync(
            '${language.code} $tag: ${<String>[for (final mode in HomeScreen.doors) '${mode.name} ${tester.getRect(door(mode)).height.round()}'].join(', ')}\n',
            mode: FileMode.append,
          );
        final position = _position(tester);
        final end = position.maxScrollExtent;
        for (final (String at, double offset) in <(String, double)>[
          ('1_top', 0),
          ('2_middle', end / 2),
          ('3_bottom', end),
        ]) {
          position.jumpTo(offset);
          await tester.pumpAndSettle();
          await _save(tester, dir, '${language.code}_${tag}_$at');
        }
      }
    }
    await tester.pumpWidget(const SizedBox());
  });
}
