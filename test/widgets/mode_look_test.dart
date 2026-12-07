// The look of each mode (APP-UX-015): the app's theme follows the mode,
// each mode has its own paper, ink and ornaments, Detective is the kit as
// it was, a missing or unlisted ornament leaves its place empty, no
// ornament shows a thing a case is about, and text keeps its contrast on
// the paper of every mode.
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/screens/solved_card.dart';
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
  home: Scaffold(
    body: Center(
      child: CornerOrnaments(
        left: OrnamentSpot.noteLeft,
        right: OrnamentSpot.noteRight,
        builder: (context, room) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: SizedBox(
            key: const ValueKey<String>('panel'),
            width: 300,
            height: 100,
            child: Padding(
              padding: EdgeInsets.only(top: room),
              child: const Text('note'),
            ),
          ),
        ),
      ),
    ),
  ),
);

/// A plain picture of [w] by [h] in [color].
Future<ui.Image> _solid(WidgetTester tester, int w, int h, Color color) async {
  late ui.Image image;
  await tester.runAsync(() async {
    final recorder = ui.PictureRecorder();
    Canvas(recorder).drawRect(
      Rect.fromLTWH(0, 0, w.toDouble(), h.toDouble()),
      Paint()..color = color,
    );
    image = await recorder.endRecording().toImage(w, h);
  });
  return image;
}

/// The colour of the screen at [at], as drawn inside [boundary].
Future<Color> _pixel(WidgetTester tester, GlobalKey boundary, Offset at) async {
  late Color color;
  await tester.runAsync(() async {
    final box =
        boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await box.toImage();
    final data = (await image.toByteData())!;
    final i = (at.dy.floor() * image.width + at.dx.floor()) * 4;
    color = Color.fromARGB(
      data.getUint8(i + 3),
      data.getUint8(i),
      data.getUint8(i + 1),
      data.getUint8(i + 2),
    );
  });
  return color;
}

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
    // The trail of paws, cut again (docs/Art.md 12.21), beside the stamp of
    // the solved card, the prints under its button (2026-12-03).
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
      // Room inside the card only when an ornament lies on its corner, and
      // the ornament on the panel's corner: its top on the panel's top
      // edge, its side on the panel's side (owner, 2026-12-03, problems 48
      // and 53), not above the card.
      final top = tester.getTopLeft(find.byType(CornerOrnaments)).dy;
      final card = tester.getTopLeft(find.text('note')).dy;
      expect(
        card - top,
        4 + (expected == 0 ? 0 : ModeLook.cornerRise),
        reason: what,
      );
      if (expected > 0) {
        final panel = tester.getRect(
          find.byKey(const ValueKey<String>('panel')),
        );
        final corner = tester.getRect(
          find.byKey(const ValueKey<String>('ornament-noteLeft')),
        );
        // The holly 1.5 pixels inside the outline (problem 113).
        expect(
          corner.top,
          panel.top + ModeLook.cornerDrop['holly_left']!,
          reason: what,
        );
        expect(corner.left, panel.left, reason: what);
        expect(corner.height, ModeLook.cornerSize, reason: what);
      }
    }
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('APP-UX-015 the cats that peek over a note stand their chin '
      'on its top edge, their heads above it; a tail and the holly hang from '
      'the corner as before (owner, 2026-12-05, problem 97)', (tester) async {
    final image = await _plain(tester, 128, 128);
    const size = OrnamentSize(width: 128, height: 128);
    for (final (String name, double lift) in <(String, double)>[
      // 0.62 since 2026-12-07 (problem 113: 0.69 read as slightly up).
      ('peek_left', 0.62),
      ('tail_left', 0),
    ]) {
      Art.loaded.value = Art(
        <String, ui.Image>{'ui/ornaments/cat/$name': image},
        ornaments: <String, Map<String, OrnamentSize>>{
          'cat': <String, OrnamentSize>{name: size},
        },
      );
      expect(ModeLook.cornerLift[name] ?? 0, lift);
      await tester.pumpWidget(_note(ModeLook.cat));
      final panel = tester.getRect(find.byKey(const ValueKey<String>('panel')));
      final corner = tester.getRect(
        find.byKey(const ValueKey<String>('ornament-noteLeft')),
      );
      expect(
        corner.top,
        closeTo(panel.top - lift * ModeLook.cornerSize, 1e-6),
        reason: name,
      );
      expect(corner.left, panel.left, reason: name);
    }
    expect(ModeLook.cornerLift['holly_left'], isNull);
    // Problem 113 (owner, 2026-12-07): the holly hangs 1.5 pixels inside
    // the note's outline; nothing else is moved down.
    expect(ModeLook.cornerDrop, <String, double>{
      'holly_left': 1.5,
      'holly_right': 1.5,
    });
    // Problem 100 (owner, 2026-12-05): the snow's mound rests on the
    // corners of the Christmas solved card, its icicles hang into it.
    expect(ModeLook.cornerLift['snow_left'], 0.3);
    expect(ModeLook.cornerLift['snow_right'], 0.3);
    Art.loaded.value = null;
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('APP-UX-015 Cats: the trail of paws lies right of the "Case '
      'solved" stamp and the prints under the button, in the card; the other '
      'modes keep their top corners (owner, 2026-12-03, problem 63)', (
    tester,
  ) async {
    await tester.runAsync(Art.load);
    final art = Art.loaded.value;
    expect(ornamentAt(art, ModeLook.cat, OrnamentSpot.solvedLeft), isNotNull);
    expect(ModeLook.cat.solvedInCard, isTrue);
    expect(ModeLook.christmas.solvedInCard, isFalse);
    expect(ModeLook.cat.copyWith(band: 3).solvedInCard, isTrue);
    for (final (String size, Size logical) in <(String, Size)>[
      ('360', const Size(360, 780)),
      ('411', const Size(411, 914)),
    ]) {
      tester.view.physicalSize = logical * 3;
      tester.view.devicePixelRatio = 3;
      for (final mode in <Mode>[Mode.cat, Mode.christmas]) {
        final where = '${mode.name} $size';
        final scroll = ScrollController();
        addTearDown(scroll.dispose);
        final cardKey = GlobalKey();
        await tester.pumpWidget(
          MaterialApp(
            key: ValueKey<String>(where),
            theme: themeFor(lookFor(mode, art)),
            home: Scaffold(
              body: SingleChildScrollView(
                child: SolvedCard(
                  cardKey: cardKey,
                  text: 'Bea was the only cat in the Kitchen with the mouse.',
                  tipsScroll: scroll,
                  nextLabel: 'Next case',
                  onNext: () {},
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        final left = tester.getRect(
          find.byKey(const ValueKey<String>('ornament-solvedLeft')),
        );
        final right = tester.getRect(
          find.byKey(const ValueKey<String>('ornament-solvedRight')),
        );
        final stamp = tester.getRect(find.byType(SolvedStamp));
        final button = tester.getRect(
          find.byKey(const ValueKey<String>('solved-next')),
        );
        final card = tester.getRect(find.byKey(cardKey));
        if (mode == Mode.cat) {
          expect(find.byType(CornerOrnaments), findsNothing, reason: where);
          // Right of the stamp, on its row, inside the card.
          expect(left.left, greaterThanOrEqualTo(stamp.right), reason: where);
          expect(left.top, greaterThanOrEqualTo(stamp.top), reason: where);
          expect(left.bottom, lessThanOrEqualTo(stamp.bottom), reason: where);
          expect(left.right, lessThan(card.right), reason: where);
          // Under the button, at the card's right.
          expect(right.top, greaterThanOrEqualTo(button.bottom), reason: where);
          expect(right.bottom, lessThan(card.bottom), reason: where);
          expect(right.right, closeTo(button.right, 1), reason: where);
        } else {
          // On the top corners, above the stamp.
          expect(find.byType(CornerOrnaments), findsOneWidget, reason: where);
          expect(left.bottom, lessThanOrEqualTo(stamp.top + 1), reason: where);
          expect(right.top, lessThan(button.top), reason: where);
        }
      }
    }
    tester.view.reset();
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

  testWidgets('APP-UX-015 the tops of the bars (owner, 2026-12-03, problems '
      '55 and 56): Christmas snow, not wood, above the garland with the '
      "phone icons dark; a top strip runs along the band, the cats' "
      'peeking cat over it; the detective has no band, even with its hat and '
      'glass drawn (2026-12-04)', (tester) async {
    const wood = Color(0xFF5B3A22);
    const roof = Color(0xFFB03020);
    const peek = Color(0xFF20B030);
    final panel = await _solid(tester, 192, 192, wood);
    final strip = await _solid(tester, 384, 93, wood);
    final top = await _solid(tester, 512, 64, roof);
    final cat = await _solid(tester, 128, 62, peek);
    const ends = PanelInsets(left: 96, top: 0, right: 96, bottom: 0);
    const insets = <String, PanelInsets>{
      'panel_bar': PanelInsets(left: 19, top: 24, right: 19, bottom: 19),
    };
    final boundary = GlobalKey();
    tester.view.physicalSize = const Size(400, 300);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    Future<void> bar(ModeLook look, {double phone = 0}) => tester.pumpWidget(
      RepaintBoundary(
        key: boundary,
        child: MaterialApp(
          theme: themeFor(look),
          home: MediaQuery(
            data: MediaQueryData(
              size: const Size(400, 300),
              padding: EdgeInsets.only(top: phone),
            ),
            child: Scaffold(
              appBar: PixelAppBar(look: look, title: const Text('T')),
            ),
          ),
        ),
      ),
    );
    SystemUiOverlayStyle? icons() => tester
        .widgetList<AnnotatedRegion<SystemUiOverlayStyle>>(
          find.byWidgetPredicate(
            (Widget w) => w is AnnotatedRegion<SystemUiOverlayStyle>,
          ),
        )
        .first
        .value;

    // Christmas without its drawing: the snow of the strip, over the
    // phone's bar and down to the garland's wire; the strip's wood gone.
    var art = Art(
      <String, ui.Image>{
        'ui/panel_bar': panel,
        'ui/ornaments/christmas/snow_cap': strip,
      },
      panels: insets,
      ornaments: const <String, Map<String, OrnamentSize>>{
        'christmas': <String, OrnamentSize>{
          'snow_cap': OrnamentSize(width: 384, height: 93, ends: ends),
        },
      },
    );
    Art.loaded.value = art;
    var look = lookFor(Mode.christmas, art);
    expect(look.band, ModeLook.bandHeight);
    await bar(look, phone: 24);
    expect(await _pixel(tester, boundary, const Offset(200, 4)), snowWhite);
    expect(await _pixel(tester, boundary, const Offset(200, 26)), snowWhite);
    expect(icons(), SystemUiOverlayStyle.dark);
    // With its drawing, the drawing.
    art = Art(<String, ui.Image>{
      'ui/panel_bar': panel,
      'ui/top_christmas_snow': top,
    }, panels: insets);
    Art.loaded.value = art;
    look = lookFor(Mode.christmas, art);
    expect(look.band, ModeLook.bandHeight);
    await bar(look, phone: 24);
    expect(await _pixel(tester, boundary, const Offset(200, 4)), roof);
    expect(icons(), SystemUiOverlayStyle.dark);

    // The cats: the roof along the band, the peeking cat over it in the
    // middle; the phone's icons stay light over the wood.
    art = Art(
      <String, ui.Image>{
        'ui/panel_bar': panel,
        'ui/top_cat': top,
        'ui/ornaments/cat/peek_bar': cat,
      },
      panels: insets,
      ornaments: const <String, Map<String, OrnamentSize>>{
        'cat': <String, OrnamentSize>{
          'peek_bar': OrnamentSize(width: 128, height: 62),
        },
      },
    );
    Art.loaded.value = art;
    look = lookFor(Mode.cat, art);
    await bar(look, phone: 24);
    for (final x in <double>[10, 100, 200, 300, 390]) {
      expect(await _pixel(tester, boundary, Offset(x, 24 + 28)), roof);
    }
    // On the roof (owner, 2026-12-04, problem 64): the cat peeks over the
    // band's top edge, its foot behind the ridge, not at the band's foot.
    final at = peekRect(
      const Size(400, ModeLook.bandHeight),
      const Size(128, 62),
    );
    expect(at.bottom, closeTo(ModeLook.bandHeight * ModeLook.ridge, 0.01));
    expect(at.top, lessThan(0), reason: 'it rises over the band');
    expect(-at.top, lessThanOrEqualTo(ModeLook.rise));
    expect(await _pixel(tester, boundary, const Offset(200, 24 - 6)), peek);
    expect(await _pixel(tester, boundary, const Offset(200, 24 + 2)), roof);
    expect(await _pixel(tester, boundary, const Offset(10, 24 - 6)), wood);
    expect(await _pixel(tester, boundary, const Offset(200, 2)), wood);
    expect(icons(), SystemUiOverlayStyle.light);
    // Without the roof, the peeking cat in the middle of the band.
    art = Art(
      <String, ui.Image>{
        'ui/panel_bar': panel,
        'ui/ornaments/cat/peek_bar': cat,
      },
      panels: insets,
      ornaments: const <String, Map<String, OrnamentSize>>{
        'cat': <String, OrnamentSize>{
          'peek_bar': OrnamentSize(width: 128, height: 62),
        },
      },
    );
    Art.loaded.value = art;
    await bar(lookFor(Mode.cat, art), phone: 24);
    expect(await _pixel(tester, boundary, const Offset(200, 24 + 28)), peek);

    // The detective: no band until its hat and glass are drawn; its plaid
    // top is no longer laid (owner, 2026-12-04: "the checkered pattern
    // looks awful"; "C Deep mode colour").
    expect(lookFor(Mode.detective, art).band, 0);
    art = Art(<String, ui.Image>{
      'ui/panel_bar': panel,
      'ui/top_detective': top,
    }, panels: insets);
    Art.loaded.value = art;
    expect(lookFor(Mode.detective, art).band, 0, reason: 'no plaid');
    // With the hat drawn too: still no band (owner, 2026-12-04, night:
    // "we should ditch the hat+magnifying glass completely for the
    // Detective mode", "Everywhere in Detective").
    art = Art(<String, ui.Image>{
      'ui/panel_bar': panel,
      'ui/top_detective': top,
      'ui/top_detective_mark': cat,
    }, panels: insets);
    Art.loaded.value = art;
    expect(lookFor(Mode.detective, art).band, 0, reason: 'no hat');
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('APP-UX-015 the tops of the bars are drawn from the cut art: '
      'every mode has its strip and a band, the detective its hat and glass '
      '(owner, 2026-12-03), the detective its stripe instead of the plaid '
      '(2026-12-04)', (tester) async {
    await tester.runAsync(Art.load);
    final art = Art.loaded.value!;
    for (final mode in Mode.values) {
      final look = ModeLook.named(mode.name);
      expect(
        topOf(art, look),
        mode == Mode.detective ? isNull : isNotNull,
        reason: mode.name,
      );
      // The detective has no band since 2026-12-04 ("Everywhere in
      // Detective").
      expect(
        lookFor(mode, art).band,
        mode == Mode.detective ? 0 : ModeLook.bandHeight,
        reason: mode.name,
      );
    }
    expect(ModeLook.detective.mark, isNull);
    expect(ornamentAt(art, ModeLook.cat, OrnamentSpot.barMiddle), isNotNull);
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
