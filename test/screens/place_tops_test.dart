// The place tops and the X button's icons (owner, 2026-12-04; docs/Art.md
// 12.41, 12.43b): a strip per place, cut from input/new23, laid on top of
// the case screen's bar in place of the mode's top ("Case screen only, per
// place"); a tap on it shows the case's title (APP-UX-022); a place with no
// strip keeps the mode's top. The X button draws `icon_x_mode` and
// `icon_x_mode_on`, the stand-in only when they are not loaded.
//
// With RUBY_SHOTS set, pictures of the case screen of several places in
// every mode at 360x780 (and the tallest strips at 411x914), X off and on,
// go to $RUBY_SHOTS/place_tops/.
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/cats.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_bar.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/theme/mode_look.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/ui_art.dart';

import '../support/fonts.dart';
import '../support/taps.dart';

/// Strips refused and asked again: their places keep the mode's top until a
/// new try is cut. Empty since 2026-12-05: the third try of
/// place_tops_christmas_3 (input/new25, docs/Art.md 12.46) gave grandma,
/// snowtrain, winterpark and school_xmas their strips.
const Set<String> refused = <String>{};

/// Every place of the three packs once (the five the cats share are in
/// [settings]).
final List<String> places = <String>[
  for (final s in <SettingDef>[...settings, ...catPlaces, ...christmasSettings])
    s.id,
];

const String folder = 'assets/art/ui/place_tops';
final Finder placeTop = find.byKey(const ValueKey<String>('place-top'));
final Finder toast = find.byKey(const ValueKey<String>('title-toast'));

/// The first case of [mode]'s packs that happens in [place].
String caseIn(Mode mode, String place) {
  final packs = switch (mode) {
    Mode.cat => catPacks,
    Mode.christmas => christmasPacks,
    _ => casePacks,
  };
  return packs.values
      .expand((List<String> p) => p)
      .firstWhere((String t) => t.contains('\nsetting $place\n'));
}

Future<void> openCase(WidgetTester tester, Mode mode, String text) async {
  Progress.setMode(mode);
  await tester.pumpWidget(
    MaterialApp(
      key: UniqueKey(),
      debugShowCheckedModeBanner: false,
      theme: themeFor(),
      home: CaseScreen(pack: <String>[text], index: 0),
    ),
  );
  await tester.pump();
}

void main() {
  setUp(() => Progress.init(MemoryStore()));

  test("APP-UX-022 the band behind a place strip is the mode's own light "
      'page colour, as it is (owner, 2026-12-04: "use the other light color '
      'available")', () {
    for (final look in <ModeLook>[
      ModeLook.detective,
      ModeLook.cat,
      ModeLook.christmas,
    ]) {
      expect(placeTopBackdrop(look), look.ground);
      expect(look.ground.computeLuminance(), greaterThan(0.6));
    }
  });

  test('APP-UX-022 every place of the packs has its strip, but the refused '
      'ones: 768 pixels wide, 6:1 to 11:1, listed in place_tops.json', () {
    final table = jsonDecode(
      File('$folder/place_tops.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    // 34 with the three Vintage places from 2026-12-11 to 2026-12-12; 31
    // before and since (GEN-095).
    expect(places.toSet().length, 31);
    for (final id in places) {
      final file = File('$folder/$id.png');
      // A copy in another period with no strip of its own shows its base's
      // (GEN-095); the Vintage places wait for theirs.
      if (!file.existsSync() && baseOf(id) != null) {
        expect(File('$folder/${baseOf(id)}.png').existsSync(), isTrue);
        expect(table.containsKey(id), isFalse);
        continue;
      }
      if (refused.contains(id)) {
        expect(file.existsSync(), isFalse, reason: '$id was refused');
        expect(table.containsKey(id), isFalse);
        continue;
      }
      expect(file.existsSync(), isTrue, reason: 'no strip for $id');
      final size = table[id] as Map<String, dynamic>;
      expect(size['width'], 768);
      final ratio = 768 / (size['height'] as int);
      expect(ratio, inInclusiveRange(6, 11), reason: id);
    }
    // No strip for a place that is not there.
    expect(table.keys.toSet().difference(places.toSet()), isEmpty);
    for (final name in <String>[UiArt.xMode, UiArt.xModeOn]) {
      expect(File('assets/art/ui/$name.png').existsSync(), isTrue);
    }
  });

  test(
    'APP-UX-022 a strip is drawn once across the width at its own ratio, '
    'at most placeTopMax tall; without a strip the look is the mode look',
    () {
      const look = ModeLook.detective;
      expect(caseBarLook(look, null, 360), same(look));
    },
  );

  group('with the art loaded', () {
    testWidgets('APP-UX-022 the case screen lays the strip of its place on top '
        'of the bar over the whole width, above the buttons, and a tap on it '
        'shows the title; the X button draws its icons off and on', (
      tester,
    ) async {
      await tester.runAsync(Art.load);
      for (final width in <double>[360, 411]) {
        tester.view.physicalSize = Size(width, width == 360 ? 780 : 914);
        tester.view.devicePixelRatio = 1;
        for (final (Mode mode, String place) in <(Mode, String)>[
          (Mode.detective, 'ship'),
          (Mode.detective, 'hotel'),
          (Mode.cat, 'catcafe'),
          (Mode.cat, 'park'),
          (Mode.christmas, 'village'),
        ]) {
          final text = caseIn(mode, place);
          await openCase(tester, mode, text);
          expect(placeTop, findsOneWidget, reason: place);
          final strip = tester.getRect(placeTop);
          final image = Art.loaded.value!.ui_('place_tops/$place')!;
          expect(strip.width, width);
          expect(
            strip.height,
            moreOrLessEquals(placeTopHeight(image, width), epsilon: 0.01),
          );
          expect(strip.height, lessThanOrEqualTo(placeTopMax));
          // Over the buttons' row, never on it; inside the bar.
          final bar = tester.getRect(
            find.byKey(const ValueKey<String>('case-bar-top')),
          );
          expect(strip.top, greaterThanOrEqualTo(bar.top));
          for (final b in tester.widgetList<IconButton>(
            find.descendant(
              of: find.byKey(const ValueKey<String>('case-bar-buttons')),
              matching: find.byType(IconButton),
            ),
          )) {
            final r = tester.getRect(find.byWidget(b));
            expect(r.top, greaterThanOrEqualTo(strip.bottom - 0.01));
            expect(r.bottom, lessThanOrEqualTo(bar.bottom + 0.01));
          }
          // The mode's top is not drawn under it.
          expect(
            find.byKey(const ValueKey<String>('bar-ornaments')),
            findsNothing,
          );
          // A tap on the strip: the title, under the bar.
          expect(toast, findsNothing);
          await tester.tapAt(strip.center);
          await tester.pump();
          expect(toast, findsOneWidget);
          final c = parseCase(text);
          expect(
            find.descendant(
              of: toast,
              matching: find.text(caseBarLine(c, 0, lesson: false)),
            ),
            findsOneWidget,
          );
          expect(tester.getRect(toast).top, greaterThanOrEqualTo(bar.bottom));
          await tester.pump(titleToastFor + const Duration(milliseconds: 100));
          // The X button's drawn icons, off and on; no stand-in.
          final off = find.byKey(const ValueKey<String>('x-mode-off'));
          final on = find.byKey(const ValueKey<String>('x-mode-on'));
          expect(off, findsOneWidget);
          expect(find.byType(XModeStandIn), findsNothing);
          await setXMode(tester, on: true);
          expect(on, findsOneWidget);
          expect(off, findsNothing);
          expect(find.byType(XModeStandIn), findsNothing);
          await setXMode(tester, on: false);
          expect(off, findsOneWidget);
        }
      }
      tester.view.reset();
    });

    testWidgets('APP-UX-022 a place with no strip keeps the top of its '
        'mode, at the height of its band', (tester) async {
      await tester.runAsync(Art.load);
      tester.view.physicalSize = const Size(360, 780);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      // Since 2026-12-05 every place of the packs has its strip, so the
      // fallback is checked on a place id that has none.
      expect(placeTopOf(Art.loaded.value, 'no_such_place'), isNull);
      // A copy in another period with no strip of its own shows its base's
      // (GEN-095, 2026-12-11).
      for (final s in vintagePlaces) {
        if (File('$folder/${s.id}.png').existsSync()) continue;
        expect(
          placeTopOf(Art.loaded.value, s.id),
          same(placeTopOf(Art.loaded.value, s.base!)),
          reason: s.id,
        );
        expect(placeTopOf(Art.loaded.value, s.id), isNotNull, reason: s.id);
      }
      final look = lookFor(Mode.christmas, Art.loaded.value);
      // No strip: the bar keeps the mode's own look, band and all.
      final bar = caseBarLook(look, null, 360);
      expect(bar.band, look.band);
      expect(
        PixelAppBar(look: bar).preferredSize.height,
        moreOrLessEquals(
          PixelAppBar(look: look).preferredSize.height,
          epsilon: 0.01,
        ),
      );
    });
  });

  testWidgets('APP-UX-022 without the art: no strip, and the stand-in '
      'of the X button, off and on', (tester) async {
    Art.loaded.value = null;
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await openCase(tester, Mode.detective, caseIn(Mode.detective, 'ship'));
    expect(placeTop, findsNothing);
    expect(
      find.byKey(const ValueKey<String>('x-mode-stand-in-off')),
      findsOneWidget,
    );
    await setXMode(tester, on: true);
    expect(
      find.byKey(const ValueKey<String>('x-mode-stand-in-on')),
      findsOneWidget,
    );
  });

  testWidgets('pictures of the place tops, when RUBY_SHOTS is set', (
    tester,
  ) async {
    final root = Platform.environment['RUBY_SHOTS'];
    if (root == null) return;
    final dir = '$root/place_tops';
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    final boundary = GlobalKey();
    Future<void> save(String name) => tester.runAsync(() async {
      final b =
          boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await b.toImage(pixelRatio: 3);
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      File('$dir/$name.png')
        ..createSync(recursive: true)
        ..writeAsBytesSync(bytes!.buffer.asUint8List());
    });
    for (final (Mode mode, String place, Size size) in <(Mode, String, Size)>[
      (Mode.detective, 'home', const Size(360, 780)),
      (Mode.detective, 'ship', const Size(360, 780)),
      (Mode.detective, 'hotel', const Size(360, 780)),
      (Mode.detective, 'museum', const Size(360, 780)),
      (Mode.detective, 'city', const Size(411, 914)),
      (Mode.cat, 'paris', const Size(360, 780)),
      (Mode.cat, 'catcafe', const Size(360, 780)),
      (Mode.cat, 'beach', const Size(360, 780)),
      (Mode.cat, 'rooftops', const Size(411, 914)),
      (Mode.christmas, 'village', const Size(360, 780)),
      (Mode.christmas, 'ski', const Size(360, 780)),
      (Mode.christmas, 'workshop', const Size(360, 780)),
      (Mode.christmas, 'grandma', const Size(360, 780)),
    ]) {
      tester.view.physicalSize = size * 3;
      tester.view.devicePixelRatio = 3;
      Progress.setMode(mode);
      await tester.pumpWidget(
        RepaintBoundary(
          key: boundary,
          child: MaterialApp(
            key: UniqueKey(),
            debugShowCheckedModeBanner: false,
            theme: themeFor(),
            home: CaseScreen(pack: <String>[caseIn(mode, place)], index: 0),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final tag = '${mode.name}_${place}_${size.width.toInt()}';
      await save('${tag}_x_off');
      await setXMode(tester, on: true);
      await save('${tag}_x_on');
      final top = tester.getRect(
        find.byKey(const ValueKey<String>('case-bar-top')),
      );
      await tester.tapAt(Offset(top.center.dx, top.top + 10));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await save('${tag}_title');
      await tester.pump(titleToastFor);
      await tester.pumpAndSettle();
    }
    tester.view.reset();
  });
}
