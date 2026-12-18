/// The bar on the left in landscape (owner, 2026-12-07; APP-UX-033).
///
/// The owner's words: "when the app is switched to landscape, we should
/// leave the top menu on the left side (in the same position relative to
/// the screen), just rotate the buttons 90 degrees, and remove the
/// place-specific artwork at the top. This would help save vertical space
/// in landscape mode." Ruled the same day: always on the left, the back
/// arrow at its top, the buttons upright in their portrait order, on every
/// screen with the bar, no art band above it; a title sideways when it
/// fits, else none.
///
/// A screen gives [BarScaffold] the bar it has in portrait; when the bar
/// can stand on its side ([SideBarSource]: `PixelAppBar`, `CaseBar`) and
/// the screen is wider than tall, the bar stands on the left and the page
/// fills the rest of the width. Portrait is the plain [Scaffold] of before.
library;

import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show SystemUiOverlayStyle;

import '../theme/mode_look.dart';
import 'art.dart';
import 'ui_art.dart';

/// Whether the bars stand on the left: the screen is wider than tall
/// (APP-UX-033).
bool barOnSide(BuildContext context) {
  final size = MediaQuery.sizeOf(context);
  return size.width > size.height;
}

/// How wide the side bar is, the phone's left inset left out: as tall as a
/// bar is in portrait without its band, so that a 48 pixel button has the
/// room round it it has there.
const double sideBarWidth = kToolbarHeight;

/// The room left at each end of a side bar's title, so that it never
/// touches a button.
const double sideTitleMargin = 8;

/// A bar that can stand on the left edge in landscape (APP-UX-033).
abstract interface class SideBarSource {
  /// The bar stood on the left, its buttons upright, top to bottom in the
  /// order they have left to right in portrait, with no art band.
  Widget side(BuildContext context);

  /// What lies under the bar in portrait (the tabs of a list): laid across
  /// the top of the page on a strip of the same wood in landscape.
  PreferredSizeWidget? get under;
}

/// A [Scaffold] whose [bar] is at the top in portrait and on the left in
/// landscape (APP-UX-033). The [body] keeps its state when the phone
/// turns: it is moved, not built anew.
class BarScaffold extends StatefulWidget {
  const BarScaffold({
    required this.bar,
    required this.body,
    this.bottomNavigationBar,
    this.backgroundColor = Colors.transparent,
    super.key,
  });

  final PreferredSizeWidget bar;
  final Widget body;
  final Widget? bottomNavigationBar;
  final Color? backgroundColor;

  @override
  State<BarScaffold> createState() => _BarScaffoldState();
}

class _BarScaffoldState extends State<BarScaffold> {
  final GlobalKey _body = GlobalKey(debugLabel: 'bar-scaffold-body');
  final GlobalKey _bottom = GlobalKey(debugLabel: 'bar-scaffold-bottom');

  @override
  Widget build(BuildContext context) {
    final bar = widget.bar;
    final body = KeyedSubtree(key: _body, child: widget.body);
    final bottom = widget.bottomNavigationBar == null
        ? null
        : KeyedSubtree(key: _bottom, child: widget.bottomNavigationBar!);
    if (bar is! SideBarSource || !barOnSide(context)) {
      return Scaffold(
        backgroundColor: widget.backgroundColor,
        appBar: bar,
        body: body,
        bottomNavigationBar: bottom,
      );
    }
    final source = bar as SideBarSource;
    final under = source.under;
    final wood =
        Art.loaded.value?.panelOf(UiArt.panelBar, ModeLook.of(context).name) !=
        null;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      // The phone's own bar lies wholly over the wood: the side bar's at its
      // left, the tabs' strip or the top strip across the page. Light icons
      // there (smoke test 2026-12-18: the clock was black on the dark rail,
      // the page's paper having asked for dark ones; APP-UX-033); dark over
      // Material's plain bar when the wood is not drawn.
      value: wood ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      // Not a Scaffold round the two: the page's own Scaffold must be the
      // outermost, so that a snack bar shows over the page, above its
      // bottom bar, as in portrait.
      child: Material(
        color:
            widget.backgroundColor ?? Theme.of(context).scaffoldBackgroundColor,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            source.side(context),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                // The side bar keeps clear of a notch on the left.
                removeLeft: true,
                child: Scaffold(
                  backgroundColor: Colors.transparent,
                  appBar: under == null
                      ? const _TopStrip()
                      : _UnderStrip(under),
                  // Clear of a notch on the right.
                  body: SafeArea(top: false, bottom: false, child: body),
                  bottomNavigationBar: bottom,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The wood of the bars, `panel_bar` in [look]'s colours (APP-UX-015) as a
/// nine-slice of any shape; without it, Material's plain bar colour.
class _Wood extends StatelessWidget {
  const _Wood({required this.child, this.look});

  final ModeLook? look;
  final Widget child;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Art?>(
    valueListenable: Art.loaded,
    builder: (context, art, _) {
      final theme = Theme.of(context);
      final mode = (look ?? ModeLook.of(context)).name;
      final panel = art?.panelOf(UiArt.panelBar, mode);
      final ink = panel == null ? theme.colorScheme.onSurface : UiArt.cream;
      final inked = IconTheme.merge(
        data: IconThemeData(color: ink),
        child: IconButtonTheme(
          data: IconButtonThemeData(
            style: IconButton.styleFrom(foregroundColor: ink),
          ),
          child: DefaultTextStyle(
            style:
                (theme.appBarTheme.titleTextStyle ??
                        theme.textTheme.titleLarge ??
                        const TextStyle())
                    .copyWith(color: ink),
            child: child,
          ),
        ),
      );
      if (panel == null) {
        return Material(color: theme.colorScheme.surface, child: inked);
      }
      final (image, insets) = panel;
      return CustomPaint(painter: _WoodPainter(image, insets), child: inked);
    },
  );
}

class _WoodPainter extends CustomPainter {
  const _WoodPainter(this.image, this.insets);

  final ui.Image image;
  final PanelInsets insets;

  @override
  void paint(Canvas canvas, Size size) =>
      paintPanel(canvas, Offset.zero & size, image, insets);

  @override
  bool shouldRepaint(_WoodPainter old) =>
      old.image != image || old.insets != insets;
}

/// The bar on the left edge (APP-UX-033): the wood from the top of the
/// screen to its bottom, [sideBarWidth] wide and as much more as the
/// phone's left inset (a notch, a camera hole), [child] clear of the
/// phone's bars and of that inset. No band: neither the mode's top nor a
/// place's strip.
class SideBar extends StatelessWidget {
  const SideBar({required this.child, this.look, super.key});

  final ModeLook? look;

  /// What stands on the bar, as tall as the room between the phone's bars.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final pad = MediaQuery.paddingOf(context);
    return SizedBox(
      key: const ValueKey<String>('side-bar'),
      width: sideBarWidth + pad.left,
      child: _Wood(
        look: look,
        child: Padding(
          padding: EdgeInsets.only(
            left: pad.left,
            top: pad.top,
            bottom: pad.bottom,
          ),
          child: child,
        ),
      ),
    );
  }
}

/// The bar's buttons and title stood on the left: [leading] (the back
/// arrow) at the top, [title] sideways in the room between, [actions] at
/// the bottom, each button in a slot as tall as the bar is wide.
class SideBarColumn extends StatelessWidget {
  const SideBarColumn({
    this.leading,
    this.title,
    this.actions = const <Widget>[],
    super.key,
  });

  final Widget? leading;
  final Widget? title;
  final List<Widget> actions;

  Widget _slot(Widget button) => SizedBox(
    height: sideBarWidth,
    child: Center(child: button),
  );

  @override
  Widget build(BuildContext context) {
    final shown = title;
    return Column(
      children: <Widget>[
        if (leading case final Widget first) _slot(first),
        Expanded(
          child: shown == null ? const SizedBox.shrink() : SideTitle(shown),
        ),
        for (final action in actions) _slot(action),
      ],
    );
  }
}

/// A bar's title written along the side bar, reading from bottom to top,
/// when it fits whole at its size in the room it is given (less
/// [sideTitleMargin] at each end); nothing when it does not (owner,
/// 2026-12-07: "if it fits, else leave it out"; APP-UX-033). A title that
/// is not plain text is shrunk to fit instead.
class SideTitle extends StatelessWidget {
  const SideTitle(this.title, {super.key});

  final Widget title;

  /// Whether [text] in [style] fits whole in [room] pixels of length.
  static bool fits(
    BuildContext context,
    String text,
    TextStyle style,
    double room,
  ) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    final width = painter.width;
    painter.dispose();
    return width <= room - 2 * sideTitleMargin;
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final given = title;
      var shown = given;
      if (given is Text && given.data != null) {
        final style = DefaultTextStyle.of(context).style.merge(given.style);
        if (!fits(context, given.data!, style, box.maxHeight)) {
          return const SizedBox.shrink(key: ValueKey<String>('side-no-title'));
        }
      } else {
        shown = FittedBox(fit: BoxFit.scaleDown, child: given);
      }
      return Center(
        child: RotatedBox(
          key: const ValueKey<String>('side-title'),
          quarterTurns: 3,
          child: Semantics(
            header: true,
            child: DefaultTextStyle.merge(
              maxLines: 1,
              softWrap: false,
              child: shown,
            ),
          ),
        ),
      );
    },
  );
}

/// What lies under the bar in portrait (the tabs of a list), across the
/// top of the page on a strip of the bar's wood in landscape, under the
/// phone's own bar.
class _UnderStrip extends StatelessWidget implements PreferredSizeWidget {
  const _UnderStrip(this.child);

  final PreferredSizeWidget child;

  @override
  Size get preferredSize => child.preferredSize;

  @override
  Widget build(BuildContext context) {
    final pad = MediaQuery.paddingOf(context);
    return _Wood(
      child: Padding(
        key: const ValueKey<String>('side-under'),
        padding: EdgeInsets.only(top: pad.top, right: pad.right),
        child: SizedBox(height: child.preferredSize.height, child: child),
      ),
    );
  }
}

/// The wood across the top of the page under the phone's own bar, as tall
/// as that bar, when nothing lies under the side bar: the phone's clock and
/// icons then stand on wood from end to end, light (smoke test 2026-12-18).
/// Nothing when the phone has no bar there.
class _TopStrip extends StatelessWidget implements PreferredSizeWidget {
  const _TopStrip();

  @override
  Size get preferredSize => Size.zero;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    if (top <= 0) return const SizedBox.shrink();
    return _Wood(
      child: SizedBox(key: const ValueKey<String>('side-top'), height: top),
    );
  }
}
