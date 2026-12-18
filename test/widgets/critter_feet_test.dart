// APP-UX-077: a critter's shadow right under its feet, touching them; none
// for a flyer (owner, 2026-12-18, the mouse in the Hall: "the mouse shadow
// is too far under the mouse so the mouse looks like it's floating").

import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/widgets/board_life.dart';
import 'package:ruby/widgets/critter_feet.dart';

const square = Rect.fromLTWH(0, 0, 64, 64);

/// A PNG's width and height, from its header.
(int, int) sizeOf(String drawing) {
  final b = File('assets/art/$drawing.png').readAsBytesSync();
  int at(int i) => b[i] << 24 | b[i + 1] << 16 | b[i + 2] << 8 | b[i + 3];
  return (at(16), at(20));
}

CritterAt at(Critter k, int frame, {bool flip = false, Offset? foot}) => (
  kind: k,
  square: 0,
  frame: frame,
  foot: foot ?? const Offset(16, walkerGround),
  flip: flip,
  alpha: 1,
);

/// Every frame of every critter, with its drawing's size.
Iterable<(CritterAt, int, int)> everyFrame() sync* {
  for (final k in Critter.values) {
    for (var n = 0; n < k.frames; n++) {
      final (w, h) = sizeOf(k.drawing(n));
      for (final flip in <bool>[false, true]) {
        yield (at(k, n, flip: flip), w, h);
      }
    }
  }
}

void main() {
  test('APP-UX-077 the feet table holds the opaque box of every critter '
      'frame as drawn', () async {
    for (final k in Critter.values) {
      for (var n = 0; n < k.frames; n++) {
        final name = k.drawing(n);
        final codec = await ui.instantiateImageCodec(
          File('assets/art/$name.png').readAsBytesSync(),
        );
        final image = (await codec.getNextFrame()).image;
        final bytes = (await image.toByteData())!;
        int? l, t, r, b;
        for (var y = 0; y < image.height; y++) {
          for (var x = 0; x < image.width; x++) {
            if (bytes.getUint8((y * image.width + x) * 4 + 3) < 128) continue;
            l = l == null || x < l ? x : l;
            t ??= y;
            r = r == null || x + 1 > r ? x + 1 : r;
            b = y + 1;
          }
        }
        image.dispose();
        expect(critterFeet[name], (
          l,
          t,
          r,
          b,
        ), reason: '$name: run python tool/make_critter_feet.py');
      }
    }
  });

  test('APP-UX-077 every grounded critter stands on its foot and its shadow '
      'touches its lowest pixels, centred under its body', () {
    var checked = 0;
    for (final (c, w, h) in everyFrame()) {
      final shadow = critterShadow(c, square, 64, w, h);
      if (!critterGrounded(c, w, h)) continue;
      expect(shadow, isNotNull, reason: c.kind.drawing(c.frame));
      final (oval, _) = shadow!;
      final dest = critterBox(c, square, 64, w, h);
      final unit = c.kind.pixel * 64;
      final (l, t, r, b) = critterFeetBox(c, w, h);
      final name = '${c.kind.drawing(c.frame)} flip ${c.flip}';
      final feet = dest.top + b * unit;
      final left = dest.left + (c.flip ? w - r : l) * unit;
      final right = dest.left + (c.flip ? w - l : r) * unit;
      // Its feet on its foot: no empty rows under them (the frog by its
      // hop's first frame, a pixel either way).
      expect(
        (feet - c.foot.dy * 2).abs(),
        lessThanOrEqualTo(unit + 1e-9),
        reason: name,
      );
      expect(oval.center.dx, inInclusiveRange(left, right), reason: name);
      if (seenFromAbove.contains(c.kind)) {
        // Lying on the ground: under its body, inside its drawn box.
        expect(
          oval.center.dy,
          inInclusiveRange(dest.top + t * unit, feet),
          reason: name,
        );
      } else {
        // Touching: the oval's middle on the bottom of its lowest pixels.
        expect(oval.center.dy, closeTo(feet, 1e-9), reason: name);
        expect(oval.top, lessThan(feet), reason: name);
      }
      checked++;
    }
    expect(checked, greaterThan(250));
  });

  test('APP-UX-077 a flyer in the air casts no shadow, nor a swimmer, a '
      'wader, a stayer or the hanging spider', () {
    for (final (c, w, h) in everyFrame()) {
      final k = c.kind;
      final none = switch (k) {
        Critter.butterfly || Critter.bee || Critter.dragonfly => true,
        Critter.sparrow => c.frame > 0,
        Critter.robin ||
        Critter.parrot ||
        Critter.ladybird => k.motionOf(c.frame) == 1,
        _ => switch (k.way) {
          CritterWay.swimmer ||
          CritterWay.wader ||
          CritterWay.stayer ||
          CritterWay.dangler => true,
          _ => false,
        },
      };
      if (none) {
        expect(
          critterShadow(c, square, 64, w, h),
          isNull,
          reason: k.drawing(c.frame),
        );
      }
    }
    // The frog's hop: on the ground at its start, in the air at its top.
    final hop = Critter.frog.startOf(1);
    expect(critterGrounded(at(Critter.frog, hop), 48, 48), isTrue);
    expect(critterGrounded(at(Critter.frog, hop + 5), 48, 48), isFalse);
  });

  test('APP-UX-077 the mouse of the Hall: its galloping frame stands on its '
      'shadow, seven empty rows under its feet no longer between them', () {
    final frame = Critter.mouse.startOf(0) + 2; // mouse_scurry_f3
    expect(Critter.mouse.drawing(frame), 'life/mouse_scurry_f3');
    final c = at(Critter.mouse, frame);
    expect(critterPlant(c, 32, 32), 7);
    final (oval, _) = critterShadow(c, square, 64, 32, 32)!;
    final dest = critterBox(c, square, 64, 32, 32);
    final feet = dest.top + 25 * Critter.mouse.pixel * 64;
    expect(feet, closeTo(walkerGround * 2, 1e-9));
    expect(oval.center.dy, closeTo(feet, 1e-9));
  });
}
