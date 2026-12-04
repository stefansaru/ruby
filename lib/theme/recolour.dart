/// The colours of a mode laid on the one drawn kit (APP-UX-015; owner,
/// 2026-12-03: "The design colors should be adapted a bit to each mode"):
/// a panel of the kit is turned to a mode's colour by mapping its shades,
/// so that every light and dark step of the pixel art stays.
///
/// Pure arithmetic on RGBA bytes: the loader (`Art.load`) reads the pixels
/// of a panel, hands them here and makes an image of what comes back.
library;

import 'dart:math' as math;
import 'dart:typed_data';

/// A colour as hue (0..1), saturation and lightness (HSL).
typedef Hsl = ({double h, double s, double l});

Hsl hslOf(int r, int g, int b) {
  final rf = r / 255;
  final gf = g / 255;
  final bf = b / 255;
  final mx = math.max(rf, math.max(gf, bf));
  final mn = math.min(rf, math.min(gf, bf));
  final l = (mx + mn) / 2;
  if (mx == mn) return (h: 0, s: 0, l: l);
  final d = mx - mn;
  final s = l > 0.5 ? d / (2 - mx - mn) : d / (mx + mn);
  double h;
  if (mx == rf) {
    h = (gf - bf) / d + (gf < bf ? 6 : 0);
  } else if (mx == gf) {
    h = (bf - rf) / d + 2;
  } else {
    h = (rf - gf) / d + 4;
  }
  return (h: h / 6, s: s, l: l);
}

/// [c] (0xAARRGGBB) as HSL.
Hsl hslOfArgb(int c) => hslOf((c >> 16) & 0xFF, (c >> 8) & 0xFF, c & 0xFF);

(int, int, int) rgbOf(Hsl c) {
  if (c.s == 0) {
    final v = (c.l * 255).round().clamp(0, 255);
    return (v, v, v);
  }
  final q = c.l < 0.5 ? c.l * (1 + c.s) : c.l + c.s - c.l * c.s;
  final p = 2 * c.l - q;
  double hue(double t) {
    var x = t;
    if (x < 0) x += 1;
    if (x > 1) x -= 1;
    if (x < 1 / 6) return p + (q - p) * 6 * x;
    if (x < 1 / 2) return q;
    if (x < 2 / 3) return p + (q - p) * (2 / 3 - x) * 6;
    return p;
  }

  int byte(double v) => (v * 255).round().clamp(0, 255);
  return (byte(hue(c.h + 1 / 3)), byte(hue(c.h)), byte(hue(c.h - 1 / 3)));
}

/// One shade [px] of a drawing whose reference shade is [from], moved onto
/// a ramp whose reference is [to]: the hue of [to]; the lightness scaled
/// so that darker than [from] stays as much darker towards black and
/// lighter stays as much lighter towards white; the saturation in the same
/// proportion to [to]'s as [px]'s is to [from]'s.
Hsl shadeOnto(Hsl px, Hsl from, Hsl to) {
  final l = px.l <= from.l
      ? (from.l == 0 ? to.l : to.l * px.l / from.l)
      : to.l + (px.l - from.l) * (1 - to.l) / math.max(1e-6, 1 - from.l);
  final s = from.s == 0 ? to.s : to.s * px.s / from.s;
  return (h: to.h, s: s.clamp(0, 1).toDouble(), l: l.clamp(0, 1).toDouble());
}

/// Whether [px] is the drawing's dark outline: dark and nearly grey. It is
/// never recoloured, so every panel keeps the one outline of the kit
/// (measured on the kit, 2026-12-03: its outlines lie under a lightness of
/// 0.26 with a saturation under 0.3; the faces of the panels do not).
bool isOutline(Hsl px) => px.l < 0.26 && px.s < 0.3;

/// The shades lighter than the face by more than this belong to the rim
/// when the panel has one (the bar's wooden frame).
const double rimStep = 0.04;

/// [rgba] (straight RGBA bytes, as `ImageByteFormat.rawStraightRgba`)
/// recoloured: the face's shades from [face] onto [faceTo]; when [rim] is
/// given, the shades lighter than [face] by [rimStep] or more are the rim's,
/// moved from [rim] onto [rimTo], or left as drawn when [rimTo] is null.
/// The outline ([isOutline]) and transparent pixels stay as they are.
Uint8List recolour(
  Uint8List rgba, {
  required int face,
  required int faceTo,
  int? rim,
  int? rimTo,
}) {
  final out = Uint8List.fromList(rgba);
  final from = hslOfArgb(face);
  final to = hslOfArgb(faceTo);
  final rimFrom = rim == null ? null : hslOfArgb(rim);
  final rimOnto = rimTo == null ? null : hslOfArgb(rimTo);
  for (var i = 0; i + 3 < out.length; i += 4) {
    if (out[i + 3] == 0) continue;
    final px = hslOf(out[i], out[i + 1], out[i + 2]);
    if (isOutline(px)) continue;
    Hsl moved;
    if (rimFrom != null && px.l > from.l + rimStep) {
      if (rimOnto == null) continue;
      moved = shadeOnto(px, rimFrom, rimOnto);
    } else {
      moved = shadeOnto(px, from, to);
    }
    final (r, g, b) = rgbOf(moved);
    out[i] = r;
    out[i + 1] = g;
    out[i + 2] = b;
  }
  return out;
}

/// [rgba] with only the shades of one hue recoloured: every pixel whose hue
/// lies within [width] of [from]'s and whose saturation is at least [minS]
/// moved from [from] onto [to] as [shadeOnto] does; the rest as drawn. For
/// a panel whose coloured part is its frame, not its face (the red frame of
/// the selected card, recoloured by the styles of 2026-12-04).
Uint8List recolourHue(
  Uint8List rgba, {
  required int from,
  required int to,
  double width = 0.06,
  double minS = 0.3,
}) {
  final out = Uint8List.fromList(rgba);
  final a = hslOfArgb(from);
  final b = hslOfArgb(to);
  for (var i = 0; i + 3 < out.length; i += 4) {
    if (out[i + 3] == 0) continue;
    final px = hslOf(out[i], out[i + 1], out[i + 2]);
    final d = (px.h - a.h).abs();
    if (math.min(d, 1 - d) > width || px.s < minS) continue;
    final (r, g, bl) = rgbOf(shadeOnto(px, a, b));
    out[i] = r;
    out[i + 1] = g;
    out[i + 2] = bl;
  }
  return out;
}

/// The relative luminance of [c] (0xAARRGGBB), as WCAG 2 defines it.
double luminance(int c) {
  double lin(int v) {
    final x = v / 255;
    return x <= 0.04045
        ? x / 12.92
        : math.pow((x + 0.055) / 1.055, 2.4).toDouble();
  }

  return 0.2126 * lin((c >> 16) & 0xFF) +
      0.7152 * lin((c >> 8) & 0xFF) +
      0.0722 * lin(c & 0xFF);
}

/// The WCAG 2 contrast ratio of two colours (0xAARRGGBB), 1 to 21.
double contrast(int a, int b) {
  final x = luminance(a);
  final y = luminance(b);
  return (math.max(x, y) + 0.05) / (math.min(x, y) + 0.05);
}
