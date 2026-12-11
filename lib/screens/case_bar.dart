/// The bar of the case screen, its X button and the title that shows when
/// the bar's top is tapped (owner, 2026-12-04; APP-UX-012, APP-GAM-017,
/// APP-UX-022).
///
/// The owner's words: "we should remove the title from the top menu,
/// because it is already too crowded. the buttons should be distributed
/// evenly at even distances"; "an "X" mode that can be toggled on or off
/// from the top menu, to the left of the Undo"; "when drawing exes, the
/// active button wobbles so that it can be seen"; the title shows on "Tap
/// the place art". The screen says what each button does; this file lays
/// the bar out and draws what is new on it.
library;

import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../engine/book_code.dart' show formatBookCode;
import '../engine/model.dart' show CaseDef, isRandomId;
import '../engine/tier.dart' show tierInId;
import '../engine/wording.dart' show words;
import '../services/packs.dart' show casePlace;
import '../theme/mode_look.dart';
import '../widgets/side_bar.dart';
import '../widgets/ui_art.dart';

/// The title shows for a few seconds when a case opens, so that the player
/// sees it once and learns where it went (the agent's proposal, 2026-12-04).
/// Off: the owner ruled "Only on tap" (2026-12-04), so only a tap on the
/// bar's top shows it.
const bool showTitleOnOpen = false;

/// How long the title stays once shown.
const Duration titleToastFor = Duration(seconds: 3);

/// What shows under the bar when its top is tapped (APP-UX-022): the case's
/// name ([caseName]), and under it "App code 482-913" when [code] is the
/// code of the printed book the case is in (owner, 2026-12-11: "just use
/// the Case number and the difficulty level and the App Code"; APP-UX-039).
/// Until 2026-12-11 a book case showed its title here (its id names no
/// level), and one opened by its code "Volume 1 · Case 48".
String caseBarLine(CaseDef c, int index, {required bool lesson, String? code}) {
  final name = caseName(c, index, lesson: lesson);
  return code == null
      ? name
      : '$name\n${words.appCodeLine(formatBookCode(code))}';
}

/// What a case is called everywhere in the game (owner, 2026-12-11: "please
/// remove these titles, and just use the Case number and the difficulty
/// level"; APP-UX-039; since 2026-12-05 on the bar, APP-UX-022): "Case 26 ·
/// Easy", its number in its level's list and that level, found by its id
/// whatever way it was opened (a book case by its code too, `casePlace`);
/// a case of no list whose id names a level, [index] + 1 and that level; a
/// case made on request its level alone, as it has no number in a list. A
/// lesson keeps its title, which names what it teaches (APP-UX-025). A case
/// that says no level (a test's own) is "Case 1", [index] + 1. Only a
/// lesson has a title: the case titles were retired on 2026-12-11 (owner,
/// batch 6; GEN-033).
String caseName(CaseDef c, int index, {required bool lesson}) {
  if (lesson) return words.caseTitle(c.id, c.title);
  if (casePlace(c.id) case final place?) {
    return words.caseLine(place.number, place.tier);
  }
  final tier = tierInId(c.id);
  if (tier == null) return words.bookCase(index + 1);
  return words.caseLine(isRandomId(c.id) ? null : index + 1, tier);
}

/// The size of the bar's icons, on the dark wood (APP-UX-012).
const double barIconSize = 28;

/// The case bar: its buttons left to right at equal distances, no title
/// (owner, 2026-12-04). A tap anywhere on the bar that is not a button (the
/// place's strip or the mode's top above it, the gaps between the buttons)
/// calls [onTapTop]: it shows the case's title (APP-UX-022).
///
/// [placeTop] is the strip of the case's place (docs/Art.md 12.41, owner
/// 2026-12-04: "Case screen only, per place"): laid on top of the bar in
/// place of the mode's top, [look]'s band as tall as it is drawn
/// ([caseBarLook]). Null while the place has no strip: the mode's top then.
class CaseBar extends StatelessWidget
    implements PreferredSizeWidget, SideBarSource {
  const CaseBar({
    required this.buttons,
    required this.onTapTop,
    this.look,
    this.placeTop,
    this.middle,
    this.middleAt = 0,
    this.middleShown = false,
    this.middlePulsing = false,
    this.bookMark,
    super.key,
  });

  final ui.Image? placeTop;

  /// The buttons, left to right: Back, Start again, X, Undo, Hint, Menu.
  final List<Widget> buttons;
  final VoidCallback onTapTop;
  final ModeLook? look;

  /// The book icon of a case of a printed book (`BookMark`; owner,
  /// 2026-12-09, TODO 285; APP-UX-036), or null on a case of no book. Across
  /// the top it stands at the right end of the band, the bar's drawn top
  /// (the place's strip or the mode's top), over no button; while the bar
  /// has no band (the art not loaded) at the right end of the buttons' row,
  /// the buttons sharing out the room left. In landscape it stands at the
  /// top of the side bar, the buttons centred in the room under it.
  final Widget? bookMark;

  /// The room the icon takes: a bar button's.
  static const double bookMarkSlot = kMinInteractiveDimension;

  /// The button that comes into the middle of the bar while [middleShown]
  /// (the way back to the whole grid while it is enlarged; APP-UX-031),
  /// before the button at [middleAt]; it pulses while [middlePulsing].
  final Widget? middle;
  final int middleAt;
  final bool middleShown;
  final bool middlePulsing;

  double get _band => look?.band ?? 0;

  /// With no band to stand in, the icon takes the right end of the row.
  bool get _markInRow => bookMark != null && _band <= 0;

  PixelAppBar get _bar => PixelAppBar(
    look: look,
    placeTop: placeTop,
    // Given, so that the bar adds no back arrow of its own: the row has it.
    leading: const SizedBox.shrink(),
    leadingWidth: 0,
    titleSpacing: 0,
    title: Padding(
      padding: EdgeInsets.only(right: _markInRow ? bookMarkSlot : 0),
      child: BarButtons(
        key: const ValueKey<String>('case-bar-buttons'),
        buttons: buttons,
        middle: middle,
        middleAt: middleAt,
        middleShown: middleShown,
        middlePulsing: middlePulsing,
      ),
    ),
  );

  @override
  Size get preferredSize => _bar.preferredSize;

  @override
  Widget build(BuildContext context) {
    final mark = bookMark;
    final top = MediaQuery.paddingOf(context).top;
    return GestureDetector(
      key: const ValueKey<String>('case-bar-top'),
      // The empty parts of the bar take the tap; a button takes its own.
      behavior: HitTestBehavior.opaque,
      onTap: onTapTop,
      child: mark == null
          ? _bar
          : Stack(
              children: <Widget>[
                _bar,
                // In the middle of the band's height at its right end; in
                // the row's when there is no band.
                Positioned(
                  top:
                      top +
                      ((_band > 0 ? _band : kToolbarHeight) - bookMarkSlot) / 2,
                  right: 6,
                  width: bookMarkSlot,
                  height: bookMarkSlot,
                  child: Center(child: mark),
                ),
              ],
            ),
    );
  }

  /// In landscape (owner, 2026-12-07; APP-UX-033): the same buttons on the
  /// left edge, upright, top to bottom at equal distances, the zoom button
  /// coming into their middle as across the top; no place strip and no
  /// mode top. A tap between the buttons still shows the case's line.
  @override
  Widget side(BuildContext context) => GestureDetector(
    key: const ValueKey<String>('case-bar-top'),
    behavior: HitTestBehavior.opaque,
    onTap: onTapTop,
    child: SideBar(
      look: look,
      child: Column(
        children: <Widget>[
          // The book icon at the top (APP-UX-036); the buttons centred in
          // the room under it.
          if (bookMark case final Widget mark)
            SizedBox(
              height: bookMarkSlot,
              width: bookMarkSlot,
              child: Center(child: mark),
            ),
          Expanded(
            child: Center(
              child: BarButtons(
                key: const ValueKey<String>('case-bar-buttons'),
                axis: Axis.vertical,
                buttons: buttons,
                middle: middle,
                middleAt: middleAt,
                middleShown: middleShown,
                middlePulsing: middlePulsing,
              ),
            ),
          ),
        ],
      ),
    ),
  );

  @override
  PreferredSizeWidget? get under => null;
}

/// The buttons of the case bar at equal distances, and the button that
/// comes into their middle (owner, 2026-12-05: "the zoom in icon should
/// appear in the middle of the icons in the top menu when we zoom in ...
/// when it appears we should make like a small short simple animation of
/// the other 6 icons moving to the sides to welcome the zoom icon which
/// pulsates while you zoom in or out, when you zoom out completely this
/// icon dissappears"; APP-UX-031).
///
/// [middle] comes in before the button at [middleAt] when [middleShown]
/// turns true: in [showFor] the others slide from their even places
/// without it to their even places with it, while it grows from nothing
/// and fades in, in the gap they leave; the same backwards when it turns
/// false, and then it leaves the tree. While [middlePulsing] it swells
/// gently and back ([pulseFor] each way, [pulseScale] at most). With the
/// phone's reduced motion (APP-UX-020) it is simply there or not, and does
/// not pulse.
class BarButtons extends StatefulWidget {
  const BarButtons({
    required this.buttons,
    this.middle,
    this.middleAt = 0,
    this.middleShown = false,
    this.middlePulsing = false,
    this.axis = Axis.horizontal,
    super.key,
  });

  final List<Widget> buttons;
  final Widget? middle;
  final int middleAt;
  final bool middleShown;
  final bool middlePulsing;

  /// Left to right across the top (portrait), or top to bottom down the
  /// side bar (landscape, APP-UX-033).
  final Axis axis;

  /// How long the middle button takes to come in or go.
  static const Duration showFor = Duration(milliseconds: 260);

  /// Half a pulse: from its size to [pulseScale] of it, or back.
  static const Duration pulseFor = Duration(milliseconds: 300);

  /// How large a pulse makes it.
  static const double pulseScale = 1.12;

  @override
  State<BarButtons> createState() => BarButtonsState();
}

class BarButtonsState extends State<BarButtons> with TickerProviderStateMixin {
  /// 0: the middle button is out; 1: it is in. Exposed for the tests.
  late final AnimationController show = AnimationController(
    vsync: this,
    duration: BarButtons.showFor,
    value: widget.middleShown ? 1 : 0,
  )..addStatusListener((_) => setState(() {}));

  /// 0 to 1 and back while it pulses.
  late final AnimationController pulse = AnimationController(
    vsync: this,
    duration: BarButtons.pulseFor,
  );

  late final Animation<double> _eased = CurvedAnimation(
    parent: show,
    curve: Curves.easeOutCubic,
    reverseCurve: Curves.easeInCubic,
  );

  bool get _still => MediaQuery.disableAnimationsOf(context);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _follow();
  }

  @override
  void didUpdateWidget(BarButtons oldWidget) {
    super.didUpdateWidget(oldWidget);
    _follow();
  }

  void _follow() {
    final still = _still;
    final target = widget.middleShown ? 1.0 : 0.0;
    if (still) {
      show.value = target;
    } else if (widget.middleShown &&
        show.status != AnimationStatus.forward &&
        show.value < 1) {
      show.forward();
    } else if (!widget.middleShown &&
        show.status != AnimationStatus.reverse &&
        show.value > 0) {
      show.reverse();
    }
    if (widget.middlePulsing && widget.middleShown && !still) {
      if (!pulse.isAnimating) pulse.repeat(reverse: true);
    } else if (pulse.isAnimating || pulse.value > 0) {
      pulse
        ..stop()
        ..value = 0;
    }
  }

  /// Whether it pulses now.
  bool get pulsing => pulse.isAnimating;

  @override
  void dispose() {
    show.dispose();
    pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final middle = widget.middle;
    final inTree = middle != null && (widget.middleShown || show.value > 0);
    // As tall as a button (as wide, on the side): the bar's title room lets
    // its child pick its height.
    final across = widget.axis == Axis.horizontal;
    return SizedBox(
      height: across ? kMinInteractiveDimension : null,
      width: across ? null : kMinInteractiveDimension,
      child: CustomMultiChildLayout(
        delegate: _BarLayout(
          count: widget.buttons.length,
          middleAt: widget.middleAt,
          shown: _eased,
          withMiddle: inTree,
          axis: widget.axis,
        ),
        children: <Widget>[
          for (var i = 0; i < widget.buttons.length; i++)
            LayoutId(id: i, child: widget.buttons[i]),
          if (inTree)
            LayoutId(
              id: _BarLayout.middleId,
              child: AnimatedBuilder(
                animation: Listenable.merge(<Listenable>[_eased, pulse]),
                builder: (context, child) {
                  final t = _eased.value.clamp(0.0, 1.0);
                  final swell = Curves.easeInOut.transform(pulse.value);
                  return Opacity(
                    opacity: t,
                    child: Transform.scale(
                      key: const ValueKey<String>('zoom-reset-scale'),
                      scale: t * (1 + (BarButtons.pulseScale - 1) * swell),
                      // Its touch is its whole button while it grows.
                      transformHitTests: false,
                      child: child,
                    ),
                  );
                },
                child: middle,
              ),
            ),
        ],
      ),
    );
  }
}

/// Lays the bar's buttons at equal distances: the space left by the
/// buttons is shared out evenly before, between and after them, with the
/// middle button and without it, and each button is where [shown] of the
/// way between those two places takes it. Along [axis]: across the top
/// in portrait, down the side bar in landscape (APP-UX-033).
class _BarLayout extends MultiChildLayoutDelegate {
  _BarLayout({
    required this.count,
    required this.middleAt,
    required this.shown,
    required this.withMiddle,
    this.axis = Axis.horizontal,
  }) : super(relayout: shown);

  static const String middleId = 'middle';

  final int count;
  final int middleAt;
  final Animation<double> shown;
  final bool withMiddle;
  final Axis axis;

  @override
  void performLayout(Size size) {
    final loose = BoxConstraints.loose(size);
    final across = axis == Axis.horizontal;
    final room = across ? size.width : size.height;
    double along(Size s) => across ? s.width : s.height;
    Offset at(double main, Size s) => across
        ? Offset(main, (size.height - s.height) / 2)
        : Offset((size.width - s.width) / 2, main);
    final sizes = <Size>[for (var i = 0; i < count; i++) layoutChild(i, loose)];
    final middle = withMiddle ? layoutChild(middleId, loose) : Size.zero;
    final slot = math.min(middleAt, count);
    final out = barSpread(<double>[for (final s in sizes) along(s)], room);
    final inn = barSpread(<double>[
      for (final s in sizes.take(slot)) along(s),
      along(middle),
      for (final s in sizes.skip(slot)) along(s),
    ], room);
    final t = shown.value;
    for (var i = 0; i < count; i++) {
      final to = inn[i < slot ? i : i + 1];
      positionChild(i, at(out[i] + (to - out[i]) * t, sizes[i]));
    }
    if (withMiddle) positionChild(middleId, at(inn[slot], middle));
  }

  @override
  bool shouldRelayout(_BarLayout old) =>
      old.count != count ||
      old.middleAt != middleAt ||
      old.withMiddle != withMiddle ||
      old.shown != shown ||
      old.axis != axis;
}

/// Where buttons [extents] long start in [room]: the room they leave
/// shared out evenly before, between and after them. When they do not fit
/// (a side bar on a phone too low for all its buttons, APP-UX-033) the
/// first starts at the start, the last ends at the end and their middles
/// are evenly between: they overlap a little, and none leaves the bar.
List<double> barSpread(List<double> extents, double room) {
  if (extents.isEmpty) return const <double>[];
  final total = extents.fold<double>(0, (double s, double e) => s + e);
  final gap = (room - total) / (extents.length + 1);
  if (gap >= 0) {
    final starts = <double>[];
    var x = gap;
    for (final e in extents) {
      starts.add(x);
      x += e + gap;
    }
    return starts;
  }
  // The first at the start, the last at the end, their middles evenly
  // between.
  final first = extents.first / 2;
  final last = room - extents.last / 2;
  final step = extents.length == 1 ? 0 : (last - first) / (extents.length - 1);
  return <double>[
    for (final (int i, double e) in extents.indexed) first + step * i - e / 2,
  ];
}

/// The look of the case bar over a screen [width] wide: [look] with its
/// band as tall as the place's strip [placeTop] is drawn, or [look] itself
/// when the place has none. The bar and the title under it both take it.
ModeLook caseBarLook(ModeLook look, ui.Image? placeTop, double width) =>
    placeTop == null
    ? look
    : look.copyWith(band: placeTopHeight(placeTop, width));

/// The X button (owner, 2026-12-04; APP-GAM-017): on, a tap on the grid
/// puts or takes away the player's cross and a drag paints them. It
/// wobbles briefly each time [wobbles] grows while it is on, so that the
/// player drawing crosses sees why taps no longer place (owner: "when
/// drawing exes, the active button wobbles so that it can be seen"); never
/// with the phone's reduced motion.
class XModeButton extends StatefulWidget {
  const XModeButton({
    required this.on,
    required this.wobbles,
    required this.onPressed,
    super.key,
  });

  final bool on;

  /// Counts the crosses put or taken away in X mode: each new count is a
  /// wobble.
  final int wobbles;

  /// Null: faint, and takes no touch (a lesson's walkthrough leads).
  final VoidCallback? onPressed;

  /// One wobble: a short shake that settles.
  static const Duration wobbleFor = Duration(milliseconds: 360);

  /// How far it turns at most, in radians (about 14 degrees).
  static const double wobbleAngle = 0.25;

  @override
  State<XModeButton> createState() => XModeButtonState();
}

class XModeButtonState extends State<XModeButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController wobble = AnimationController(
    vsync: this,
    duration: XModeButton.wobbleFor,
  );

  @override
  void didUpdateWidget(XModeButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.on) {
      wobble
        ..stop()
        ..value = 0;
      return;
    }
    if (widget.wobbles != oldWidget.wobbles &&
        !MediaQuery.disableAnimationsOf(context)) {
      wobble.forward(from: 0);
    }
  }

  @override
  void dispose() {
    wobble.dispose();
    super.dispose();
  }

  /// The turn at [t] of a wobble, 0 to 1: two swings each way, dying out.
  static double angleAt(double t) => t <= 0 || t >= 1
      ? 0
      : math.sin(t * math.pi * 4) * (1 - t) * XModeButton.wobbleAngle;

  @override
  Widget build(BuildContext context) {
    final on = widget.on;
    final enabled = widget.onPressed != null;
    return IconButton(
      key: const ValueKey<String>('x-mode'),
      tooltip: words.xModeButton,
      isSelected: on,
      // 48 pixels of touch round the face's box ([XModeFace.side]).
      padding: const EdgeInsets.all((48 - XModeFace.side) / 2),
      onPressed: widget.onPressed,
      icon: AnimatedBuilder(
        animation: wobble,
        builder: (context, child) => Transform.rotate(
          key: const ValueKey<String>('x-mode-wobble'),
          angle: angleAt(wobble.value),
          child: child,
        ),
        child: Opacity(
          opacity: enabled ? 1 : 0.35,
          child: XModeFace(
            on: on,
            child: UiIcon(
              on ? UiArt.xModeOn : UiArt.xMode,
              imageKey: ValueKey<String>(on ? 'x-mode-on' : 'x-mode-off'),
              fallback: null,
              fallbackWidget: XModeStandIn(on: on, size: barIconSize),
              size: barIconSize,
            ),
          ),
        ),
      ),
    );
  }
}

/// The face of the X button: its icon in a box of [side], on the pressed
/// button's panel while X mode is on (owner, 2026-12-09, R20: "the X
/// button shows the pressed panel while X mode is on"; APP-GAM-017), so
/// that on and off are told apart at a glance; off, the bare icon in the
/// same box, so nothing moves. Without the panel, the icon alone.
class XModeFace extends StatelessWidget {
  const XModeFace({required this.on, required this.child, super.key});

  final bool on;
  final Widget child;

  /// The side of the box: the icon and four pixels round it.
  static const double side = barIconSize + 8;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: side,
    child: !on
        ? Center(child: child)
        : NineSlice(
            UiArt.panelButtonPressed,
            key: const ValueKey<String>('x-mode-pressed'),
            padding: EdgeInsets.zero,
            child: Center(child: child),
          ),
  );
}

/// The X button while `icon_x_mode` and `icon_x_mode_on` are not loaded
/// (drawn and cut 2026-12-04, docs/Art.md 12.43b; the tests, a failed
/// load): Material's pencil with a small X at its tip. Off, both in the
/// cream of the bar's icons; on, lit as the hint's bulb is in the art
/// (docs/Art.md 12.41): a golden disc behind a dark pencil and a red X.
/// Not final art.
class XModeStandIn extends StatelessWidget {
  const XModeStandIn({required this.on, required this.size, super.key});

  final bool on;
  final double size;

  static const Color gold = Color(0xFFE8B23A);
  static const Color brick = Color(0xFFB0302A);

  @override
  Widget build(BuildContext context) {
    final pencil = on ? UiArt.ink : UiArt.cream;
    final cross = on ? brick : UiArt.cream;
    return SizedBox(
      key: ValueKey<String>(on ? 'x-mode-stand-in-on' : 'x-mode-stand-in-off'),
      width: size,
      height: size,
      child: DecoratedBox(
        decoration: on
            ? BoxDecoration(
                color: gold,
                shape: BoxShape.circle,
                border: Border.all(color: UiArt.cream, width: 1.5),
              )
            : const BoxDecoration(),
        child: Stack(
          children: <Widget>[
            Positioned(
              right: size * 0.04,
              top: size * 0.04,
              child: Icon(Icons.edit, size: size * 0.66, color: pencil),
            ),
            Positioned(
              left: size * 0.02,
              bottom: size * 0.02,
              child: Icon(Icons.close, size: size * 0.5, color: cross),
            ),
          ],
        ),
      ),
    );
  }
}

/// The case's line ([caseBarLine]: "Case 12 · Easy", a lesson's title),
/// shown for [titleToastFor] under the bar when the bar's
/// top is tapped, and once when a case opens ([showTitleOnOpen];
/// APP-UX-022). On the bar's own dark wood, in its cream, whole on up to
/// three lines. It takes no touch: the squares of the grid under it stay
/// playable while it is up.
class TitleToast extends StatelessWidget {
  const TitleToast(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = (theme.textTheme.titleMedium ?? const TextStyle()).copyWith(
      color: UiArt.cream,
      height: 1.1,
    );
    return IgnorePointer(
      child: Center(
        child: NineSlice(
          UiArt.panelBar,
          key: const ValueKey<String>('title-toast'),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          fallback: (context, child) => Material(
            color: ModeLook.of(context).bar ?? theme.colorScheme.primary,
            elevation: 3,
            borderRadius: BorderRadius.circular(8),
            child: child,
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 3,
            style: style,
          ),
        ),
      ),
    );
  }
}
