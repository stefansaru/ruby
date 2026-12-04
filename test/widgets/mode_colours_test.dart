// The colours of each mode (APP-UX-015; owner, 2026-12-03, problem 63:
// "The design colors should be adapted a bit to each mode"): Detective
// "Carmine bars, brown frames", Cats "Caramel and peach", Christmas "Pine
// green and berry red", made by recolouring the one drawn kit; and the
// detective's hat as tall as the band ("Detective hat too small").
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/theme/mode_look.dart';
import 'package:ruby/theme/recolour.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/ui_art.dart';

int _argb(Color c) => c.toARGB32();

Future<(Uint8List, int)> _pixels(WidgetTester tester, ui.Image image) async {
  final data = await tester.runAsync(
    () => image.toByteData(format: ui.ImageByteFormat.rawStraightRgba),
  );
  return (data!.buffer.asUint8List(), image.width);
}

int _at((Uint8List, int) p, int x, int y) {
  final (bytes, w) = p;
  final i = (y * w + x) * 4;
  return 0xFF000000 | (bytes[i] << 16) | (bytes[i + 1] << 8) | bytes[i + 2];
}

void _near(int a, int b, String reason) {
  for (final shift in <int>[16, 8, 0]) {
    expect(
      (((a >> shift) & 0xFF) - ((b >> shift) & 0xFF)).abs(),
      lessThanOrEqualTo(3),
      reason: '$reason: ${a.toRadixString(16)} vs ${b.toRadixString(16)}',
    );
  }
}

void main() {
  tearDown(() => Art.loaded.value = null);

  test('APP-UX-015 each mode has the colours of "C Deep mode colour" (owner, '
      '2026-12-04): deep muted bars, brass tabs and buttons, the selected '
      "card's frame the mode's colour, no plaid", () {
    expect(ModeLook.detective.bar, const Color(0xFF6B1A22), reason: 'oxblood');
    expect(ModeLook.cat.bar, const Color(0xFF7A4A2A), reason: 'caramel');
    expect(ModeLook.christmas.bar, const Color(0xFF24503A), reason: 'pine');
    for (final look in ModeLook.all) {
      expect(look.barRim, isNull, reason: '${look.name}: brown frames');
      expect(look.tabOn, StyleColours.brass, reason: look.name);
      expect(look.button, StyleColours.brass, reason: look.name);
      expect(look.tabOnInk, StyleColours.ink, reason: look.name);
      expect(look.buttonInk, StyleColours.ink, reason: look.name);
      expect(look.selected, isNotNull, reason: look.name);
      expect(look.frames.keys, <String>['panel_card_selected']);
      expect(
        look.tints.keys,
        containsAll(<String>[
          'panel_bar',
          'panel_tab_selected',
          'panel_button',
          'panel_button_pressed',
        ]),
        reason: look.name,
      );
      // Muted: no bar as saturated as the carmine of before (1.0).
      expect(hslOfArgb(_argb(look.bar!)).s, lessThan(0.7), reason: look.name);
    }
    // The detective: no band at all, no plaid, no stripe, no hat (owner,
    // 2026-12-04, night: "Everywhere in Detective").
    expect(ModeLook.detective.top, isNull);
    expect(ModeLook.detective.stripe, isNull);
    expect(ModeLook.detective.mark, isNull);
    expect(ModeLook.cat.top, 'top_cat');
    expect(ModeLook.christmas.top, 'top_christmas_snow');
  });

  test("APP-UX-015 a frame recoloured by its hue leaves the card's other "
      'shades as drawn', () {
    const red = 0xFFCA473C;
    const cream = 0xFFF5E7CD;
    const outline = 0xFF32231E;
    final rgba = Uint8List.fromList(<int>[
      for (final c in <int>[red, cream, outline]) ...<int>[
        (c >> 16) & 0xFF,
        (c >> 8) & 0xFF,
        c & 0xFF,
        255,
      ],
      0,
      0,
      0,
      0,
    ]);
    final out = recolourHue(rgba, from: red, to: 0xFF2F6B4C);
    int px(int i) =>
        0xFF000000 |
        (out[i * 4] << 16) |
        (out[i * 4 + 1] << 8) |
        out[i * 4 + 2];
    expect(contrast(px(0), 0xFF2F6B4C), lessThan(1.05), reason: 'the frame');
    expect(px(1), cream);
    expect(px(2), outline);
    expect(out[15], 0);
  });

  test('APP-UX-015 the words on every bar, selected tab and button keep a '
      'contrast of 4.5:1', () {
    for (final look in ModeLook.all) {
      final pairs = <(String, Color, Color)>[
        ('bar', UiArt.cream, look.bar!),
        ('selected tab', look.tabOnInk, look.tabOn!),
        if (look.button case final Color b) ('button', look.buttonInk, b),
      ];
      for (final (name, ink, ground) in pairs) {
        expect(
          contrast(_argb(ink), _argb(ground)),
          greaterThanOrEqualTo(4.5),
          reason: '${look.name} $name',
        );
      }
    }
  });

  test('APP-UX-015 a recoloured shade keeps its step: darker stays darker, '
      'lighter lighter; the outline, the clear pixels and an unpainted rim '
      'stay as drawn', () {
    const face = 0xFF5C361F;
    const rim = 0xFF84512E;
    final pixels = <int>[
      0xFF2B1F1A, // outline
      0xFF4B2C1F, // a darker step of the face
      face,
      0xFF6A4026, // a lighter step, not yet the rim's
      rim,
      0xFFA46B3F, // the rim's highlight
      0x00FFFFFF, // clear
    ];
    final rgba = Uint8List(pixels.length * 4);
    for (final (i, p) in pixels.indexed) {
      rgba
        ..[i * 4] = (p >> 16) & 0xFF
        ..[i * 4 + 1] = (p >> 8) & 0xFF
        ..[i * 4 + 2] = p & 0xFF
        ..[i * 4 + 3] = (p >> 24) & 0xFF;
    }
    int px(Uint8List b, int i) =>
        0xFF000000 | (b[i * 4] << 16) | (b[i * 4 + 1] << 8) | b[i * 4 + 2];
    double l(Uint8List b, int i) => hslOfArgb(px(b, i)).l;

    for (final rimTo in <int?>[null, 0xFFC9A227]) {
      final out = recolour(
        rgba,
        face: face,
        faceTo: 0xFF1F5A3A,
        rim: rim,
        rimTo: rimTo,
      );
      expect(px(out, 0), px(rgba, 0), reason: 'the outline');
      _near(px(out, 2), 0xFF1F5A3A, 'the face');
      expect(l(out, 1), lessThan(l(out, 2)));
      expect(l(out, 3), greaterThan(l(out, 2)));
      expect(out[6 * 4 + 3], 0, reason: 'clear stays clear');
      if (rimTo == null) {
        expect(px(out, 4), rim);
        expect(px(out, 5), px(rgba, 5));
      } else {
        _near(px(out, 4), rimTo, 'the rim');
        expect(l(out, 5), greaterThan(l(out, 4)));
      }
    }
    // The ramp at its ends and a grey.
    expect(rgbOf(hslOf(0, 0, 0)), (0, 0, 0));
    expect(rgbOf(hslOf(200, 200, 200)), (200, 200, 200));
    for (final c in <int>[0xFF960018, 0xFF1F5A3A, 0xFFEFA56B, 0xFF3355CC]) {
      _near(
        0xFF000000 |
            (rgbOf(hslOfArgb(c)).$1 << 16) |
            (rgbOf(hslOfArgb(c)).$2 << 8) |
            rgbOf(hslOfArgb(c)).$3,
        c,
        'HSL round trip',
      );
    }
  });

  testWidgets('APP-UX-015 the kit is recoloured for each mode when the art '
      'loads: the face in the mode colour, the outline kept, the rim as '
      'ruled, a pressed button darker than a raised one', (tester) async {
    await tester.runAsync(Art.load);
    final art = Art.loaded.value!;
    for (final look in ModeLook.all) {
      for (final MapEntry(key: name, value: tint) in look.tints.entries) {
        final kit = art.panel(name)!;
        final (image, insets) = art.panelOf(name, look.name)!;
        expect(insets, kit.$2, reason: '${look.name} $name');
        expect(image, isNot(same(kit.$1)), reason: '${look.name} $name');
        final before = await _pixels(tester, kit.$1);
        final after = await _pixels(tester, image);
        final mid = image.width ~/ 2;
        if (name != 'panel_button_pressed') {
          _near(
            _at(after, mid, image.height ~/ 2),
            _argb(tint.face),
            '${look.name} $name face',
          );
        }
        // The outline round the panel: the first row that is drawn.
        var y = 0;
        while (before.$1[(y * image.width + mid) * 4 + 3] == 0) {
          y++;
        }
        if (isOutline(hslOfArgb(_at(before, mid, y)))) {
          expect(
            _at(after, mid, y),
            _at(before, mid, y),
            reason: '${look.name} $name outline',
          );
        }
        if (name == 'panel_bar') {
          final rimY = (insets.top / 2).floor();
          if (tint.rim case final Color rim) {
            _near(_at(after, mid, rimY), _argb(rim), '${look.name} rim');
          } else {
            expect(
              _at(after, mid, rimY),
              _at(before, mid, rimY),
              reason: '${look.name}: brown frames',
            );
          }
        }
      }
      if (look.button != null) {
        final up = art.panelOf(UiArt.panelButton, look.name)!.$1;
        final down = art.panelOf(UiArt.panelButtonPressed, look.name)!.$1;
        final a = await _pixels(tester, up);
        final b = await _pixels(tester, down);
        expect(
          luminance(_at(b, down.width ~/ 2, down.height ~/ 2)),
          lessThan(luminance(_at(a, up.width ~/ 2, up.height ~/ 2))),
          reason: look.name,
        );
      } else {
        expect(
          art.panelOf(UiArt.panelButton, look.name)!.$1,
          same(art.panel(UiArt.panelButton)!.$1),
          reason: '${look.name} keeps the drawn button',
        );
      }
    }
    // The selected card's frame, red in the drawing, in each mode's colour.
    for (final look in ModeLook.all) {
      final kit = art.panel(UiArt.panelCardSelected)!;
      final (image, insets) = art.panelOf(UiArt.panelCardSelected, look.name)!;
      final x = (insets.left / 2).floor();
      final y = image.height ~/ 2;
      final before = _at(await _pixels(tester, kit.$1), x, y);
      final after = _at(await _pixels(tester, image), x, y);
      expect(hslOfArgb(before).s, greaterThan(0.4), reason: 'drawn red');
      expect(
        (hslOfArgb(after).h - hslOfArgb(_argb(look.selected!)).h).abs(),
        lessThan(0.02),
        reason: '${look.name}: the frame in its colour',
      );
    }
    // Without the art's own panels nothing is made, and nothing breaks.
    final bare = Art(const <String, ui.Image>{});
    expect(bare.panelOf(UiArt.panelBar, 'cat'), isNull);
    expect(bare.opaqueBox('top_detective_mark'), isNull);
  });

  test('APP-UX-015 a mark (the hat and glass until 2026-12-04, laid by no '
      'mode since "Everywhere in Detective") stands on the foot of the band at '
      'one and a half times its height, its drawn part only', () {
    const band = Size(360, ModeLook.bandHeight);
    const box = Rect.fromLTWH(10, 40, 60, 30);
    final at = markRect(band, box);
    expect(at.height, closeTo(ModeLook.bandHeight * 1.5, 0.01));
    expect(at.center.dx, closeTo(band.width / 2, 0.01));
    expect(at.bottom, closeTo(band.height, 0.01), reason: 'on its foot');
    expect(-at.top, lessThanOrEqualTo(ModeLook.rise), reason: 'room above');
    expect(at.width / at.height, closeTo(box.width / box.height, 0.01));
    final rgba = Uint8List(4 * 4)..[2 * 4 + 3] = 255;
    expect(opaqueBoxOf(rgba, 2, 2), const Rect.fromLTRB(0, 1, 1, 2));
    expect(opaqueBoxOf(Uint8List(16), 2, 2), isNull);
  });
}
