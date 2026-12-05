// The zoom button of the case bar (owner, 2026-12-05; APP-UX-031): in the
// middle of the bar, between X and undo; it comes in with the others
// sliding aside, pulses while two fingers change the grid's size, and goes
// when the grid is whole again; with reduced motion it simply is there.
//
// Set RUBY_SHOTS to a folder for frames of its coming in at 0, 50 and 100%,
// 411 by 914 (zoom_in_000.png, _050, _100).
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_bar.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/zoom_view.dart';

import '../support/fonts.dart';

final GlobalKey _boundary = GlobalKey();
final Finder _zoomButton = find.byKey(const ValueKey<String>('zoom-reset'));
final Finder _bar = find.byKey(const ValueKey<String>('case-bar-buttons'));
final Finder _x = find.byKey(const ValueKey<String>('x-mode'));
final Finder _undo = find.byKey(const ValueKey<String>('undo'));
final Finder _restart = find.byTooltip('Start again');

/// Opens the first easy case, pushed over a page (so that the bar has its
/// back arrow) when [back], else as the first screen.
Future<void> _open(
  WidgetTester tester, {
  required bool back,
  bool still = false,
  Size screen = const Size(411, 914),
}) async {
  tester.view.physicalSize = screen * 2;
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);
  final pack = casePacks['easy']!;
  Widget caseScreen() => CaseScreen(pack: pack, index: 0);
  await tester.pumpWidget(
    RepaintBoundary(
      key: _boundary,
      child: MaterialApp(
        key: UniqueKey(),
        debugShowCheckedModeBanner: false,
        theme: themeFor(),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: still),
          child: child!,
        ),
        home: back
            ? Builder(
                builder: (context) => Scaffold(
                  body: Center(
                    child: TextButton(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(builder: (_) => caseScreen()),
                      ),
                      child: const Text('go'),
                    ),
                  ),
                ),
              )
            : caseScreen(),
      ),
    ),
  );
  await tester.pumpAndSettle();
  if (back) {
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();
  }
}

ZoomViewState _zoom(WidgetTester tester) =>
    tester.state<ZoomViewState>(find.byType(ZoomView));

BarButtonsState _buttons(WidgetTester tester) =>
    tester.state<BarButtonsState>(_bar);

/// Enlarges the grid twice, as fingers would, and lets one frame pass.
Future<void> _enlarge(WidgetTester tester) async {
  _zoom(tester).controller.value = Matrix4.identity()
    ..scaleByDouble(2, 2, 1, 1);
  await tester.pump();
}

/// Two fingers over the grid moving apart; [during] is asked while they
/// still move.
Future<void> _pinch(WidgetTester tester, {VoidCallback? during}) async {
  final centre = tester.getCenter(find.byKey(const ValueKey<String>('grid-0')));
  final a = await tester.startGesture(centre - const Offset(15, 0), pointer: 1);
  final b = await tester.startGesture(centre + const Offset(15, 0), pointer: 2);
  await tester.pump();
  for (var i = 1; i <= 8; i++) {
    await a.moveTo(centre - Offset(15.0 + 10 * i, 0));
    await b.moveTo(centre + Offset(15.0 + 10 * i, 0));
    await tester.pump(const Duration(milliseconds: 16));
  }
  during?.call();
  await a.up();
  await b.up();
  await tester.pump();
}

void main() {
  setUp(() => Progress.init(MemoryStore()));

  testWidgets('APP-UX-031 with the back arrow the zoom button is in the exact '
      'middle of the bar, three buttons each side; without it, between X and '
      'undo', (tester) async {
    for (final back in <bool>[true, false]) {
      for (final screen in <Size>[const Size(411, 914), const Size(360, 780)]) {
        await _open(tester, back: back, screen: screen);
        expect(_zoomButton, findsNothing);
        await _enlarge(tester);
        await tester.pumpAndSettle();
        final zoom = tester.getCenter(_zoomButton);
        expect(tester.getCenter(_x).dx, lessThan(zoom.dx));
        expect(tester.getCenter(_undo).dx, greaterThan(zoom.dx));
        final middle = tester.getCenter(_bar).dx;
        final buttons = tester
            .widgetList<IconButton>(
              find.descendant(of: _bar, matching: find.byType(IconButton)),
            )
            .map((IconButton b) => tester.getCenter(find.byWidget(b)).dx)
            .toList();
        final left = buttons.where((double x) => x < zoom.dx - 1).length;
        if (back) {
          expect(zoom.dx, closeTo(middle, 0.5), reason: '$screen');
          // Back, start again, X on the left; undo, hint (and the menu,
          // which is no IconButton) on the right.
          expect(left, 3, reason: '$screen');
        } else {
          // The third of six: half a slot left of the middle.
          expect(left, 2, reason: '$screen');
          expect(middle - zoom.dx, inInclusiveRange(20, 40), reason: '$screen');
        }
      }
    }
  });

  testWidgets('APP-UX-031 it comes in with the others sliding aside, and '
      'goes when the grid is whole again, by a tap on it or by fingers', (
    tester,
  ) async {
    await _open(tester, back: true);
    final restartBefore = tester.getCenter(_restart).dx;
    final undoBefore = tester.getCenter(_undo).dx;
    await _enlarge(tester);
    // There at once, and touchable, but not grown yet.
    expect(_zoomButton, findsOneWidget);
    expect(_buttons(tester).show.value, lessThan(0.1));
    await tester.pump(BarButtons.showFor ~/ 2);
    final half = _buttons(tester).show.value;
    expect(half, inExclusiveRange(0.2, 0.8));
    expect(tester.getCenter(_restart).dx, lessThan(restartBefore));
    await tester.pumpAndSettle();
    expect(_buttons(tester).show.value, 1);
    final restartIn = tester.getCenter(_restart).dx;
    expect(restartIn, lessThan(restartBefore - 3));
    expect(tester.getCenter(_undo).dx, greaterThan(undoBefore + 3));
    expect(tester.getSize(_zoomButton).width, closeTo(48, 0.5));

    // A tap on it: the grid comes back, it goes, the others return.
    await tester.tap(_zoomButton);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(BarButtons.showFor ~/ 2);
    expect(_zoomButton, findsOneWidget, reason: 'still on its way out');
    await tester.pumpAndSettle();
    expect(_zoomButton, findsNothing);
    expect(tester.getCenter(_restart).dx, closeTo(restartBefore, 0.01));
    expect(tester.getCenter(_undo).dx, closeTo(undoBefore, 0.01));

    // Fingers: in by a pinch, out when the grid is set whole again.
    await _pinch(tester);
    await tester.pumpAndSettle();
    expect(_zoomButton, findsOneWidget);
    _zoom(tester).controller.value = Matrix4.identity();
    await tester.pumpAndSettle();
    expect(_zoomButton, findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-UX-031 it pulses only while two fingers change the size', (
    tester,
  ) async {
    await _open(tester, back: true);
    await _pinch(
      tester,
      during: () {
        expect(_zoomButton, findsOneWidget);
        expect(_buttons(tester).pulsing, isTrue);
      },
    );
    await tester.pump(const Duration(milliseconds: 50));
    expect(_buttons(tester).pulsing, isFalse);
    expect(_buttons(tester).pulse.value, 0);
    await tester.pumpAndSettle();
    // Enlarged by other means (no fingers): no pulse.
    _zoom(tester).controller.value = Matrix4.identity();
    await tester.pumpAndSettle();
    await _enlarge(tester);
    await tester.pump(const Duration(milliseconds: 100));
    expect(_buttons(tester).pulsing, isFalse);
    await tester.pumpAndSettle();
  });

  testWidgets('APP-UX-031 with reduced motion it is there at once, the others '
      'in their places, and it never pulses', (tester) async {
    await _open(tester, back: true, still: true);
    await _enlarge(tester);
    expect(_buttons(tester).show.value, 1);
    final restart = tester.getCenter(_restart).dx;
    await tester.pump(const Duration(milliseconds: 16));
    expect(tester.getCenter(_restart).dx, restart);
    await _pinch(
      tester,
      during: () => expect(_buttons(tester).pulsing, isFalse),
    );
    _zoom(tester).controller.value = Matrix4.identity();
    await tester.pump();
    await tester.pump();
    expect(_zoomButton, findsNothing);
    await tester.pumpAndSettle();
  });

  testWidgets('frames of the zoom button coming in, when RUBY_SHOTS is set', (
    tester,
  ) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    Future<void> save(String name) => tester.runAsync(() async {
      final boundary =
          _boundary.currentContext!.findRenderObject()!
              as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 2);
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      File('$dir/$name.png')
        ..createSync(recursive: true)
        ..writeAsBytesSync(bytes!.buffer.asUint8List());
    });
    await _open(tester, back: true);
    await save('zoom_in_000_before');
    await _enlarge(tester);
    await save('zoom_in_000');
    await tester.pump(BarButtons.showFor ~/ 2);
    await save('zoom_in_050');
    await tester.pumpAndSettle();
    await save('zoom_in_100');
    await tester.pumpWidget(const SizedBox());
    Art.loaded.value = null;
  });
}
