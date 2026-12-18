// In landscape the bar stands on the left, its buttons upright in their
// portrait order, with no art above it (owner, 2026-12-07; APP-UX-033).
//
// Pictures of the main page, a list, a case, a Christmas case with two
// grids, a lesson and the glossary at 780x360 and 914x411, in English (UK)
// and German, are written when RUBY_SHOTS names a folder:
//
//   RUBY_SHOTS=output/landscape flutter test test/screens/landscape_bar_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart' show SystemUiOverlayStyle;
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/case_bar.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/mode_door.dart';
import 'package:ruby/widgets/side_bar.dart';
import 'package:ruby/widgets/term_picture.dart';
import 'package:ruby/widgets/ui_art.dart';
import 'package:ruby/widgets/zoom_view.dart';

import '../support/fonts.dart';
import '../support/languages.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();
final Finder _side = find.byKey(const ValueKey<String>('side-bar'));
final Finder _back = find.byType(BackButton);
final Finder _menu = find.byType(AppMenu);
final Finder _x = find.byKey(const ValueKey<String>('x-mode'));
final Finder _undo = find.byKey(const ValueKey<String>('undo'));
final Finder _restart = _button('Start again');
final Finder _hint = _button('Hint');

/// The button whose tooltip is [tip]: its whole touch, not its face.
Finder _button(String tip) =>
    find.ancestor(of: find.byTooltip(tip), matching: find.byType(IconButton));

const List<Size> _landscapes = <Size>[Size(780, 360), Size(914, 411)];

/// The first easy case of [mode] with one small grid.
String _oneGrid(Mode mode) {
  final pack = packsFor(mode)['easy']!;
  return pack.firstWhere(
    (String t) => readHeader(t).sizes.length == 1,
    orElse: () => pack.first,
  );
}

/// A Christmas case with two grids, or the first Christmas case.
String _christmasTwo() {
  final all = <String>[for (final p in christmasPacks.values) ...p];
  return all.firstWhere(
    (String t) => readHeader(t).sizes.length > 1,
    orElse: () => all.first,
  );
}

Future<void> _screen(
  WidgetTester tester,
  Size size, {
  EdgeInsets inset = const EdgeInsets.only(top: 24),
}) async {
  tester.view.physicalSize = size * 3;
  tester.view.devicePixelRatio = 3;
  final pad = FakeViewPadding(
    left: inset.left * 3,
    top: inset.top * 3,
    right: inset.right * 3,
    bottom: inset.bottom * 3,
  );
  tester.view.padding = pad;
  tester.view.viewPadding = pad;
}

/// [screen] pushed over a page in [mode]'s look, so that it has its back
/// arrow.
Future<void> _push(WidgetTester tester, Widget screen, Mode mode) async {
  Progress.setMode(mode);
  await tester.pumpWidget(
    RepaintBoundary(
      key: _boundary,
      child: MaterialApp(
        key: UniqueKey(),
        debugShowCheckedModeBanner: false,
        theme: themeFor(lookFor(mode, Art.loaded.value)),
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () =>
                    Navigator.of(context)
                        .push(MaterialPageRoute<void>(builder: (_) => screen)),
                child: const Text('go'),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text('go'));
  await tester.pumpAndSettle();
  expect(tester.takeException(), isNull);
}

Future<void> _home(WidgetTester tester) async {
  Progress.setMode(Mode.detective);
  await tester.pumpWidget(
    RepaintBoundary(
      key: _boundary,
      child: DetectiveSudokuApp(key: UniqueKey()),
    ),
  );
  await tester.pumpAndSettle();
  expect(tester.takeException(), isNull);
}

Future<void> _save(WidgetTester tester, String? dir, String name) async {
  if (dir == null) return;
  await tester.runAsync(() async {
    final boundary =
        _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 2);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    File('$dir/$name.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

/// The bar is on the left from the top of the screen to its bottom, as
/// wide as [sideBarWidth] and the left inset; [buttons] stand on it,
/// upright, one under the other in that order, each 48 by 48 or more; no
/// bar is across the top and no art band is drawn.
void _checkSide(
  WidgetTester tester,
  Size screen,
  List<Finder> buttons, {
  double left = 0,
  String reason = '',
}) {
  expect(_side, findsOneWidget, reason: reason);
  final bar = tester.getRect(_side);
  expect(bar.left, 0, reason: reason);
  expect(bar.top, 0, reason: reason);
  expect(bar.bottom, screen.height, reason: reason);
  expect(bar.width, sideBarWidth + left, reason: reason);
  expect(find.byType(AppBar), findsNothing, reason: reason);
  // No band: the only ornaments left are those of the main page's doors.
  final ornaments = find.byKey(const ValueKey<String>('bar-ornaments'));
  final onDoors = find.descendant(
    of: find.byType(ModeDoor),
    matching: ornaments,
  );
  expect(
    ornaments.evaluate().length,
    onDoors.evaluate().length,
    reason: '$reason: an art band',
  );
  expect(find.byKey(const ValueKey<String>('place-top')), findsNothing);
  var above = -1.0;
  for (final (int i, Finder b) in buttons.indexed) {
    expect(b, findsOneWidget, reason: '$reason button $i');
    final r = tester.getRect(b);
    expect(r.width, greaterThanOrEqualTo(48), reason: '$reason button $i');
    expect(r.height, greaterThanOrEqualTo(48), reason: '$reason button $i');
    expect(r.left, greaterThanOrEqualTo(left), reason: '$reason button $i');
    expect(r.right, lessThanOrEqualTo(bar.right), reason: '$reason $i');
    expect(r.center.dy, greaterThan(above), reason: '$reason button $i');
    above = r.center.dy;
    // Upright: nothing turns it.
    expect(
      find.ancestor(of: b, matching: find.byType(RotatedBox)),
      findsNothing,
      reason: '$reason button $i',
    );
  }
}

void main() {
  setUp(() => Progress.init(MemoryStore()));
  tearDown(dropTestWordings);

  testWidgets('APP-UX-033 in landscape every screen has its bar on the left, '
      'its buttons upright in the portrait order, no art band; pictures with '
      'RUBY_SHOTS', (tester) async {
    final root = Platform.environment['RUBY_SHOTS'];
    if (root != null) await loadGameFonts(tester);
    WidgetsApp.debugAllowBannerOverride = false;
    addTearDown(() => WidgetsApp.debugAllowBannerOverride = true);
    addTearDown(tester.view.reset);
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final languages = root == null
        ? <Language>[Language.enGb]
        : <Language>[Language.enGb, Language.de];
    for (final language in languages) {
      speak(language);
      Progress.language.value = language;
      final hintTip = _button(words.hintButton);
      final restartTip = _button(words.restartButton);
      final buttons = <Finder>[_back, restartTip, _x, _undo, hintTip, _menu];
      for (final size in _landscapes) {
        await _screen(tester, size);
        final dir = root == null
            ? null
            : '$root/${language.code}_${size.width.round()}x'
                  '${size.height.round()}';
        final at = '$language $size';

        await _home(tester);
        _checkSide(tester, size, <Finder>[_menu], reason: '$at home');
        await _save(tester, dir, '1_home');

        await _push(tester, const ModeListScreen(mode: Mode.cat), Mode.cat);
        _checkSide(tester, size, <Finder>[_back, _menu], reason: '$at list');
        // The tabs across the top of the page, beside the bar.
        final tabs = tester.getRect(find.byType(PixelTabBar));
        expect(tabs.left, greaterThanOrEqualTo(tester.getRect(_side).right));
        expect(tabs.top, 24, reason: '$at tabs under the phone bar');
        await _save(tester, dir, '2_cat_list');

        final detective = _oneGrid(Mode.detective);
        await _push(
          tester,
          CaseScreen(pack: <String>[detective], index: 0),
          Mode.detective,
        );
        _checkSide(tester, size, buttons, reason: '$at case');
        await _save(tester, dir, '3_detective_case');

        await _push(
          tester,
          CaseScreen(pack: <String>[_christmasTwo()], index: 0),
          Mode.christmas,
        );
        _checkSide(tester, size, buttons, reason: '$at christmas');
        await _save(tester, dir, '4_christmas_case');

        await _push(
          tester,
          CaseScreen.lesson(lessons: lessonsFor(Mode.detective), index: 0),
          Mode.detective,
        );
        _checkSide(tester, size, buttons, reason: '$at lesson');
        await _save(tester, dir, '5_lesson');

        await _push(tester, const GlossaryScreen(), Mode.detective);
        _checkSide(tester, size, <Finder>[_back], reason: '$at glossary');
        await _save(tester, dir, '6_glossary');
      }
    }
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('APP-UX-033 the phone clock and icons are light wherever its '
      'bar lies over the dark wood: across the top in landscape (the side '
      'bar, then a strip of wood) and over the bar in portrait', (
    tester,
  ) async {
    addTearDown(tester.view.reset);
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    // The style the phone's bar takes at [x] of its top, as the framework
    // looks it up (in physical pixels, the view's ratio being 3).
    SystemUiOverlayStyle? icons(double x) => tester
        .binding
        .renderViews
        .first
        .debugLayer!
        .find<SystemUiOverlayStyle>(Offset(x * 3, 3));
    for (final size in <Size>[_landscapes.first, const Size(360, 780)]) {
      await _screen(tester, size);
      final side = size.width > size.height;
      Future<void> check(String at) async {
        for (final x in <double>[10, size.width / 2, size.width - 10]) {
          expect(icons(x), SystemUiOverlayStyle.light, reason: '$at x $x');
        }
        if (!side) return;
        final strips = find.byKey(const ValueKey<String>('side-top'));
        final under = find.byKey(const ValueKey<String>('side-under'));
        expect(
          strips.evaluate().length + under.evaluate().length,
          1,
          reason: '$at: wood under the phone bar',
        );
        if (strips.evaluate().isNotEmpty) {
          final r = tester.getRect(strips);
          expect(r.top, 0, reason: at);
          expect(r.height, 24, reason: at);
          expect(r.left, tester.getRect(_side).right, reason: at);
          expect(r.right, size.width, reason: at);
        }
      }

      await _home(tester);
      await check('$size home');
      await _push(tester, const ModeListScreen(mode: Mode.cat), Mode.cat);
      await check('$size list');
      await _push(
        tester,
        CaseScreen(pack: <String>[_oneGrid(Mode.detective)], index: 0),
        Mode.detective,
      );
      await check('$size case');
      await _push(
        tester,
        CaseScreen.lesson(lessons: lessonsFor(Mode.detective), index: 0),
        Mode.detective,
      );
      await check('$size lesson');
      await _push(tester, const GlossaryScreen(), Mode.detective);
      await check('$size glossary');
    }
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('APP-UX-033 portrait is unchanged: the bar across the top with '
      'its band, no side bar', (tester) async {
    addTearDown(tester.view.reset);
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    await _screen(tester, const Size(360, 780));
    final christmas = lookFor(Mode.christmas, Art.loaded.value);
    await _push(
      tester,
      CaseScreen(pack: <String>[_christmasTwo()], index: 0),
      Mode.christmas,
    );
    expect(_side, findsNothing);
    expect(find.byType(AppBar), findsWidgets);
    final bar = tester.getRect(
      find.byKey(const ValueKey<String>('case-bar-buttons')),
    );
    expect(bar.top, lessThan(200));
    expect(bar.width, greaterThan(300));
    // The place strip or the mode's top is there when drawn.
    if (christmas.band > 0) {
      expect(
        find.byKey(const ValueKey<String>('bar-ornaments')).evaluate().length +
            find.byKey(const ValueKey<String>('place-top')).evaluate().length,
        greaterThan(0),
      );
    }
    final order = <Finder>[_back, _restart, _x, _undo, _hint, _menu];
    var x = -1.0;
    for (final b in order) {
      expect(tester.getCenter(b).dx, greaterThan(x));
      x = tester.getCenter(b).dx;
    }
    await _push(tester, const ModeListScreen(mode: Mode.cat), Mode.cat);
    expect(_side, findsNothing);
    expect(tester.getRect(find.byType(PixelTabBar)).left, 0);
  });

  testWidgets('APP-UX-033 every button of the side bar still works, and the '
      'zoom button comes into its middle', (tester) async {
    addTearDown(tester.view.reset);
    await _screen(tester, const Size(780, 360));
    final text = _oneGrid(Mode.detective);
    final c = parseCase(text);
    await _push(
      tester,
      CaseScreen(pack: <String>[text], index: 0),
      Mode.detective,
    );
    _checkSide(tester, const Size(780, 360), <Finder>[
      _back,
      _restart,
      _x,
      _undo,
      _hint,
      _menu,
    ]);
    List<int> pos() => tester
        .widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')))
        .session
        .pos;
    Future<void> place() async {
      final card = find.byKey(ValueKey<String>('person-${c.people[0].id}'));
      await tester.ensureVisible(card);
      await tester.pumpAndSettle();
      await tester.tapAt(tester.getTopLeft(card) + const Offset(12, 12));
      await tester.pump();
      await tapSquare(tester, c, c.solution![0]);
      await tester.pumpAndSettle();
    }

    // X: on and off.
    await tester.tap(_x);
    await tester.pumpAndSettle();
    expect(xModeOn(tester), isTrue);
    await tester.tap(_x);
    await tester.pumpAndSettle();
    expect(xModeOn(tester), isFalse);
    // Undo takes a placement back.
    await place();
    expect(pos()[0], c.solution![0]);
    await tester.tap(_undo);
    await tester.pumpAndSettle();
    expect(pos()[0], isNot(c.solution![0]));
    // Start again clears the board.
    await place();
    expect(pos()[0], c.solution![0]);
    await tester.tap(_restart);
    await tester.pumpAndSettle();
    expect(pos()[0], isNot(c.solution![0]));
    // Hint: its bar shows.
    await tester.tap(_hint);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey<String>('hint-bar')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey<String>('hint-close')));
    await tester.pumpAndSettle();
    // The menu opens.
    await tester.tap(_menu);
    await tester.pumpAndSettle();
    expect(find.text(words.glossaryLabel), findsOneWidget);
    await tester.tapAt(const Offset(700, 340));
    await tester.pumpAndSettle();
    // A tap between the buttons shows the case's line.
    final bar = tester.getRect(_side);
    final gap =
        (tester.getRect(_back).bottom + tester.getRect(_restart).top) / 2;
    await tester.tapAt(Offset(bar.center.dx, gap));
    await tester.pump();
    expect(find.byKey(const ValueKey<String>('title-toast')), findsOneWidget);
    final toast = tester.getRect(
      find.byKey(const ValueKey<String>('title-toast')),
    );
    expect(toast.left, greaterThan(bar.right), reason: 'beside the bar');
    await tester.pumpAndSettle(const Duration(seconds: 4));
    // The zoom button comes in between X and undo, on the bar.
    tester
        .state<ZoomViewState>(find.byType(ZoomView))
        .controller
        .value = Matrix4.identity()
      ..scaleByDouble(2, 2, 1, 1);
    await tester.pumpAndSettle();
    final zoom = find.byKey(const ValueKey<String>('zoom-reset'));
    expect(zoom, findsOneWidget);
    final z = tester.getCenter(zoom);
    expect(bar.contains(z), isTrue);
    expect(tester.getCenter(_x).dy, lessThan(z.dy));
    expect(tester.getCenter(_undo).dy, greaterThan(z.dy));
    // Every button stays on the screen with the seventh in.
    for (final b in <Finder>[_back, _restart, _x, zoom, _undo, _hint, _menu]) {
      expect(tester.getRect(b).top, greaterThanOrEqualTo(24 - 0.01));
      expect(tester.getRect(b).bottom, lessThanOrEqualTo(360 + 0.01));
    }
    await tester.tap(zoom);
    await tester.pumpAndSettle();
    expect(zoom, findsNothing);
    // Back leaves the case.
    await tester.tap(_back);
    await tester.pumpAndSettle();
    expect(find.byType(CaseScreen), findsNothing);
    expect(find.text('go'), findsOneWidget);
  });

  testWidgets('APP-UX-033 a notch on the left: the bar widens and its buttons '
      'clear it; turning the phone keeps the board', (tester) async {
    addTearDown(tester.view.reset);
    await _screen(
      tester,
      const Size(780, 360),
      inset: const EdgeInsets.only(left: 40, top: 24, bottom: 16),
    );
    final text = _oneGrid(Mode.detective);
    final c = parseCase(text);
    await _push(
      tester,
      CaseScreen(pack: <String>[text], index: 0),
      Mode.detective,
    );
    _checkSide(tester, const Size(780, 360), <Finder>[
      _back,
      _restart,
      _x,
      _undo,
      _hint,
      _menu,
    ], left: 40);
    expect(tester.getRect(_back).top, greaterThanOrEqualTo(24));
    expect(tester.getRect(_menu).bottom, lessThanOrEqualTo(360 - 16));
    // The grid is right of the bar.
    expect(
      tester.getRect(find.byKey(const ValueKey<String>('grid-0'))).left,
      greaterThan(sideBarWidth + 40),
    );
    // A piece placed, then the phone turned to portrait and back: it stays.
    final card = find.byKey(ValueKey<String>('person-${c.people[0].id}'));
    await tester.tapAt(tester.getTopLeft(card) + const Offset(12, 12));
    await tester.pump();
    await tapSquare(tester, c, c.solution![0]);
    await tester.pumpAndSettle();
    await _screen(tester, const Size(360, 780));
    await tester.pumpAndSettle();
    expect(_side, findsNothing);
    final session = tester
        .widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')))
        .session;
    expect(session.pos[0], c.solution![0]);
    await _screen(tester, const Size(780, 360));
    await tester.pumpAndSettle();
    expect(_side, findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('APP-UX-033 buttons that do not fit share the room evenly and stay in '
      'it', () {
    final two = barSpread(<double>[48, 48], 200);
    expect(two[0], closeTo(104 / 3, 1e-9));
    expect(two[1], closeTo(104 / 3 * 2 + 48, 1e-9));
    final squeezed = barSpread(List<double>.filled(7, 48), 312);
    expect(squeezed.first, 0);
    expect(squeezed.last + 48, closeTo(312, 1e-9));
    for (var i = 1; i < 7; i++) {
      expect(squeezed[i] - squeezed[i - 1], closeTo(44, 1e-9));
    }
  });
}
