import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Sizes for tablets and a foldable's inner screen (owner, 2026-12-09, R04
/// b and R23 a of the campaign report; APP-ACC-002, APP-UX-017).
///
/// On a 1024x1366 tablet the text of a statement was about 14 px on a card
/// 1000 px wide, and a foldable open (673x841) drew a phone's text on a
/// screen half as wide again (output/explore_campaign/REPORT.md, R04). The
/// type grows with the screen's SHORTER side only, so that a phone turned
/// on its side keeps a phone's type, and a tablet keeps one size whichever
/// way it is held.

/// Up to this shorter side, a phone: the type as designed.
const double phoneSide = 600;

/// The largest the type grows: reached at a shorter side of about 1000
/// (a 1024x1366 tablet). Chosen by looking at pictures at 800x1280,
/// 1280x800 and 1024x1366 (2026-12-09).
const double maxTypeScale = 1.4;

/// How much larger than on a phone the type of a screen of [size] is set:
/// 1 up to a shorter side of [phoneSide], then growing by 0.6 for every
/// 600 px more, never past [maxTypeScale]: 1.07 on a foldable open
/// (673), 1.2 on an 800-wide tablet, 1.4 at 1000 and over.
double typeScaleFor(Size size) {
  final side = size.shortestSide;
  if (side <= phoneSide) return 1;
  return math.min(maxTypeScale, 1 + (side - phoneSide) / phoneSide * 0.6);
}

/// The type scale of the screen [context] is on ([typeScaleFor]). A
/// drawing that sets its own letters (a grid's area tags and numbers)
/// multiplies its size by this; text set by the theme grows by itself
/// ([TypeScale]).
double typeScaleOf(BuildContext context) =>
    typeScaleFor(MediaQuery.sizeOf(context));

/// From this width, the case screen upright lays the grid across the
/// whole width and its cards in two columns (owner, 2026-12-09, R04 b:
/// "above about 900 px wide"). The case screen reads [twoCardColumns].
const double twoColumnsFrom = 900;

/// Whether a screen of [size] shows the cards under the grid in two
/// columns, the grid the whole width (R04 b). Upright only: on its side
/// the case screen has its own layout (APP-UX-033).
bool twoCardColumns(Size size) =>
    size.width >= twoColumnsFrom && size.height >= size.width;

/// How many columns of tiles a case list of [width] shows (owner,
/// 2026-12-09, R23 a: "2-3 columns of case tiles above ~700 px wide"):
/// one up to 700, two up to 1100, three from there (a 1280x800 tablet on
/// its side).
int listColumns(double width) => width >= 1100
    ? 3
    : width >= 700
    ? 2
    : 1;

/// Sets the text of everything under it [typeScaleFor] larger, on top of
/// the size the player chose for the phone (the system text size). The
/// app puts it over every screen (`lib/main.dart`).
class TypeScale extends StatelessWidget {
  const TypeScale({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scale = typeScaleFor(MediaQuery.sizeOf(context));
    if (scale == 1) return child;
    final media = MediaQuery.of(context);
    return MediaQuery(
      data: media.copyWith(textScaler: _Times(media.textScaler, scale)),
      child: child,
    );
  }
}

/// [base], then [factor] times more.
class _Times extends TextScaler {
  const _Times(this.base, this.factor);

  final TextScaler base;
  final double factor;

  @override
  double scale(double fontSize) => base.scale(fontSize) * factor;

  @override
  // ignore: deprecated_member_use
  double get textScaleFactor => base.textScaleFactor * factor;

  @override
  bool operator ==(Object other) =>
      other is _Times && other.base == base && other.factor == factor;

  @override
  int get hashCode => Object.hash(base, factor);
}
