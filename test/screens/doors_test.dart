// The main page and its three doors (owner, 2026-12-02; APP-UX-017):
// Detective, Cats and Christmas, each in its own look, each opening its own
// list; no mode in the menu; progress per mode, lessons shared. Pictures of
// the main page and of each door's list are written when RUBY_SHOTS names a
// folder:
//
//   RUBY_SHOTS=output/shots/doors flutter test test/screens/doors_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/theme/mode_look.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/mode_door.dart';

import '../support/doors.dart';
import '../support/fonts.dart';

final GlobalKey _boundary = GlobalKey();

/// Any entry of the menu that would choose a mode.
final Finder _modeEntries = find.byWidgetPredicate(
  (Widget w) =>
      w is PopupMenuItem<String> &&
      Mode.values.any((Mode m) => m.name == w.value),
);

void _phone(WidgetTester tester, Size logical) {
  tester.view.physicalSize = logical * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

Future<void> _save(WidgetTester tester, String? dir, String name) async {
  if (dir == null) return;
  await tester.runAsync(() async {
    final boundary =
        _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 3);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    File('$dir/$name.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

/// Taps the tab [label], scrolled into view first (the row of tabs
/// scrolls to the one on show).
Future<void> _tapTab(WidgetTester tester, String label) async {
  final tab = find.descendant(
    of: find.byType(TabBar),
    matching: find.text(label),
  );
  await tester.ensureVisible(tab.first);
  await tester.pumpAndSettle();
  await tester.tap(tab.first);
  await tester.pumpAndSettle();
}

/// The look where [finder] is drawn.
String _lookAt(WidgetTester tester, Finder finder) =>
    ModeLook.of(tester.element(finder)).name;

Future<void> _menuHasNoMode(WidgetTester tester, String where) async {
  await tester.tap(find.byType(AppMenu).last);
  await tester.pumpAndSettle();
  expect(find.text(words.glossaryLabel), findsOneWidget, reason: where);
  expect(_modeEntries, findsNothing, reason: where);
  Navigator.of(tester.element(find.text(words.glossaryLabel))).pop();
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => Progress.init(MemoryStore()));

  testWidgets('APP-UX-017 the main page shows three doors, each in its own '
      'look, and each opens its own list in its look', (tester) async {
    _phone(tester, const Size(411, 914));
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    expect(find.text(words.appTitle), findsOneWidget);
    // The Recent door first (APP-UX-042, 2026-12-12), the three modes'
    // doors and, last, the Book door (APP-UX-035, 2026-12-09).
    expect(find.byType(ModeDoor), findsNWidgets(5));
    // One under the other, in the owner's order, each in its mode's look;
    // the page itself in the Detective look.
    var above = double.negativeInfinity;
    for (final mode in HomeScreen.doors) {
      expect(door(mode), findsOneWidget);
      expect(find.text(words.modeLabel(mode)), findsOneWidget);
      expect(_lookAt(tester, door(mode)), ModeLook.named(mode.name).name);
      final top = tester.getRect(door(mode)).top;
      expect(top, greaterThan(above));
      above = top;
    }
    expect(HomeScreen.doors, <Mode>[Mode.detective, Mode.cat, Mode.christmas]);
    expect(_lookAt(tester, find.byType(AppMenu)), '');

    for (final mode in HomeScreen.doors) {
      await openDoor(tester, mode);
      expect(Progress.mode.value, mode);
      final list = find.byType(ModeListScreen);
      expect(tester.widget<ModeListScreen>(list).mode, mode);
      expect(
        _lookAt(tester, find.byType(TabBar)),
        ModeLook.named(mode.name).name,
      );
      // Its name on the bar, the Tutorial tab and its own levels.
      expect(find.text(words.modeLabel(mode)), findsOneWidget);
      expect(find.text(lessonsLabel), findsOneWidget);
      expect(
        find.byType(Tab),
        findsNWidgets(1 + tiersOf(mode).length),
        reason: mode.name,
      );
      // Easy first (owner, 2026-12-03); the lessons under their tab, told
      // in the mode's telling.
      final easy = readHeader(packsFor(mode)['easy']!.first);
      // No titles since 2026-12-05 (APP-UX-025): the row by its case.
      expect(find.byKey(ValueKey<String>(easy.id)), findsOneWidget);
      await _tapTab(tester, lessonsLabel);
      await tester.pumpAndSettle();
      final lesson = readHeader(lessonsFor(mode).first.text);
      expect(find.byKey(ValueKey<String>(lesson.id)), findsOneWidget);
      // The cases of its own pack.
      await _tapTab(tester, tierLabel(Tier.tutorial));
      await tester.pumpAndSettle();
      final first = readHeader(packsFor(mode)['tutorial']!.first);
      expect(find.byKey(ValueKey<String>(first.id)), findsOneWidget);
      // Back to the main page.
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.byType(ModeDoor), findsNWidgets(5));
    }
    expect(tester.takeException(), isNull);
  });

  test('APP-UX-017 each door lists its own packs: Detective the everyday '
      'ones, Christmas its own, the Cats the everyday ones until theirs '
      'ship', () {
    for (final mode in Mode.values) {
      expect(tiersOf(mode), isNotEmpty, reason: mode.name);
      for (final tier in tiersOf(mode)) {
        for (final text in packsFor(mode)[tier.name]!.take(3)) {
          final id = readHeader(text).id;
          // A Christmas pack case, or the Christmas book's (GEN-085).
          expect(
            id.startsWith('christmas-') || id.startsWith('book-christmas-'),
            mode == Mode.christmas,
            reason: '${mode.name} $id',
          );
        }
      }
    }
  });

  testWidgets('APP-UX-017 the menu offers no mode, on the main page, a list '
      'or a case', (tester) async {
    _phone(tester, const Size(411, 914));
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    await _menuHasNoMode(tester, 'the main page');
    for (final mode in HomeScreen.doors) {
      await openDoor(tester, mode);
      await _menuHasNoMode(tester, '${mode.name} list');
      await _tapTab(tester, tierLabel(Tier.tutorial));
      await tester.pumpAndSettle();
      final first = readHeader(packsFor(mode)['tutorial']!.first);
      await tester.tap(find.byKey(ValueKey<String>(first.id)));
      await tester.pumpAndSettle();
      expect(find.byType(CaseScreen), findsOneWidget);
      await _menuHasNoMode(tester, '${mode.name} case');
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('APP-UX-017 a case ticked behind one door is not ticked behind '
      'another; a lesson ticked behind one is ticked behind all', (
    tester,
  ) async {
    _phone(tester, const Size(411, 914));
    final lesson = readHeader(lessonsFor(Mode.detective).first.text).id;
    // The Cats door has its own cases since 2026-12-02 (GEN-061).
    final easy = readHeader(packsFor(Mode.cat)['tutorial']!.first);
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    await openDoor(tester, Mode.cat);
    await _tapTab(tester, tierLabel(Tier.easy));
    await tester.pumpAndSettle();
    await _tapTab(tester, lessonsLabel);
    await tester.pumpAndSettle();
    // Solved behind the Cats door: a case and the first lesson.
    Progress.markSolved(easy.id);
    Progress.markSolved(lesson);
    await tester.pumpAndSettle();
    Finder tickIn(Finder row) =>
        find.descendant(of: row, matching: find.byIcon(Icons.check_circle));
    expect(tickIn(find.byKey(ValueKey<String>(lesson))), findsOneWidget);
    await _tapTab(tester, tierLabel(Tier.tutorial));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    for (final mode in <Mode>[Mode.detective, Mode.christmas]) {
      await openDoor(tester, mode);
      await _tapTab(tester, lessonsLabel);
      await tester.pumpAndSettle();
      // The lesson is ticked here too.
      expect(
        tickIn(find.byKey(ValueKey<String>(lesson))),
        findsOneWidget,
        reason: mode.name,
      );
      // The case is not.
      await _tapTab(tester, tierLabel(Tier.tutorial));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.check_circle), findsNothing, reason: mode.name);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('APP-UX-017 APP-UX-086 a list opens on Tutorial the first time '
      '(owner, 2026-12-19: "Tutorial first for new players"), then on the tab '
      'last shown in that mode, each mode its own', (tester) async {
    _phone(tester, const Size(411, 914));
    final store = MemoryStore();
    Progress.init(store);
    int shown() =>
        DefaultTabController.of(tester.element(find.byType(TabBarView))).index;
    int indexOf(Mode mode, Tier tier) => 1 + tiersOf(mode).indexOf(tier);
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    // The first time: Tutorial in every mode (Easy from 2026-12-03 to
    // 2026-12-19).
    for (final mode in HomeScreen.doors) {
      expect(Progress.lastTab(mode), isNull);
      await openDoor(tester, mode, asNewPlayer: true);
      expect(shown(), 0, reason: mode.name);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
    // Detective goes to Hard, Cats to Easy then Tutorial; Christmas is left
    // on Tutorial.
    await openDoor(tester, Mode.detective);
    await _tapTab(tester, tierLabel(Tier.hard));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    await openDoor(tester, Mode.cat);
    await _tapTab(tester, tierLabel(Tier.easy));
    await tester.pumpAndSettle();
    await _tapTab(tester, lessonsLabel);
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(Progress.lastTab(Mode.detective), Tier.hard.name);
    expect(Progress.lastTab(Mode.cat), lessonsTab);
    // Remembered per mode, and after a restart (the store is kept).
    Progress.init(store);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    for (final (Mode mode, int tab) in <(Mode, int)>[
      (Mode.detective, indexOf(Mode.detective, Tier.hard)),
      (Mode.cat, 0),
      (Mode.christmas, 0),
    ]) {
      await openDoor(tester, mode);
      expect(shown(), tab, reason: mode.name);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
    // A saved name no list has: Easy again.
    Progress.setLastTab(Mode.detective, 'gone');
    expect(
      openingTab(Mode.detective, tiersOf(Mode.detective)),
      indexOf(Mode.detective, Tier.easy),
    );
  });

  testWidgets('APP-UX-017 at 360x780 and 411x914 the main page and each '
      'door list fit, with the art; pictures with RUBY_SHOTS', (tester) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    await tester.runAsync(Art.load);
    // The game's fonts always: the doors are as tall as their rules, whose
    // lines the test font makes far longer (2026-12-08).
    await loadGameFonts(tester);
    addTearDown(() => Art.loaded.value = null);
    for (final (String size, Size logical) in <(String, Size)>[
      ('360', const Size(360, 780)),
      ('411', const Size(411, 914)),
    ]) {
      _phone(tester, logical);
      Progress.init(MemoryStore());
      await tester.pumpWidget(
        RepaintBoundary(
          key: _boundary,
          child: DetectiveSudokuApp(key: ValueKey<String>(size)),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      // Each door large, whole on the screen once scrolled to (the page
      // scrolls since 2026-12-08), with its name and its heads.
      final screen = Offset.zero & logical;
      for (final mode in HomeScreen.doors) {
        await tester.ensureVisible(door(mode));
        await tester.pumpAndSettle();
        final rect = tester.getRect(door(mode));
        expect(screen.contains(rect.bottomRight - const Offset(1, 1)), isTrue);
        expect(screen.contains(rect.topLeft), isTrue);
        expect(rect.height, greaterThan(150), reason: '$size ${mode.name}');
        // The mode's scene on its paper (owner, 2026-12-14: a tiny board
        // showing its rule), at the size of the drawn doors of 2026-12-12;
        // five heads until that day.
        final picture = find.descendant(
          of: door(mode),
          matching: find.byKey(const ValueKey<String>('door-picture')),
        );
        expect(picture, findsOneWidget, reason: '$size ${mode.name}');
        expect(
          find.descendant(of: picture, matching: find.byType(CaseGrid)),
          findsOneWidget,
          reason: '$size ${mode.name}: the scene, drawn by the board',
        );
        expect(
          tester.getSize(picture),
          ModeDoor.pictureSize,
          reason: '$size ${mode.name}: the picture keeps its size',
        );
        expect(
          find.descendant(
            of: door(mode),
            matching: find.byKey(const ValueKey<String>('door-heads')),
          ),
          findsNothing,
          reason: '$size ${mode.name}: no heads where the drawing stands',
        );
        // And a drawn head beside the door's one rule line (2026-12-08;
        // one line since 2026-12-10, APP-UX-028).
        expect(
          find.descendant(
            of: find.byKey(ValueKey<String>('rules-${mode.name}')),
            matching: find.byType(RawImage),
          ),
          findsOneWidget,
          reason: '$size ${mode.name}: a head beside the rule',
        );
        // Every drawing inside the door.
        for (final e
            in find
                .descendant(of: door(mode), matching: find.byType(RawImage))
                .evaluate()) {
          final head = tester.getRect(find.byWidget(e.widget));
          expect(
            rect.inflate(0.5).contains(head.topLeft) &&
                rect.inflate(0.5).contains(head.bottomRight),
            isTrue,
            reason: '$size ${mode.name}: a drawing leaves its door',
          );
        }
      }
      // 28 apart (2026-12-03; spread to fill the page from 2026-12-04 to
      // 2026-12-08, when the page began to scroll).
      final gaps = <double>[
        for (var i = 1; i < HomeScreen.doors.length; i++)
          tester.getRect(door(HomeScreen.doors[i])).top -
              tester.getRect(door(HomeScreen.doors[i - 1])).bottom,
      ];
      expect(gaps, everyElement(closeTo(HomeScreen.doorGap, 0.01)));
      await tester.drag(
        find.byKey(const ValueKey<String>('home-scroll')),
        const Offset(0, 3000),
      );
      await tester.pumpAndSettle();
      await _save(tester, dir, '${size}_0_main');
      for (final mode in HomeScreen.doors) {
        await openDoor(tester, mode);
        expect(tester.takeException(), isNull, reason: '$size ${mode.name}');
        // Opened on Easy (APP-UX-017, 2026-12-03).
        await _save(tester, dir, '${size}_${mode.name}_2_easy');
        await _tapTab(tester, lessonsLabel);
        await tester.pumpAndSettle();
        await _save(tester, dir, '${size}_${mode.name}_1_lessons');
        // Back on Easy, so that the next run opens there too.
        await _tapTab(tester, tierLabel(Tier.easy));
        await tester.pumpAndSettle();
        await tester.pageBack();
        await tester.pumpAndSettle();
      }
    }
    await tester.pumpWidget(const SizedBox());
  });
}
