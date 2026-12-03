# APP-UX-015 — Each Mode Has Its Own Look

**Tags:** UX, Look, Art, Modes
**Status:** 🟡 Built, not judged on a phone (written 2026-12-02)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
Christmas mode and cat mode each have a look of their own, laid over the one drawn kit of the screens (APP-UX-012); Detective mode keeps the kit as it is but for the colours of its bars and selected tab (below, 2026-12-03).

- **The colours of each mode** (owner, 2026-12-03, problem 63: "The design colors should be adapted a bit to each mode"; rulings of the same night, multiple choice):
  - **Detective, "Carmine bars, brown frames"**: the face of the top bar, of the bar under a list (the random-case bar), of a door's title band and of the selected tab is carmine `#960018`; the bar's wooden rim, the unselected tabs, the cards' frames, the plaid band and the buttons keep their brown, gold and blue.
  - **Cats, "Caramel and peach"**: the bars caramel, their face `#935A33` and their rim `#B8794A` (the owner's "about #B8794A"); the selected tab peach `#F7C59F` and the buttons apricot `#EFA56B`, both with the cats' dark ink; the cream paper with paw prints kept.
  - **Christmas, "Pine green and berry red"**: the bars deep pine `#1F5A3A` with a gold rim `#C9A227`; the buttons and the selected tab berry red `#A3203A`; the pale snowy-blue paper kept.
  - **Made in code from the one drawn kit**, not new art: each panel (`panel_bar`, `panel_tab_selected`, `panel_button`, `panel_button_pressed`) is recoloured when the art loads by mapping its shades onto the mode's colour so that every light and dark step of the drawing stays (its dark outline untouched; a pressed button stays darker than a raised one). A drawing `<name>_<mode>` of the kit, when one is ever made, still wins.
  - **Contrast**: the cream title text and icons on every bar, and the text on every selected tab and button, keep at least 4.5:1 (measured 2026-12-03: cream on carmine 7.8, on the cats' caramel face 4.8, on pine 7.0, on berry red 6.4; the cats' dark ink on peach 9.5 and on apricot 7.2). *Why the cats' bar face is darker than the owner's #B8794A:* cream on #B8794A is only 3.1:1; the owner's caramel is kept on the rim.
  - **Each door of the main page shows its own mode's colours** (APP-UX-017); the main page's own bar is the Detective's.
- **The detective's hat and glass are as tall as the band** (owner, 2026-12-03, problem 63: "Detective hat too small"; ruling: "about as tall as the band, as the cat peeking over the roof tiles is"), on the top bar and on the door alike: the drawn part of `top_detective_mark.png` (its opaque box, which fills less than half the file's height) is laid at nine tenths of the band's height, centred in it. *Why:* the whole file was fitted to the band, so the hat showed at about 14 of the band's 32 pixels.

- **Christmas**: snowy pale-blue paper; snow, fairy lights and a holly sprig on a band of the wooden top bar; holly on the top corners of the hint note, snow with icicles on the top corners of the solved card; a winter-blue ink; an icy accent (the number discs of the lists).
- **Cats**: cream paper with faint paw prints; a ginger accent; a warm brown ink; a peeking cat on a band of the bar and one over each top corner of the hint note (the ginger tail stands in for the left one if its drawing is missing); on the solved card, the trail of paws to the right of the "Case solved" stamp and the paw prints under the card's button, both inside the card (owner, 2026-12-03, problem 63: "Yes, the paw prints": "the top-left paw prints sit to the right of the 'Case solved' stamp; the top-right ones sit below the button (after 'Next case')"; `ModeLook.solvedInCard`). *Why:* on the card's two top corners they crowded its top edge; in the card they lie in room it already has (beside the stamp) or a line of its own under the button. The card then leaves no room at its top for ornaments. (The peeking cats and the trail were cut on 2026-12-02; before that the bar had no band and the tail held the note's left corner.)
- **Where**: ornaments go on the top bar (a band of the same wood above the title, under the phone's own bar) and on the top corners of the hint note (and of the notices on its panel) and of the solved card (in Cats, inside the solved card, above). They **never cover the grid, a line of text or a button**, take **no touch**, say nothing to a screen reader and **do not move**.
- **The corner ornaments sit exactly on the panel's corners** (owner, 2026-12-03,
  problems 48 and 53: "The corner ornaments of the message panels (snow, holly) sit
  slightly above the panel: align them to the panel's corners"). The top edge of the
  drawing (its first opaque row) lies on the top edge of the drawn panel and its outer
  side on the panel's side, on the hint note, every notice and the solved card, in every
  mode; the card no longer leaves room above itself for them. *Why:* they rose 14
  pixels above the card (the decision of 2026-12-02) and read as floating.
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
  phone bar: the snow there covers the band's top.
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
- [x] The corner ornaments' first opaque row lies on the panel's top edge and their outer side on its side, on the hint note, a notice and the solved card, in every mode (`test/widgets/mode_look_test.dart`, 2026-12-03)
- [x] Christmas: snow, not wood, above the garland, the phone's icons dark over it; a top strip, when present, is repeated along the band with the cats' peeking cat over it and the detective's hat and glass in its middle; Detective gets a band only with its drawing (`test/widgets/mode_look_test.dart`, 2026-12-03)
- [x] Cats: the trail beside the stamp, the prints under the button, in the card, the card adding no room at its top; the other modes keep their corners (`test/widgets/mode_look_test.dart`, 2026-12-03)
- [x] Each mode's bar, selected tab and buttons are recoloured from the drawn kit as ruled above, keeping the drawing's light and dark steps, a pressed button darker than a raised one; the text on them keeps 4.5:1 (`test/widgets/mode_colours_test.dart`, 2026-12-03)
- [x] The hat and glass are drawn at nine tenths of the band's height, on the bar and on a door (`test/widgets/mode_colours_test.dart`, 2026-12-03)
- [x] Seen in pictures of the main page, a case list and a case in each mode at 360x780 (`output/shots/modecolour_1203/`, 2026-12-03)
- [ ] The three top drawings made (art agent's prompts) and seen on a phone
- [ ] Judged on a phone by the owner (docs/testing/ManualTestPlan.md MT-36)

## Implementation
The colours (2026-12-03): `ModeLook.bar`, `barRim`, `tabOn`, `tabOnInk`, `button`, `buttonInk` and `tints`; `recolour`, `contrast` in `lib/theme/recolour.dart`; the recoloured panels made in `Art.load` and taken by `Art.panelOf`; the hat's drawn box `Art.opaqueBox` and `markRect` (`lib/widgets/ui_art.dart`); the selected tab's word and the button's word in `PixelTabBar` and `PixelButton`.
`ModeLook` (a `ThemeExtension`) and `withLook` in `lib/theme/mode_look.dart`; `lookFor`, `ornamentAt`, `BarOrnaments`, `CornerOrnaments` and the mode-aware `PixelAppBar`, `NineSlice`, `PaperBackground`, `UiIcon`, `PixelButton`, `PixelTabBar` in `lib/widgets/ui_art.dart`; `Art.ornament`, `Art.paperOf`, `Art.panelOf`, `Art.uiOf`, `readOrnaments` in `lib/widgets/art.dart`; `themeFor(look)` in `lib/screens/app_theme.dart` and the app listening to the mode and the art in `lib/main.dart`; each door of the main page and each mode's list in its own look (`HomeScreen`, `ModeListScreen`, APP-UX-017); the corners in `lib/screens/case_screen.dart` (`_hintBar`, `_messageCard`, `_solvedCard`; a case told in another mode than the menu's wraps itself in its own look).

## Related Tests
`test/widgets/mode_look_test.dart`; `test/widgets/mode_colours_test.dart` (the colours and the hat, 2026-12-03); `test/screens/mode_look_screens_test.dart` (and its pictures).

## Related Requirements
- [APP-UX-012](APP-UX-012.md) — The Screens Drawn in the Game's Own Pixel Art
- [APP-UX-009](APP-UX-009.md) — Fixed Fonts, One Face per Job

## Related Docs
- [features/Modes.md](../../../features/Modes.md)
- [features/Screens.md](../../../features/Screens.md)
- [Art.md](../../../Art.md) 12.16, 12.19
