import 'package:flutter/material.dart';

/// The four fonts of the game, each with one job (owner, 2026-12-01;
/// APP-UX-009). They ship with the game (`pubspec.yaml`) and the player
/// cannot change them.

/// All running text.
const String textFace = 'VT323';

/// Everything that is bold. Neither pixel face has a bold weight, so bold
/// is a face and not a weight: see [boldOf].
const String boldFace = 'Jersey 15';

/// Letters placed on the grid: a person's lettered disc, the "?" of a
/// thing without a drawing, the marks of a hint. The Square style of
/// Geist Pixel, the only one of its five that stays solid on a small disc.
const String gridFace = 'Geist Pixel';

/// The names of the areas, the numbers round the grid, and the name
/// written on an object that has no drawing.
const String tinyFace = 'Tiny5';

/// The faces a text on screen may be set in; a test walks the screens and
/// fails on any other (`test/screens/fonts_test.dart`).
const Set<String> gameFaces = <String>{textFace, boldFace, gridFace, tinyFace};

/// How much larger than its nominal size text is set, so that the pixel
/// face reads as easily as the device's own did: VT323 is drawn small for
/// its size. Chosen by looking at pictures (2026-12-01).
const double textFactor = 1.3;

/// How much of its size a space of the text face is drawn narrower: the
/// face is monospaced, and its spaces are wide.
const double textWordGap = 0.16;

/// The size of the bold face beside the text face at the same nominal
/// size: Jersey 15 is drawn larger than VT323, and at this ratio a bold
/// word sits on the line of the words round it without jumping.
const double boldRatio = 0.92;

/// [base] made bold: the bold face at normal weight, sized to sit on the
/// same line. THE one place that makes text bold; no widget sets a bold
/// `FontWeight` on what a player reads.
TextStyle boldOf(TextStyle? base) {
  final size = base?.fontSize;
  return (base ?? const TextStyle()).copyWith(
    fontFamily: boldFace,
    fontWeight: FontWeight.normal,
    // The bold face is not monospaced: its spaces are as they are drawn.
    wordSpacing: 0,
    fontSize: size == null ? null : size * boldRatio,
  );
}
