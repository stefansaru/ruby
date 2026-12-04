/// A door of the main page (APP-UX-017): one mode's way in, drawn as a
/// small screen of that mode in the kit of APP-UX-012 and the mode's look
/// of APP-UX-015: a card whose top is the wooden bar, with the mode's bar
/// ornaments on its band and the mode's name in cream, and under it the
/// mode's paper with a few heads of its cast.
///
/// No drawing of its own (agent, 2026-12-02): a drawn door can take its
/// place later (TODO). The look is the theme's where the door stands: the
/// screen wraps each door in its mode's theme.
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
    required this.heads,
    required this.onPressed,
    super.key,
  });

  /// The mode's name, on the bar of the door.
  final String label;

  /// The heads shown on the door's paper, by the name of their drawing
  /// (`people_heads/anna`); a head not drawn is left out.
  final List<String> heads;

  final VoidCallback onPressed;

  /// The height of the door's bar under its band, and of its name.
  static const double barHeight = 54;
  static const double labelSize = 30;

  /// The side of a head on the paper: as large as a head on a big grid,
  /// so that the cast reads at a glance.
  static const double headSize = 64;

  /// The room between two heads. Five heads (owner, 2026-12-04) and their
  /// gaps are shrunk together to the door's width when they do not fit.
  static const double headGap = 6;

  /// The top rim of the bar's panel, which lies in the door's band (24 of
  /// its pixels at the panels' third).
  static const double rimTop = 24 * UiArt.panelScale;

  /// The wood of the bar when its panel is not drawn.
  static const Color wood = Color(0xFF5B3A22);

  /// The room above and below the row of heads on the door's paper.
  static const double paperRoom = 16;

  /// The height a door asks for (APP-UX-017, "Spread to fill the screen",
  /// owner, 2026-12-04): its frame, a band (every door the same height,
  /// whether its mode has a band or not), its bar, its heads with room
  /// round them. The main page gives what is left to the gaps.
  static const double height =
      4 + 8 + ModeLook.bandHeight + barHeight + headSize + 2 * paperRoom;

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
              child: BarOrnaments(look: look, rimTop: ModeDoor.rimTop),
            ),
          SizedBox(
            height: ModeDoor.barHeight,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(widget.label, maxLines: 1, style: name),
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
        final drawn = <ui.Image>[
          for (final key in widget.heads)
            if (art?.drawing(key) case final ui.Image image) image,
        ];
        return PaperBackground(
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: ModeDoor.paperRoom,
                ),
                child: Row(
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
          ),
        );
      },
    );
    final face = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        bar,
        Expanded(child: ClipRect(child: paper)),
      ],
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
    return Semantics(
      button: true,
      label: widget.label,
      excludeSemantics: true,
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
