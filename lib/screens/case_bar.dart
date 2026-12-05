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

import '../engine/model.dart' show CaseDef, isRandomId;
import '../engine/tier.dart' show tierInId;
import '../engine/wording.dart' show words;
import '../theme/mode_look.dart';
import '../widgets/ui_art.dart';

/// The title shows for a few seconds when a case opens, so that the player
/// sees it once and learns where it went (the agent's proposal, 2026-12-04).
/// Off: the owner ruled "Only on tap" (2026-12-04), so only a tap on the
/// bar's top shows it.
const bool showTitleOnOpen = false;

/// How long the title stays once shown.
const Duration titleToastFor = Duration(seconds: 3);

/// What shows under the bar when its top is tapped (APP-UX-022): since
/// 2026-12-05 (owner: "please remove the level titles, they are nonsense
/// anyway"; ruled "Case 12 · Easy") the case's number in its list,
/// [index] + 1, and its level; a case made on request its level alone, as
/// it has no number in a list. A lesson keeps its title, which names what
/// it teaches; so does a case whose id names no level.
String caseBarLine(CaseDef c, int index, {required bool lesson}) {
  final tier = tierInId(c.id);
  if (lesson || tier == null) return words.caseTitle(c.id, c.title);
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
class CaseBar extends StatelessWidget implements PreferredSizeWidget {
  const CaseBar({
    required this.buttons,
    required this.onTapTop,
    this.look,
    this.placeTop,
    super.key,
  });

  final ui.Image? placeTop;

  /// The buttons, left to right: Back, Start again, X, Undo, Hint, Menu (and,
  /// while the grids are enlarged, the way back to the whole of them).
  final List<Widget> buttons;
  final VoidCallback onTapTop;
  final ModeLook? look;

  PixelAppBar get _bar => PixelAppBar(
    look: look,
    placeTop: placeTop,
    // Given, so that the bar adds no back arrow of its own: the row has it.
    leading: const SizedBox.shrink(),
    leadingWidth: 0,
    titleSpacing: 0,
    title: Row(
      key: const ValueKey<String>('case-bar-buttons'),
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: buttons,
    ),
  );

  @override
  Size get preferredSize => _bar.preferredSize;

  @override
  Widget build(BuildContext context) => GestureDetector(
    key: const ValueKey<String>('case-bar-top'),
    // The empty parts of the bar take the tap; a button takes its own.
    behavior: HitTestBehavior.opaque,
    onTap: onTapTop,
    child: _bar,
  );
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
          child: UiIcon(
            on ? UiArt.xModeOn : UiArt.xMode,
            imageKey: ValueKey<String>(on ? 'x-mode-on' : 'x-mode-off'),
            fallback: null,
            fallbackWidget: XModeStandIn(on: on, size: barIconSize),
            size: barIconSize,
          ),
        ),
      ),
    );
  }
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
