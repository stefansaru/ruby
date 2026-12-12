/// A door of the main page (APP-UX-017): one mode's way in, drawn as a
/// small screen of that mode in the kit of APP-UX-012 and the mode's look
/// of APP-UX-015: a card whose top is the wooden bar, with the mode's bar
/// ornaments on its band and the mode's name in cream, and under it the
/// mode's paper with the mode's drawn door (`ModeDoor.picture`; owner,
/// 2026-12-12: "the three mode doors wired into the main page") or, on the
/// Book door, a row of drawings (`ModeDoor.heads`) and, under them, the
/// mode's rules (owner, 2026-12-08: "the panels should contain the rules
/// inline below the characters"; `ModeDoor.rules`). The door is as tall as
/// what it holds.
///
/// From 2026-12-02 to 2026-12-12 a mode's door showed five heads of its
/// cast where its drawing now stands. The look is the theme's where the
/// door stands: the screen wraps each door in its mode's theme.
library;

import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../theme/faces.dart';
import '../theme/mode_look.dart';
import 'art.dart';
import 'ui_art.dart';

class ModeDoor extends StatefulWidget {
  const ModeDoor({
    required this.label,
    required this.onPressed,
    this.heads = const <String>[],
    this.picture,
    this.rules,
    super.key,
  });

  /// The mode's name, on the bar of the door.
  final String label;

  /// The heads shown on the door's paper, by the name of their drawing
  /// (`people_heads/anna`); a head not drawn is left out.
  final List<String> heads;

  /// The drawn door shown on the paper in place of [heads], by the name of
  /// its drawing (`ui/door_cats`), [pictureSize] large; not drawn, its room
  /// is kept, so that the door is as tall with its art as without.
  final String? picture;

  final VoidCallback onPressed;

  /// What stands under the heads on the door's paper: the mode's rule
  /// lines (APP-UX-017, 2026-12-08); none, the heads alone.
  final Widget? rules;

  /// The height of the door's bar under its band, and of its name.
  static const double barHeight = 54;
  static const double labelSize = 30;

  /// The side of a head on the paper: as large as a head on a big grid,
  /// so that the cast reads at a glance.
  static const double headSize = 64;

  /// The room between two heads. Five heads (owner, 2026-12-04) and their
  /// gaps are shrunk together to the door's width when they do not fit.
  static const double headGap = 6;

  /// The size of a drawn door on the paper: its 192 x 128 pixels one to one,
  /// two to a pixel of its drawing (it is drawn on a grid of 2), as the
  /// kit's pixels are (the agent's choice, 2026-12-12). Shrunk to the
  /// door's width when it does not fit.
  static const Size pictureSize = Size(192, 128);

  /// The wood of the bar when its panel is not drawn.
  static const Color wood = Color(0xFF5B3A22);

  /// The room above and below the row of heads on the door's paper.
  static const double paperRoom = 16;

  /// The room at the sides of the rules on the door's paper.
  static const double rulesRoom = 14;

  /// The room under the heads, above and below the rules (owner,
  /// 2026-12-08: "tighter"; 16 under the heads, 8 above the rules and 14
  /// below them until then).
  static const double rulesGap = 8;

  /// A door with no band on its bar (the detective's, without its hat
  /// since 2026-12-04, "Everywhere in Detective"; APP-UX-015) has a thin
  /// brass rule this thick along the foot of its title, so that its top
  /// does not look unfinished beside the roof and the snow.
  static const double rule = 2;

  @override
  State<ModeDoor> createState() => _ModeDoorState();
}

class _ModeDoorState extends State<ModeDoor> {
  bool pressed = false;

  void _press(bool down) {
    if (pressed != down && mounted) setState(() => pressed = down);
  }

  @override
  Widget build(BuildContext context) {
    final look = ModeLook.of(context);
    final name = boldOf(Theme.of(context).textTheme.headlineSmall).copyWith(
      fontSize: ModeDoor.labelSize,
      height: 1,
      color: UiArt.cream,
      shadows: const <Shadow>[Shadow(offset: Offset(1, 1), color: UiArt.ink)],
    );
    final bar = NineSlice(
      UiArt.panelBar,
      padding: EdgeInsets.zero,
      fallback: (context, child) =>
          ColoredBox(color: look.bar ?? ModeDoor.wood, child: child),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (look.band > 0)
            SizedBox(
              height: look.band,
              child: BarOrnaments(look: look),
            ),
          SizedBox(
            height: ModeDoor.barHeight,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  // Said once, as the button's name.
                  child: ExcludeSemantics(
                    child: Text(widget.label, maxLines: 1, style: name),
                  ),
                ),
              ),
            ),
          ),
          if (look.band <= 0)
            Padding(
              key: const ValueKey<String>('door-rule'),
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 6),
              child: Container(
                height: ModeDoor.rule,
                color: StyleColours.brass,
              ),
            ),
        ],
      ),
    );
    final paper = ValueListenableBuilder<Art?>(
      valueListenable: Art.loaded,
      builder: (context, art, _) {
        final picture = widget.picture;
        final drawn = <ui.Image>[
          for (final key in widget.heads)
            if (art?.drawing(key) case final ui.Image image) image,
        ];
        final rules = widget.rules;
        final heads = Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Padding(
              // Less room under the heads when the rules follow (owner,
              // 2026-12-08: "tighter").
              padding: EdgeInsets.fromLTRB(
                8,
                ModeDoor.paperRoom,
                8,
                rules == null ? ModeDoor.paperRoom : ModeDoor.rulesGap,
              ),
              child: picture != null
                  ? RawImage(
                      key: const ValueKey<String>('door-picture'),
                      image: art?.drawing(picture),
                      width: ModeDoor.pictureSize.width,
                      height: ModeDoor.pictureSize.height,
                      filterQuality: UiArt.panelFilter,
                    )
                  : Row(
                      key: const ValueKey<String>('door-heads'),
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        for (final image in drawn)
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: ModeDoor.headGap / 2,
                            ),
                            child: RawImage(
                              image: image,
                              width: ModeDoor.headSize,
                              height: ModeDoor.headSize,
                              filterQuality: UiArt.iconFilter,
                            ),
                          ),
                      ],
                    ),
            ),
          ),
        );
        return PaperBackground(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // A door with nothing drawn on it (the Recent door, APP-UX-042)
              // is its bar and its line only.
              if (picture != null || widget.heads.isNotEmpty) heads,
              if (rules != null) ...<Widget>[
                // A thin line of the mode's ink between the cast and the
                // rules.
                if (picture != null || widget.heads.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: ModeDoor.rulesRoom,
                    ),
                    child: Container(
                      height: 1,
                      color: look.ink.withValues(alpha: 0.3),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    ModeDoor.rulesRoom,
                    ModeDoor.rulesGap,
                    ModeDoor.rulesRoom,
                    ModeDoor.rulesGap,
                  ),
                  child: rules,
                ),
              ],
            ],
          ),
        );
      },
    );
    final face = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[bar, paper],
    );
    // The card's dark edge round the whole door; without the panel a
    // Material card of the mode's ink.
    final card = NineSlice(
      UiArt.panelCard,
      padding: const EdgeInsets.fromLTRB(4, 4, 4, 8),
      fallback: (context, child) => DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(color: look.ink, width: 3),
          borderRadius: const BorderRadius.all(Radius.circular(4)),
        ),
        child: Padding(padding: const EdgeInsets.all(3), child: child),
      ),
      child: face,
    );
    // The door is a button named by its mode; its rule lines are read
    // after the name.
    return Semantics(
      button: true,
      container: true,
      label: widget.label,
      excludeSemantics: widget.rules == null,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _press(true),
        onTapUp: (_) => _press(false),
        onTapCancel: () => _press(false),
        onTap: widget.onPressed,
        // Pressed, the door sinks a little, as a drawn button's face does.
        child: Transform.translate(
          offset: Offset(0, pressed ? 2 : 0),
          child: card,
        ),
      ),
    );
  }
}
