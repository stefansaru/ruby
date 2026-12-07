/// The look of each mode (APP-UX-015; owner, 2026-12-01 and 2026-12-02):
/// the colours that change with the mode and where its ornaments go.
///
/// Approach (c) of output/progress/theme_investigation_2026-12-01.md, the
/// owner's choice: colour tokens plus a few ornament sprites laid OVER the
/// one drawn kit of APP-UX-012, never a second kit. Christmas: snowy
/// pale-blue paper, holly and snow on the wooden top bar, fairy lights.
/// Cats: cream paper with faint paw prints, a ginger accent, cats peeking
/// over the bar and the hint note, paws across the solved card. Detective:
/// the kit, its bars oxblood, no ornament (no hat since 2026-12-04).
///
/// What never changes with the mode (owner, 2026-12-01): the grid's border
/// and crosses (`boardInk`, they stay dark for reading), the fonts
/// (APP-UX-009), the words. Ornaments go on the top bar and the top
/// corners of the hint note and of the solved card only: never over the
/// grid, a statement or a button; they take no touches and do not move.
///
/// The colours of the bars, the selected tab, the buttons and the selected
/// card's frame: "C Deep mode colour" (owner, 2026-12-04, problem 64;
/// [StyleColours]), after "Carmine / Caramel and peach / Pine green and
/// berry red" of 2026-12-03. The drawn panels are
/// recoloured from the one kit when the art loads (`ModeLook.tints`;
/// `lib/theme/recolour.dart`), never drawn again.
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

/// The colours of "C Deep mode colour" (owner, 2026-12-04, problem 64: "I
/// don't like the style, the detective red is too bright, and the checkered
/// pattern looks awful ... just want it to look better"; chosen from three
/// directions, output/progress/design_2026-12-04.md): each mode's bars one
/// deep, muted colour, one shared brass on the selected tab and the buttons
/// with the dark ink, the selected card's frame the mode's colour a step
/// brighter. Contrast: cream on oxblood 10.1, on caramel 6.4, on pine 7.9;
/// ink on brass 6.9.
abstract final class StyleColours {
  static const Color ink = Color(0xFF2B1D14);
  static const Color brass = Color(0xFFC9A45C);

  static const Color oxblood = Color(0xFF6B1A22);
  static const Color oxbloodStripe = Color(0xFF731F28);
  static const Color oxbloodSelected = Color(0xFF8E2A35);
  static const Color caramel = Color(0xFF7A4A2A);
  static const Color caramelSelected = Color(0xFFB0673A);
  static const Color pine = Color(0xFF24503A);
  static const Color pineSelected = Color(0xFF2F6B4C);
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
    this.top,
    this.mark,
    this.topHides = const <OrnamentSpot>[],
    this.snow = false,
    this.solvedInCard = false,
    this.bar,
    this.barRim,
    this.tabOn,
    this.tabOnInk = cream,
    this.button,
    this.buttonInk = cream,
    this.stripe,
    this.selected,
  });

  /// The cream of the words on the bars (`UiArt.cream`).
  static const Color cream = Color(0xFFF8EDD5);

  /// The face of the bars (the top bar, the bar under a list, a door's
  /// title band), or null for the brown of the drawing.
  final Color? bar;

  /// The bars' rim, the frame round their face: null keeps the drawn
  /// brown wood (the detective's "brown frames").
  final Color? barRim;

  /// The face of the selected tab, or null for the drawing's cream; and
  /// the colour of its word.
  final Color? tabOn;
  final Color tabOnInk;

  /// The face of the buttons, or null for the drawing's blue; and the
  /// colour of their words.
  final Color? button;
  final Color buttonInk;

  /// The panels of the kit this look recolours, by their name: the face
  /// colour and the rim's (null: the rim as drawn).
  Map<String, ({Color face, Color? rim})> get tints =>
      <String, ({Color face, Color? rim})>{
        if (bar case final Color c) 'panel_bar': (face: c, rim: barRim),
        if (tabOn case final Color c)
          'panel_tab_selected': (face: c, rim: null),
        if (button case final Color c) ...<String, ({Color face, Color? rim})>{
          'panel_button': (face: c, rim: null),
          'panel_button_pressed': (face: c, rim: null),
        },
      };

  /// The hat and glass of the detective are laid this share of the band's
  /// height, their drawn part (the opaque box of the file) and not the
  /// file, standing on the band's foot and rising over its top (owner,
  /// 2026-12-04, problem 64: "the detective hat is still too small"; 0.9,
  /// centred in the band, from 2026-12-03: "Detective hat too small").
  static const double markHeight = 1.5;

  /// The cat on the roof (owner, 2026-12-04, problem 64: "the cat is still
  /// not on the roof, rather on the base of the roof"): with the roof
  /// drawn, the peeking cat's foot lies this share of the band below its
  /// top, behind the ridge tiles, and the cat is [peekHeight] of the band
  /// tall, rising over the band. Measured on `top_cat.png` (2026-12-04):
  /// its ridge, the row of capping tiles, is the top eighth of the strip.
  static const double ridge = 0.12;
  static const double peekHeight = 0.7;

  /// How far over the band's top what rises from it (the hat, the cat)
  /// may be drawn: over the phone's own bar, or the door's frame.
  static const double rise = 24;

  /// A band without a drawn top strip (the detective's, since the plaid
  /// went: owner, 2026-12-04, problem 64, "the checkered pattern looks
  /// awful"; "C Deep mode colour") is the bar's own face with a quiet
  /// stripe of this colour across it, a step lighter than the face; null
  /// for no such band.
  final Color? stripe;

  /// The frame of the selected statement card, or null for the drawing's
  /// bright red ("C Deep mode colour", 2026-12-04: the mode's colour a step
  /// brighter than its bars, so the selection still reads).
  final Color? selected;

  /// The panels of the kit whose coloured frame (not their face) this look
  /// recolours, by their name.
  Map<String, Color> get frames => <String, Color>{
    if (selected case final Color c) 'panel_card_selected': c,
  };

  /// The solved card's two ornaments lie in the card instead of on its
  /// top corners: the left one beside the "Case solved" stamp, the right
  /// one under the card's button (owner, 2026-12-03, problem 63, for the
  /// cats' paw prints: "the top-left paw prints sit to the right of the
  /// 'Case solved' stamp; the top-right ones sit below the button"). The
  /// card then adds no room at its top for them.
  final bool solvedInCard;

  /// The drawing of the top of the bar (owner, 2026-12-03, problems 55
  /// and 56: "Snow; roof tiles + cat; hat + glass"), by its name under
  /// `assets/art/ui/`: a strip whose ends meet (tool/sprite_prompts_round8.py),
  /// repeated whole along the band at its height. While it is not drawn
  /// the band is as it was (and the detective has none).
  final String? top;

  /// A piece laid in the middle of the top, once both are drawn: the
  /// detective's hat and magnifying glass. (The cats' peeking cat is the
  /// bar ornament it always was, laid over the roof.)
  final String? mark;

  /// The bar ornaments the top takes the place of: Christmas's strip of
  /// snow, which the snow replaces.
  final List<OrnamentSpot> topHides;

  /// Christmas: the top is snow, white above the garland, over the
  /// phone's own bar too (whose icons then turn dark); without its drawing
  /// it is made of the snow of the bar's strip, which it replaces.
  final bool snow;

  /// How far down the band the snow comes, as a share of the band: to just
  /// under the garland's wire, so no wood shows above the garland (chosen
  /// by looking at pictures, 2026-12-03).
  static const double snowDepth = 0.4;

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

  /// How tall a corner ornament is drawn, its top on the top edge of its
  /// card's panel (owner, 2026-12-03: aligned to the panel's corners), and
  /// the room added at the top of the card's content while one is drawn,
  /// so that it never covers the card's first line or its close button.
  /// (Until 2026-12-03 the ornament rose this far above the card instead.)
  static const double cornerSize = 30;
  static const double cornerRise = 14;

  /// How much of a corner ornament stands above its card's top edge, as a
  /// share of [cornerSize], by the ornament's name; 0 for the others (a
  /// holly sprig, a tail, which hang into their corner). The cats that peek
  /// over a card have their chin on its edge and their paws over it: their
  /// heads end at 0.69 of their drawings (measured on the rows of opaque
  /// pixels, 2026-12-05). Owner, 2026-12-05, problem 97: "Corner kitties
  /// are a bit lower than they should be"; until then their heads' tops
  /// were on the edge and the whole kitty hung into the card. The snow of
  /// the Christmas solved card lies on its edge the same way: its mound is
  /// rows 0 to about 45 of 128 (measured 2026-12-05), so 0.3 of it stands
  /// above the edge and the icicles hang into the card. Owner, 2026-12-05,
  /// problem 100: "the snow decorations appear lower than they should be";
  /// until then the whole mound lay inside the card.
  ///
  /// The kitties since 2026-12-07 (owner, problem 113, `input/problem113b`:
  /// the note's ornaments "appear slightly up", while the solved card's
  /// snow is "correctly placed"; asked how far, "Please use different
  /// values for these vertical alignments. Please check them and pick the
  /// best one"): 0.62, about 2 pixels lower than 0.69, chosen from
  /// pictures at 0, 1, 2, 3, 4 and 6 pixels lower
  /// (`output/p113/compare_drop.png`, `zoom_left_0_1_2_3_4.png`): at 2 the
  /// muzzle rests on the edge and the paws hang over it, as the snow's
  /// mound rests on the solved card's edge; at 0.69 a gap of card showed
  /// under the chin, lower than 2 the face sinks into the card.
  static const Map<String?, double> cornerLift = <String?, double>{
    'peek_left': 0.62,
    'peek_right': 0.62,
    'snow_left': 0.3,
    'snow_right': 0.3,
  };

  /// How far below its card's top edge a corner ornament that hangs into
  /// its corner starts, in logical pixels, by the ornament's name; 0 for
  /// the others. Christmas's holly on the note: 1.5, since 2026-12-07
  /// (owner, problem 113, `input/problem113a`: "appear slightly up"; the
  /// values of [cornerLift] give the question). Chosen from pictures at 0,
  /// 1, 2, 3, 4 and 6 pixels (`output/p113/compare_drop.png`,
  /// `zoom_left_0_1_2_3_4.png`, `final.png`): at 0 the top leaves lay over
  /// the panel's outline and read as raised above the card; from 1 the
  /// outline shows above the leaves and the sprig sits in the corner, as
  /// the snow sits on the solved card's; from 2 the note's own red pin
  /// begins to show above the berries at the left, and at 4 and more the
  /// note's folded corner shows above the right sprig.
  static const Map<String?, double> cornerDrop = <String?, double>{
    'holly_left': 1.5,
    'holly_right': 1.5,
  };

  static const ModeLook detective = ModeLook(
    name: '',
    ink: Color(0xFF2B1D14),
    accent: Color(0xFFD7B98D),
    ground: Color(0xFFF2E6CF),
    // No hat and glass, no band, no stripe: "Everywhere in Detective"
    // (owner, 2026-12-04, night: "we should ditch the hat+magnifying glass
    // completely for the Detective mode"; APP-UX-015). Its bars start
    // straight with the oxblood. (The hat on a striped band from 2026-12-03
    // to 12-04: `mark: 'top_detective_mark'`, `stripe: oxbloodStripe`.)
    // "C Deep mode colour" (owner, 2026-12-04): oxblood bars, brass tabs
    // and buttons with the dark ink. (Carmine #960018 from 2026-12-03.)
    bar: StyleColours.oxblood,
    tabOn: StyleColours.brass,
    tabOnInk: StyleColours.ink,
    button: StyleColours.brass,
    buttonInk: StyleColours.ink,
    selected: StyleColours.oxbloodSelected,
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
    top: 'top_christmas_snow',
    topHides: <OrnamentSpot>[OrnamentSpot.barStrip],
    snow: true,
    // "C Deep mode colour" (owner, 2026-12-04): deep pine bars in the
    // brown frames, brass tabs and buttons. ("Pine green and berry red"
    // with gold rims from 2026-12-03.)
    bar: StyleColours.pine,
    tabOn: StyleColours.brass,
    tabOnInk: StyleColours.ink,
    button: StyleColours.brass,
    buttonInk: StyleColours.ink,
    selected: StyleColours.pineSelected,
  );

  /// Cream paper with paw prints, a warm brown ink, a ginger accent. The
  /// peeking cats (docs/Art.md 12.21, cut 2026-12-02): one over the bar,
  /// two over the hint note's corners (the tail stands in for the left one
  /// when it is missing). The solved card: the trail of paws beside the
  /// "Case solved" stamp, the corner's prints under the button, in the
  /// card (owner, 2026-12-03, problem 63; [solvedInCard]). Until
  /// 2026-12-03 they lay along the card's top edge, on its two corners.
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
    top: 'top_cat',
    solvedInCard: true,
    // "C Deep mode colour" (owner, 2026-12-04): deep caramel-brown bars
    // in the brown frames, brass tabs and buttons. ("Caramel and peach"
    // from 2026-12-03.)
    bar: StyleColours.caramel,
    tabOn: StyleColours.brass,
    tabOnInk: StyleColours.ink,
    button: StyleColours.brass,
    buttonInk: StyleColours.ink,
    selected: StyleColours.caramelSelected,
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
    top: top,
    mark: mark,
    topHides: topHides,
    snow: snow,
    solvedInCard: solvedInCard,
    bar: bar,
    barRim: barRim,
    tabOn: tabOn,
    tabOnInk: tabOnInk,
    button: button,
    buttonInk: buttonInk,
    stripe: stripe,
    selected: selected,
  );

  /// No blend: pixel art is never half one mode and half another.
  @override
  ModeLook lerp(ModeLook? other, double t) =>
      other == null || t < 0.5 ? this : other;

  @override
  bool operator ==(Object other) =>
      other is ModeLook &&
      other.name == name &&
      other.band == band &&
      other.bar == bar;

  @override
  int get hashCode => Object.hash(name, band, bar);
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
