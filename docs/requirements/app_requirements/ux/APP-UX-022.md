# APP-UX-022 — The Case's Number and Level Show When the Bar's Top Is Tapped (Its Title Until 2026-12-05)

**Tags:** UX, Clarity, Case screen
**Status:** 🟡 Built, with 27 of the 31 place tops (2026-12-04, docs/Art.md 12.43b), not judged on a phone (written 2026-12-04)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The case bar holds no title (APP-UX-012, owner 2026-12-04). **The case's number in its list and its level, "Case 12 · Easy"** (`caseBarLine`, `caseLine`; owner, 2026-12-05: "please remove the level titles, they are nonsense anyway", ruled "Case 12 · Easy"; APP-UX-025), shows **under the bar, on the bar's dark wood in its cream, for three seconds** (`titleToastFor`) when the player taps the bar anywhere that is not a button: its top (the place art, owner: "Tap the place art") or the gaps between the buttons.

- **The place's strip** (owner, 2026-12-04: "in cat mode, christmas mode and detective mode we should have a separate decoration at the top of the screen depending on which setting we are in, e.g. boat, jungle, school etc... The idea is to improve visual variety"; ruled "Case screen only, per place"; docs/Art.md 12.41, 12.43b): the case screen lays the strip of its case's place (`assets/art/ui/place_tops/<setting id>.png`) on top of its bar, in place of the mode's top, once across the whole width at the strip's own ratio (never stretched; at most `placeTopMax`, 64, tall, centred on a wider screen): 35 to 49 dp at 360 wide, 40 to 56 at 411. It lies above the buttons' row, never on it, and takes no touch: a tap on it falls to the bar and shows the title. **On the mode's light colour** (owner, 2026-12-04: "they should probably be added on top of a lighter background to be easier to see. Currently they are over too dark background with less contrast"; shown the bar colour mixed towards the paper at 55, 75 and 92 %, then: "Just use from the palette the light color, don't brighten up things, just use the other light color available"): the strip's band is filled with the mode's page colour (`ModeLook.ground`: cream for Detective and Cats, snow-blue for Christmas), with a thin ink line where it meets the buttons' row (`placeTopBackdrop`). *Why the case screen only*: the owner's ruling; the lists and the doors keep the mode's top.
- **A place with no strip** (not drawn yet, or refused: the four of `place_tops_christmas_3`, 2026-12-04) keeps the mode's top there (its band and ornaments, or the plain wood of the Detective bar), and a tap on it shows the title the same way.
- **Not shown as a case opens** (`showTitleOnOpen`, false): owner, 2026-12-04, asked whether the title should also show by itself for 3 seconds as a case opens: "Only on tap". (The agent had proposed it, so that the title is not only a hidden gesture; the constant keeps the code.)
- **What it says** (2026-12-05): a shipped case "Case <its number in the list> · <its level>"; a case made on request has no number in a list and says its level alone ("Easy", the agent's reading); a lesson keeps its own title, which names what it teaches (as its row does, APP-UX-025). Until 2026-12-05 it said the case's title.
- **Whole**: up to three lines, never cut with "…" (as `BarTitle` was, 2026-12-01).
- **It takes no touch**: the squares under it stay playable while it is up; it goes by itself.
- A tap on a button does only what the button does.

## Why
Owner, 2026-12-04: "we should remove the title from the top menu, because it is already too crowded"; "in cat mode, christmas mode and detective mode we should have a separate decoration at the top of the screen depending on which setting we are in"; ruled the same day (multiple choice): the title is "shown when the place art (the place top) is tapped", "e.g. a toast/banner with the title"; place tops "Case screen only, per place"; "until drawn, the mode top stays". *Why the gaps between buttons too* (the agent's reading): the place art runs along the whole bar, behind the buttons; a tap on the bar that misses a button is a tap on it. *Why not on opening*: the owner's ruling, "Only on tap".

## Acceptance Criteria
- [x] It says "Case 12 · Easy", a made case its level, a lesson its title (`test/screens/case_bar_test.dart`, 2026-12-05)
- [x] The title does not show as a case opens; a tap on the bar's top shows it under the bar, and it goes after three seconds (`test/screens/case_bar_test.dart`)
- [x] A tap between two buttons and one on the bar's top show it; a tap on a button does not (`test/screens/case_bar_test.dart`)
- [x] It takes no touch (`test/screens/case_bar_test.dart`)
- [x] A lesson does not show it as it opens (`test/screens/case_bar_test.dart`)
- [x] The longest title of every language is read whole under the bar on a phone 360 wide (`test/screens/narrow_test.dart`)
- [x] Seen in pictures (`output/shots/case_bar/`)
- [x] The place tops laid on the case bar, over the whole width, above the buttons, at 360 and 411 wide; a tap on one shows the title; a place without one keeps the mode's top (`test/screens/place_tops_test.dart`, 2026-12-04)
- [x] Seen in pictures of 13 places in the three modes (`output/shots/place_tops/`, 2026-12-04)
- [ ] The last four strips (`place_tops_christmas_3`, asked again; TODO 237)
- [ ] The owner rules on showing it as a case opens
- [ ] Judged on a phone by the owner

## Implementation
`CaseBar` (the tap on the bar), `caseBarLine`, `caseBarLook`, `TitleToast`, `showTitleOnOpen` and `titleToastFor` in `lib/screens/case_bar.dart`; `placeTopOf`, `placeTopHeight`, `PlaceTopStrip` in `lib/widgets/ui_art.dart`; `titleShown`, `_showTitle`, `_hideTitle` in `lib/screens/case_screen.dart`, which lays the title just under the bar.

## Related Requirements
- [APP-UX-012](APP-UX-012.md) — The Screens Drawn in the Game's Own Pixel Art (the case bar)
- [APP-UX-015](APP-UX-015.md) — the modes' looks, whose tops stand in for the place tops
- [APP-GAM-017](../gam/APP-GAM-017.md) — the X button that took the title's room

## Related Docs
- [features/Screens.md](../../../features/Screens.md)
- [Art.md](../../../Art.md) section 12.41
