// The scenes on the three mode doors (owner, 2026-12-14; APP-UX-017): each a
// tiny board in the game's art, drawn by the board, showing the rule under
// it; alive as a board is, still with reduced motion. Pictures of the main
// page at 412x915 and 360x780 are written when RUBY_SHOTS names a folder:
//
//   RUBY_SHOTS=output/scratch/more94 flutter test test/widgets/door_scene_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/door_scenes.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_life.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/door_scene.dart';
import 'package:ruby/widgets/mode_door.dart';

import '../support/doors.dart';
import '../support/fonts.dart';

final GlobalKey _boundary = GlobalKey();

Future<void> _save(WidgetTester tester, String dir, String name) async {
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

Finder _scene(Mode mode) =>
    find.byKey(ValueKey<String>('door-scene-${mode.name}'));

void main() {
  setUp(() => Progress.init(MemoryStore()));

  test('APP-UX-017 each scene is a case the board can draw: it reads, its '
      'people stand where its rule says, the silent piece is not shown', () {
    for (final mode in HomeScreen.doors) {
      final session = DoorScene.sessionOf(mode);
      final c = session.c;
      final shown = <Person>[
        for (final (int p, Person who) in c.people.indexed)
          if (session.pos[p] >= 0) who,
      ];
      expect(shown, isNotEmpty, reason: mode.name);
      expect(shown.any((Person p) => p.isSilent), isFalse, reason: mode.name);
      expect(c.grids.single.rows, 3, reason: mode.name);
      expect(c.grids.single.cols, 4, reason: mode.name);
      Cell at(String id) =>
          c.cells[session.pos[c.people.indexWhere((Person p) => p.id == id)]];
      String areaOf(String id) => c.areas[at(id).area].name;
      switch (mode) {
        case Mode.detective:
          // Two people on separate rows and columns, one inside by the
          // door, one outside; their lines washed.
          final (a, b) = (at('A'), at('B'));
          expect(a.row == b.row || a.col == b.col, isFalse);
          expect(areaOf('A'), 'Living Room');
          expect(areaOf('B'), 'Garden');
          expect(
            c.openings.any((Opening o) => o.isDoor && o.cell == a.index),
            isTrue,
          );
          expect(DoorScene.tintsOf(mode, session), hasLength(4));
        case Mode.cat:
          // One cat on the bank, beside the water and not in it.
          final a = at('A');
          expect(c.areas[a.area].closed, isFalse);
          final water = <int>{
            for (final (int i, AreaDef d) in c.areas.indexed)
              if (d.name == 'Pond') i,
          };
          expect(
            Side.values.any((Side s) {
              final n = c.neighbor(a.index, s);
              return n >= 0 && water.contains(c.cells[n].area);
            }),
            isTrue,
          );
          expect(DoorScene.tintsOf(mode, session), isEmpty);
        case Mode.christmas:
          // Frosty, out on the snowy lane.
          expect(
            c.people[session.pos.indexWhere((int x) => x >= 0)].name,
            'Frosty',
          );
          expect(areaOf('F'), 'Snowy Lane');
      }
    }
    expect(doorSceneShown.keys, hasLength(3));
  });

  testWidgets(
    'APP-UX-017 APP-UX-076 each door builds its scene at the picture size, '
    'still and with no grid numbers; with reduced motion it stays still '
    'even where boards may live',
    (tester) async {
      await tester.runAsync(Art.load);
      addTearDown(() => Art.loaded.value = null);
      for (final still in <bool>[false, true]) {
        BoardLife.allowed.value = true;
        addTearDown(() => BoardLife.allowed.value = false);
        await tester.pumpWidget(
          MediaQuery(
            data: MediaQueryData(disableAnimations: still),
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: Column(
                key: ValueKey<bool>(still),
                children: <Widget>[
                  for (final mode in HomeScreen.doors)
                    SizedBox.fromSize(
                      size: ModeDoor.pictureSize,
                      child: DoorScene(mode: mode),
                    ),
                ],
              ),
            ),
          ),
        );
        for (final mode in HomeScreen.doors) {
          final grid = tester.widget<CaseGrid>(_scene(mode));
          expect(grid.scene, isTrue, reason: mode.name);
          expect(grid.numbers, isFalse, reason: mode.name);
          final size = tester.getSize(_scene(mode));
          expect(size.width, lessThanOrEqualTo(ModeDoor.pictureSize.width));
          expect(size.height, lessThanOrEqualTo(ModeDoor.pictureSize.height));
          if (still) {
            expect(grid.life, isNull, reason: '${mode.name}: still');
          } else {
            // Every scene has something that lives: ripples, snow, a lamp.
            expect(grid.life, isNotNull, reason: '${mode.name}: alive');
          }
        }
        expect(tester.takeException(), isNull);
        // The clocks stop with the scenes.
        await tester.pumpWidget(const SizedBox());
        BoardLife.allowed.value = false;
      }
    },
  );

  testWidgets('APP-UX-021 APP-UX-017 no grey placeholder on a door while its '
      'art loads: the scene is hidden, its room kept, the door panel '
      'showing; it shows once the art is in, or once the load has failed', (
    tester,
  ) async {
    addTearDown(() {
      Art.loading.value = false;
      Art.loaded.value = null;
    });
    Widget page() => Directionality(
      textDirection: TextDirection.ltr,
      child: SizedBox.fromSize(
        size: ModeDoor.pictureSize,
        child: const DoorScene(mode: Mode.detective),
      ),
    );
    Visibility shown() => tester.widget<Visibility>(
      find.byKey(const ValueKey<String>('door-scene-shown')),
    );
    // A first start: the drawings still loading, none yet.
    Art.loading.value = true;
    await tester.pumpWidget(page());
    expect(shown().visible, isFalse);
    expect(shown().maintainSize, isTrue);
    expect(find.byType(CustomPaint).hitTestable(), findsNothing);
    // The load failed: the drawn-in-code board of before.
    Art.loading.value = false;
    await tester.pump();
    expect(shown().visible, isTrue);
    // Loading again, then in.
    Art.loading.value = true;
    await tester.pump();
    expect(shown().visible, isFalse);
    await tester.runAsync(Art.load);
    await tester.pump();
    expect(Art.loaded.value, isNotNull);
    expect(shown().visible, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-UX-017 the main page shows a scene on each door; '
      'pictures with RUBY_SHOTS', (tester) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    addTearDown(() => Art.loaded.value = null);
    for (final (String name, Size logical) in <(String, Size)>[
      ('412x915', const Size(412, 915)),
      ('360x780', const Size(360, 780)),
      ('915x412', const Size(915, 412)),
    ]) {
      tester.view.physicalSize = logical * 3;
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      Progress.init(MemoryStore());
      await tester.pumpWidget(
        RepaintBoundary(
          key: _boundary,
          child: DetectiveSudokuApp(key: ValueKey<String>(name)),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      for (final mode in HomeScreen.doors) {
        expect(
          find.descendant(of: door(mode), matching: _scene(mode)),
          findsOneWidget,
          reason: '$name ${mode.name}',
        );
        expect(
          tester.getSize(
            find.descendant(
              of: door(mode),
              matching: find.byKey(const ValueKey<String>('door-picture')),
            ),
          ),
          ModeDoor.pictureSize,
          reason: '$name ${mode.name}',
        );
      }
      if (dir == null) continue;
      await _save(tester, dir, 'home_$name');
      for (final mode in HomeScreen.doors) {
        await tester.ensureVisible(door(mode));
        await tester.pumpAndSettle();
        await _save(tester, dir, 'home_${name}_${mode.name}');
      }
    }
  });
}
