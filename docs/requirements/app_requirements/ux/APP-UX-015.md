# APP-UX-015 — Each Mode Has Its Own Look

**Tags:** UX, Look, Art, Modes
**Status:** 🟡 Built, not judged on a phone (written 2026-12-02)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
Christmas mode and cat mode each have a look of their own, laid over the one drawn kit of the screens (APP-UX-012); Detective mode keeps the kit as it is but for its colours (below, 2026-12-03 and 2026-12-04).

- **No hat in Detective: "Everywhere in Detective"** (owner, 2026-12-04, night: "we should ditch the hat+magnifying glass completely for the Detective mode"; asked where, chose "Everywhere in Detective"): the detective's bars have no band, no hat and glass and no stripe, on a case, on its list and on its door of the main page. Its top bar starts straight with the oxblood face under the phone's own bar, and the 32 pixels of the band go back to the screen. The Detective door's top is the plain bar with a thin brass rule (2 pixels of `StyleColours.brass`) along the foot of its title band, so that it does not look unfinished beside the roof and the snow (the agent's choice, 2026-12-04, by looking at the main page at 360x780). *Why:* the owner's words. (2026-12-03 to 12-04: the hat and glass on a band, plaid then striped; the rules about them below are kept as history.)
- **The unused detective art deleted** (owner's ruling, 2026-12-08, "Delete both", TODO 229 and 232): `assets/art/ui/top_detective.png` (the plaid) and `top_detective_mark.png` (the hat and glass) are removed from the art, with the code that laid them: `ModeLook.mark`, `ModeLook.stripe`, `ModeLook.markHeight`, `StyleColours.oxbloodStripe`, `markRect`, `Art.opaqueBox`, and the mark and stripe of `BarOrnaments`. *Why:* no screen had drawn either since 2026-12-04; dead art and code only cost reading and bundle size. The prompts and cut scripts in `tool/` keep their history.

- **The colours of each mode: "C Deep mode colour"** (owner, 2026-12-04, problem 64: "I don't like the style, the detective red is too bright, and the checkered pattern looks awful ... just want it to look better"; chosen the same day by multiple choice among three directions built for it, A "Wood & oxblood", B "Paper & ink", C "Deep mode colour", pictures `output/shots/design_1204/compare_*.png`, research `output/progress/design_2026-12-04.md`):
  - **Each mode's bars one deep, muted colour** (the top bar, the random-case bar under a list, a door's title band): Detective oxblood `#6B1A22`, Cats caramel-brown `#7A4A2A`, Christmas pine `#24503A`; the bars' wooden rim stays the drawn brown in every mode (one frame colour, one frame weight).
  - **One shared brass accent** `#C9A45C` on the selected tab and the buttons, in every mode, with the dark ink `#2B1D14` (`StyleColours` in `lib/theme/mode_look.dart`).
  - **The selected statement card's frame** (drawn bright red) is the mode's colour a step brighter, so the selection still reads against the brown frames: `#8E2A35`, `#B0673A`, `#2F6B4C`. Only the frame's red hue is moved (`recolourHue`); the card's cream and outline stay.
  - **No plaid**: the detective's band is the bar's own oxblood with a quiet stripe a step lighter (`#731F28`, four pixels on, four off), the hat and glass in its middle; `top_detective.png` is no longer laid. The cats' roof with its cat and the Christmas snow and lights stay.
  - *Why:* the owner disliked the bright carmine and the plaid. Cosy pixel-art screens look better with a few related, muted colours (one dominant neutral, one secondary, one sparing accent), fewer competing textures and one frame weight (the research); C keeps the per-mode colours the owner chose on 2026-12-03 and removes the loudness (carmine bars, blue buttons, red selection, plaid). A and B were deleted from the code once C was chosen.
  - **Made in code from the one drawn kit**, not new art: each panel (`panel_bar`, `panel_tab_selected`, `panel_button`, `panel_button_pressed`, and the frame of `panel_card_selected`) is recoloured when the art loads by mapping its shades onto the mode's colour so that every light and dark step of the drawing stays (its dark outline untouched; a pressed button stays darker than a raised one). A drawing `<name>_<mode>` of the kit, when one is ever made, still wins.
  - **Contrast**: the cream title text and icons on every bar, and the ink on every selected tab and button, keep at least 4.5:1 (measured 2026-12-04: cream on oxblood 10.1, on caramel-brown 6.4, on pine 7.9; ink on brass 6.9).
  - **Each door of the main page shows its own mode's colours** (APP-UX-017); the main page's own bar is the Detective's.
  - *Until 2026-12-04* (owner, 2026-12-03, problem 63): Detective "Carmine bars, brown frames" (carmine `#960018` bars and selected tab, the plaid band, the blue buttons); Cats "Caramel and peach" (face `#935A33`, rim `#B8794A`, peach tab `#F7C59F`, apricot buttons `#EFA56B`); Christmas "Pine green and berry red" (pine `#1F5A3A`, gold rim `#C9A227`, berry `#A3203A`).
- **The detective's hat and glass stand taller than the band** (owner, 2026-12-04, problem 64: "the detective hat is still too small"): the drawn part of `top_detective_mark.png` (its opaque box) is laid at one and a half times the band's height (`ModeLook.markHeight`), its foot on the band's foot and its middle on the band's middle, so that it rises above the band's top edge (into the phone's own bar on a screen, over the door's top edge on the main page), as the cat does; on the top bar and on the door alike. *Why:* at nine tenths of the band (the ruling of 2026-12-03, "about as tall as the band") it still read tiny on the phone. (2026-12-03 to 12-04: nine tenths of the band, centred in it; before 2026-12-03 the whole file was fitted to the band, the hat at about 14 of the band's 32 pixels.)
- **The cat sits on the roof** (owner, 2026-12-04, problem 64: "the cat is still not on the roof, rather on the base of the roof"): when the cats' top strip (the roof tiles) is drawn, the peeking cat peeks over the roof's TOP edge, the ridge: its drawing's foot lies just under the top of the band (`ModeLook.ridge` of the band's height, behind the ridge tiles, which are drawn over it) and it rises above the band, `ModeLook.peekHeight` of the band tall. Without the roof it stays at the band's foot, on the wood, as before. *Why:* at the band's foot it hid behind the lowest row of tiles and read as sitting under the roof. (Until 2026-12-04 it lay at the band's foot, a quarter of its pixels' size, about 16 pixels tall.)
- **Room above the band**: what rises above the band (the hat, the cat) may take up to `ModeLook.rise` pixels over it: on a screen it lies over the phone's own bar, on a door over the door's frame and the gap above it. It still takes no touch and covers no text or button.

- **Christmas**: snowy pale-blue paper; snow, fairy lights and a holly sprig on a band of the wooden top bar; holly on the top corners of the hint note, snow with icicles on the top corners of the solved card; a winter-blue ink; an icy accent (the number discs of the lists).
- **Cats**: cream paper with faint paw prints; a ginger accent; a warm brown ink; a peeking cat on a band of the bar and one over each top corner of the hint note (the ginger tail stands in for the left one if its drawing is missing); on the solved card, the trail of paws to the right of the "Case solved" stamp and the paw prints under the card's button, both inside the card (owner, 2026-12-03, problem 63: "Yes, the paw prints": "the top-left paw prints sit to the right of the 'Case solved' stamp; the top-right ones sit below the button (after 'Next case')"; `ModeLook.solvedInCard`). *Why:* on the card's two top corners they crowded its top edge; in the card they lie in room it already has (beside the stamp) or a line of its own under the button. The card then leaves no room at its top for ornaments. (The peeking cats and the trail were cut on 2026-12-02; before that the bar had no band and the tail held the note's left corner.)
- **Where**: ornaments go on the top bar (a band of the same wood above the title, under the phone's own bar) and on the top corners of the hint note (and of the notices on its panel) and of the solved card (in Cats, inside the solved card, above). They **never cover the grid, a line of text or a button**, take **no touch**, say nothing to a screen reader and **do not move**.
- **The corner ornaments sit exactly on the panel's corners** (owner, 2026-12-03,
  problems 48 and 53: "The corner ornaments of the message panels (snow, holly) sit
  slightly above the panel: align them to the panel's corners"). The top edge of the
  drawing (its first opaque row) lies on the top edge of the drawn panel and its outer
  side on the panel's side, on the hint note, every notice and the solved card, in every
  mode; the card no longer leaves room above itself for them. *Why:* they rose 14
  pixels above the card (the decision of 2026-12-02) and read as floating. (The note's
  holly since 2026-12-07 starts 1.5 pixels lower, inside the outline: below.)
- **The peeking cats stand their chin on the card's edge** (owner, 2026-12-05, problem 97:
  "Corner kitties are a bit lower than they should be"): the two cats over the corners of
  the hint note and every notice (`peek_left`, `peek_right`) rise by 0.62 of their 30
  pixels (`ModeLook.cornerLift`; 0.69 until 2026-12-07, see below), so that their heads are above the card and their paws
  hang over its top edge, as a cat peeking over a wall; their outer side stays on the
  panel's side. The card leaves that much room above itself (about 19 pixels; 21 until 2026-12-07), so that a kitty
  never covers the grid over the card (seen covering it at 360 wide before the room was
  left); the room inside the card's top stays as for the holly, as the paws hang into it
  beside the close button. 0.69, the value of 2026-12-05, is where their heads end in their drawings (measured on the rows of
  opaque pixels; the drawings have no empty margin). The tail and the holly hang from
  the corner as above. *Why:* the drawings are of cats peeking over an edge; hung from
  it, the whole cat lay inside the card, under its edge. Until that day they hung like
  the holly.
- **The note's ornaments a little lower** (owner, 2026-12-07, problem 113,
  `input/problem113a-c`: the holly and the kitties of the hint note "appear slightly up",
  while the solved card's snow is "correctly placed"; asked how far, "Please use different
  values for these vertical alignments. Please check them and pick the best one"). Drawn at
  0, 1, 2, 3, 4 and 6 pixels lower and compared with the snow (`output/p113/compare_drop.png`,
  `output/p113/zoom_left_0_1_2_3_4.png`; the choice beside the old in `output/p113/final.png`,
  made by `test/screens/p113_shots_test.dart`): the kitties rise by **0.62** of their 30
  pixels (about 2 pixels lower than 0.69; `ModeLook.cornerLift`), so that the muzzle rests on
  the edge and the paws hang over it; the holly starts **1.5 pixels** below the panel's top
  edge (`ModeLook.cornerDrop`), so that the panel's outline shows above its leaves. *Why:*
  at 0.69 a strip of card showed under the kitties' chins and they read as hovering; at 0
  the holly's top leaves lay over the outline and read as raised above the card, where the
  snow rests on its card. Not further: from 2 pixels the note's own red pin shows above the
  left berries, from 4 its folded corner above the right sprig, and a kitty lower than 2
  sinks its face into the card. The snow and the tail are unchanged.
- **The snow on the Christmas solved card lies on its corners** (owner, 2026-12-05,
  problem 100: "the snow decorations appear lower than they should be, we should move
  them slightly up on the corners of the case closed / next case window"): `snow_left`
  and `snow_right` rise by 0.3 of their 30 pixels (`ModeLook.cornerLift`), so that the
  mound of snow rests on the card's corner and only the icicles hang into the card (the
  mound is the top 45 of the drawing's 128 rows, measured that day). *Why:* hung from
  the edge, the whole mound lay inside the card and read as sunk; until that day it hung
  like the holly.
- **The tops of the bars** (owner, 2026-12-03, problems 55 and 56: "Snow; roof tiles +
  cat; hat + glass"). Christmas: white snow above the garland, not brown wood: the
  phone's own bar and the band down to the garland's wire are snow, and the phone's
  icons there turn dark. Cats: a strip of roof tiles with a cat peeking. Detective: a
  band with a detective hat and a magnifying glass. Each top is a strip whose ends meet,
  `assets/art/ui/top_christmas_snow.png`, `top_cat.png`, `top_detective.png` (prompts by
  the art agent, `tool/sprite_prompts_round8.py`, 2026-12-03), repeated whole along the
  band at its height, a little wider or narrower so that the copies meet its ends; the
  cats' peeking cat stays laid over the roof; the detective's hat and glass are a piece
  of their own, `top_detective_mark.png`, laid in the middle of the band. Until a drawing
  exists: Christmas draws its snow from the snow of `snow_cap` (stretched where it is
  plain white); the cats keep the peeking cat on wood; Detective keeps the plain bar (no
  band). The same tops are on the doors of the main page (APP-UX-017), where there is no
  phone bar: the snow there covers the band's top. *Since 2026-12-04* the detective's top strip (the plaid, `top_detective.png`) is not laid: its band is the striped oxblood of "C Deep mode colour" (above), there once the hat and glass are drawn. *Since 2026-12-04, night,* the detective has no band at all, and since 2026-12-08 neither drawing exists (above).
- **On the case screen, the place's strip instead of the mode's top** (owner, 2026-12-04: "in cat mode, christmas mode and detective mode we should have a separate decoration at the top of the screen depending on which setting we are in, e.g. boat, jungle, school etc... The idea is to improve visual variety"; ruled "Case screen only, per place"; APP-UX-022, docs/Art.md 12.41, 12.43b): when the case's place has a strip, the case bar's band is as tall as the strip and holds it alone, over the whole width (no snow, roof, cat or garland of the mode there, and the phone's own bar over it keeps light icons); the case lists and the doors keep the mode's top. A place without a strip keeps the mode's top on the case screen too. *Why:* every case of a mode wore the same bar; a strip per place says where the case is at a glance.
- **Not in landscape** (owner, 2026-12-07; APP-UX-033): the bar stands on the left with no band, so neither the mode's top nor a place's strip is drawn; the doors of the main page keep theirs.
- **What never changes with the mode**: the grid's border and crosses (`boardInk`), the fonts (APP-UX-009), the words, the board's art (already per mode).
- **No ornament shows a thing a case is about** (a Christmas lost thing; a mouse, kitten, fish or ball of wool).
- **A missing file is no ornament**: a drawing absent, or present but not listed in its mode's `ornaments.json` (a rejected one), leaves its place empty and the card as before; the bar's band is there only when a bar ornament is drawn.
- Text keeps a contrast of 4.5:1 on the paper, the cards, the accent and the plain ground of every mode.
- A drawing of the kit may be given per mode as `<name>_<mode>` (`panel_bar_christmas`, `paper_cat`); the game then takes it instead of `<name>`, with no code.

## Why
Owner, 2026-12-01: "update the theme for Christmas mode and for cat mode. We should change the background / border colours and add some kind of ornaments." The investigation (`output/progress/theme_investigation_2026-12-01.md`) offered three ways; the owner chose (c), colour tokens plus ornament sprites on the present kit, and answered the looks, the places (Q5), stillness (Q7), no yarn (Q6), Detective unchanged (Q8) and the grid unchanged (Q9) the same night. 2026-12-02: "Start now": Christmas complete, cats with what exists, the peeking cats slotted in automatically when they arrive.

The agent's decisions (2026-12-02, by looking at pictures at phone size): the bar's ornaments lie on a band of 32 pixels of the same wood above the title rather than over it, because the bar is full of buttons and its top is the phone's own bar; the corner ornaments are 30 pixels tall (they rose 14 above their card into room left for them until the owner's ruling of 2026-12-03, above; they now hang from the corners, inside the card's border band and its padding, clear of the first line and the close button); the bar's lights are repeated whole, not stretched, because stretched bulbs smear; the holly sprig sits on the band's left end (its prompt: "beside the title"). The cats' trail of paws (cut 2026-12-02) is drawn whole at the corners' 30 pixels, beside the stamp centred in the room left of the row (shrunk if a narrow phone leaves less), and the prints at the right end of their own row under the button (the agent's reading of the owner's words, 2026-12-03, checked in pictures at 360 and 411 wide).

## Acceptance Criteria
- [x] The app takes the look of the mode chosen and changes it with the mode; Detective's theme is the one of before (`test/widgets/mode_look_test.dart`)
- [x] At 360x780 and 411x914, in every mode, on the case list, a case, the hint note and the solved card, no ornament covers the grid, text or a button, leaves the screen or takes a touch (`test/screens/mode_look_screens_test.dart`)
- [x] A missing or unlisted ornament leaves its place empty; a peeking cat takes its place when drawn and listed (`test/widgets/mode_look_test.dart`)
- [x] No ornament is named after a find; every place of the cats and of Christmas is filled by its first choice from the art as cut (`test/widgets/mode_look_test.dart`)
- [x] Contrast of 4.5:1 for the ink and the text on the paper, a card, the accent and the ground of every mode
- [x] Seen in pictures at phone size (`output/shots/themes/`, written by the screens test with RUBY_SHOTS)
- [x] The corner ornaments' first opaque row lies on the panel's top edge and their outer side on its side, on the hint note, a notice and the solved card, in every mode (`test/widgets/mode_look_test.dart`, 2026-12-03); the peeking cats 0.69 of their height higher (2026-12-05, `test/widgets/mode_look_test.dart`; pictures `output/round_1205c/`); the snow of the Christmas solved card 0.3 of its height higher (2026-12-05, problem 100, `test/widgets/mode_look_test.dart`); since 2026-12-07 (problem 113) the kitties 0.62 of their height higher and the holly 1.5 pixels lower, chosen from pictures (`output/p113/compare_drop.png`, `final.png`; `test/widgets/mode_look_test.dart`)
- [x] Christmas: snow, not wood, above the garland, the phone's icons dark over it; a top strip, when present, is repeated along the band with the cats' peeking cat over it and the detective's hat and glass in its middle; Detective gets a band only with its drawing (`test/widgets/mode_look_test.dart`, 2026-12-03); since 2026-12-04 only with its hat and glass, striped, no plaid
- [x] Cats: the trail beside the stamp, the prints under the button, in the card, the card adding no room at its top; the other modes keep their corners (`test/widgets/mode_look_test.dart`, 2026-12-03)
- [x] Each mode's bar, selected tab, buttons and selected card's frame are recoloured from the drawn kit as ruled above ("C Deep mode colour", 2026-12-04; the 2026-12-03 colours before), keeping the drawing's light and dark steps, a pressed button darker than a raised one; the text on them keeps 4.5:1 (`test/widgets/mode_colours_test.dart`, 2026-12-03)
- [x] The hat and glass are drawn at nine tenths of the band's height, on the bar and on a door (`test/widgets/mode_colours_test.dart`, 2026-12-03); since 2026-12-04 at one and a half times the band, standing on its foot and rising over its top (`test/widgets/mode_colours_test.dart`); that test removed with the hat on 2026-12-08
- [x] With the roof drawn, the cat's foot lies at the roof's ridge and the cat rises above the band's top edge; without it, at the band's foot (`test/widgets/mode_look_test.dart`, 2026-12-04)
- [x] Seen in pictures of the main page and a case in each mode at 360x780 (`output/shots/design_1204/live/`, 2026-12-04)
- [x] "C Deep mode colour" seen on the main page, a list and a case in each mode at 360x780, the detective's band striped with no plaid (`test/screens/design_shots_test.dart`, `output/shots/design_1204/final/`, 2026-12-04)
- [x] Seen in pictures of the main page, a case list and a case in each mode at 360x780 (`output/shots/modecolour_1203/`, 2026-12-03)
- [x] No band, hat, glass or stripe in Detective, on a case, its list or its door; the door's brass rule (`test/screens/motion_test.dart`, `test/widgets/mode_look_test.dart`, 2026-12-04)
- [x] On the case screen, the place's strip in place of the mode's top when the place has one; the mode's top when not (`test/screens/place_tops_test.dart`, 2026-12-04)
- [ ] The three top drawings made (art agent's prompts) and seen on a phone
- [ ] Judged on a phone by the owner (docs/testing/ManualTestPlan.md MT-36)

## Implementation
The colours (2026-12-03, "C Deep mode colour" 2026-12-04): `StyleColours`, `ModeLook.bar`, `barRim`, `tabOn`, `tabOnInk`, `button`, `buttonInk`, `selected`, `tints` and `frames`; `recolour`, `recolourHue`, `contrast` in `lib/theme/recolour.dart`; the recoloured panels made in `Art.load` and taken by `Art.panelOf`; the selected tab's word and the button's word in `PixelTabBar` and `PixelButton`.
`ModeLook` (a `ThemeExtension`) and `withLook` in `lib/theme/mode_look.dart`; `lookFor`, `ornamentAt`, `ornamentNameAt`, `BarOrnaments`, `CornerOrnaments` (with `ModeLook.cornerLift`, the share of a corner ornament that stands above its card, 2026-12-05) and the mode-aware `PixelAppBar`, `NineSlice`, `PaperBackground`, `UiIcon`, `PixelButton`, `PixelTabBar` in `lib/widgets/ui_art.dart`; `Art.ornament`, `Art.paperOf`, `Art.panelOf`, `Art.uiOf`, `readOrnaments` in `lib/widgets/art.dart`; `themeFor(look)` in `lib/screens/app_theme.dart` and the app listening to the mode and the art in `lib/main.dart`; each door of the main page and each mode's list in its own look (`HomeScreen`, `ModeListScreen`, APP-UX-017); the corners in `lib/screens/case_screen.dart` (`_hintBar`, `_messageCard`, `_solvedCard`; a case told in another mode than the menu's wraps itself in its own look).

## Related Tests
`test/widgets/mode_look_test.dart`; `test/widgets/mode_colours_test.dart` (the colours, 2026-12-03, and the hat until 2026-12-08; "C Deep mode colour", 2026-12-04); `test/screens/design_shots_test.dart` (2026-12-04); `test/screens/mode_look_screens_test.dart` (and its pictures).

## Related Requirements
- [APP-UX-012](APP-UX-012.md) — The Screens Drawn in the Game's Own Pixel Art
- [APP-UX-009](APP-UX-009.md) — Fixed Fonts, One Face per Job

## Related Docs
- [features/Modes.md](../../../features/Modes.md)
- [features/Screens.md](../../../features/Screens.md)
- [Art.md](../../../Art.md) 12.16, 12.19
