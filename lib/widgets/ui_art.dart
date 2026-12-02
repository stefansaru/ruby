/// The pixel art of the screens themselves (APP-UX-012; docs/Art.md 12.10):
/// the names of the files under `assets/art/ui/`, and the few widgets that
/// draw with them.
///
/// Every widget here asks [Art.loaded] for its drawing and, when there is
/// none (a missing file, art not loaded yet, the tests), draws what the
/// game drew before with Material: a missing picture never breaks a screen
/// (2026-12-01).
library;

import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show SystemUiOverlayStyle;

import '../theme/faces.dart';
import 'art.dart';

abstract final class UiArt {
  /// The badge of a piece on its own square, and on a wrong one.
  static const String badgeRight = 'mark_badge_tick';
  static const String badgeWrong = 'mark_badge_cross';

  /// The mark before a statement: it fits, it does not, nothing yet.
  static const String markMet = 'mark_check_tick';
  static const String markBroken = 'mark_check_cross';
  static const String markOpen = 'mark_check_open';

  /// The line "Incorrectly placed." of a card; a solved case in a list.
  static const String markWrongPlace = 'mark_wrong_place';
  static const String markSolved = 'mark_solved';

  /// The magnifying glass over the last square.
  static const String magnifier = 'magnifier';

  /// The icons of the bars, the menu, the cards and the hint.
  static const String back = 'icon_back';
  static const String close = 'icon_close';
  static const String dice = 'icon_dice';
  static const String glossary = 'icon_glossary';
  static const String gridNumbers = 'icon_grid_numbers';
  static const String heads = 'icon_heads';
  static const String hint = 'icon_hint';
  static const String language = 'icon_language';
  static const String letters = 'icon_letters';
  static const String licences = 'icon_licences';
  static const String menu = 'icon_menu';
  static const String more = 'icon_more';
  static const String next = 'icon_next';
  static const String restart = 'icon_restart';
  static const String soundOff = 'icon_sound_off';
  static const String soundOn = 'icon_sound_on';
  static const String zoomReset = 'icon_zoom_reset';

  /// The nine-slice panels; their insets are in `panels.json`.
  static const String panelBar = 'panel_bar';
  static const String panelButton = 'panel_button';
  static const String panelButtonPressed = 'panel_button_pressed';
  static const String panelCard = 'panel_card';
  static const String panelCardDone = 'panel_card_done';
  static const String panelCardSelected = 'panel_card_selected';
  static const String panelHint = 'panel_hint';
  static const String panelSolved = 'panel_solved';
  static const String panelTab = 'panel_tab';
  static const String panelTabSelected = 'panel_tab_selected';

  /// The paper behind every screen, tiled.
  static const String paper = 'paper';

  /// The solved flourish: the stamp (an empty frame the game writes in),
  /// the rosette and the four frames of the star burst.
  static const String stamp = 'stamp_green';
  static const String ribbon = 'ribbon';
  static const List<String> burst = <String>[
    'burst_1',
    'burst_2',
    'burst_3',
    'burst_4',
  ];

  /// The geometry of the glass, the same for the drawing and for the glass
  /// the game draws while there is none (docs/Art.md section 12.10), in
  /// squares of the grid: the image stands for two by two squares; the
  /// middle of its lens is at 0.35 of its width and height, so the image
  /// is laid with its top left corner 0.2 of a square left of and above
  /// the square's own; the lens is clear inside a radius of 0.55 of a
  /// square; the handle points to the lower right.
  static const double glassSide = 2;
  static const double glassLens = 0.35;
  static const double glassClear = 0.55;

  /// How large a panel's pixels are drawn: a third, so that a 192 pixel
  /// panel's border is about as thick on screen as a drawn pixel of the
  /// board's art, and on a phone of three device pixels to the logical
  /// one each pixel of the panel is one pixel of the screen (chosen by
  /// looking at pictures, 2026-12-01).
  static const double panelScale = 1 / 3;

  /// The paper is tiled at the same scale: one pixel of it to a device
  /// pixel on such a phone.
  static const double paperScale = 1 / 3;

  /// How the panels and the paper are sampled: nearest pixel, so their
  /// edges stay hard at the scale above.
  static const FilterQuality panelFilter = FilterQuality.none;

  /// How the icons and marks are sampled: they are drawn at sizes that are
  /// not whole fractions of their 128 pixels (24, 28, 32 logical pixels),
  /// where the nearest pixel drops lines of the outline; a smoothed
  /// shrink keeps every line (decided by looking, 2026-12-01).
  static const FilterQuality iconFilter = FilterQuality.medium;

  /// The ink of text on the pale panels and on paper, and the cream of
  /// text and icons on the dark bar.
  static const Color ink = Color(0xFF2B1D14);
  static const Color cream = Color(0xFFF8EDD5);

  /// The pale of the cards, for what is not a panel (the menu, a sheet).
  static const Color card = Color(0xFFF4E6CC);

  /// The ink of the words on the stamp: the stamp's green, darker, so the
  /// words read on the paper of the solved card.
  static const Color stampInk = Color(0xFF2E6A2A);

  /// The stamp is drawn tilted: its edges rise to the right by this much
  /// (measured on `stamp_green.png` and `stamp_red.png`, 2026-12-01: the
  /// top and the bottom edge both at -14.5 degrees).
  static const double stampTilt = -14.5 * math.pi / 180;

  /// The flourish: the stamp lands in [stampLands]; the burst starts
  /// [burstStarts] after it begins, a frame every [burstFrame].
  static const Duration stampLands = Duration(milliseconds: 220);
  static const Duration burstStarts = Duration(milliseconds: 120);
  static const Duration burstFrame = Duration(milliseconds: 80);
}

/// An icon of the art, [size] logical pixels square, or the Material
/// [fallback] when it is not drawn (nothing when there is no fallback).
/// [semanticLabel] is what a screen reader says; null for an icon whose
/// button already says it (its tooltip).
class UiIcon extends StatelessWidget {
  const UiIcon(
    this.name, {
    required this.fallback,
    this.size = 24,
    this.color,
    this.semanticLabel,
    this.imageKey,
    this.fallbackSize,
    this.fallbackWidget,
    super.key,
  });

  final String name;
  final IconData? fallback;

  /// What stands in when the fallback is not a Material icon (the "A" disc
  /// of the menu, a flag); used only when [fallback] is null.
  final Widget? fallbackWidget;

  /// The drawing's size, and the fallback's (null: the size the icon
  /// theme gives, 24 in a bar, as before).
  final double size;
  final double? fallbackSize;

  /// The colour of the fallback icon only; the drawing has its own.
  final Color? color;
  final String? semanticLabel;

  /// A key for the drawing only, so a test can tell it from the fallback.
  final Key? imageKey;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Art?>(
    valueListenable: Art.loaded,
    builder: (context, art, _) {
      final image = art?.ui_(name);
      if (image == null) {
        final icon = fallback;
        if (icon == null) return fallbackWidget ?? const SizedBox.shrink();
        return Icon(
          icon,
          size: fallbackSize,
          color: color,
          semanticLabel: semanticLabel,
        );
      }
      final drawn = RawImage(
        key: imageKey,
        image: image,
        width: size,
        height: size,
        filterQuality: UiArt.iconFilter,
      );
      final label = semanticLabel;
      return label == null
          ? ExcludeSemantics(child: drawn)
          : Semantics(label: label, image: true, child: drawn);
    },
  );
}

/// Draws [image] as a nine-slice panel over [rect]: its corners at
/// [scale] of their pixels, its edges and middle stretched between them.
void paintPanel(
  Canvas canvas,
  Rect rect,
  ui.Image image,
  PanelInsets insets, {
  double scale = UiArt.panelScale,
}) {
  final w = image.width.toDouble();
  final h = image.height.toDouble();
  // A panel smaller than its own borders: the borders shrink with it.
  final fit = math.min(
    1,
    math.min(
      rect.width / ((insets.left + insets.right + 1) * scale),
      rect.height / ((insets.top + insets.bottom + 1) * scale),
    ),
  );
  final s = scale * fit;
  if (s <= 0) return;
  canvas
    ..save()
    ..scale(s)
    ..drawImageNine(
      image,
      Rect.fromLTRB(
        insets.left,
        insets.top,
        w - insets.right,
        h - insets.bottom,
      ),
      Rect.fromLTRB(
        rect.left / s,
        rect.top / s,
        rect.right / s,
        rect.bottom / s,
      ),
      Paint()..filterQuality = UiArt.panelFilter,
    )
    ..restore();
}

class _PanelPainter extends CustomPainter {
  const _PanelPainter(this.image, this.insets);

  final ui.Image image;
  final PanelInsets insets;

  @override
  void paint(Canvas canvas, Size size) =>
      paintPanel(canvas, Offset.zero & size, image, insets);

  @override
  bool shouldRepaint(_PanelPainter old) =>
      old.image != image || old.insets != insets;
}

/// [child] on the nine-slice panel [name], padded by the panel's borders
/// (or by [padding] when given) plus [extra]; with [margin] round it.
/// Without the panel: [fallback] round [child], or [child] alone.
class NineSlice extends StatelessWidget {
  const NineSlice(
    this.name, {
    required this.child,
    this.fallback,
    this.padding,
    this.extra = EdgeInsets.zero,
    this.margin = EdgeInsets.zero,
    super.key,
  });

  final String name;
  final Widget child;
  final Widget Function(BuildContext context, Widget child)? fallback;
  final EdgeInsets? padding;
  final EdgeInsets extra;
  final EdgeInsets margin;

  /// The panel's borders at the scale they are drawn: what a child keeps
  /// clear of by default.
  static EdgeInsets bordersOf(PanelInsets insets) => EdgeInsets.fromLTRB(
    insets.left * UiArt.panelScale,
    insets.top * UiArt.panelScale,
    insets.right * UiArt.panelScale,
    insets.bottom * UiArt.panelScale,
  );

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Art?>(
    valueListenable: Art.loaded,
    builder: (context, art, _) {
      final panel = art?.panel(name);
      if (panel == null) return fallback?.call(context, child) ?? child;
      final (image, insets) = panel;
      return Padding(
        padding: margin,
        child: CustomPaint(
          painter: _PanelPainter(image, insets),
          child: Padding(
            padding: (padding ?? bordersOf(insets)) + extra,
            child: child,
          ),
        ),
      );
    },
  );
}

/// The paper behind a screen, tiled at its own size and never stretched;
/// without it the theme's plain background, as before.
class PaperBackground extends StatelessWidget {
  const PaperBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Art?>(
    valueListenable: Art.loaded,
    builder: (context, art, _) {
      final paper = art?.ui_(UiArt.paper);
      if (paper == null) {
        return ColoredBox(
          color: Theme.of(context).scaffoldBackgroundColor,
          child: child,
        );
      }
      return CustomPaint(painter: _PaperPainter(paper), child: child);
    },
  );
}

class _PaperPainter extends CustomPainter {
  const _PaperPainter(this.paper);

  final ui.Image paper;

  @override
  void paint(Canvas canvas, Size size) {
    final m = Matrix4.diagonal3Values(UiArt.paperScale, UiArt.paperScale, 1);
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = ImageShader(
          paper,
          TileMode.repeated,
          TileMode.repeated,
          m.storage,
          filterQuality: UiArt.panelFilter,
        ),
    );
  }

  @override
  bool shouldRepaint(_PaperPainter old) => old.paper != paper;
}

/// True when the art has the panel [name]: for the few places that change
/// more than their background with it (the colours of a bar).
bool hasPanel(String name) => Art.loaded.value?.panel(name) != null;

/// True when the art has the drawing [name] (an icon, a mark).
bool hasUi(String name) => Art.loaded.value?.ui_(name) != null;

/// A primary button: the label in the bold face on `panel_button`, which
/// turns to `panel_button_pressed` while a finger is on it, with the icon
/// [icon] before it (or [leading], a widget of the caller's). Without the
/// art: a [FilledButton] as before ([tonal] for the tonal one).
class PixelButton extends StatefulWidget {
  const PixelButton({
    required this.onPressed,
    required this.label,
    this.icon,
    this.fallbackIcon,
    this.leading,
    this.tonal = false,
    super.key,
  });

  final VoidCallback? onPressed;
  final String label;

  /// A drawn icon before the label, and the Material one it falls back to.
  final String? icon;
  final IconData? fallbackIcon;

  /// Shown instead of the icon when given (a spinner while a case is made).
  final Widget? leading;
  final bool tonal;

  /// The size of the label: large enough for the 3:1 contrast that WCAG
  /// allows large bold text, which cream on the button's blue has.
  static const double labelSize = 20;

  @override
  State<PixelButton> createState() => _PixelButtonState();
}

class _PixelButtonState extends State<PixelButton> {
  bool pressed = false;

  void _press(bool down) {
    if (pressed != down && mounted) setState(() => pressed = down);
  }

  Widget? _icon({required bool drawn}) {
    final leading = widget.leading;
    if (leading != null) return leading;
    final name = widget.icon;
    if (drawn && name != null) {
      return UiIcon(name, fallback: widget.fallbackIcon, size: 22);
    }
    final fallback = widget.fallbackIcon;
    return fallback == null ? null : Icon(fallback);
  }

  Widget _material() {
    final icon = _icon(drawn: false);
    final label = Text(widget.label, textAlign: TextAlign.center);
    if (icon == null) {
      return widget.tonal
          ? FilledButton.tonal(onPressed: widget.onPressed, child: label)
          : FilledButton(onPressed: widget.onPressed, child: label);
    }
    return widget.tonal
        ? FilledButton.tonalIcon(
            onPressed: widget.onPressed,
            icon: icon,
            label: label,
          )
        : FilledButton.icon(
            onPressed: widget.onPressed,
            icon: icon,
            label: label,
          );
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Art?>(
    valueListenable: Art.loaded,
    builder: (context, art, _) {
      if (art?.panel(UiArt.panelButton) == null) return _material();
      final enabled = widget.onPressed != null;
      final down = pressed && enabled;
      final icon = _icon(drawn: true);
      final style = boldOf(Theme.of(context).textTheme.labelLarge).copyWith(
        fontSize: PixelButton.labelSize,
        height: 1,
        color: UiArt.cream,
        shadows: const <Shadow>[Shadow(offset: Offset(1, 1), color: UiArt.ink)],
      );
      final face = Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          if (icon != null) ...<Widget>[icon, const SizedBox(width: 8)],
          Flexible(
            child: Text(
              widget.label,
              textAlign: TextAlign.center,
              style: style,
            ),
          ),
        ],
      );
      return Semantics(
        button: true,
        enabled: enabled,
        child: MouseRegion(
          cursor: enabled ? SystemMouseCursors.click : MouseCursor.defer,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapDown: enabled ? (_) => _press(true) : null,
            onTapUp: enabled ? (_) => _press(false) : null,
            onTapCancel: enabled ? () => _press(false) : null,
            onTap: widget.onPressed,
            child: Opacity(
              opacity: enabled ? 1 : 0.6,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 48, minWidth: 64),
                child: NineSlice(
                  down ? UiArt.panelButtonPressed : UiArt.panelButton,
                  // The same room pressed or not, so nothing moves but the
                  // face, a little down, as the drawing's face goes down.
                  padding: EdgeInsets.fromLTRB(
                    16,
                    down ? 11 : 9,
                    16,
                    down ? 9 : 11,
                  ),
                  child: Center(widthFactor: 1, heightFactor: 1, child: face),
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}

/// The bar at the top of a screen on `panel_bar`, its title and icons in
/// cream; without the panel the [AppBar] of before. The back arrow is the
/// theme's (`themeFor`), so it is drawn whichever bar it is in.
class PixelAppBar extends StatelessWidget implements PreferredSizeWidget {
  const PixelAppBar({this.title, this.actions, this.bottom, super.key});

  final Widget? title;
  final List<Widget>? actions;
  final PreferredSizeWidget? bottom;

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0));

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Art?>(
    valueListenable: Art.loaded,
    builder: (context, art, _) {
      final panel = art?.panel(UiArt.panelBar);
      if (panel == null) {
        return AppBar(title: title, actions: actions, bottom: bottom);
      }
      final (image, insets) = panel;
      return AppBar(
        title: title,
        actions: actions,
        bottom: bottom,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: UiArt.cream,
        // Light icons in the phone's own bar, over the dark wood.
        systemOverlayStyle: SystemUiOverlayStyle.light,
        flexibleSpace: CustomPaint(
          painter: _PanelPainter(image, insets),
          child: const SizedBox.expand(),
        ),
      );
    },
  );
}

/// The tabs of the case list: each on `panel_tab`, the one on show on
/// `panel_tab_selected`; without those, Material's tabs as before. [labels]
/// are the tabs' words.
class PixelTabBar extends StatelessWidget implements PreferredSizeWidget {
  const PixelTabBar({required this.labels, super.key});

  final List<String> labels;

  /// What Material's TabBar of text tabs takes: 46 for the tab and 2 for
  /// its indicator. The drawn tabs take the same.
  @override
  Size get preferredSize => const Size.fromHeight(48);

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Art?>(
    valueListenable: Art.loaded,
    builder: (context, art, _) {
      final drawn =
          art?.panel(UiArt.panelTab) != null &&
          art?.panel(UiArt.panelTabSelected) != null;
      if (!drawn) {
        return TabBar(
          isScrollable: true,
          tabs: <Widget>[for (final label in labels) Tab(text: label)],
        );
      }
      return TabBar(
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        labelPadding: const EdgeInsets.symmetric(horizontal: 2),
        indicator: const BoxDecoration(),
        indicatorWeight: 2,
        dividerHeight: 0,
        overlayColor: const WidgetStatePropertyAll<Color>(Colors.transparent),
        tabs: <Widget>[
          for (final (int i, String label) in labels.indexed)
            Tab(height: 46, child: _TabFace(i, label)),
        ],
      );
    },
  );
}

class _TabFace extends StatelessWidget {
  const _TabFace(this.index, this.label);

  final int index;
  final String label;

  @override
  Widget build(BuildContext context) {
    final controller = DefaultTabController.of(context);
    return AnimatedBuilder(
      animation: controller.animation!,
      builder: (context, _) {
        final on = controller.animation!.value.round() == index;
        return SizedBox(
          height: 42,
          child: NineSlice(
            on ? UiArt.panelTabSelected : UiArt.panelTab,
            padding: const EdgeInsets.fromLTRB(12, 6, 12, 4),
            child: Center(
              widthFactor: 1,
              child: Text(
                label,
                maxLines: 1,
                softWrap: false,
                style: boldOf(Theme.of(context).textTheme.titleSmall)
                    .copyWith(color: UiArt.ink),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// The top of the solved card: the rosette and the green stamp with
/// [text] written over it at the stamp's tilt. When it first shows, the
/// stamp lands and the star burst plays once; with the device's animations
/// off neither moves: the stamp is simply there. Without the stamp's
/// drawing: [text] as a title, as before.
class SolvedStamp extends StatefulWidget {
  const SolvedStamp(this.text, {super.key});

  final String text;

  /// The stamp's size on screen (its drawing is 256 by 128).
  static const Size size = Size(128, 64);

  @override
  State<SolvedStamp> createState() => _SolvedStampState();
}

class _SolvedStampState extends State<SolvedStamp>
    with SingleTickerProviderStateMixin {
  late final AnimationController play = AnimationController(
    vsync: this,
    duration: UiArt.burstStarts + UiArt.burstFrame * UiArt.burst.length,
  );

  /// The device asked for no animations when the stamp first showed.
  bool quiet = false;
  bool started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (started) return;
    started = true;
    quiet = MediaQuery.disableAnimationsOf(context);
    if (quiet) {
      play.value = 1;
    } else {
      play.forward();
    }
  }

  @override
  void dispose() {
    play.dispose();
    super.dispose();
  }

  /// The frame of the burst at [t] of the whole, or -1 for none.
  int _frame(double t) {
    if (quiet) return -1;
    final ms = t * play.duration!.inMilliseconds;
    final at = ms - UiArt.burstStarts.inMilliseconds;
    if (at < 0 || t >= 1) return -1;
    return math.min(
      UiArt.burst.length - 1,
      at ~/ UiArt.burstFrame.inMilliseconds,
    );
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Art?>(
    valueListenable: Art.loaded,
    builder: (context, art, _) {
      final stamp = art?.ui_(UiArt.stamp);
      final title = Theme.of(context).textTheme.titleLarge;
      if (stamp == null) return Text(widget.text, style: title);
      final ribbon = art?.ui_(UiArt.ribbon);
      const size = SolvedStamp.size;
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (ribbon != null) ...<Widget>[
            RawImage(
              image: ribbon,
              width: 38,
              height: 38,
              filterQuality: UiArt.iconFilter,
            ),
            const SizedBox(width: 6),
          ],
          AnimatedBuilder(
            animation: play,
            builder: (context, _) {
              final t = play.value;
              final lands =
                  UiArt.stampLands.inMilliseconds /
                  play.duration!.inMilliseconds;
              final p = quiet ? 1.0 : math.min(1, t / lands).toDouble();
              // Lands from a little larger, as a stamp pressed down.
              final scale = 1 + 0.6 * (1 - Curves.easeOutCubic.transform(p));
              final frame = _frame(t);
              final burst = frame < 0 ? null : art?.ui_(UiArt.burst[frame]);
              return SizedBox.fromSize(
                size: size,
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: <Widget>[
                    Opacity(
                      opacity: p,
                      child: Transform.scale(
                        scale: scale,
                        child: Stack(
                          key: const ValueKey<String>('solved-stamp'),
                          alignment: Alignment.center,
                          children: <Widget>[
                            RawImage(
                              image: stamp,
                              width: size.width,
                              height: size.height,
                              filterQuality: UiArt.iconFilter,
                            ),
                            Transform.rotate(
                              angle: UiArt.stampTilt,
                              child: SizedBox(
                                width: size.width * 0.54,
                                height: size.height * 0.32,
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    widget.text,
                                    maxLines: 1,
                                    softWrap: false,
                                    style: boldOf(title).copyWith(
                                      color: UiArt.stampInk,
                                      height: 1,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (burst != null)
                      Positioned(
                        left: (size.width - size.height * 1.8) / 2,
                        top: -size.height * 0.4,
                        child: IgnorePointer(
                          child: RawImage(
                            key: ValueKey<String>('solved-burst-$frame'),
                            image: burst,
                            width: size.height * 1.8,
                            height: size.height * 1.8,
                            filterQuality: UiArt.iconFilter,
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      );
    },
  );
}
