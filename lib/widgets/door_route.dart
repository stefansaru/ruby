/// A door of the main page opening into its mode (owner, 2026-12-04,
/// night: "Door opens into the mode"; APP-UX-020): the mode's list grows
/// out of the door that was tapped to the whole screen, and Back shrinks it
/// into the door again. With the phone's reduced motion it is simply there.
library;

import 'dart:math' as math;

import 'package:flutter/material.dart';

class DoorRoute<T> extends PageRoute<T> {
  DoorRoute({
    required this.builder,
    required this.from,
    this.still = false,
    super.settings,
  });

  final WidgetBuilder builder;

  /// The door's rectangle on the screen, where the page grows from.
  final Rect from;

  /// Reduced motion: no growing, the page at once.
  final bool still;

  static const Duration opening = Duration(milliseconds: 320);
  static const Duration closing = Duration(milliseconds: 280);

  @override
  Duration get transitionDuration => still ? Duration.zero : opening;

  @override
  Duration get reverseTransitionDuration => still ? Duration.zero : closing;

  @override
  bool get opaque => true;

  @override
  bool get maintainState => true;

  @override
  Color? get barrierColor => null;

  @override
  String? get barrierLabel => null;

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) => builder(context);

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (still) return child;
    final grow = CurvedAnimation(
      parent: animation,
      // Slow at both ends, so that the door is seen growing (an ease-out
      // was over the screen in a frame or two and read as a fade).
      curve: Curves.easeInOutCubic,
    );
    return AnimatedBuilder(
      animation: grow,
      child: child,
      builder: (context, child) {
        final size = MediaQuery.sizeOf(context);
        final t = grow.value;
        final whole = Offset.zero & size;
        return ClipRect(
          clipper: _RectClip(doorRect(from, whole, t)),
          child: Transform(
            transform: doorTransform(from, whole, t),
            child: Opacity(
              opacity: math.min(1, animation.value * 5),
              child: child,
            ),
          ),
        );
      },
    );
  }

  /// The rectangle the page shows at [t] of its opening: the door at 0,
  /// the whole screen at 1.
  static Rect doorRect(Rect door, Rect whole, double t) =>
      Rect.lerp(door, whole, t)!;

  /// The page scaled alike in both directions and centred on [doorRect]:
  /// at 0 as wide as the door, at 1 the screen itself.
  static Matrix4 doorTransform(Rect door, Rect whole, double t) {
    final at = doorRect(door, whole, t);
    final s = at.width / whole.width;
    return Matrix4.identity()
      ..translateByDouble(
        at.center.dx - whole.center.dx * s,
        at.center.dy - whole.center.dy * s,
        0,
        1,
      )
      ..scaleByDouble(s, s, 1, 1);
  }
}

class _RectClip extends CustomClipper<Rect> {
  const _RectClip(this.rect);

  final Rect rect;

  @override
  Rect getClip(Size size) => rect;

  @override
  bool shouldReclip(_RectClip old) => old.rect != rect;
}
