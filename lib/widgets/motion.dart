/// The small motions of the game (APP-UX-020; owner, 2026-12-04, night):
/// short, finished by a tap, still with the phone's reduced motion, and
/// never in the way of a touch: what moves is drawn moving but touched in
/// its place ([PaintShift]).
library;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Whether the phone asks for reduced motion where [context] is: then
/// nothing moves and every thing is at once where it ends (APP-UX-020).
bool stillAt(BuildContext context) =>
    MediaQuery.maybeDisableAnimationsOf(context) ?? false;

/// Draws [child] [shift] away from its place, and only draws it there: its
/// layout, its touches and where a test finds it stay in its place. A thing
/// on its way in can so be touched where it will land, from the first frame
/// (APP-UX-020: "input is never blocked").
class PaintShift extends SingleChildRenderObjectWidget {
  const PaintShift({required this.shift, super.child, super.key});

  final Offset shift;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      RenderPaintShift(shift);

  @override
  void updateRenderObject(
    BuildContext context,
    RenderPaintShift renderObject,
  ) => renderObject.shift = shift;
}

class RenderPaintShift extends RenderProxyBox {
  RenderPaintShift(this._shift);

  Offset _shift;
  set shift(Offset value) {
    if (value == _shift) return;
    _shift = value;
    markNeedsPaint();
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    if (child != null) context.paintChild(child!, offset + _shift);
  }
}

/// Finishes [motion] on any touch inside [child], and lets the touch go on
/// to what it touched (APP-UX-020: "a tap finishes it").
class TapFinishes extends StatelessWidget {
  const TapFinishes({
    required this.motion,
    required this.child,
    this.onFinished,
    super.key,
  });

  final AnimationController motion;
  final Widget child;

  /// Told when a touch finished the motion, before it is put at its end.
  final VoidCallback? onFinished;

  @override
  Widget build(BuildContext context) => Listener(
    behavior: HitTestBehavior.translucent,
    onPointerDown: (_) {
      if (motion.isAnimating) {
        onFinished?.call();
        motion
          ..stop()
          ..value = 1;
      }
    },
    child: child,
  );
}

/// The rows of a list sliding in one after another from the right
/// (owner, 2026-12-04: "List rows slide in"; APP-UX-020): row `i` starts
/// [gap] after row `i - 1`, takes [each], and the last is in by [total];
/// the rows built later (by scrolling) are simply there. A touch finishes
/// it; with reduced motion the rows are there from the first frame.
class SlideInRows extends StatefulWidget {
  const SlideInRows({required this.child, super.key});

  final Widget child;

  static const Duration gap = Duration(milliseconds: 40);
  static const Duration each = Duration(milliseconds: 160);
  static const Duration total = Duration(milliseconds: 400);

  /// How far to the right a row starts.
  static const double from = 48;

  /// How far row [index] is in, from 0 (not yet moved) to 1 (in its place),
  /// [t] of [total] after the list was shown.
  static double progress(int index, double t) {
    final ms = t * total.inMilliseconds;
    final start = (index * gap.inMilliseconds).clamp(
      0,
      total.inMilliseconds - each.inMilliseconds,
    );
    return ((ms - start) / each.inMilliseconds).clamp(0.0, 1.0);
  }

  /// [child] as row [index] of the list round it; as it is, outside one.
  static Widget row(int index, Widget child) =>
      SlideInRow(index: index, child: child);

  @override
  State<SlideInRows> createState() => _SlideInRowsState();
}

class _SlideInRowsState extends State<SlideInRows>
    with SingleTickerProviderStateMixin {
  late final AnimationController motion = AnimationController(
    vsync: this,
    duration: SlideInRows.total,
  );
  bool started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (started) return;
    started = true;
    if (stillAt(context)) {
      motion.value = 1;
    } else {
      motion.forward();
    }
  }

  @override
  void dispose() {
    motion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => TapFinishes(
    motion: motion,
    child: _Rows(motion: motion, child: widget.child),
  );
}

class _Rows extends InheritedWidget {
  const _Rows({required this.motion, required super.child});

  final Animation<double> motion;

  @override
  bool updateShouldNotify(_Rows old) => old.motion != motion;
}

/// Row [index] of a [SlideInRows] list: [child], slid in.
class SlideInRow extends StatelessWidget {
  const SlideInRow({required this.index, required this.child, super.key});

  final int index;

  /// The row itself.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final rows = context.dependOnInheritedWidgetOfExactType<_Rows>();
    if (rows == null || rows.motion.value >= 1) return child;
    return AnimatedBuilder(
      animation: rows.motion,
      child: child,
      builder: (context, child) {
        final p = Curves.easeOutCubic.transform(
          SlideInRows.progress(index, rows.motion.value),
        );
        // The same widgets at the end as on the way: a touch that finishes
        // the motion must find the row it went down on.
        return PaintShift(
          shift: Offset((1 - p) * SlideInRows.from, 0),
          child: Opacity(opacity: p, child: child),
        );
      },
    );
  }
}
