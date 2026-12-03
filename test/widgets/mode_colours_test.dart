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

  test('APP-UX-015 each mode has the colours the owner ruled for its bars, '
      'selected tab and buttons', () {
    const d = ModeLook.detective;
    expect(d.bar, const Color(0xFF960018));
    expect(d.tabOn, const Color(0xFF960018));
    expect(d.barRim, isNull, reason: 'brown frames');
    expect(d.button, isNull, reason: 'the buttons keep the kit');
    const c = ModeLook.cat;
    expect(c.bar, const Color(0xFF935A33));
    expect(c.barRim, const Color(0xFFB8794A));
    expect(c.tabOn, const Color(0xFFF7C59F));
    expect(c.button, const Color(0xFFEFA56B));
    expect(c.tabOnInk, c.ink);
    expect(c.buttonInk, c.ink);
    const x = ModeLook.christmas;
    expect(x.bar, const Color(0xFF1F5A3A));
    expect(x.barRim, const Color(0xFFC9A227));
    expect(x.tabOn, const Color(0xFFA3203A));
    expect(x.button, const Color(0xFFA3203A));
    for (final look in ModeLook.all) {
      expect(
        look.tints.keys,
        containsAll(<String>['panel_bar', 'panel_tab_selected']),
        reason: look.name,
      );
    }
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
    // Why the cats' face is darker than the owner's caramel.
    expect(contrast(_argb(UiArt.cream), 0xFFB8794A), lessThan(4.5));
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
    // Without the art's own panels nothing is made, and nothing breaks.
    final bare = Art(const <String, ui.Image>{});
    expect(bare.panelOf(UiArt.panelBar, 'cat'), isNull);
    expect(bare.opaqueBox('top_detective_mark'), isNull);
  });

  testWidgets('APP-UX-015 the hat and glass are drawn nine tenths of the '
      'band tall, their drawn part and not the air round it', (tester) async {
    await tester.runAsync(Art.load);
    final art = Art.loaded.value!;
    final mark = art.ui_(ModeLook.detective.mark!)!;
    final box = art.opaqueBox(ModeLook.detective.mark!)!;
    // The file is mostly air: its drawn part under half its height.
    expect(box.height, lessThan(mark.height / 2));
    const band = Size(360, ModeLook.bandHeight);
    final at = markRect(band, box);
    expect(at.height, closeTo(ModeLook.bandHeight * 0.9, 0.01));
    expect(at.center.dx, closeTo(band.width / 2, 0.01));
    expect(at.center.dy, closeTo(band.height / 2, 0.01));
    expect(at.width / at.height, closeTo(box.width / box.height, 0.01));
    // Before 2026-12-03 the whole file was fitted to the band.
    expect(
      at.height,
      greaterThan(ModeLook.bandHeight * box.height / mark.height * 1.8),
    );
    final rgba = Uint8List(4 * 4)..[2 * 4 + 3] = 255;
    expect(opaqueBoxOf(rgba, 2, 2), const Rect.fromLTRB(0, 1, 1, 2));
    expect(opaqueBoxOf(Uint8List(16), 2, 2), isNull);
  });
}
