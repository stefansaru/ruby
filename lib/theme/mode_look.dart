/// The look of each mode (APP-UX-015; owner, 2026-12-01 and 2026-12-02):
/// the colours that change with the mode and where its ornaments go.
///
/// Approach (c) of output/progress/theme_investigation_2026-12-01.md, the
/// owner's choice: colour tokens plus a few ornament sprites laid OVER the
/// one drawn kit of APP-UX-012, never a second kit. Christmas: snowy
/// pale-blue paper, holly and snow on the wooden top bar, fairy lights.
/// Cats: cream paper with faint paw prints, a ginger accent, cats peeking
/// over the bar and the hint note, paws across the solved card. Detective:
/// unchanged.
///
/// What never changes with the mode (owner, 2026-12-01): the grid's border
/// and crosses (`boardInk`, they stay dark for reading), the fonts
/// (APP-UX-009), the words. Ornaments go on the top bar and the top
/// corners of the hint note and of the solved card only: never over the
/// grid, a statement or a button; they take no touches and do not move.
///
/// Flutter only: the mode is named by its name in the engine (`cat`,
/// `christmas`), which is also the name of its folder of drawings,
/// `assets/art/ui/ornaments/<name>/`.
library;

import 'package:flutter/material.dart';

/// Where an ornament is laid.
enum OrnamentSpot {
  /// A strip along the band at the top of the bar, its ends drawn and its
  /// middle stretched (the snow on the beam).
  barStrip,

  /// A strip repeated along the band, whole (the fairy lights: stretched,
  /// their bulbs would smear).
  barGarland,

  /// A piece on the band, by the left end; by the middle.
  barLeft,
  barMiddle,

  /// The top corners of the hint note (and of the notices on its panel).
  noteLeft,
  noteRight,

  /// The top corners of the solved card.
  solvedLeft,
  solvedRight;

  bool get onBar => index <= barMiddle.index;
}

/// One place of a mode's ornaments and the drawings that may fill it, in
/// order of preference: the first one that is drawn is laid, so a drawing
/// asked for again (the peeking cats) takes its place by itself the day
/// its file and its line in `ornaments.json` arrive, and a missing one
/// leaves the place empty.
@immutable
class OrnamentSlot {
  const OrnamentSlot(this.spot, this.names);

  final OrnamentSpot spot;
  final List<String> names;
}

/// The look of one mode, as a theme extension: `ModeLook.of(context)`.
@immutable
class ModeLook extends ThemeExtension<ModeLook> {
  const ModeLook({
    required this.name,
    required this.ink,
    required this.accent,
    required this.ground,
    this.slots = const <OrnamentSlot>[],
    this.band = 0,
  });

  /// The mode's name in the engine, '' for the detective, whose look is
  /// the kit as it is. A drawing `<file>_<name>` of the kit replaces
  /// `<file>` in this mode, when there is one.
  final String name;

  /// The ink of text on paper and on the pale panels.
  final Color ink;

  /// The one accent of the mode: the discs of the numbers in the lists.
  final Color accent;

  /// The plain colour behind a screen while its paper is not drawn.
  final Color ground;

  /// Where the ornaments go.
  final List<OrnamentSlot> slots;

  /// The height of the band of wood laid on top of the bar for its
  /// ornaments; 0 when none of them is drawn (the bar is then as it was).
  final double band;

  /// The height the band takes when a bar ornament is drawn. Chosen by
  /// looking at pictures at phone size (2026-12-02): high enough for the
  /// lights to read as lights, low enough to leave the grid its room.
  static const double bandHeight = 32;

  /// How tall a corner ornament is drawn, and how far it rises above the
  /// corner of its card: the room left above the card for it, so that
  /// the part on the card stays in the card's own border and never covers
  /// its first line or its close button.
  static const double cornerSize = 30;
  static const double cornerRise = 14;

  static const ModeLook detective = ModeLook(
    name: '',
    ink: Color(0xFF2B1D14),
    accent: Color(0xFFD7B98D),
    ground: Color(0xFFF2E6CF),
  );

  /// Snow: a pale-blue paper, a winter-blue ink, an icy accent.
  static const ModeLook christmas = ModeLook(
    name: 'christmas',
    ink: Color(0xFF1C2838),
    accent: Color(0xFFC6DAEA),
    ground: Color(0xFFDCE7F0),
    slots: <OrnamentSlot>[
      OrnamentSlot(OrnamentSpot.barStrip, <String>['snow_cap']),
      OrnamentSlot(OrnamentSpot.barGarland, <String>['lights']),
      OrnamentSlot(OrnamentSpot.barLeft, <String>['holly_sprig']),
      OrnamentSlot(OrnamentSpot.noteLeft, <String>['holly_left']),
      OrnamentSlot(OrnamentSpot.noteRight, <String>['holly_right']),
      OrnamentSlot(OrnamentSpot.solvedLeft, <String>['snow_left']),
      OrnamentSlot(OrnamentSpot.solvedRight, <String>['snow_right']),
    ],
  );

  /// Cream paper with paw prints, a warm brown ink, a ginger accent. The
  /// peeking cats (docs/Art.md 12.21, cut 2026-12-02): one over the bar,
  /// two over the hint note's corners (the tail stands in for the left one
  /// when it is missing). The solved card: the trail of paws on its top
  /// left walks towards the prints on its top right, a cat that walked
  /// over the card (chosen by looking at pictures, 2026-12-02: a trail
  /// along the top edge reads as one walk with the corner's prints and
  /// keeps to the top corners the owner ruled; under the card it would
  /// need room of its own between the card and the statements).
  static const ModeLook cat = ModeLook(
    name: 'cat',
    ink: Color(0xFF3A2214),
    accent: Color(0xFFEDAE6E),
    ground: Color(0xFFF1E4CC),
    slots: <OrnamentSlot>[
      OrnamentSlot(OrnamentSpot.barMiddle, <String>['peek_bar']),
      OrnamentSlot(OrnamentSpot.noteLeft, <String>['peek_left', 'tail_left']),
      OrnamentSlot(OrnamentSpot.noteRight, <String>['peek_right']),
      OrnamentSlot(OrnamentSpot.solvedLeft, <String>['paw_trail']),
      OrnamentSlot(OrnamentSpot.solvedRight, <String>['paws_corner']),
    ],
  );

  static const List<ModeLook> all = <ModeLook>[detective, cat, christmas];

  /// The look of the mode named [mode] (the engine's `Mode.name`); the
  /// detective's for any other.
  static ModeLook named(String mode) => switch (mode) {
    'cat' => cat,
    'christmas' => christmas,
    _ => detective,
  };

  /// The look in use where [context] is; the detective's when the theme
  /// has none (a test's bare theme).
  static ModeLook of(BuildContext context) =>
      Theme.of(context).extension<ModeLook>() ?? detective;

  bool get plain => name.isEmpty;

  /// The drawings that may fill [spot], in order of preference.
  List<String> namesAt(OrnamentSpot spot) => <String>[
    for (final s in slots)
      if (s.spot == spot) ...s.names,
  ];

  @override
  ModeLook copyWith({double? band}) => ModeLook(
    name: name,
    ink: ink,
    accent: accent,
    ground: ground,
    slots: slots,
    band: band ?? this.band,
  );

  /// No blend: pixel art is never half one mode and half another.
  @override
  ModeLook lerp(ModeLook? other, double t) =>
      other == null || t < 0.5 ? this : other;

  @override
  bool operator ==(Object other) =>
      other is ModeLook && other.name == name && other.band == band;

  @override
  int get hashCode => Object.hash(name, band);
}

/// [base] in [look]: the look carried as the theme's extension, and its
/// ink as the colour of text and of what Material draws on the paper (the
/// rows of the lists; their second lines a little paler). The app's theme
/// is made so for Christmas and the cats (`themeFor`); the detective's
/// theme is the one of before. A case told in another mode than the menu's
/// wraps itself in this (`CaseScreen`).
ThemeData withLook(ThemeData base, ModeLook look) => base.copyWith(
  extensions: <ThemeExtension<dynamic>>[look],
  colorScheme: base.colorScheme.copyWith(
    onSurface: look.ink,
    onSurfaceVariant: Color.lerp(look.ink, look.ground, 0.3),
  ),
  textTheme: base.textTheme.apply(bodyColor: look.ink, displayColor: look.ink),
);
