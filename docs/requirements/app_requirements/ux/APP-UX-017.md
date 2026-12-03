# APP-UX-017 — Three Doors on the Main Page: Detective, Cats, Christmas

**Tags:** UX, Modes, Navigation, Progression
**Status:** 🟡 Built, not judged on a phone (written 2026-12-02)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The game opens on a main page with three big doors: **Detective**, **Cats**, **Christmas**. The mode is chosen there and nowhere else.

- **The doors**: three large buttons, one under the other, each drawn in its own mode's look (APP-UX-015: its paper, its ink, its accent, its ornaments) with a few heads of its cast and its name. The page's bar says the game's name, "Ruby Detective Sudoku" (a working name, TODO 49), and holds the menu.
- **The doors wear their mode's top** (owner, 2026-12-03, problem 56: "the doors on the home page get the same tops"): the band of a door's bar is the band of its mode's top bar (APP-UX-015): Christmas snow above the garland, the cats' roof tiles with a cat, the detective's hat and glass, each as soon as its drawing exists.
- **The doors stand apart** (owner, 2026-12-03, problem 63: "Bigger gap between Detective / Cat / Christmas modes buttons"; ruling: about double): 28 pixels between two doors (14 until then), the page still fitting 360x780 without scrolling.
- **Each door opens its own list**: a Tutorial tab and that mode's levels (Very easy to Very hard), with the random-case button under every level's tab (not the Tutorial's, owner 2026-12-03); the bar of the list says the mode's name and its back arrow goes to the main page.
- **The tab a list opens on: "Easy, then remember"** (owner, 2026-12-03: "When entering a mode the easy tab should be selected by default. Currently it is Tutorial"; ruling: "Easy, then remember"). The first time a door is opened its list shows the Easy tab; afterwards the tab last shown in that mode (Tutorial too, if that was the last one), saved per mode with the rest of the progress (`Progress.lastTab`, key `tab.<mode>`). Never Tutorial by default. *Why:* the lessons are found by their tab; a returning player goes back to where they were. Until 2026-12-03 the list opened on Tutorial, and on Very easy once every lesson was ticked. Detective lists the everyday packs, Christmas the Christmas pack, Cats the cats' pack (`catPacks`, shipped 2026-12-02; until then the everyday cases told as cats).
- **The menu has no mode switch**: on the main page, on a list and in a case it keeps heads or letters, Grid numbers, Sound, Vibration (APP-UX-018), Language, Glossary and Licences. A case is told in the mode of the door it was opened from (a Christmas case always as Christmas, APP-GAM-013).
- **The lessons are in every mode**: the Tutorial tab of each door holds the same lessons told in that mode's telling (`lessonsFor`); a lesson ticked in one mode is ticked in all.
- **Progress is kept per mode**: the ticks of solved cases, the extra statements opened in a case and the random cases made ahead (APP-GAM-018) belong to the mode they were made in. A case ticked behind the Detective door is not ticked behind the Cats door (the two doors have shown different packs since the cats' pack shipped).
- **Old progress is kept** (saved before this requirement, without a mode): a lesson's tick goes to the shared lessons, a Christmas case's tick to Christmas, a cat case's tick to Cats, an everyday case's tick to Detective only; extra statements opened in an everyday case stay with Detective. **The old cat ticks are dropped** (owner, 2026-12-03: "Drop the old ticks"): until that day an everyday tick was copied into Cats too, where since the cats' own pack it names a case the Cats door does not list; at start Cats keeps only the ticks of its own cases (`cat-...`) and saves them so.

## Why
Owner, 2026-12-02: "we should have the Detective / Cat / Christmas selection from the main menu page. We should therefore not allow the user to change the mode" elsewhere; "3 big doors"; "Lessons in every mode, its own telling; a lesson ticked counts in all modes"; "Progress per mode" (output/ruby_story/decisions_2026-12-02.md). Mode names on the main page: Detective / Cats / Christmas (the same rulings). The name "Ruby Detective Sudoku": the owner's ruling of the same day.

The agent's decisions (2026-12-02): the doors are built from the drawn kit (the card panel, the bar's wood, the mode's paper and ornaments) rather than a drawing of their own, so they need no new art; a drawn door can replace them later (TODO). The main page wears the Detective look, the plain kit, because it belongs to no mode. The mode in use is no longer a saved setting: the game always opens on the main page. Everyday ticks of before go to both Detective and Cats because the ticks did not say which mode they were made in and the old list showed them in both, so nothing the player saw ticked is lost (until 2026-12-03, when the owner dropped the copies in Cats: they named cases that door no longer lists).

## Acceptance Criteria
- [x] The main page shows three doors, Detective, Cats and Christmas, each in its own look (`test/screens/doors_test.dart`)
- [x] Each door opens its own list with the Tutorial tab and its levels, in its look; the back arrow goes to the main page (`test/screens/doors_test.dart`)
- [x] The menu offers no mode, on the main page, a list or a case (`test/screens/doors_test.dart`)
- [x] A list opens on Easy the first time, then on the tab last shown in that mode, each mode its own (`test/screens/doors_test.dart`, `test/services/progress_test.dart`, 2026-12-03)
- [x] 28 pixels between two doors, the three on the screen at 360x780 (`test/screens/doors_test.dart`, 2026-12-03)
- [x] A case ticked behind one door is not ticked behind another; a lesson ticked behind one door is ticked behind all (`test/screens/doors_test.dart`, `test/services/progress_test.dart`)
- [x] Old ticks are moved as said above, and the everyday ticks copied into Cats before 2026-12-03 are dropped (`test/services/progress_test.dart`, 2026-12-03)
- [x] The cases made ahead are kept per mode (`test/services/ready_cases_test.dart`)
- [x] Seen in pictures at 360x780 and 411x914 (`output/shots/doors/`, written by the doors test with RUBY_SHOTS)
- [ ] Judged on a phone by the owner (docs/testing/ManualTestPlan.md)
- [x] The Cats door lists the cats' own pack (DATA, the ruby round; `packsFor` in `lib/services/packs.dart`: `Mode.cat => catPacks`)

## Implementation
`HomeScreen` (the doors, `doorGap`) and `ModeListScreen` (one mode's list; `openingTab` and the tab saved on each change, 2026-12-03) in `lib/screens/home_screen.dart`; `Progress.lastTab` / `setLastTab`; `ModeDoor` in `lib/widgets/mode_door.dart`; `packsFor` and `tiersOf` in `lib/services/packs.dart`; the ticks per mode and their move in `lib/services/progress.dart` (`solvedIn`, `splitOldTicks`); `ReadyCases` keyed by level and mode; `AppMenu` without modes; `themeFor` in `lib/screens/app_theme.dart`.

## Related Tests
`test/screens/doors_test.dart`; `test/services/progress_test.dart`; `test/services/ready_cases_test.dart`.

## Related Requirements
- [APP-UX-015](APP-UX-015.md) — Each Mode Has Its Own Look
- [APP-GAM-013](../gam/APP-GAM-013.md) — Three Tellings (the menu's mode switch, superseded here)
- [APP-GAM-008](../gam/APP-GAM-008.md) — Tutorial
- [APP-GAM-018](../gam/APP-GAM-018.md) — A Random Case Is Ready at Once

## Related Docs
- [features/Modes.md](../../../features/Modes.md)
- [features/Screens.md](../../../features/Screens.md)
