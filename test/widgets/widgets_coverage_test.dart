// Added by the coverage audit of 2026-12-01 (docs/testing/Coverage.md): the
// zoom view on its own (its own button, no animations, switched off, a
// turned phone), the drawn button and tabs once their panels exist, and the
// small value classes of the art.
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/bar_title.dart';
import 'package:ruby/widgets/ui_art.dart';
import 'package:ruby/widgets/zoom_view.dart';

const PanelInsets _insets = PanelInsets(left: 3, top: 3, right: 3, bottom: 3);

/// Plain 9 by 9 drawings under the names of [panels], with insets.
Future<Art> _panels(WidgetTester tester, List<String> panels) async {
  final images = <String, ui.Image>{};
  await tester.runAsync(() async {
    for (final name in panels) {
      final recorder = ui.PictureRecorder();
      Canvas(recorder).drawRect(
        const Rect.fromLTWH(0, 0, 9, 9),
        Paint()..color = const Color(0xFF336699),
      );
      images['ui/$name'] = await recorder.endRecording().toImage(9, 9);
    }
  });
  return Art(
    images,
    panels: <String, PanelInsets>{for (final n in panels) n: _insets},
  );
}

Widget _zoomApp({bool enabled = true, bool noAnimations = false}) =>
    MaterialApp(
      home: Builder(
        builder: (context) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(disableAnimations: noAnimations),
          child: Scaffold(
            body: ZoomView(
              enabled: enabled,
              child: const SizedBox(
                width: 300,
                height: 300,
                child: ColoredBox(color: Color(0xFF884422)),
              ),
            ),
          ),
        ),
      ),
    );

void main() {
  setUp(() => Progress.init(MemoryStore()));
  tearDown(() => Art.loaded.value = null);

  group('a zoom view without a screen to tell', () {
    final reset = find.byKey(const ValueKey<String>('zoom-reset'));
    ZoomViewState state(WidgetTester tester) =>
        tester.state<ZoomViewState>(find.byType(ZoomView));
    Future<void> enlarge(WidgetTester tester) async {
      state(tester).controller.value = Matrix4.diagonal3Values(2, 2, 1);
      await tester.pump();
    }

    testWidgets('shows its own button while enlarged, which glides back', (
      tester,
    ) async {
      await tester.pumpWidget(_zoomApp());
      expect(state(tester).zoomed, isFalse);
      expect(reset, findsNothing);
      await enlarge(tester);
      expect(state(tester).zoomed, isTrue);
      expect(reset, findsOneWidget);
      await tester.tap(reset);
      await tester.pump(const Duration(milliseconds: 50));
      // On its way back, not there yet.
      expect(
        state(tester).controller.value.getMaxScaleOnAxis(),
        greaterThan(1),
      );
      await tester.pumpAndSettle();
      expect(state(tester).zoomed, isFalse);
      expect(reset, findsNothing);
    });

    testWidgets('goes back at once when the phone asks for no animations', (
      tester,
    ) async {
      await tester.pumpWidget(_zoomApp(noAnimations: true));
      await enlarge(tester);
      await tester.tap(reset);
      await tester.pump();
      expect(state(tester).controller.value, Matrix4.identity());
      expect(state(tester).zoomed, isFalse);
      // Asked again at the normal size, nothing happens.
      state(tester).reset();
      await tester.pump();
      expect(state(tester).zoomed, isFalse);
    });

    testWidgets('a finger on the child stops the way back where it is', (
      tester,
    ) async {
      await tester.pumpWidget(_zoomApp());
      await enlarge(tester);
      await tester.tap(reset);
      await tester.pump(const Duration(milliseconds: 50));
      final finger = await tester.startGesture(
        tester.getCenter(find.byType(ZoomView)),
      );
      for (var i = 0; i < 4; i++) {
        await finger.moveBy(const Offset(10, 0));
        await tester.pump();
      }
      await tester.pump(const Duration(milliseconds: 500));
      await finger.up();
      await tester.pumpAndSettle();
      expect(state(tester).zoomed, isTrue);
      expect(reset, findsOneWidget);
    });

    testWidgets('is put back at once when it is switched off', (tester) async {
      await tester.pumpWidget(_zoomApp());
      await enlarge(tester);
      await tester.pumpWidget(_zoomApp(enabled: false));
      await tester.pump();
      expect(state(tester).controller.value, Matrix4.identity());
      expect(reset, findsNothing);
    });

    testWidgets('is put back at once when the phone is turned', (tester) async {
      addTearDown(tester.view.reset);
      await tester.pumpWidget(_zoomApp());
      await enlarge(tester);
      tester.view.physicalSize = const Size(2400, 1080);
      await tester.pump();
      await tester.pump();
      expect(state(tester).controller.value, Matrix4.identity());
      expect(state(tester).zoomed, isFalse);
    });
  });

  group('with the panels drawn', () {
    testWidgets('a button turns to its pressed panel while a finger is on '
        'it, and back', (tester) async {
      Art.loaded.value = await _panels(tester, <String>[
        UiArt.panelButton,
        UiArt.panelButtonPressed,
      ]);
      var taps = 0;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: PixelButton(onPressed: () => taps++, label: 'Go'),
            ),
          ),
        ),
      );
      String panel() => tester.widget<NineSlice>(find.byType(NineSlice)).name;
      expect(panel(), UiArt.panelButton);
      final finger = await tester.startGesture(
        tester.getCenter(find.text('Go')),
      );
      await tester.pump();
      expect(panel(), UiArt.panelButtonPressed);
      await finger.up();
      await tester.pump();
      expect(panel(), UiArt.panelButton);
      expect(taps, 1);
      // A finger that slides off is no tap, and the button comes up.
      final slide = await tester.startGesture(
        tester.getCenter(find.text('Go')),
      );
      await tester.pump();
      await slide.moveBy(const Offset(0, 300));
      await slide.up();
      await tester.pump();
      expect(panel(), UiArt.panelButton);
      expect(taps, 1);
    });

    testWidgets('the tabs are drawn, the one on show on its own panel', (
      tester,
    ) async {
      Art.loaded.value = await _panels(tester, <String>[
        UiArt.panelTab,
        UiArt.panelTabSelected,
      ]);
      await tester.pumpWidget(
        MaterialApp(
          home: DefaultTabController(
            length: 2,
            child: Scaffold(
              appBar: AppBar(
                bottom: const PixelTabBar(labels: <String>['One', 'Two']),
              ),
              body: const TabBarView(
                children: <Widget>[Text('first'), Text('second')],
              ),
            ),
          ),
        ),
      );
      List<String> panels() => <String>[
        for (final n in tester.widgetList<NineSlice>(find.byType(NineSlice)))
          n.name,
      ];
      expect(panels(), <String>[UiArt.panelTabSelected, UiArt.panelTab]);
      await tester.tap(find.text('Two'));
      await tester.pumpAndSettle();
      expect(panels(), <String>[UiArt.panelTab, UiArt.panelTabSelected]);
      expect(find.text('second'), findsOneWidget);
    });
  });

  testWidgets("without the art a button is Material's, tonal or with an "
      'icon as asked', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Column(
            children: <Widget>[
              PixelButton(onPressed: null, label: 'Plain', tonal: true),
              PixelButton(
                onPressed: null,
                label: 'With icon',
                fallbackIcon: Icons.casino,
              ),
            ],
          ),
        ),
      ),
    );
    expect(
      find.ancestor(
        of: find.text('Plain'),
        matching: find.byType(FilledButton),
      ),
      findsOneWidget,
    );
    expect(find.byIcon(Icons.casino), findsOneWidget);
    expect(find.byType(NineSlice), findsNothing);
  });

  testWidgets('a title with no size to measure by is plain text', (
    tester,
  ) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: DefaultTextStyle(
          style: TextStyle(),
          child: BarTitle('The Curious Armchair'),
        ),
      ),
    );
    expect(find.text('The Curious Armchair'), findsOneWidget);
    expect(find.byType(LayoutBuilder), findsNothing);
  });

  test('panel insets are values', () {
    const a = PanelInsets(left: 1, top: 2, right: 3, bottom: 4);
    // ignore: prefer_const_constructors
    final b = PanelInsets(left: 1, top: 2, right: 3, bottom: 4);
    expect(a, b);
    expect(a.hashCode, b.hashCode);
    expect(a, isNot(_insets));
    expect('$a', 'PanelInsets(1.0, 2.0, 3.0, 4.0)');
  });
}
