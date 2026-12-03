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
    expect(find.byType(ModeDoor), findsNWidgets(3));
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
      // The lessons first, told in the mode's telling.
      final lesson = readHeader(lessonsFor(mode).first.text);
      expect(find.byKey(ValueKey<String>(lesson.id)), findsOneWidget);
      // The cases of its own pack.
      await tester.tap(find.text(tierLabel(Tier.tutorial)));
      await tester.pumpAndSettle();
      final first = readHeader(packsFor(mode)['tutorial']!.first);
      expect(find.text(words.caseTitle(first.id, first.title)), findsOneWidget);
      // Back to the main page.
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.byType(ModeDoor), findsNWidgets(3));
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
          expect(
            id.startsWith('christmas-'),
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
      await tester.tap(find.text(tierLabel(Tier.tutorial)));
      await tester.pumpAndSettle();
      final first = readHeader(packsFor(mode)['tutorial']!.first);
      await tester.tap(find.text(words.caseTitle(first.id, first.title)));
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
    // Solved behind the Cats door: a case and the first lesson.
    Progress.markSolved(easy.id);
    Progress.markSolved(lesson);
    await tester.pumpAndSettle();
    Finder tickIn(Finder row) =>
        find.descendant(of: row, matching: find.byIcon(Icons.check_circle));
    expect(tickIn(find.byKey(ValueKey<String>(lesson))), findsOneWidget);
    await tester.tap(find.text(tierLabel(Tier.tutorial)));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    for (final mode in <Mode>[Mode.detective, Mode.christmas]) {
      await openDoor(tester, mode);
      // The lesson is ticked here too.
      expect(
        tickIn(find.byKey(ValueKey<String>(lesson))),
        findsOneWidget,
        reason: mode.name,
      );
      // The case is not.
      await tester.tap(find.text(tierLabel(Tier.tutorial)));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.check_circle), findsNothing, reason: mode.name);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('APP-UX-017 at 360x780 and 411x914 the main page and each '
      'door list fit, with the art; pictures with RUBY_SHOTS', (tester) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    await tester.runAsync(Art.load);
    if (dir != null) await loadGameFonts(tester);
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
      // Each door large, on the screen, with its name and its heads.
      final screen = Offset.zero & logical;
      for (final mode in HomeScreen.doors) {
        final rect = tester.getRect(door(mode));
        expect(screen.contains(rect.bottomRight - const Offset(1, 1)), isTrue);
        expect(rect.height, greaterThan(150), reason: '$size ${mode.name}');
        expect(
          find.descendant(of: door(mode), matching: find.byType(RawImage)),
          findsNWidgets(HomeScreen.doorHeads[mode]!.length),
          reason: '$size ${mode.name}: every head of the door is drawn',
        );
      }
      await _save(tester, dir, '${size}_0_main');
      for (final mode in HomeScreen.doors) {
        await openDoor(tester, mode);
        expect(tester.takeException(), isNull, reason: '$size ${mode.name}');
        await _save(tester, dir, '${size}_${mode.name}_1_lessons');
        await tester.tap(find.text(tierLabel(Tier.easy)).first);
        await tester.pumpAndSettle();
        await _save(tester, dir, '${size}_${mode.name}_2_easy');
        await tester.pageBack();
        await tester.pumpAndSettle();
      }
    }
    await tester.pumpWidget(const SizedBox());
  });
}
