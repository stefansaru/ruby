// The motions of phase 1 (owner, 2026-12-04, night; APP-UX-020): the
// doors land, a door opens into its list, a list's rows slide in; and the
// main page's doors spread to fill it (APP-UX-017), the detective without
// its hat (APP-UX-015). Frames at 360x780 are written when RUBY_SHOTS names
// a folder:
//
//   RUBY_SHOTS=output/shots/anim_1204 flutter test test/screens/motion_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/sounds.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/door_route.dart';
import 'package:ruby/widgets/motion.dart';
import 'package:ruby/widgets/ui_art.dart';

import '../support/doors.dart';
import '../support/fonts.dart';

final GlobalKey _boundary = GlobalKey();
final String? _dir = Platform.environment['RUBY_SHOTS'];

class _Heard implements SoundPlayer {
  final List<String> paths = <String>[];

  /// When each door's pop was asked for, in ms of the test's clock, once
  /// [clock] is set.
  final List<int> doorTimes = <int>[];
  final List<double> doorVolumes = <double>[];
  int Function()? clock;

  @override
  Future<void> play(String path, {double volume = 1}) async {
    paths.add(path);
    if (path.contains('door_land')) {
      doorVolumes.add(volume);
      if (clock case final now?) doorTimes.add(now());
    }
  }
}

void _phone(WidgetTester tester, Size logical, {bool still = false}) {
  tester.view.physicalSize = logical * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  if (still) {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
  }
}

Future<void> _save(WidgetTester tester, String name) async {
  final dir = _dir;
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

Future<void> _app(WidgetTester tester, {bool art = false}) async {
  if (art) {
    await tester.runAsync(Art.load);
    if (_dir != null) await loadGameFonts(tester);
    addTearDown(() => Art.loaded.value = null);
  }
  await tester.pumpWidget(
    RepaintBoundary(key: _boundary, child: const DetectiveSudokuApp()),
  );
}

/// How far the door of [mode] is drawn from its place.
Offset _doorShift(WidgetTester tester, Mode mode) => tester
    .widget<PaintShift>(
      find.ancestor(of: door(mode), matching: find.byType(PaintShift)).first,
    )
    .shift;

/// How far each row of the list on show is drawn from its place.
List<Offset> _rowShifts(WidgetTester tester) => <Offset>[
  for (final e
      in find
          .descendant(
            of: find.byType(SlideInRows),
            matching: find.byType(PaintShift),
          )
          .evaluate())
    (e.widget as PaintShift).shift,
];

/// The doors' pops heard so far.
int _pops(_Heard heard) =>
    heard.paths.where((String p) => p.contains('door_land')).length;

void main() {
  late _Heard heard;

  setUp(() async {
    Progress.init(MemoryStore());
    heard = _Heard();
    Sounds.player = heard;
    await Sounds.load(
      assets: <String>[
        for (final sfx in Sfx.values) '${Sounds.folder}${sfx.file}.wav',
      ],
    );
    HomeScreen.landingSeed = 7;
  });

  tearDown(Sounds.reset);

  test('APP-UX-020 the timings are within the bounds: doors in by 1 s, '
      'rows by 400 ms, a door opens in 400 ms at most', () {
    expect(
      HomeScreen.landingTotal,
      lessThanOrEqualTo(const Duration(seconds: 1)),
    );
    expect(
      DoorRoute.opening,
      lessThanOrEqualTo(const Duration(milliseconds: 400)),
    );
    expect(
      DoorRoute.closing,
      lessThanOrEqualTo(const Duration(milliseconds: 400)),
    );
    expect(SlideInRows.total, const Duration(milliseconds: 400));
    for (var i = 0; i < HomeScreen.doors.length; i++) {
      expect(HomeScreen.landing(i, 0), 1, reason: 'door $i starts away');
      expect(HomeScreen.landing(i, 1), closeTo(0, 1e-9), reason: 'door $i');
      expect(HomeScreen.landedAt(i), lessThan(1));
    }
    // The settle: a door runs a little past its place, never far.
    final least = <double>[
      for (var t = 0.0; t <= 1; t += 0.01) HomeScreen.landing(2, t),
    ].reduce((double a, double b) => a < b ? a : b);
    expect(least, lessThan(0));
    expect(least, greaterThan(-0.06));
    // Every row in by the end; the first ones one after the other.
    for (var i = 0; i < 40; i++) {
      expect(SlideInRows.progress(i, 1), 1, reason: 'row $i');
    }
    expect(
      SlideInRows.progress(0, 0.1),
      greaterThan(SlideInRows.progress(1, 0.1)),
    );
    // The sides: fixed by the seed, both sides among many launches.
    expect(HomeScreen.landingSides(7), HomeScreen.landingSides(7));
    final seen = <int>{
      for (var seed = 0; seed < 20; seed++) ...HomeScreen.landingSides(seed),
    };
    expect(seen, <int>{-1, 1});
  });

  testWidgets('APP-UX-020 the doors land from their sides, one after the '
      'other, with a pop each, all in by 1 s; frames with RUBY_SHOTS', (
    tester,
  ) async {
    _phone(tester, const Size(360, 780));
    await _app(tester, art: true);
    final sides = HomeScreen.landingSides(HomeScreen.landingSeed);
    // The first frame: every door away, on its own side.
    for (final (int i, Mode mode) in HomeScreen.doors.indexed) {
      final dx = _doorShift(tester, mode).dx;
      expect(dx.sign, sides[i], reason: mode.name);
      expect(dx.abs(), greaterThanOrEqualTo(360), reason: mode.name);
    }
    await _save(tester, 'doors_0_start');
    // The landing starts after the first frame; its clock with the next.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await _save(tester, 'doors_1_300ms');
    await tester.pump(const Duration(milliseconds: 250));
    await _save(tester, 'doors_2_550ms');
    // The first door is in (or settling), the last still on its way.
    expect(_doorShift(tester, Mode.detective).dx.abs(), lessThan(30));
    expect(_doorShift(tester, Mode.christmas).dx.abs(), greaterThan(30));
    await tester.pump(const Duration(milliseconds: 450));
    await _save(tester, 'doors_3_end');
    for (final mode in HomeScreen.doors) {
      expect(_doorShift(tester, mode), Offset.zero, reason: mode.name);
    }
    // The frame of 450 ms passed two landings: their pops 90 ms apart, the
    // last after the landing (APP-UX-030 rule 7).
    await tester.pump(HomeScreen.popSpacing);
    expect(_pops(heard), HomeScreen.doors.length);
    await tester.pumpAndSettle();
    expect(_pops(heard), HomeScreen.doors.length, reason: 'once per page');
  });

  testWidgets('APP-UX-030 the pops of the doors in step at their volume, and a '
      'long frame never starts two together: one a frame, 90 ms apart at '
      'least, the rest after the landing from a timer', (tester) async {
    _phone(tester, const Size(360, 780));
    int now() => tester.binding.clock.now().millisecondsSinceEpoch;
    heard.clock = now;
    await _app(tester);
    await tester.pump();
    final start = now();
    // Smooth frames: each pop within a frame of its landing time.
    for (var i = 0; i < 70; i++) {
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(heard.doorTimes, hasLength(3));
    for (var i = 0; i < 3; i++) {
      final due =
          HomeScreen.landedAt(i) * HomeScreen.landingTotal.inMilliseconds;
      expect(
        heard.doorTimes[i] - start - due,
        inInclusiveRange(0, 40),
        reason: 'door $i: ${heard.doorTimes}',
      );
    }
    expect(heard.doorVolumes, everyElement(Sfx.doorLand.volume));
    expect(Sfx.doorLand.volume, 0.5);
    await tester.pumpAndSettle();
  });

  testWidgets('APP-UX-030 a long frame that passes two landings gives one '
      'pop, the next one 90 ms later', (tester) async {
    _phone(tester, const Size(360, 780));
    int now() => tester.binding.clock.now().millisecondsSinceEpoch;
    heard.clock = now;
    await _app(tester);
    await tester.pump();
    // One frame of 600 ms: the first two doors' times (330, 510) passed.
    await tester.pump(const Duration(milliseconds: 600));
    expect(heard.doorTimes, hasLength(1));
    for (var i = 0; i < 40; i++) {
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(heard.doorTimes, hasLength(3));
    for (var i = 1; i < 3; i++) {
      expect(
        heard.doorTimes[i] - heard.doorTimes[i - 1],
        greaterThanOrEqualTo(HomeScreen.popSpacing.inMilliseconds),
        reason: '${heard.doorTimes}',
      );
    }
    await tester.pumpAndSettle();
  });

  testWidgets('APP-UX-030 a frame that passes the whole landing gives one '
      'pop, and the other two follow from a timer, 90 ms apart', (
    tester,
  ) async {
    _phone(tester, const Size(360, 780));
    int now() => tester.binding.clock.now().millisecondsSinceEpoch;
    heard.clock = now;
    await _app(tester);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1500));
    expect(heard.doorTimes, hasLength(1));
    await tester.pump(const Duration(milliseconds: 100));
    expect(heard.doorTimes, hasLength(2));
    await tester.pump(const Duration(milliseconds: 100));
    expect(heard.doorTimes, hasLength(3));
    expect(heard.doorTimes[1] - heard.doorTimes[0], 90);
    expect(heard.doorTimes[2] - heard.doorTimes[1], 90);
    await tester.pump(const Duration(milliseconds: 500));
    expect(_pops(heard), 3, reason: 'no more');
    await tester.pumpAndSettle();
  });

  testWidgets('APP-UX-020 a tap during the landing finishes it and still '
      'opens the door it touched, where the door will land', (tester) async {
    _phone(tester, const Size(360, 780));
    await _app(tester);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    // The Detective door is still off the screen, but touched in its place
    // (the doors below it may be below the fold since the page scrolls,
    // 2026-12-08; it was the Christmas door until then).
    // (It lands first: 50 ms in, it is still well away.)
    expect(_doorShift(tester, Mode.detective).dx.abs(), greaterThan(200));
    await tester.tapAt(
      tester.getRect(door(Mode.detective)).topCenter + const Offset(0, 60),
    );
    await tester.pump();
    for (final mode in HomeScreen.doors) {
      expect(_doorShift(tester, mode), Offset.zero, reason: mode.name);
    }
    expect(_pops(heard), 0, reason: 'nothing was seen landing');
    await tester.pumpAndSettle();
    expect(find.byType(ModeListScreen), findsOneWidget);
    expect(Progress.mode.value, Mode.detective);
  });

  testWidgets('APP-UX-020 a door opens into its list and Back closes it '
      'into the door; the rows slide in by 400 ms, a tap finishes them; '
      'frames with RUBY_SHOTS', (tester) async {
    _phone(tester, const Size(360, 780));
    await _app(tester, art: true);
    await tester.pumpAndSettle();
    // The page scrolls since 2026-12-08: the door brought into view.
    await tester.ensureVisible(door(Mode.cat));
    await tester.pumpAndSettle();
    final from = tester.getRect(door(Mode.cat));
    await tester.tapAt(from.topCenter + const Offset(0, 60));
    await tester.pump();
    await tester.pump();
    final route = ModalRoute.of(tester.element(find.byType(ModeListScreen)))!;
    expect(route, isA<DoorRoute<void>>());
    expect((route as DoorRoute<void>).from, from);
    await _save(tester, 'open_0_start');
    await tester.pump(const Duration(milliseconds: 100));
    await _save(tester, 'open_1_100ms');
    await tester.pump(const Duration(milliseconds: 100));
    await _save(tester, 'open_2_200ms');
    // The rows are on their way while the door opens.
    expect(_rowShifts(tester).any((Offset o) => o.dx > 0), isTrue);
    await tester.pump(const Duration(milliseconds: 120));
    await _save(tester, 'open_3_320ms');
    // A frame more: the rows' clock starts on the first frame the list
    // is drawn.
    await tester.pump(const Duration(milliseconds: 100));
    // 400 ms: the door open, every row in.
    expect(route.animation!.isCompleted, isTrue);
    expect(_rowShifts(tester), everyElement(Offset.zero));
    await tester.pumpAndSettle();
    await _save(tester, 'open_4_end');

    // Another tab: its rows slide in again; a tap finishes them and still
    // goes where it went.
    await tester.tap(find.text(tierLabel(Tier.tutorial)).first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 330));
    await _save(tester, 'rows_0_tab');
    await tester.pump(const Duration(milliseconds: 40));
    await _save(tester, 'rows_1_tab_40ms');
    expect(_rowShifts(tester).any((Offset o) => o.dx > 0), isTrue);
    final rows = find.descendant(
      of: find.byType(SlideInRows),
      matching: find.byType(ListTile),
    );
    await tester.tap(rows.at(1));
    await tester.pump();
    expect(_rowShifts(tester), everyElement(Offset.zero));
    await tester.pumpAndSettle();
    expect(find.byType(ModeListScreen), findsNothing, reason: 'a case opened');
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Back: the list closes into the door.
    await tester.pageBack();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 140));
    await _save(tester, 'close_0_140ms');
    await tester.pumpAndSettle();
    expect(find.byType(ModeListScreen), findsNothing);
    await _save(tester, 'close_1_end');
    // The doors did not land again.
    for (final mode in HomeScreen.doors) {
      expect(_doorShift(tester, mode), Offset.zero, reason: mode.name);
    }
  });

  testWidgets('APP-UX-020 with reduced motion the doors, a door opening '
      'and a list are at their end on the first frame, and no pop plays; '
      'frames with RUBY_SHOTS', (tester) async {
    _phone(tester, const Size(360, 780), still: true);
    await _app(tester, art: true);
    for (final mode in HomeScreen.doors) {
      expect(_doorShift(tester, mode), Offset.zero, reason: mode.name);
    }
    await _save(tester, 'still_0_main');
    await tester.tap(door(Mode.detective));
    await tester.pump();
    await tester.pump();
    final route = ModalRoute.of(tester.element(find.byType(ModeListScreen)))!;
    expect(route.animation!.isCompleted, isTrue);
    expect(route.transitionDuration, Duration.zero);
    // The rows in their places: none drawn away from it.
    expect(find.byType(ListTile), findsWidgets);
    expect(_rowShifts(tester), everyElement(Offset.zero));
    await _save(tester, 'still_1_list');
    await tester.pumpAndSettle();
    expect(_pops(heard), 0);
  });

  testWidgets('APP-UX-017 the doors stand 28 apart, with 28 above the '
      'first and below the last, the page scrolling (since 2026-12-08; '
      'spread to fill the page before)', (tester) async {
    for (final logical in <Size>[
      const Size(360, 780),
      const Size(411, 914),
      const Size(360, 560),
    ]) {
      _phone(tester, logical);
      Progress.init(MemoryStore());
      await tester.pumpWidget(DetectiveSudokuApp(key: ValueKey<Size>(logical)));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: '$logical');
      // The Recent door first (APP-UX-042, 2026-12-12), the modes' doors
      // and, last, the Book door (APP-UX-035, 2026-12-09).
      final book = find.byKey(const ValueKey<String>('door-book'));
      final rects = <Rect>[
        tester.getRect(find.byKey(const ValueKey<String>('door-recent'))),
        for (final mode in HomeScreen.doors) tester.getRect(door(mode)),
        tester.getRect(book),
      ];
      for (var i = 1; i < rects.length; i++) {
        expect(
          rects[i].top - rects[i - 1].bottom,
          closeTo(HomeScreen.doorGap, 0.01),
          reason: '$logical',
        );
      }
      final body = tester.getRect(find.byType(LayoutBuilder).first);
      expect(rects.first.top - body.top, closeTo(HomeScreen.doorGap, 0.01));
      // The page is longer than the screen: it scrolls to the last door.
      expect(rects.last.bottom, greaterThan(body.bottom), reason: '$logical');
      await tester.drag(
        find.byKey(const ValueKey<String>('home-scroll')),
        const Offset(0, -3000),
      );
      await tester.pumpAndSettle();
      expect(
        body.bottom - tester.getRect(book).bottom,
        closeTo(HomeScreen.doorGap, 0.01),
        reason: '$logical',
      );
    }
  });

  testWidgets('APP-UX-015 no hat in Detective: no band on its list or its '
      'door, the door has its brass rule; the others keep their tops', (
    tester,
  ) async {
    _phone(tester, const Size(360, 780));
    await _app(tester, art: true);
    await tester.pumpAndSettle();
    expect(lookFor(Mode.detective, Art.loaded.value).band, 0);
    expect(lookFor(Mode.cat, Art.loaded.value).band, greaterThan(0));
    expect(
      find.descendant(
        of: door(Mode.detective),
        matching: find.byKey(const ValueKey<String>('door-rule')),
      ),
      findsOneWidget,
    );
    for (final mode in <Mode>[Mode.cat, Mode.christmas]) {
      expect(
        find.descendant(
          of: door(mode),
          matching: find.byKey(const ValueKey<String>('door-rule')),
        ),
        findsNothing,
      );
    }
    // The main page's bar and the detective list's bar start straight.
    final bar = tester.widget<PixelAppBar>(find.byType(PixelAppBar).first);
    expect(bar.preferredSize.height, kToolbarHeight);
    await openDoor(tester, Mode.detective);
    final listBar = tester.widget<PixelAppBar>(find.byType(PixelAppBar).last);
    expect(
      listBar.preferredSize.height,
      kToolbarHeight + listBar.bottom!.preferredSize.height,
    );
    await _save(tester, 'detective_list');
  });
}
