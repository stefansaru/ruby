// Tablets, the glossary's search, the menu and the case lists (owner,
// 2026-12-09, by multiple choice on the campaign report: N4, R04 b, R22 a,
// R23 a, R25 a, R49 a; output/explore_campaign/REPORT.md). Pictures of
// tablets (800x1280, 1280x800, 1024x1366), a phone (412x915, and 915x412
// on its side) and a foldable open (673x841), in English, German and
// Polish, are written when RUBY_SHOTS names a folder:
//
//   RUBY_SHOTS=output/round9_tablet flutter test test/screens/tablet_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/theme/scale.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/term_picture.dart';

import '../support/doors.dart';
import '../support/fonts.dart';
import '../support/languages.dart';

final GlobalKey _boundary = GlobalKey();

void _screen(WidgetTester tester, Size logical, [double ratio = 1]) {
  tester.view.physicalSize = logical * ratio;
  tester.view.devicePixelRatio = ratio;
}

Future<void> _app(WidgetTester tester, Language language) async {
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

/// A glossary alone, in the game's theme, on a screen of the test's size.
Future<void> _glossary(WidgetTester tester, {Mode mode = Mode.detective}) =>
    tester.pumpWidget(
      MaterialApp(
        theme: themeFor(),
        builder: (context, child) => TypeScale(child: child!),
        home: GlossaryScreen(mode: mode),
      ),
    );

Future<void> _type(WidgetTester tester, String text) async {
  await tester.enterText(
    find.byKey(const ValueKey<String>('glossary-search')),
    text,
  );
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => Progress.init(MemoryStore()));
  tearDown(() {
    dropTestWordings();
    Progress.language.value = Language.enGb;
  });

  group('APP-ACC-002 the type of a tablet', () {
    test('APP-ACC-002 grows with the shorter side only: a phone, upright '
        'or on its side, keeps its type', () {
      expect(typeScaleFor(const Size(412, 915)), 1);
      expect(typeScaleFor(const Size(915, 412)), 1);
      expect(typeScaleFor(const Size(600, 960)), 1);
      expect(typeScaleFor(const Size(673, 841)), closeTo(1.073, 0.001));
      expect(typeScaleFor(const Size(800, 1280)), closeTo(1.2, 1e-9));
      expect(typeScaleFor(const Size(1280, 800)), closeTo(1.2, 1e-9));
      expect(typeScaleFor(const Size(1024, 1366)), maxTypeScale);
      expect(typeScaleFor(const Size(2000, 3000)), maxTypeScale);
    });

    test('APP-ACC-002 two columns of cards from 900 wide, upright only', () {
      expect(twoCardColumns(const Size(1024, 1366)), isTrue);
      expect(twoCardColumns(const Size(900, 1200)), isTrue);
      expect(twoCardColumns(const Size(800, 1280)), isFalse);
      expect(twoCardColumns(const Size(1280, 800)), isFalse);
      expect(twoCardColumns(const Size(412, 915)), isFalse);
    });

    testWidgets('APP-ACC-002 the app sets its text larger on a tablet, on '
        'top of the size the player chose', (tester) async {
      addTearDown(tester.view.reset);
      double? seen;
      for (final (Size size, double system, double want)
          in <(Size, double, double)>[
            (const Size(412, 915), 1, 1),
            (const Size(800, 1280), 1, 1.2),
            (const Size(800, 1280), 1.5, 1.8),
          ]) {
        _screen(tester, size);
        await tester.pumpWidget(
          MediaQuery(
            data: MediaQueryData(
              size: size,
              textScaler: TextScaler.linear(system),
            ),
            child: TypeScale(
              child: Builder(
                builder: (context) {
                  seen = MediaQuery.textScalerOf(context).scale(10) / 10;
                  return const SizedBox();
                },
              ),
            ),
          ),
        );
        expect(seen, closeTo(want, 1e-9), reason: '$size $system');
      }
    });
  });

  group('APP-UX-017 the case lists', () {
    test('APP-UX-017 one column on a phone, two from 700, three from 1100', () {
      expect(listColumns(360), 1);
      expect(listColumns(699), 1);
      expect(listColumns(700), 2);
      expect(listColumns(1024), 2);
      expect(listColumns(1100), 3);
      expect(listColumns(1280), 3);
    });

    testWidgets('APP-UX-017 a level shows its cases in tiles of two or '
        'three columns on a tablet, a lesson list too', (tester) async {
      addTearDown(tester.view.reset);
      for (final (Size size, int columns) in <(Size, int)>[
        (const Size(412, 915), 1),
        (const Size(800, 1280), 2),
        (const Size(1280, 800), 3),
      ]) {
        // Fresh progress: the list opens on Easy, not on the Tutorial tab
        // shown last.
        Progress.init(MemoryStore());
        _screen(tester, size);
        await _app(tester, Language.enGb);
        await openDoor(tester, Mode.detective);
        expect(tester.takeException(), isNull, reason: '$size');
        expect(
          find.byKey(ValueKey<String>('tiles-$columns')),
          columns == 1 ? findsNothing : findsOneWidget,
          reason: '$size',
        );
        // On a phone the one line; in a tile the place over its size and
        // count.
        final rows = find.byWidgetPredicate(
          (Widget w) =>
              w is ListTile &&
              (columns == 1
                  ? w.title is PackLine
                  : w.title?.key == const ValueKey<String>('tile-place')),
        );
        expect(rows, findsWidgets);
        // The first [columns] rows side by side, the next under the first.
        final tops = <double>[
          for (var i = 0; i <= columns; i++) tester.getRect(rows.at(i)).top,
        ];
        for (var i = 1; i < columns; i++) {
          expect(tops[i], closeTo(tops[0], 0.5), reason: '$size $i');
        }
        expect(tops[columns], greaterThan(tops[0] + 20), reason: '$size');
        // The Tutorial tab too, its tiles of a line as tall as each other.
        DefaultTabController.of(tester.element(find.byType(TabBarView)))
            .animateTo(0);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$size lessons');
        final lessons = find.byWidgetPredicate(
          (Widget w) =>
              w is ListTile && w.subtitle != null && w.title?.key == null,
        );
        expect(lessons, findsWidgets, reason: '$size lessons');
        if (columns > 1) {
          expect(
            tester.getRect(lessons.at(0)).height,
            closeTo(tester.getRect(lessons.at(1)).height, 0.5),
            reason: '$size lessons',
          );
        }
        await tester.pumpWidget(const SizedBox());
      }
    });
  });

  group('APP-UX-017 a list row', () {
    test('APP-UX-017 without its count, in every language: the line up to '
        'its last dot', () {
      for (final language in Language.values) {
        final w = wordings[language]!;
        for (final mode in Mode.values) {
          final line = w.packLine('home', '6x6', 6, mode);
          final short = packLineWithoutCount(line);
          expect(line.startsWith(short), isTrue, reason: line);
          expect(short, isNot(contains('5')), reason: line);
          expect(short, endsWith('6x6'), reason: '${language.code} $short');
        }
      }
      expect(packLineWithoutCount('no dot'), 'no dot');
    });

    test('APP-UX-017 a tile says the place over the rest of the line, in '
        'every language', () {
      for (final language in Language.values) {
        final w = wordings[language]!;
        for (final mode in Mode.values) {
          final line = w.packLine('home', '6x6', 6, mode);
          final (place, rest) = packLineParts(line);
          expect(place, w.name(NameKind.place, 'home'), reason: line);
          expect(rest, startsWith('6x6'), reason: line);
          expect(rest, contains('5'), reason: line);
        }
      }
      expect(packLineParts('no dot'), ('no dot', ''));
    });

    testWidgets('APP-UX-017 a row never says the count of people, wide or '
        'narrow; a line too wide is drawn smaller', (tester) async {
      Future<void> at(double width) => tester.pumpWidget(
        MaterialApp(
          home: Material(
            child: Center(
              child: SizedBox(
                width: width,
                child: Builder(
                  builder: (context) => PackLine(
                    packLineWithoutCount(
                      words.packLine('school_xmas', '6x6', 5, Mode.christmas),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      for (final width in <double>[2000, 120]) {
        await at(width);
        final text = tester.widget<Text>(
          find.byKey(const ValueKey<String>('pack-line')),
        );
        expect(text.data, 'School at Christmas  ·  6x6', reason: '$width');
        expect(text.data, isNot(contains('characters')));
      }
    });
  });

  group('APP-UX-004 the glossary', () {
    testWidgets('APP-UX-004 a search box filters the list as the player '
        'types: terms, objects and areas, capitals and accents ignored, '
        '"Nothing found." when nothing matches', (tester) async {
      addTearDown(tester.view.reset);
      _screen(tester, const Size(412, 915));
      await _glossary(tester);
      expect(find.text(words.glossarySearchHint), findsOneWidget);
      expect(find.byKey(const ValueKey<String>('term-rowcol')), findsOne);
      await _type(tester, 'BESIDE');
      expect(find.byKey(const ValueKey<String>('term-beside')), findsOne);
      expect(find.byKey(const ValueKey<String>('term-rowcol')), findsNothing);
      // An object, by its name.
      await _type(tester, 'bookcase');
      expect(find.byKey(const ValueKey<String>('object-bookcase')), findsOne);
      expect(find.text(objectsHeading), findsOneWidget);
      // An area, by its name: its card, "Area: Kitchen".
      await _type(tester, 'kitchen');
      expect(find.text(words.areaCardTitle('Kitchen')), findsOneWidget);
      // Nothing.
      await _type(tester, 'zzqx');
      expect(find.byKey(const ValueKey<String>('glossary-nothing')), findsOne);
      expect(find.text(words.licencesNothing), findsOneWidget);
      // The cross clears the box, and the whole list is back.
      await tester.tap(find.byKey(const ValueKey<String>('glossary-clear')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey<String>('term-rowcol')), findsOne);
      expect(tester.takeException(), isNull);
    });

    testWidgets('APP-UX-004 the search reads the language in use, accents '
        'not typed', (tester) async {
      addTearDown(tester.view.reset);
      _screen(tester, const Size(412, 915));
      speak(Language.fr);
      await _glossary(tester);
      expect(find.text('Chercher dans le glossaire'), findsOneWidget);
      // "Étagère" found as "etagere".
      final shelf = words.name(NameKind.object, 'shelf');
      expect(shelf.toLowerCase(), contains('é'));
      await _type(tester, 'etagere');
      expect(find.byKey(const ValueKey<String>('object-shelf')), findsOne);
    });

    test('APP-UX-004 the search key: no marks, small letters, plain '
        'letters, one space', () {
      expect(
        searchKey('**Étagère**  à  [[obj:sit:x|Pièce]]'),
        'etagere a piece',
      );
      expect(searchKey('Straße'), 'strasse');
      expect(searchKey('Łóżko'), 'lozko');
      expect(searchKey('  '), '');
      expect(searchMatches('', <String>['anything']), isTrue);
      expect(searchMatches('  ', <String>['anything']), isTrue);
      expect(searchMatches('tab', <String>['Table']), isTrue);
      expect(
        searchMatches('alone area', <String>['Alone', 'in the area']),
        isTrue,
      );
      expect(searchMatches('alone kitchen', <String>['Alone']), isFalse);
    });

    testWidgets('APP-UX-004 a long object is drawn as tall as the others on '
        'its card, wider, above its words', (tester) async {
      await tester.runAsync(Art.load);
      addTearDown(() => Art.loaded.value = null);
      addTearDown(tester.view.reset);
      _screen(tester, const Size(412, 915));
      await tester.pumpWidget(
        const MaterialApp(
          home: Material(
            child: Column(
              children: <Widget>[
                ObjectCard(name: 'fence', sit: false, mode: Mode.cat),
                ObjectCard(name: 'stool', sit: true),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final fence = tester.getRect(
        find.byKey(const ValueKey<String>('object-fence-drawing-0')),
      );
      final stool = tester.getRect(
        find.byKey(const ValueKey<String>('object-stool-drawing-0')),
      );
      expect(fence.height, stool.height);
      expect(fence.width, greaterThan(2 * stool.width));
      expect(fence.width, lessThanOrEqualTo(objectDrawingMostWidth));
    });
  });

  group('APP-UX-017 the menu', () {
    testWidgets('APP-UX-017 on a phone on its side every row of the menu is '
        'in sight, and the Language list opens on the language in use', (
      tester,
    ) async {
      addTearDown(tester.view.reset);
      // The game's fonts, as on a phone (2026-12-19): with twelve rows the
      // test font's wide letters broke "Rating and feedback" over two
      // lines, which VT323 never does in any of the ten languages.
      await loadGameFonts(tester);
      _screen(tester, const Size(915, 412));
      await _app(tester, Language.enGb);
      // The last of the list, as it is ordered at first.
      final last = Progress.orderedLanguages.last;
      Progress.setLanguage(last);
      await tester.pumpAndSettle();
      await tester.tap(find.byType(AppMenu).last);
      await tester.pumpAndSettle();
      final about = find.text(words.aboutLabel);
      expect(about, findsOneWidget);
      expect(tester.getRect(about).bottom, lessThanOrEqualTo(412));
      await tester.tap(find.text(words.languageLabel).last);
      await tester.pumpAndSettle();
      final row = find.text(last.ownName);
      expect(row, findsOneWidget);
      final rect = tester.getRect(row);
      expect(rect.top, greaterThanOrEqualTo(0));
      expect(rect.bottom, lessThanOrEqualTo(412));
      expect(tester.takeException(), isNull);
    });
  });

  testWidgets('APP-ACC-002 pictures of tablets, a phone and a foldable: the '
      'list, the glossary, the menu, the languages and a case, with '
      'RUBY_SHOTS', (tester) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await loadGameFonts(tester);
    WidgetsApp.debugAllowBannerOverride = false;
    addTearDown(() => WidgetsApp.debugAllowBannerOverride = true);
    addTearDown(tester.view.reset);
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    const sizes = <(String, Size)>[
      ('tablet_800x1280', Size(800, 1280)),
      ('tablet_1280x800', Size(1280, 800)),
      ('tablet_1024x1366', Size(1024, 1366)),
      ('phone_412x915', Size(412, 915)),
      ('phone_915x412', Size(915, 412)),
      ('fold_673x841', Size(673, 841)),
    ];
    for (final language in <Language>[
      Language.enGb,
      Language.de,
      Language.pl,
    ]) {
      for (final (String tag, Size size) in sizes) {
        final name = '${language.code}_$tag';
        _screen(tester, size, size.shortestSide < 600 ? 2 : 1);
        await _app(tester, language);
        await openDoor(tester, Mode.christmas);
        await _save(tester, dir, '${name}_1_list');
        // The menu, then the languages.
        await tester.tap(find.byType(AppMenu).last);
        await tester.pumpAndSettle();
        await _save(tester, dir, '${name}_2_menu');
        await tester.tap(find.text(words.languageLabel).last);
        await tester.pumpAndSettle();
        await _save(tester, dir, '${name}_3_languages');
        Navigator.of(tester.element(find.text(language.ownName).last)).pop();
        await tester.pumpAndSettle();
        // The glossary, at its top, searched, and at a long object.
        await tester.tap(find.byType(AppMenu).last);
        await tester.pumpAndSettle();
        await tester.tap(find.text(words.glossaryLabel).last);
        await tester.pumpAndSettle();
        await _save(tester, dir, '${name}_4_glossary');
        // A long object, found by the search: the fence, three squares.
        await _type(tester, words.name(NameKind.object, 'fence'));
        expect(
          find.byKey(const ValueKey<String>('object-fence-drawing-0')),
          findsOneWidget,
          reason: name,
        );
        await _save(tester, dir, '${name}_5_glossary_long');
        await _type(
          tester,
          words
              .name(NameKind.object, 'two-seat sofa')
              .substring(0, 3)
              .toUpperCase(),
        );
        await _save(tester, dir, '${name}_6_glossary_search');
        Navigator.of(tester.element(find.byType(GlossaryScreen))).pop();
        await tester.pumpAndSettle();
        // A case of the list.
        await tester.tap(
          find
              .byWidgetPredicate(
                (Widget w) =>
                    w is ListTile &&
                    (w.title is PackLine ||
                        w.title?.key == const ValueKey<String>('tile-place')),
              )
              .first,
        );
        await tester.pumpAndSettle();
        await _save(tester, dir, '${name}_7_case');
        expect(tester.takeException(), isNull, reason: name);
        await tester.pumpWidget(const SizedBox());
      }
    }
  });
}
