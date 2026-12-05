import 'package:flutter/material.dart';

import '../engine/wording.dart' show words;
import 'ui_art.dart';

/// Lets its [child] be enlarged with two fingers and moved with one, inside
/// the room the child has at its normal size (owner, 2026-12-01: "pinch to
/// zoom and pan around, just in case on smaller phones it can't be seen
/// right").
///
/// At its normal size the child is laid out exactly as without this widget
/// and nothing moves. It is never made smaller than that, and what is
/// enlarged is cut off at the child's own edges, so it never covers what
/// is around it. While enlarged, a small button in the top left corner
/// brings the whole child back: nobody has to know a gesture to get out.
///
/// Taps go through to the child at the place they are seen. There is no
/// double tap on purpose: a recogniser for it would make every single tap
/// wait about a third of a second to see whether a second one follows, and
/// a tap on a square is the main move of the game.
class ZoomView extends StatefulWidget {
  const ZoomView({
    required this.child,
    this.enabled = true,
    this.onZoomed,
    this.onScaling,
    super.key,
  });

  /// Told true while two fingers are changing the child's size, and false
  /// when they stop: the case bar's zoom button pulses meanwhile (owner,
  /// 2026-12-05; APP-UX-031).
  final ValueChanged<bool>? onScaling;

  /// Told whenever the child becomes larger than its normal size, or is
  /// back at it. With this set the view shows no button of its own: the
  /// screen puts one where it covers no square (the case screen: in its
  /// bar, since the margin of the grid became too narrow to hold one,
  /// 2026-12-01).
  final ValueChanged<bool>? onZoomed;

  final Widget child;

  /// False: the child stays at its normal size and no gesture changes
  /// that (a lesson's walkthrough measures where the squares are).
  final bool enabled;

  /// How many times larger the child can get.
  static const double maxScale = 4;

  @override
  State<ZoomView> createState() => ZoomViewState();
}

class ZoomViewState extends State<ZoomView>
    with SingleTickerProviderStateMixin {
  /// Where the child is and how large; the identity at its normal size.
  final TransformationController controller = TransformationController();

  late final AnimationController _back = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 220),
  );
  Animation<Matrix4>? _way;

  /// Keeps the child's state when the viewer around it is made anew.
  final GlobalKey _childKey = GlobalKey();

  /// Counts the viewers made: see [reset].
  int _viewer = 0;

  bool _zoomed = false;
  Size? _screen;

  /// Whether the child is larger than its normal size now.
  bool get zoomed => _zoomed;

  @override
  void initState() {
    super.initState();
    controller.addListener(_changed);
    _back.addListener(_step);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // A turned phone lays the child out anew: what was in view is not a
    // place in the new layout, so the whole child is shown.
    final screen = MediaQuery.sizeOf(context);
    if (_screen != null && _screen != screen) _jumpBack();
    _screen = screen;
  }

  @override
  void didUpdateWidget(ZoomView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.enabled) _jumpBack();
  }

  @override
  void dispose() {
    _back.dispose();
    controller.dispose();
    super.dispose();
  }

  void _changed() {
    final zoomed = controller.value.getMaxScaleOnAxis() > 1.001;
    if (zoomed == _zoomed) return;
    // The build that follows reads the field; a change made while the
    // tree is being built (see [_jumpBack]) needs no second build.
    _zoomed = zoomed;
    if (mounted && !_quiet) setState(() {});
    final tell = widget.onZoomed;
    if (tell == null) return;
    if (_quiet) {
      // Inside a build: the screen is told once the frame is done.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) tell(_zoomed);
      });
    } else {
      tell(zoomed);
    }
  }

  bool _quiet = false;

  /// To the normal size at once, from inside a build.
  void _jumpBack() {
    _back.stop();
    _way = null;
    _quiet = true;
    controller.value = Matrix4.identity();
    _quiet = false;
  }

  void _step() {
    final way = _way;
    if (way != null) controller.value = way.value;
  }

  /// Back to the normal size, animated (at once when the device asks for
  /// no animations).
  void reset() {
    if (!_zoomed && !_back.isAnimating) return;
    _back.stop();
    if (MediaQuery.disableAnimationsOf(context)) {
      setState(() {
        _viewer++;
        _way = null;
        controller.value = Matrix4.identity();
      });
      return;
    }
    setState(() {
      // A new viewer: the one before may still be gliding on after a
      // flick, and would move the child again after it is back.
      _viewer++;
      _way = Matrix4Tween(
        begin: controller.value.clone(),
        end: Matrix4.identity(),
      ).animate(CurvedAnimation(parent: _back, curve: Curves.easeOutCubic));
    });
    _back.forward(from: 0);
  }

  bool _scaling = false;

  /// Whether two fingers are changing the size now ([ZoomView.onScaling]).
  bool get scaling => _scaling;

  void _setScaling(bool now) {
    if (now == _scaling) return;
    _scaling = now;
    widget.onScaling?.call(now);
  }

  /// A finger on the child ends a way back that is still running.
  void _touched(ScaleStartDetails details) {
    _setScaling(false);
    if (!_back.isAnimating) return;
    _back.stop();
    _way = null;
  }

  @override
  Widget build(BuildContext context) => Stack(
    children: <Widget>[
      InteractiveViewer(
        key: ValueKey<int>(_viewer),
        transformationController: controller,
        minScale: 1,
        maxScale: ZoomView.maxScale,
        scaleEnabled: widget.enabled,
        // At the normal size there is nowhere to move to.
        panEnabled: widget.enabled && _zoomed,
        onInteractionStart: _touched,
        onInteractionUpdate: (ScaleUpdateDetails d) =>
            _setScaling(d.pointerCount >= 2 && (d.scale - 1).abs() > 0.001),
        onInteractionEnd: (_) => _setScaling(false),
        child: KeyedSubtree(key: _childKey, child: widget.child),
      ),
      if (_zoomed && widget.onZoomed == null)
        // Top left. Since the margin of the grid became narrow
        // (2026-12-01) the button lies over a corner of the first square
        // while the grid is enlarged; it is small, and the grid can be
        // moved from under it. The case screen listens ([onZoomed]) and
        // has its reset button in its bar instead.
        Positioned(
          top: 2,
          left: 2,
          child: IconButton.filledTonal(
            key: const ValueKey<String>('zoom-reset'),
            tooltip: words.zoomResetButton,
            iconSize: 20,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints.tightFor(width: 36, height: 36),
            style: IconButton.styleFrom(
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              elevation: 2,
            ),
            icon: const UiIcon(
              UiArt.zoomReset,
              fallback: Icons.zoom_out_map,
              size: 24,
            ),
            onPressed: reset,
          ),
        ),
    ],
  );
}
