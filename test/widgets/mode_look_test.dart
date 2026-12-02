// The look of each mode (APP-UX-015): the app's theme follows the mode,
// each mode has its own paper, ink and ornaments, Detective is the kit as
// it was, a missing or unlisted ornament leaves its place empty, no
// ornament shows a thing a case is about, and text keeps its contrast on
// the paper of every mode.
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/theme/mode_look.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/ui_art.dart';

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

/// A note with the mode's corner ornaments, in the theme of [look].
Widget _note(ModeLook look) => MaterialApp(
  theme: themeFor(look),
  home: const Scaffold(
    body: Center(
      child: CornerOrnaments(
        left: OrnamentSpot.noteLeft,
        right: OrnamentSpot.noteRight,
        child: SizedBox(width: 300, height: 100, child: Text('note')),
      ),
    ),
  ),
);

final Finder _anyOrnament = find.byWidgetPredicate((Widget w) {
  final key = w.key;
  return key is ValueKey<String> &&
      (key.value == 'bar-ornaments' || key.value.startsWith('ornament-'));
});

void main() {
  setUp(() => Progress.init(MemoryStore()));
  tearDown(() => Art.loaded.value = null);

  testWidgets('APP-UX-015 the app takes the look of the mode chosen, and '
      'changes it with the mode', (tester) async {
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    String shown() => ModeLook.of(tester.element(find.byType(HomeScreen))).name;
    expect(shown(), '');
    for (final mode in <Mode>[Mode.cat, Mode.christmas, Mode.detective]) {
      Progress.setMode(mode);
      await tester.pumpAndSettle();
      expect(shown(), ModeLook.named(mode.name).name, reason: mode.name);
    }
    await tester.pumpWidget(const SizedBox());
  });

  test('APP-UX-015 each mode has its look, Detective the kit as it was', () {
    expect(ModeLook.named('detective'), ModeLook.detective);
    expect(ModeLook.named('cat'), ModeLook.cat);
    expect(ModeLook.named('christmas'), ModeLook.christmas);
    expect(ModeLook.detective.plain, isTrue);
    expect(ModeLook.detective.slots, isEmpty);
    expect(ModeLook.detective.ink, UiArt.ink);
    // Every mode of the engine has a look of its own name.
    for (final mode in Mode.values) {
      final look = ModeLook.named(mode.name);
      expect(look.plain, mode == Mode.detective, reason: mode.name);
    }
    // The detective's theme is the one of before: the colours of text are
    // Material's, untouched.
    final plain = themeFor();
    expect(plain.extension<ModeLook>(), ModeLook.detective);
    final cats = themeFor(ModeLook.cat);
    expect(cats.colorScheme.onSurface, ModeLook.cat.ink);
    expect(cats.textTheme.bodyMedium!.color, ModeLook.cat.ink);
    expect(plain.colorScheme.onSurface, isNot(ModeLook.cat.ink));
    // No blend between looks: pixel art is one or the other.
    expect(ModeLook.cat.lerp(ModeLook.christmas, 0.4), ModeLook.cat);
    expect(ModeLook.cat.lerp(ModeLook.christmas, 0.6), ModeLook.christmas);
    expect(ModeLook.cat.lerp(null, 0.6), ModeLook.cat);
    expect(ModeLook.cat.copyWith(band: 3).band, 3);
    expect(ModeLook.cat.copyWith().hashCode, ModeLook.cat.hashCode);
  });

  test('APP-UX-015 no ornament shows a thing a case is about', () {
    final finds = <String>{
      for (final f in <Find>[...detectiveFinds, ...catFinds]) ...<String>[
        f.key,
        f.name.replaceAll(' ', '_'),
      ],
      ...lostThings,
      'yarn',
      'bauble',
    };
    for (final look in ModeLook.all) {
      for (final slot in look.slots) {
        for (final name in slot.names) {
          for (final f in finds) {
            expect(name.contains(f), isFalse, reason: '${look.name} $name');
          }
        }
      }
    }
    // The trail of paws, cut again (docs/Art.md 12.21), walks along the
    // top left of the solved card, towards the prints on its top right.
    expect(ModeLook.cat.namesAt(OrnamentSpot.solvedLeft), <String>[
      'paw_trail',
    ]);
    expect(ModeLook.cat.namesAt(OrnamentSpot.solvedRight), <String>[
      'paws_corner',
    ]);
  });

  test('APP-UX-015 the list of ornaments of a mode is read, and a broken one '
      'gives none', () {
    final read = readOrnaments(
      '{"holly_left": {"width": 128, "height": 124}, '
      '"snow_cap": {"width": 384, "height": 93, "left": 96, "top": 0, '
      '"right": 96, "bottom": 0}, '
      '"paper": {"width": 128, "height": 128, "tile": true}, '
      '"broken": {"width": 0, "height": 5}, "odd": 3}',
    );
    expect(read.keys, <String>['holly_left', 'snow_cap', 'paper']);
    expect(read['holly_left']!.ends, isNull);
    expect(read['snow_cap']!.ends!.left, 96);
    expect(read['paper']!.tile, isTrue);
    expect(read['holly_left'] == read['holly_left'], isTrue);
    expect(read['holly_left'].hashCode, read['holly_left'].hashCode);
    expect(read['holly_left'] == read['snow_cap'], isFalse);
    expect(readOrnaments('not json'), isEmpty);
    expect(readOrnaments('[1, 2]'), isEmpty);
    expect(
      Art.ornamentsFile
          .firstMatch('assets/art/ui/ornaments/christmas/ornaments.json')!
          .group(1),
      'christmas',
    );
  });

  testWidgets('APP-UX-015 a missing or unlisted ornament leaves its place '
      'empty, and the card is as before', (tester) async {
    final image = await _plain(tester, 128, 128);
    const size = OrnamentSize(width: 128, height: 128);
    for (final (String what, Art? art, int expected) in <(String, Art?, int)>[
      ('no art', null, 0),
      ('art without ornaments', Art(const <String, ui.Image>{}), 0),
      // Drawn but not in ornaments.json: a rejected drawing.
      (
        'drawn, not listed',
        Art(<String, ui.Image>{'ui/ornaments/christmas/holly_left': image}),
        0,
      ),
      // Listed but not drawn.
      (
        'listed, not drawn',
        Art(
          const <String, ui.Image>{},
          ornaments: const <String, Map<String, OrnamentSize>>{
            'christmas': <String, OrnamentSize>{'holly_left': size},
          },
        ),
        0,
      ),
      (
        'one corner of two',
        Art(
          <String, ui.Image>{'ui/ornaments/christmas/holly_left': image},
          ornaments: const <String, Map<String, OrnamentSize>>{
            'christmas': <String, OrnamentSize>{'holly_left': size},
          },
        ),
        1,
      ),
    ]) {
      Art.loaded.value = art;
      await tester.pumpWidget(_note(ModeLook.christmas));
      expect(_anyOrnament, findsNWidgets(expected), reason: what);
      // The band of the bar is there only when a bar ornament is drawn.
      expect(lookFor(Mode.christmas, art).band, 0, reason: what);
      // Room above the card only when an ornament rises into it.
      final top = tester.getTopLeft(find.byType(CornerOrnaments)).dy;
      final card = tester.getTopLeft(find.text('note')).dy;
      expect(card - top, expected == 0 ? 0 : ModeLook.cornerRise, reason: what);
    }
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('APP-UX-015 a peeking cat takes its place by itself when it is '
      'drawn and listed, before the tail', (tester) async {
    final image = await _plain(tester, 128, 64);
    const size = OrnamentSize(width: 128, height: 64);
    final art = Art(
      <String, ui.Image>{
        'ui/ornaments/cat/peek_left': image,
        'ui/ornaments/cat/tail_left': image,
        'ui/ornaments/cat/peek_bar': image,
      },
      ornaments: const <String, Map<String, OrnamentSize>>{
        'cat': <String, OrnamentSize>{
          'peek_left': size,
          'tail_left': size,
          'peek_bar': size,
        },
      },
    );
    expect(ornamentAt(art, ModeLook.cat, OrnamentSpot.noteLeft)!.$1, image);
    expect(lookFor(Mode.cat, art).band, ModeLook.bandHeight);
    expect(lookFor(Mode.detective, art).band, 0);
    expect(ornamentAt(art, ModeLook.detective, OrnamentSpot.noteLeft), isNull);
    Art.loaded.value = art;
    // The bar with its band: the ornaments above the title, untouchable.
    final look = lookFor(Mode.cat, art);
    await tester.pumpWidget(
      MaterialApp(
        theme: themeFor(look),
        home: Scaffold(
          appBar: PixelAppBar(look: look, title: const Text('Title')),
        ),
      ),
    );
    final bar = find.byKey(const ValueKey<String>('bar-ornaments'));
    // Without the bar's panel the bar is Material's, its band kept.
    expect(bar, findsNothing);
    expect(
      tester.getSize(find.byType(AppBar)).height,
      kToolbarHeight + ModeLook.bandHeight,
    );
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('APP-UX-015 the bar lays its band of ornaments above the title, '
      'where they take no touch', (tester) async {
    final image = await _plain(tester, 192, 192);
    final strip = await _plain(tester, 384, 93);
    const ends = PanelInsets(left: 96, top: 0, right: 96, bottom: 0);
    final art = Art(
      <String, ui.Image>{
        'ui/panel_bar': image,
        'ui/ornaments/christmas/snow_cap': strip,
        'ui/ornaments/christmas/lights': strip,
        'ui/ornaments/christmas/holly_sprig': image,
      },
      panels: const <String, PanelInsets>{
        'panel_bar': PanelInsets(left: 19, top: 24, right: 19, bottom: 19),
      },
      ornaments: const <String, Map<String, OrnamentSize>>{
        'christmas': <String, OrnamentSize>{
          'snow_cap': OrnamentSize(width: 384, height: 93, ends: ends),
          'lights': OrnamentSize(width: 384, height: 93, ends: ends),
          'holly_sprig': OrnamentSize(width: 192, height: 192),
        },
      },
    );
    Art.loaded.value = art;
    final look = lookFor(Mode.christmas, art);
    expect(look.band, ModeLook.bandHeight);
    var tapped = 0;
    await tester.pumpWidget(
      MaterialApp(
        theme: themeFor(look),
        home: Scaffold(
          appBar: PixelAppBar(
            look: look,
            title: const Text('Title'),
            actions: <Widget>[
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: () => tapped++,
              ),
            ],
          ),
          body: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => tapped += 10,
          ),
        ),
      ),
    );
    final band = find.byKey(const ValueKey<String>('bar-ornaments'));
    expect(band, findsOneWidget);
    final bandRect = tester.getRect(band);
    expect(bandRect.height, ModeLook.bandHeight);
    expect(bandRect.overlaps(tester.getRect(find.text('Title'))), isFalse);
    expect(bandRect.overlaps(tester.getRect(find.byType(IconButton))), isFalse);
    // A touch on the band reaches nothing of it.
    final hits = HitTestResult();
    tester.binding.hitTestInView(hits, bandRect.center, tester.view.viewId);
    final painted = tester.renderObject(
      find.descendant(of: band, matching: find.byType(SizedBox)).first,
    );
    expect(
      hits.path.any((HitTestEntry h) => identical(h.target, painted)),
      isFalse,
    );
    expect(
      tester.getSize(find.byType(PixelAppBar)).height,
      kToolbarHeight + ModeLook.bandHeight,
    );
    await tester.tap(find.byType(IconButton));
    expect(tapped, 1);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('APP-UX-015 the paper and the panels of a mode are its own '
      'when drawn, else those of every mode', (tester) async {
    final a = await _plain(tester, 8, 8);
    final b = await _plain(tester, 8, 8);
    final c = await _plain(tester, 8, 8);
    final art = Art(
      <String, ui.Image>{
        'ui/paper': a,
        'ui/ornaments/cat/paper': b,
        'ui/ornaments/christmas/paper': b,
        'ui/paper_christmas': c,
        'ui/panel_card': a,
        'ui/panel_card_cat': b,
        'ui/icon_hint': a,
        'ui/icon_hint_cat': c,
      },
      panels: const <String, PanelInsets>{
        'panel_card': PanelInsets(left: 1, top: 1, right: 1, bottom: 1),
        'panel_card_cat': PanelInsets(left: 2, top: 2, right: 2, bottom: 2),
      },
      ornaments: const <String, Map<String, OrnamentSize>>{
        'cat': <String, OrnamentSize>{
          'paper': OrnamentSize(width: 8, height: 8, tile: true),
        },
        // Not a tile: the christmas tile is not taken from here.
        'christmas': <String, OrnamentSize>{
          'paper': OrnamentSize(width: 8, height: 8),
        },
      },
    );
    expect(art.paperOf(''), a);
    expect(art.paperOf('cat'), b);
    expect(art.paperOf('christmas'), c);
    expect(art.panelOf('panel_card', '')!.$1, a);
    expect(art.panelOf('panel_card', 'cat')!.$1, b);
    expect(art.panelOf('panel_card', 'christmas')!.$1, a);
    expect(art.uiOf('icon_hint', 'cat'), c);
    expect(art.uiOf('icon_hint', ''), a);
    // Without the paper drawn: the ground of the mode.
    Art.loaded.value = Art(const <String, ui.Image>{});
    await tester.pumpWidget(
      MaterialApp(
        theme: themeFor(ModeLook.christmas),
        home: const PaperBackground(child: SizedBox.expand()),
      ),
    );
    expect(
      tester
          .widget<ColoredBox>(
            find
                .descendant(
                  of: find.byType(PaperBackground),
                  matching: find.byType(ColoredBox),
                )
                .first,
          )
          .color,
      ModeLook.christmas.ground,
    );
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('APP-UX-015 text keeps a contrast of 4.5:1 on the paper and the '
      'accent of every mode', (tester) async {
    await tester.runAsync(Art.load);
    final art = Art.loaded.value!;
    Future<Color> average(ui.Image image) async {
      late Color out;
      await tester.runAsync(() async {
        final data = (await image.toByteData())!;
        var r = 0.0, g = 0.0, b = 0.0;
        final n = image.width * image.height;
        for (var i = 0; i < n; i++) {
          r += data.getUint8(i * 4);
          g += data.getUint8(i * 4 + 1);
          b += data.getUint8(i * 4 + 2);
        }
        out = Color.fromARGB(
          255,
          (r / n).round(),
          (g / n).round(),
          (b / n).round(),
        );
      });
      return out;
    }

    for (final look in ModeLook.all) {
      final paper = await average(art.paperOf(look.name)!);
      final card = await average(art.panelOf('panel_card', look.name)!.$1);
      final theme = themeFor(look);
      for (final (String what, Color fore, Color back)
          in <(String, Color, Color)>[
            ('ink on paper', look.ink, paper),
            ('ink on a card', look.ink, card),
            ('text on paper', theme.colorScheme.onSurface, paper),
            ('quiet text on paper', theme.colorScheme.onSurfaceVariant, paper),
            ('ink on the accent', look.ink, look.accent),
            ('ink on the ground', look.ink, look.ground),
          ]) {
        expect(
          _contrast(fore, back),
          greaterThanOrEqualTo(4.5),
          reason: '${look.name} $what: ${_contrast(fore, back)}',
        );
      }
    }
    // Every mode's paper is drawn, and so is every place its ornaments
    // name: since the peeking cats and the trail were cut (2026-12-02) no
    // place of the cats is empty, and the first choice fills each one.
    for (final look in <ModeLook>[ModeLook.cat, ModeLook.christmas]) {
      expect(art.ornament(look.name, 'paper')?.$2.tile, isTrue);
      for (final spot in OrnamentSpot.values) {
        final names = look.namesAt(spot);
        if (names.isEmpty) continue;
        expect(
          ornamentAt(art, look, spot)?.$1,
          art.ornament(look.name, names.first)?.$1,
          reason: '${look.name} $spot',
        );
        expect(ornamentAt(art, look, spot), isNotNull);
      }
    }
    // A strip's ends are read: the trail keeps its first and last prints.
    expect(art.ornament('cat', 'paw_trail')!.$2.ends!.left, 96);
    expect(lookFor(Mode.cat, art).band, ModeLook.bandHeight);
  });
}
