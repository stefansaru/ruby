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

import '../data/christmas.dart' show baseOf;
import '../engine/wording.dart' show Mode;
import '../theme/faces.dart';
import '../theme/mode_look.dart';
import 'art.dart';
import 'side_bar.dart';

abstract final class UiArt {
  /// The badge of a piece on its own square, and on a wrong one.
  static const String badgeRight = 'mark_badge_tick';
  static const String badgeWrong = 'mark_badge_cross';

  /// The mark before a statement: it fits, it does not, nothing yet.
  static const String markMet = 'mark_check_tick';
  static const String markBroken = 'mark_check_cross';
  static const String markOpen = 'mark_check_open';

  /// The line "Wrong square: ..." of a card; a solved case in a list.
  static const String markWrongPlace = 'mark_wrong_place';
  static const String markSolved = 'mark_solved';

  /// The end of a list's row of a case left half done (owner, 2026-12-13: "a
  /// pulsating hourglass over a question mark" in the place of the find;
  /// APP-GAM-012): drawn by the agent with `tool/draw_started_icon.py`
  /// until the owner's own exists.
  static const String markStarted = 'mark_started';

  /// The same for the case played last (owner, 2026-12-16: "pulsating
  /// magnifying glass over the question mark"): drawn by the agent with
  /// `tool/draw_last_icon.py` until the owner's own exists.
  static const String markLast = 'mark_last';

  /// The magnifying glass over the last square.
  static const String magnifier = 'magnifier';

  /// The icons of the bars, the menu, the cards and the hint.
  /// The About entry of the menu (APP-UX-023, 2026-12-05): not drawn yet,
  /// so Material's "i" in a circle stands in.
  static const String about = 'icon_about';
  static const String back = 'icon_back';

  /// The book icon of a book case's bar and the menu's "Book code": one
  /// closed book, drawn by the agent on 2026-12-13 in the icons' style
  /// until the owner's own exists (owner, 2026-12-13: "a new icon ... no
  /// circle around it"; APP-UX-036).
  static const String book = 'icon_book';
  static const String close = 'icon_close';
  static const String dice = 'icon_dice';

  /// The lists' filter (APP-UX-040): a funnel, drawn by the agent on
  /// 2026-12-12 in the icons' style until the owner's own exists.
  static const String filter = 'icon_filter';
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

  /// The menu's vibration entry, on and off (APP-UX-018; drawn 2026-12-04).
  static const String vibration = 'icon_vibration';
  static const String vibrationOff = 'icon_vibration_off';

  /// The case bar's undo arrow (APP-GAM-005; drawn 2026-12-04); `PixelUndo`
  /// stands in while the art is not loaded.
  static const String undo = 'icon_undo';
  static const String zoomReset = 'icon_zoom_reset';

  /// The case bar's X button, off and on (owner, 2026-12-04: "a pencil
  /// drawing an X"; APP-GAM-017, docs/Art.md 12.41). Drawn and cut on
  /// 2026-12-04 (input/new23, 12.43b); `XModeButton` keeps a stand-in for
  /// when they are not loaded.
  static const String xMode = 'icon_x_mode';
  static const String xModeOn = 'icon_x_mode_on';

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

  /// The outer edge of the drawing's ring, from the middle of its lens, and
  /// how far its handle reaches across and down from there, in squares
  /// (measured on `assets/art/ui/magnifier.png`, 2026-12-03: the ring ends
  /// 85 pixels from the middle of the lens of a 256-pixel image that
  /// stands for two squares; the handle ends at its far corner).
  static const double glassRing = 0.665;
  static const double glassHandle = 2 * (1 - glassLens);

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

  /// How the icons and marks are sampled: the nearest pixel, like the
  /// grid's drawings ([artFilter]; owner, 2026-12-04, problem 65: "Yes,
  /// crisp"; APP-UX-019). From 2026-12-01 until then smoothed (medium):
  /// they are drawn at sizes that are not whole fractions of their 128
  /// pixels, where the nearest pixel can drop a line of the outline.
  static const FilterQuality iconFilter = artFilter;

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
      final image = art?.uiOf(name, ModeLook.of(context).name);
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
      final panel = art?.panelOf(name, ModeLook.of(context).name);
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

/// The paper behind a screen, tiled at its own size and never stretched:
/// the paper of the mode in use (APP-UX-015); without it the theme's
/// plain background, as before, or the mode's ground.
class PaperBackground extends StatelessWidget {
  const PaperBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Art?>(
    valueListenable: Art.loaded,
    builder: (context, art, _) {
      final look = ModeLook.of(context);
      final paper = art?.paperOf(look.name);
      if (paper == null) {
        return ColoredBox(
          color: look.plain
              ? Theme.of(context).scaffoldBackgroundColor
              : look.ground,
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
      if (art?.panelOf(UiArt.panelButton, ModeLook.of(context).name) == null) {
        return _material();
      }
      final enabled = widget.onPressed != null;
      final down = pressed && enabled;
      final icon = _icon(drawn: true);
      // The words in the mode's button ink: cream with a dark shadow, or
      // the cats' dark ink on apricot, with none (APP-UX-015).
      final ink = ModeLook.of(context).buttonInk;
      final style = boldOf(Theme.of(context).textTheme.labelLarge).copyWith(
        fontSize: PixelButton.labelSize,
        height: 1,
        color: ink,
        shadows: ink == UiArt.cream
            ? const <Shadow>[Shadow(offset: Offset(1, 1), color: UiArt.ink)]
            : null,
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
///
/// [look] is the mode's look (APP-UX-015), given by the screen because a
/// bar's height must be known without a context: when the look has a
/// band ([ModeLook.band]), a band of the same wood lies on top of the bar
/// with the mode's bar ornaments on it ([BarOrnaments]), between the
/// phone's own bar and the title, so that they cover neither.
class PixelAppBar extends StatelessWidget
    implements PreferredSizeWidget, SideBarSource {
  const PixelAppBar({
    this.title,
    this.actions,
    this.bottom,
    this.look,
    this.leading,
    this.leadingWidth,
    this.titleSpacing,
    this.placeTop,
    super.key,
  });

  /// The strip of the case's place (`ui/place_tops/<setting>`; owner,
  /// 2026-12-04, "Case screen only, per place"; docs/Art.md 12.41): laid on
  /// the band in place of the mode's top and ornaments, [look]'s band being
  /// as tall as [placeTopHeight] makes it. Null everywhere but on the case
  /// screen, and there while the place has no strip.
  final ui.Image? placeTop;

  /// What stands at the left of the bar in place of the back arrow alone
  /// (the case bar: back, then Start again), and how wide it is.
  final Widget? leading;
  final double? leadingWidth;

  /// The room on each side of the title (null: Flutter's).
  final double? titleSpacing;

  final Widget? title;
  final List<Widget>? actions;
  final PreferredSizeWidget? bottom;
  final ModeLook? look;

  double get _band => look?.band ?? 0;

  @override
  Size get preferredSize => Size.fromHeight(
    kToolbarHeight + _band + (bottom?.preferredSize.height ?? 0),
  );

  /// In landscape (APP-UX-033): the back arrow (or [leading]) at the top,
  /// the title sideways when it fits, [actions] at the bottom, on the wood
  /// with no band; [bottom] goes across the top of the page ([under]).
  @override
  Widget side(BuildContext context) {
    final implied = ModalRoute.of(context)?.impliesAppBarDismissal ?? false;
    return SideBar(
      look: look,
      child: SideBarColumn(
        leading: leading ?? (implied ? const BackButton() : null),
        title: title,
        actions: actions ?? const <Widget>[],
      ),
    );
  }

  @override
  PreferredSizeWidget? get under => bottom;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Art?>(
    valueListenable: Art.loaded,
    builder: (context, art, _) {
      final mode = (look ?? ModeLook.of(context)).name;
      final panel = art?.panelOf(UiArt.panelBar, mode);
      final band = _band;
      if (panel == null) {
        return AppBar(
          leading: leading,
          leadingWidth: leadingWidth,
          titleSpacing: titleSpacing,
          title: title,
          actions: actions,
          bottom: bottom,
          toolbarHeight: kToolbarHeight + band,
        );
      }
      final (image, insets) = panel;
      final bar = AppBar(
        primary: band <= 0,
        leading: leading,
        leadingWidth: leadingWidth,
        titleSpacing: titleSpacing,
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
        flexibleSpace: band > 0
            ? null
            : CustomPaint(
                painter: _PanelPainter(image, insets),
                child: const SizedBox.expand(),
              ),
      );
      if (band <= 0) return bar;
      // One panel under the band and the bar together, so that the wood
      // is one piece; the band under the phone's own bar.
      final top = MediaQuery.paddingOf(context).top;
      final shown = look!;
      final place = placeTop;
      // Christmas's snow lies under the phone's own bar: its icons turn
      // dark there (owner, 2026-12-03: "white snow above the garland").
      // Over a place's strip the phone's bar is the wood's.
      final snowy =
          place == null &&
          shown.snow &&
          (topOf(art, shown) != null ||
              ornamentAt(art, shown, OrnamentSpot.barStrip) != null);
      return AnnotatedRegion<SystemUiOverlayStyle>(
        value: snowy ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light,
        child: CustomPaint(
          painter: _PanelPainter(image, insets),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              SizedBox(height: top),
              SizedBox(
                height: band,
                child: place == null
                    ? BarOrnaments(look: shown, above: top)
                    : PlaceTopStrip(place, backdrop: placeTopBackdrop(shown)),
              ),
              SizedBox(
                height: kToolbarHeight + (bottom?.preferredSize.height ?? 0),
                child: bar,
              ),
            ],
          ),
        ),
      );
    },
  );
}

/// The tallest a place's strip is drawn: on a wide screen it stands in the
/// middle of the band at this height instead of growing with the width
/// (the agent's choice, 2026-12-04: about 45 on a phone 360 wide is what
/// the strips were drawn for, docs/Art.md 12.41).
const double placeTopMax = 64;

/// The strip of the place [setting] (`assets/art/ui/place_tops/<id>.png`),
/// or null while it is not drawn (owner, 2026-12-04; APP-UX-022). A copy in
/// another period with no strip of its own shows its base's (GEN-095: the
/// Steam Train the Train's, until its own is drawn).
ui.Image? placeTopOf(Art? art, String setting) {
  final own = art?.ui_('place_tops/$setting');
  if (own != null) return own;
  final base = baseOf(setting);
  return base == null ? null : art?.ui_('place_tops/$base');
}

/// How tall [strip] is drawn across a screen [width] wide: once across the
/// whole width at its own ratio, never stretched, at most [placeTopMax].
double placeTopHeight(ui.Image strip, double width) =>
    math.min(width * strip.height / strip.width, placeTopMax);

/// A place's strip on the band of the case bar: drawn once at the band's
/// height, as wide as its ratio makes it, in the middle (across the whole
/// width on a phone); the bar's colour shows through it. Takes no touch
/// (a tap falls through to the bar, which shows the title, APP-UX-022)
/// and says nothing to a screen reader.
/// The light band behind the strip of a place on [look]'s bar: the mode's
/// own page colour, as it is (owner, 2026-12-04: "they should probably be
/// added on top of a lighter background to be easier to see. Currently they
/// are over too dark background with less contrast"; shown mixes of the bar
/// colour towards the paper, then: "Just use from the palette the light
/// color, don't brighten up things, just use the other light color
/// available").
Color placeTopBackdrop(ModeLook look) => look.ground;

class PlaceTopStrip extends StatelessWidget {
  const PlaceTopStrip(this.image, {super.key, this.backdrop});

  final ui.Image image;

  /// The light band painted under the strip, across the bar's width, with
  /// a dark line where it meets the buttons' row; none: the bar shows.
  final Color? backdrop;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: ExcludeSemantics(
      child: CustomPaint(
        key: const ValueKey<String>('place-top'),
        painter: _PlaceTopPainter(image, backdrop),
        child: const SizedBox.expand(),
      ),
    ),
  );
}

class _PlaceTopPainter extends CustomPainter {
  const _PlaceTopPainter(this.image, this.backdrop);

  final ui.Image image;
  final Color? backdrop;

  @override
  void paint(Canvas canvas, Size size) {
    final h = size.height;
    if (backdrop case final Color light) {
      canvas.drawRect(Offset.zero & size, Paint()..color = light);
      canvas.drawRect(
        Rect.fromLTWH(0, h - 2, size.width, 2),
        Paint()..color = StyleColours.ink.withValues(alpha: 0.55),
      );
    }
    final w = math.min(size.width, image.width * h / image.height);
    canvas.drawImageRect(
      image,
      Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
      Rect.fromLTWH((size.width - w) / 2, 0, w, h),
      Paint()..filterQuality = UiArt.iconFilter,
    );
  }

  @override
  bool shouldRepaint(_PlaceTopPainter old) =>
      old.image != image || old.backdrop != backdrop;
}

/// The first drawn ornament of [look] at [spot], or null.
(ui.Image, OrnamentSize)? ornamentAt(
  Art? art,
  ModeLook look,
  OrnamentSpot spot,
) {
  if (art == null || look.plain) return null;
  for (final name in look.namesAt(spot)) {
    final drawn = art.ornament(look.name, name);
    if (drawn != null) return drawn;
  }
  return null;
}

/// The name of the ornament [ornamentAt] draws at [spot], or null.
String? ornamentNameAt(Art? art, ModeLook look, OrnamentSpot spot) {
  if (art == null || look.plain) return null;
  for (final name in look.namesAt(spot)) {
    if (art.ornament(look.name, name) != null) return name;
  }
  return null;
}

/// The look of [mode] with what [art] has drawn of it: its band is there
/// only when one of its bar ornaments is (APP-UX-015). The app's theme
/// carries it (`themeFor`); a missing ornament leaves its place empty.
ModeLook lookFor(Mode mode, Art? art) {
  final look = ModeLook.named(mode.name);
  final drawn =
      topOf(art, look) != null ||
      OrnamentSpot.values.any(
        (OrnamentSpot s) => s.onBar && ornamentAt(art, look, s) != null,
      );
  return look.copyWith(band: drawn ? ModeLook.bandHeight : 0);
}

/// The drawing of the top of [look]'s bar (`ui/top_cat` ...), or null
/// while it is not drawn (owner, 2026-12-03; APP-UX-015).
ui.Image? topOf(Art? art, ModeLook look) {
  final name = look.top;
  return name == null ? null : art?.ui_(name);
}

/// The ornament of the band at [spot], unless [look]'s top takes its place
/// (Christmas's snow, the strip of snow).
(ui.Image, OrnamentSize)? _bandAt(Art? art, ModeLook look, OrnamentSpot spot) {
  if (look.topHides.contains(spot) && (topOf(art, look) != null || look.snow)) {
    return null;
  }
  return ornamentAt(art, look, spot);
}

/// How large an ornament's pixels are drawn on the bar: a quarter, near
/// the third of the panels ([UiArt.panelScale]), so that its chunky pixels
/// match the wood's (chosen by looking at pictures, 2026-12-02).
const double barOrnamentScale = 1 / 4;

/// The ornaments of the band on top of the bar, as [look] names them and
/// the art has them: the strip along it, the garland repeated along it,
/// a piece at the left end and one in the middle. Still, untouchable and
/// silent: a decoration, not a control (APP-UX-015).
///
/// Under them the top of the bar (owner, 2026-12-03, problems 55 and 56):
/// the mode's top strip repeated along the band, or Christmas's snow, which
/// also covers the [above] pixels over the band (the phone's own bar).
class BarOrnaments extends StatelessWidget {
  const BarOrnaments({required this.look, this.above = 0, super.key});

  final ModeLook look;
  final double above;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Art?>(
    valueListenable: Art.loaded,
    builder: (context, art, _) {
      final top = topOf(art, look);
      // The snow of the strip, when Christmas's own drawing is missing.
      final snowFrom = look.snow && top == null
          ? ornamentAt(art, look, OrnamentSpot.barStrip)?.$1
          : null;
      return IgnorePointer(
        child: ExcludeSemantics(
          child: CustomPaint(
            key: const ValueKey<String>('bar-ornaments'),
            painter: _BarOrnamentPainter(
              top: top,
              snow: look.snow,
              snowFrom: snowFrom,
              above: above,
              strip: _bandAt(art, look, OrnamentSpot.barStrip),
              garland: _bandAt(art, look, OrnamentSpot.barGarland),
              left: _bandAt(art, look, OrnamentSpot.barLeft),
              middle: _bandAt(art, look, OrnamentSpot.barMiddle),
            ),
            child: const SizedBox.expand(),
          ),
        ),
      );
    },
  );
}

/// The rows of `snow_cap` that are snow (its outline above and its log
/// below left out; measured 2026-12-03): plain white from [snowPlain] down,
/// its scalloped edge to [snowEdge], in pixels of the drawing.
const double snowPlain = 12;
const double snowEdge = 50;

/// The white of that snow, for the plain part above its edge.
const Color snowWhite = Color(0xFFE6FBF7);

/// Where the peeking cat lies on a band of [band]'s size under the roof
/// strip, its drawing being [size] (owner, 2026-12-04, problem 64:
/// on the roof, not at its base): [ModeLook.peekHeight] of the band tall,
/// in its middle across, its foot [ModeLook.ridge] of the band below its
/// top, behind the ridge tiles, so that it peeks over the roof's top edge.
Rect peekRect(Size band, Size size) {
  final h = band.height * ModeLook.peekHeight;
  final w = size.width * h / size.height;
  final foot = band.height * ModeLook.ridge;
  return Rect.fromLTWH((band.width - w) / 2, foot - h, w, h);
}

class _BarOrnamentPainter extends CustomPainter {
  const _BarOrnamentPainter({
    this.top,
    this.snow = false,
    this.snowFrom,
    this.above = 0,
    this.strip,
    this.garland,
    this.left,
    this.middle,
  });

  final ui.Image? top;
  final bool snow;
  final ui.Image? snowFrom;
  final double above;
  final (ui.Image, OrnamentSize)? strip;
  final (ui.Image, OrnamentSize)? garland;
  final (ui.Image, OrnamentSize)? left;
  final (ui.Image, OrnamentSize)? middle;

  /// The strip [image] repeated whole along [to] at its height: as many
  /// as fit at about their size, a little wider or narrower so that they
  /// meet its ends (as the garland).
  static void _repeat(Canvas canvas, ui.Image image, Rect to, Paint paint) {
    final w = image.width * to.height / image.height;
    final n = math.max(1, (to.width / w).round());
    final each = to.width / n;
    for (var i = 0; i < n; i++) {
      canvas.drawImageRect(
        image,
        Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
        Rect.fromLTWH(to.left + i * each, to.top, each, to.height),
        paint,
      );
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    const s = barOrnamentScale;
    final paint = Paint()..filterQuality = UiArt.panelFilter;
    Rect whole(ui.Image image) =>
        Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble());
    final top = this.top;
    // Nothing past the band's ends (the last whole piece of a strip); over
    // its top, the phone's own bar, or the room for what rises from it
    // (the cat on the roof; owner, 2026-12-04).
    canvas
      ..save()
      ..clipRect(
        Rect.fromLTRB(
          0,
          -math.max(above, ModeLook.rise),
          size.width,
          size.height,
        ),
      );
    // Christmas: snow from the top of the phone's bar to under the
    // garland's wire; the others: the band.
    final topRect = snow
        ? Rect.fromLTRB(0, -above, size.width, size.height * ModeLook.snowDepth)
        : Offset.zero & size;
    // The cat on the roof: behind the ridge, so drawn before the roof,
    // its foot under the ridge tiles (owner, 2026-12-04, problem 64).
    final onRoof = top != null && !snow;
    if (onRoof) {
      if (middle case (final ui.Image image, _)) {
        canvas.drawImageRect(
          image,
          whole(image),
          peekRect(size, Size(image.width.toDouble(), image.height.toDouble())),
          paint,
        );
      }
    }
    if (top != null) {
      _repeat(canvas, top, topRect, paint);
    } else if (snowFrom case final ui.Image from) {
      // Made of the strip's snow: plain white, then its scalloped edge
      // repeated along the bottom at the band's scale.
      const edge = (snowEdge - snowPlain) * s;
      canvas.drawRect(
        Rect.fromLTRB(0, topRect.top, size.width, topRect.bottom - edge + 1),
        Paint()..color = snowWhite,
      );
      // The middle of the strip, whole pieces side by side.
      const left = 96.0;
      final right = from.width - 96.0;
      final source = Rect.fromLTRB(left, snowPlain, right, snowEdge);
      final w = source.width * s;
      for (var x = 0.0; x < size.width; x += w) {
        canvas.drawImageRect(
          from,
          source,
          Rect.fromLTWH(x, topRect.bottom - edge, w, edge),
          paint,
        );
      }
    }
    final strip = this.strip;
    if (strip != null) {
      // Along the top of the band, its ends drawn, its middle stretched.
      final (image, of) = strip;
      final ends =
          of.ends ?? const PanelInsets(left: 0, top: 0, right: 0, bottom: 0);
      paintPanel(
        canvas,
        Rect.fromLTWH(
          0,
          0,
          size.width,
          math.min(image.height * s, size.height),
        ),
        image,
        ends,
        scale: s,
      );
    }
    final garland = this.garland;
    if (garland != null) {
      // Whole, repeated: as many as fit at about their size, a little
      // wider or narrower so that they meet the ends of the band.
      final (image, _) = garland;
      final h = math.min(image.height * s, size.height);
      final w = image.width * h / image.height;
      final n = math.max(1, (size.width / w).round());
      final each = size.width / n;
      for (var i = 0; i < n; i++) {
        canvas.drawImageRect(
          image,
          whole(image),
          Rect.fromLTWH(i * each, size.height - h, each, h),
          paint,
        );
      }
    }
    void piece((ui.Image, OrnamentSize)? drawn, double Function(double) x) {
      if (drawn == null) return;
      final (image, _) = drawn;
      final h = math.min(image.height * s, size.height);
      final w = image.width * h / image.height;
      canvas.drawImageRect(
        image,
        whole(image),
        Rect.fromLTWH(x(w), size.height - h, w, h),
        paint,
      );
    }

    piece(left, (double w) => 6);
    if (!onRoof) piece(middle, (double w) => (size.width - w) / 2);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_BarOrnamentPainter old) =>
      old.top != top ||
      old.snow != snow ||
      old.snowFrom != snowFrom ||
      old.above != above ||
      old.strip?.$1 != strip?.$1 ||
      old.garland?.$1 != garland?.$1 ||
      old.left?.$1 != left?.$1 ||
      old.middle?.$1 != middle?.$1;
}

/// A card on a panel, made by [builder], with the mode's ornaments on its
/// two top corners (APP-UX-015): the hint note's at [left] and [right], or
/// the solved card's. Each is [ModeLook.cornerSize] tall, its top edge on
/// the panel's top edge and its outer side on the panel's side (owner,
/// 2026-12-03, problems 48 and 53: "align them to the panel's corners"):
/// the panel starts [panelTop] below the top of what [builder] makes (the
/// card's margin). [builder] is told how much room to add at the top of the
/// card's content, [ModeLook.cornerRise] while an ornament is drawn, so
/// that what lies on the card stays clear of it. Without a drawn ornament,
/// the card alone with no room added, as before.
class CornerOrnaments extends StatelessWidget {
  const CornerOrnaments({
    required this.left,
    required this.right,
    required this.builder,
    this.panelTop = 4,
    super.key,
  });

  final OrnamentSpot left;
  final OrnamentSpot right;
  final Widget Function(BuildContext context, double room) builder;
  final double panelTop;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Art?>(
    valueListenable: Art.loaded,
    builder: (context, art, _) {
      final look = ModeLook.of(context);
      final l = ornamentAt(art, look, left);
      final r = ornamentAt(art, look, right);
      if (l == null && r == null) return builder(context, 0);
      // A kitty that peeks over the card rises by its share of its height
      // ([ModeLook.cornerLift]; owner, 2026-12-05, problem 97): the card
      // moves down by as much, so that the kitty covers nothing above it,
      // and needs that much less room at its top.
      double lift(OrnamentSpot spot) =>
          ModeLook.cornerSize *
          (ModeLook.cornerLift[ornamentNameAt(art, look, spot)] ?? 0);
      final up = math.max(
        l == null ? 0.0 : lift(left),
        r == null ? 0.0 : lift(right),
      );
      final child = Padding(
        padding: EdgeInsets.only(top: up),
        child: builder(context, ModeLook.cornerRise),
      );
      Widget piece((ui.Image, OrnamentSize) drawn, OrnamentSpot spot) {
        final (image, _) = drawn;
        const size = ModeLook.cornerSize;
        return IgnorePointer(
          child: ExcludeSemantics(
            child: RawImage(
              key: ValueKey<String>('ornament-${spot.name}'),
              image: image,
              width: image.width * size / image.height,
              height: size,
              filterQuality: UiArt.iconFilter,
            ),
          ),
        );
      }

      // An ornament that hangs into its corner sits a little inside the
      // panel's outline ([ModeLook.cornerDrop]; owner, 2026-12-07, problem
      // 113).
      double top(OrnamentSpot spot) =>
          panelTop +
          up -
          lift(spot) +
          (ModeLook.cornerDrop[ornamentNameAt(art, look, spot)] ?? 0);
      return Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          child,
          if (l != null)
            Positioned(left: 0, top: top(left), child: piece(l, left)),
          if (r != null)
            Positioned(right: 0, top: top(right), child: piece(r, right)),
        ],
      );
    },
  );
}

/// One of the mode's ornaments at [spot] laid in a card's content, as any
/// other piece of it is ([ModeLook.solvedInCard]; owner, 2026-12-03,
/// problem 63): [ModeLook.cornerSize] tall, no touch, nothing read out.
/// Nothing at all when the mode has none drawn there.
class CardOrnament extends StatelessWidget {
  const CardOrnament(this.spot, {super.key});

  final OrnamentSpot spot;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Art?>(
    valueListenable: Art.loaded,
    builder: (context, art, _) {
      final drawn = ornamentAt(art, ModeLook.of(context), spot);
      if (drawn == null) return const SizedBox.shrink();
      final (image, _) = drawn;
      const size = ModeLook.cornerSize;
      return IgnorePointer(
        child: ExcludeSemantics(
          child: RawImage(
            key: ValueKey<String>('ornament-${spot.name}'),
            image: image,
            width: image.width * size / image.height,
            height: size,
            filterQuality: UiArt.iconFilter,
          ),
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
      final mode = ModeLook.of(context).name;
      final drawn =
          art?.panelOf(UiArt.panelTab, mode) != null &&
          art?.panelOf(UiArt.panelTabSelected, mode) != null;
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
                // The selected tab in the mode's colour carries its own ink
                // (cream on carmine, berry red; APP-UX-015).
                style: boldOf(Theme.of(context).textTheme.titleSmall).copyWith(
                  color: on && ModeLook.of(context).tabOn != null
                      ? ModeLook.of(context).tabOnInk
                      : ModeLook.of(context).ink,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// The size of the solved stamp at [p] of its landing (APP-UX-020): it
/// slams down from 1.8 times its size, faster and faster, to a little
/// under it as it hits (at three quarters), and springs back to 1.
double stampSlam(double p) {
  const hit = 0.75;
  if (p >= 1) return 1;
  if (p < hit) {
    final q = Curves.easeInCubic.transform(p / hit);
    return 1.8 - (1.8 - 0.92) * q;
  }
  final q = (p - hit) / (1 - hit);
  return 0.92 + 0.08 * Curves.easeOutBack.transform(q).clamp(0.0, 1.2);
}

/// The top of the solved card: the rosette and the green stamp with
/// [text] written over it at the stamp's tilt. When it first shows, the
/// stamp lands and the star burst plays once; with the device's animations
/// off neither moves: the stamp is simply there. Without the stamp's
/// drawing: [text] as a title, as before.
class SolvedStamp extends StatefulWidget {
  const SolvedStamp(this.text, {this.scale = 1, super.key});

  final String text;

  /// The stamp and the rosette at this share of their size: three
  /// quarters on the compact card of a short screen (APP-UX-033, owner,
  /// 2026-12-08: "Compact card, button always seen").
  final double scale;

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

  /// The words of the stamp in [style], scaled into the frame of a stamp
  /// of [size]: on one line in a strip of its middle, or on two lines in
  /// the whole of its inner frame when they come out clearly larger
  /// (campaign of 2026-12-08, agent D: "Sprawa rozwiązana" and "Enquête
  /// résolue" on one line shrank to about five pixels high on the compact
  /// card).
  Widget _stampText(BuildContext context, TextStyle style, Size size) {
    final text = widget.text;
    final scaler = MediaQuery.textScalerOf(context);
    final direction = Directionality.of(context);
    Size measure(String s) {
      final painter = TextPainter(
        text: TextSpan(text: s, style: style),
        textDirection: direction,
        textScaler: scaler,
        maxLines: 1,
      )..layout();
      final measured = painter.size;
      painter.dispose();
      return measured;
    }

    final width = size.width * 0.54;
    final strip = size.height * 0.32;
    final frame = size.height * 0.42;
    final one = measure(text);
    // The break that makes the longer of the two lines shortest.
    var two = double.infinity;
    for (var i = text.indexOf(' '); i > 0; i = text.indexOf(' ', i + 1)) {
      final a = measure(text.substring(0, i)).width;
      final b = measure(text.substring(i + 1)).width;
      two = math.min(two, math.max(a, b));
    }
    double fit(double w, double h, double room) =>
        math.min(1, math.min(width / w, room / h));
    // Two lines only when clearly larger: a short line stays one.
    final split =
        two.isFinite &&
        fit(two, one.height * 2, frame) >
            fit(one.width, one.height, strip) * 1.15;
    return SizedBox(
      width: width,
      height: split ? frame : strip,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: split
            ? SizedBox(
                // A pixel to spare, so the line breaks where it was
                // measured.
                width: two + 1,
                child: Text(
                  text,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  style: style,
                ),
              )
            : Text(text, maxLines: 1, softWrap: false, style: style),
      ),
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
      final size = SolvedStamp.size * widget.scale;
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (ribbon != null) ...<Widget>[
            RawImage(
              image: ribbon,
              width: 38 * widget.scale,
              height: 38 * widget.scale,
              filterQuality: UiArt.iconFilter,
            ),
            SizedBox(width: 6 * widget.scale),
          ],
          AnimatedBuilder(
            animation: play,
            builder: (context, _) {
              final t = play.value;
              final lands =
                  UiArt.stampLands.inMilliseconds /
                  play.duration!.inMilliseconds;
              final p = quiet ? 1.0 : math.min(1, t / lands).toDouble();
              // Slams down (owner, 2026-12-04, night: "Solved
              // celebration"; APP-UX-020): from larger, faster and faster,
              // a little past its size as it hits, and back.
              final scale = stampSlam(p);
              final frame = _frame(t);
              final burst = frame < 0 ? null : art?.ui_(UiArt.burst[frame]);
              return SizedBox.fromSize(
                size: size,
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: <Widget>[
                    Opacity(
                      opacity: math.min(1, p * 3),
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
                              child: _stampText(
                                context,
                                boldOf(title)
                                    .copyWith(color: UiArt.stampInk, height: 1),
                                size,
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
