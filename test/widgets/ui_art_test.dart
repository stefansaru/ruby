// The pixel art of the screens (APP-UX-012): every widget falls back to
// its Material drawing without its file, the panels take their insets from
// panels.json, the solved flourish plays once and not at all with reduced
// motion, icon buttons keep 48 pixels of touch, and text on the panels and
// on paper keeps its contrast.
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/ui_art.dart';

import '../support/fonts.dart';
import '../support/taps.dart';

Future<ui.Image> _plain(WidgetTester tester, int w, int h) async {
  late ui.Image image;
  await tester.runAsync(() async {
    final recorder = ui.PictureRecorder();
    Canvas(recorder).drawRect(
      Rect.fromLTWH(0, 0, w.toDouble(), h.toDouble()),
      Paint()..color = const Color(0xFF808080),
    );
    image = await recorder.endRecording().toImage(w, h);
  });
  return image;
}

Widget _app(Widget child, {bool still = false}) => MaterialApp(
  theme: themeFor(),
  home: MediaQuery(
    data: MediaQueryData(disableAnimations: still),
    child: Scaffold(body: Center(child: child)),
  ),
);

/// WCAG's relative luminance and contrast.
double _luminance(Color c) {
  double ch(double v) =>
      v <= 0.03928 ? v / 12.92 : math.pow((v + 0.055) / 1.055, 2.4).toDouble();
  return 0.2126 * ch(c.r) + 0.7152 * ch(c.g) + 0.0722 * ch(c.b);
}

double _contrast(Color a, Color b) {
  final la = _luminance(a);
  final lb = _luminance(b);
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}

Color _over(Color top, double alpha, Color under) =>
    Color.lerp(under, top, alpha)!;

void main() {
  tearDown(() => Art.loaded.value = null);

  group('APP-UX-012 without its file every widget draws as before', () {
    for (final (String name, Art? art) in <(String, Art?)>[
      ('no art loaded', null),
      ('art with no files of the screens', Art(const <String, ui.Image>{})),
    ]) {
      testWidgets(name, (tester) async {
        Art.loaded.value = art;
        await tester.pumpWidget(
          _app(
            Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const UiIcon(
                  UiArt.hint,
                  fallback: Icons.lightbulb_outline,
                  semanticLabel: 'Hint',
                ),
                NineSlice(
                  UiArt.panelCard,
                  fallback: (_, child) =>
                      Card(key: const ValueKey<String>('old'), child: child),
                  child: const Text('inside'),
                ),
                PixelButton(onPressed: () {}, label: 'Go'),
                const SizedBox(
                  width: 50,
                  height: 50,
                  child: PaperBackground(child: SizedBox.expand()),
                ),
                const SolvedStamp('Case solved'),
              ],
            ),
          ),
        );
        final icon = tester.widget<Icon>(find.byIcon(Icons.lightbulb_outline));
        expect(icon.semanticLabel, 'Hint');
        expect(find.byType(RawImage), findsNothing);
        expect(find.byKey(const ValueKey<String>('old')), findsOneWidget);
        expect(find.byType(FilledButton), findsOneWidget);
        expect(
          find.descendant(
            of: find.byType(PaperBackground),
            matching: find.byType(ColoredBox),
          ),
          findsOneWidget,
        );
        expect(
          find.byKey(const ValueKey<String>('solved-stamp')),
          findsNothing,
        );
        expect(find.text('Case solved'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('a case plays with no art of the screens at all', (
      tester,
    ) async {
      Progress.init(MemoryStore());
      Art.loaded.value = Art(const <String, ui.Image>{});
      final pack = casePacks['tutorial']!;
      final c = parseCase(pack.first);
      tester.view.physicalSize = const Size(1080, 2340);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(home: CaseScreen(pack: pack, index: 0)),
      );
      for (var p = 0; p < c.people.length; p++) {
        // Near its top corner: in the middle may lie a linked word (an
        // area's name links its area since 2026-12-07, problem 111).
        final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
        await tester.ensureVisible(card);
        await tester.pumpAndSettle();
        await tester.tapAt(tester.getTopLeft(card) + const Offset(12, 12));
        await tester.pump();
        await tapSquare(tester, c, c.solution![p]);
        await tester.pumpAndSettle();
      }
      expect(find.text(words.caseSolved), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('APP-UX-012 the panels take their insets from panels.json', () {
    test('the file is read; an entry without four numbers is left out', () {
      final read = readPanels(
        '{"panel_card": {"width": 192, "height": 192, "left": 11, "top": 10, '
        '"right": 10, "bottom": 23}, "paper": {"tile": true}}',
      );
      expect(read.keys, <String>['panel_card']);
      expect(
        read['panel_card'],
        const PanelInsets(left: 11, top: 10, right: 10, bottom: 23),
      );
      expect(readPanels('not json'), isEmpty);
    });

    testWidgets('a panel pads its child by its insets at the panel scale, and '
        'falls back without its insets', (tester) async {
      final image = await _plain(tester, 192, 192);
      const insets = PanelInsets(left: 30, top: 60, right: 90, bottom: 120);
      Art.loaded.value = Art(
        <String, ui.Image>{'ui/${UiArt.panelCard}': image},
        panels: const <String, PanelInsets>{UiArt.panelCard: insets},
      );
      await tester.pumpWidget(
        _app(
          const NineSlice(
            UiArt.panelCard,
            child: SizedBox(
              key: ValueKey<String>('in'),
              width: 100,
              height: 40,
            ),
          ),
        ),
      );
      final outer = tester.getRect(find.byType(CustomPaint).last);
      final inner = tester.getRect(find.byKey(const ValueKey<String>('in')));
      const s = UiArt.panelScale;
      expect(inner.left - outer.left, closeTo(30 * s, 0.01));
      expect(inner.top - outer.top, closeTo(60 * s, 0.01));
      expect(outer.right - inner.right, closeTo(90 * s, 0.01));
      expect(outer.bottom - inner.bottom, closeTo(120 * s, 0.01));

      // The image without insets: the fallback.
      Art.loaded.value = Art(<String, ui.Image>{
        'ui/${UiArt.panelCard}': image,
      });
      await tester.pumpWidget(
        _app(
          NineSlice(
            UiArt.panelCard,
            fallback: (_, child) =>
                Card(key: const ValueKey<String>('old'), child: child),
            child: const SizedBox(width: 10, height: 10),
          ),
        ),
      );
      expect(find.byKey(const ValueKey<String>('old')), findsOneWidget);
    });

    testWidgets('every panel the game ships has its insets', (tester) async {
      await tester.runAsync(Art.load);
      final art = Art.loaded.value!;
      for (final name in <String>[
        UiArt.panelBar,
        UiArt.panelButton,
        UiArt.panelButtonPressed,
        UiArt.panelCard,
        UiArt.panelCardDone,
        UiArt.panelCardSelected,
        UiArt.panelHint,
        UiArt.panelSolved,
        UiArt.panelTab,
        UiArt.panelTabSelected,
      ]) {
        expect(art.panel(name), isNotNull, reason: name);
      }
      expect(art.ui_(UiArt.paper), isNotNull);
    });
  });

  group('APP-UX-012 the solved flourish', () {
    Future<void> withFlourish(WidgetTester tester) async {
      final stamp = await _plain(tester, 256, 128);
      final burst = await _plain(tester, 128, 128);
      Art.loaded.value = Art(<String, ui.Image>{
        'ui/${UiArt.stamp}': stamp,
        for (final name in UiArt.burst) 'ui/$name': burst,
      });
    }

    Finder burstFrame() => find.byWidgetPredicate(
      (Widget w) =>
          w.key is ValueKey<String> &&
          (w.key! as ValueKey<String>).value.startsWith('solved-burst-'),
    );

    testWidgets('plays once: the stamp lands, the four frames of the burst '
        'pass, and it does not start again', (tester) async {
      await withFlourish(tester);
      await tester.pumpWidget(_app(const SolvedStamp('Case solved')));
      expect(
        find.byKey(const ValueKey<String>('solved-stamp')),
        findsOneWidget,
      );
      expect(find.text('Case solved'), findsOneWidget);
      expect(burstFrame(), findsNothing);
      final seen = <String>{};
      for (var ms = 0; ms < 600; ms += 20) {
        await tester.pump(const Duration(milliseconds: 20));
        for (final e in burstFrame().evaluate()) {
          seen.add((e.widget.key! as ValueKey<String>).value);
        }
      }
      expect(seen, <String>{
        'solved-burst-0',
        'solved-burst-1',
        'solved-burst-2',
        'solved-burst-3',
      });
      await tester.pump(const Duration(seconds: 5));
      expect(burstFrame(), findsNothing);
      expect(tester.hasRunningAnimations, isFalse);
    });

    testWidgets('with the device asking for no animations: no burst, the '
        'stamp simply there', (tester) async {
      await withFlourish(tester);
      await tester.pumpWidget(
        _app(const SolvedStamp('Case solved'), still: true),
      );
      final opacity = tester.widget<Opacity>(
        find.ancestor(
          of: find.byKey(const ValueKey<String>('solved-stamp')),
          matching: find.byType(Opacity),
        ),
      );
      expect(opacity.opacity, 1);
      for (var ms = 0; ms < 600; ms += 20) {
        await tester.pump(const Duration(milliseconds: 20));
        expect(burstFrame(), findsNothing);
      }
      expect(tester.hasRunningAnimations, isFalse);
    });

    // Campaign of 2026-12-08 (agent D): on one line "Sprawa rozwiązana"
    // and "Enquête résolue" were scaled to about five pixels high on the
    // compact card of a landscape tablet.
    testWidgets('a long stamp line breaks in two rather than shrink far '
        'below a short one; a short line stays one', (tester) async {
      await withFlourish(tester);
      await loadGameFonts(tester);
      // How many times its laid-out size the words are drawn.
      double drawn(String text) {
        final words = find.descendant(
          of: find.byKey(const ValueKey<String>('solved-stamp')),
          matching: find.text(text),
        );
        final fitted = find.ancestor(
          of: words,
          matching: find.byType(FittedBox),
        );
        final box = tester.getSize(fitted.first);
        final child = tester
            .renderObject<RenderProxyBox>(fitted.first)
            .child!
            .size;
        return math.min(box.width / child.width, box.height / child.height);
      }

      Future<double> show(String text) async {
        await tester.pumpWidget(
          _app(SolvedStamp(text, scale: 0.75), still: true),
        );
        await tester.pump();
        return drawn(text);
      }

      final short = await show('Case solved');
      expect(tester.widget<Text>(find.text('Case solved')).maxLines, 1);
      for (final long in <String>['Sprawa rozwiązana', 'Enquête résolue']) {
        final scale = await show(long);
        expect(scale, greaterThan(short * 0.7), reason: long);
      }
    });
  });

  testWidgets('APP-UX-012 icon buttons drawn from the art keep 48 pixels of '
      'touch, and keep their tooltips', (tester) async {
    await tester.runAsync(Art.load);
    Progress.init(MemoryStore());
    tester.view.physicalSize = const Size(960, 1704);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final pack = casePacks['tutorial']!;
    final index = pack.indexWhere((String t) => parseCase(t).extras.isNotEmpty);
    await tester.pumpWidget(
      MaterialApp(
        theme: themeFor(),
        home: CaseScreen(pack: pack, index: index),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(words.hintButton));
    await tester.pumpAndSettle();
    for (final tip in <String>[
      words.hintButton,
      words.restartButton,
      words.menuLabel,
      words.closeButton,
      words.moreButton,
    ]) {
      final button = find.byTooltip(tip);
      expect(button, findsWidgets, reason: tip);
      // The button's whole box, its padding for touch included (the
      // Tooltip inside it is only as large as what is drawn).
      final size = tester.getSize(
        find
            .ancestor(
              of: button.first,
              matching: find.byWidgetPredicate(
                (Widget w) => w is IconButton || w is PopupMenuButton<String>,
              ),
            )
            .first,
      );
      expect(size.width, greaterThanOrEqualTo(48), reason: tip);
      expect(size.height, greaterThanOrEqualTo(48), reason: tip);
    }
    // The drawn icons, not the Material ones.
    expect(find.byIcon(Icons.lightbulb_outline), findsNothing);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('APP-UX-012 text on the panels and on paper keeps a contrast of '
      '4.5:1 (3:1 for the large labels of a button)', (tester) async {
    await tester.runAsync(Art.load);
    final art = Art.loaded.value!;
    // The average colour of the middle third of each drawing.
    final middles = <String, Color>{};
    await tester.runAsync(() async {
      for (final name in <String>[
        UiArt.panelBar,
        UiArt.panelButton,
        UiArt.panelCard,
        UiArt.panelCardDone,
        UiArt.panelCardSelected,
        UiArt.panelHint,
        UiArt.panelSolved,
        UiArt.panelTab,
        UiArt.panelTabSelected,
        UiArt.paper,
      ]) {
        final image = art.ui_(name)!;
        final data = (await image.toByteData())!;
        var r = 0.0, g = 0.0, b = 0.0, n = 0;
        for (var y = image.height ~/ 3; y < image.height * 2 ~/ 3; y++) {
          for (var x = image.width ~/ 3; x < image.width * 2 ~/ 3; x++) {
            final at = (y * image.width + x) * 4;
            r += data.getUint8(at);
            g += data.getUint8(at + 1);
            b += data.getUint8(at + 2);
            n++;
          }
        }
        middles[name] = Color.fromARGB(
          255,
          (r / n).round(),
          (g / n).round(),
          (b / n).round(),
        );
      }
    });
    final theme = themeFor();
    final text = theme.colorScheme.onSurface;
    final quiet = theme.colorScheme.onSurfaceVariant;
    final paper = middles[UiArt.paper]!;
    final pairs = <(String, Color, Color, double)>[
      for (final name in <String>[
        UiArt.panelCard,
        UiArt.panelCardSelected,
        UiArt.panelHint,
        UiArt.panelSolved,
        UiArt.panelTab,
        UiArt.panelTabSelected,
        UiArt.paper,
      ]) ...<(String, Color, Color, double)>[
        ('ink on $name', UiArt.ink, middles[name]!, 4.5),
        ('text on $name', text, middles[name]!, 4.5),
      ],
      ('quiet text on paper', quiet, paper, 4.5),
      ('the primary colour on paper', theme.colorScheme.primary, paper, 4.5),
      (
        'the primary colour on the solved card',
        theme.colorScheme.primary,
        middles[UiArt.panelSolved]!,
        4.5,
      ),
      (
        'the stamp on the solved card',
        UiArt.stampInk,
        middles[UiArt.panelSolved]!,
        4.5,
      ),
      ('cream on the bar', UiArt.cream, middles[UiArt.panelBar]!, 4.5),
      ('a button label', UiArt.cream, middles[UiArt.panelButton]!, 3),
      // A placed card steps back to 0.8 over the paper: text and card both.
      (
        'text on a placed card',
        _over(text, 0.8, paper),
        _over(middles[UiArt.panelCardDone]!, 0.8, paper),
        4.5,
      ),
    ];
    for (final (what, fore, back, least) in pairs) {
      expect(
        _contrast(fore, back),
        greaterThanOrEqualTo(least),
        reason: '$what: ${_contrast(fore, back).toStringAsFixed(2)}',
      );
    }
    // The button's label is large enough to count as large text: at least
    // 14 point bold, 18.66 logical pixels.
    expect(PixelButton.labelSize, greaterThanOrEqualTo(18.66));
  });

  test('the names of the files of the screens', () {
    // The files exist under these names (docs/Art.md 12.10).
    expect(UiArt.burst, hasLength(4));
    expect(UiArt.stampTilt, closeTo(-14.5 * math.pi / 180, 1e-9));
    expect(Art.panelsFile, 'assets/art/ui/panels.json');
    expect(rootBundle, isNotNull);
  });
}
