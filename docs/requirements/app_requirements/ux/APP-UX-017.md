# APP-UX-017 — Three Doors on the Main Page: Detective, Cats, Christmas

**Tags:** UX, Modes, Navigation, Progression
**Status:** 🟡 Built, not judged on a phone (written 2026-12-02)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The game opens on a main page with three big doors: **Detective**, **Cats**, **Christmas**. The mode is chosen there and nowhere else.

- **The doors**: three large buttons, one under the other, each drawn in its own mode's look (APP-UX-015: its paper, its ink, its accent, its ornaments) with five heads of its cast and its name and, since 2026-12-08, its rules under the heads.
- **Five heads on each door** (owner, 2026-12-04, problem 64: "we should show 5 characters on the buttons when you make the selection"): five different heads of the mode's cast in one row (`HomeScreen.doorHeads`), never a find: Detective Anna, Ben, Cora, Hugo, Eva; Cats a ginger, a calico, a Siamese, a black and a grey cat; Christmas Juniper, Mrs Claus, Santa, Dasher, Frosty. The row is shrunk to the door's width when it does not fit. *Why these:* the agent's choice (2026-12-04), five that look unlike each other (hair, skin, coat), Santa in the middle. (Until 2026-12-04 three heads per door.) The page's bar says the game's name, "Ruby Detective Sudoku" (a working name, TODO 49), and holds the menu.
- **The doors wear their mode's top** (owner, 2026-12-03, problem 56: "the doors on the home page get the same tops"): the band of a door's bar is the band of its mode's top bar (APP-UX-015): Christmas snow above the garland, the cats' roof tiles with a cat; the detective's door has no band (owner, 2026-12-04: "ditch the hat+magnifying glass completely for the Detective mode"; its drawing deleted 2026-12-08).
- **The rules of each mode on its door** (owner, 2026-12-08, for release bravo: "the main page with 3 modes (detective cat and christmas) should contain the rules that currently appear in the three dot menu. I mean the panels should contain the rules inline below the characters and the whole page should be swipeable up and down to see all the modes"; ruling "Door + rules card"): each door is as before (its bar with its name, its five heads) and, right under the heads inside the same panel, after a thin line of the mode's ink, the mode's rule lines (`Wording.modeRules`, APP-UX-028), each with the 40-pixel head of whom it is about (`rulesHeads`), on the door's own paper and ink (APP-UX-015). Tapping anywhere on the panel, its rules too, opens the mode, as the door did; the door still lands and opens into its list (APP-UX-020). A screen reader hears the mode's name, then the rule lines. *Why:* the owner's words; a new player reads how each mode is played before choosing it, and the rules are no longer hidden in the menu (whose three rules entries are gone, APP-UX-028).
- **The page scrolls up and down** (owner, 2026-12-08, same words; ruling "The three panels stacked; the whole page scrolls vertically"): the three doors stand one under the other, 28 pixels apart, with 28 above the first and below the last (`HomeScreen.doorGap`), each as tall as what it holds, and the page scrolls when they do not fit, which on a phone they never do. On a phone on its side or a tablet the doors are no wider than 600 pixels, in the middle of the page (`HomeScreen.doorWidth`; the agent's choice, 2026-12-08, by looking at pictures at 914x411: a rule line no longer than a reader's line), and stacked as upright: until 2026-12-08 they stood side by side on a page on its side (APP-UX-033, 2026-12-07). The bar with the game's name and the menu stays where it is (above, or on the left on its side). *Why:* the doors with their rules are too tall for one screen; the gaps no longer have room to share. (From 2026-12-04 to 2026-12-08 the doors spread to fill the screen, four equal gaps and never a scroll; docs/History.md.)
- **The doors land and open** (owner, 2026-12-04, night; APP-UX-020): they slide in from the left or the right when the page first shows, and a door opens into its list. Since 2026-12-04 (owner, `input/problem71.jpeg`: "there is a period when the screen appears 3 blank boxes when the modes are supposed to be"; APP-UX-021) they land only once their art has loaded and after the splash, if there is one: never a door without its drawings.
- **Each door opens its own list**: a Tutorial tab and that mode's levels (Very easy to Very hard), with the random-case button under every level's tab (not the Tutorial's, owner 2026-12-03); the bar of the list says the mode's name and its back arrow goes to the main page. A row of a level shows its number and its line, no title, and once solved the drawing of its find (owner, 2026-12-05; APP-UX-025).
- **The tab a list opens on: "Easy, then remember"** (owner, 2026-12-03: "When entering a mode the easy tab should be selected by default. Currently it is Tutorial"; ruling: "Easy, then remember"). The first time a door is opened its list shows the Easy tab; afterwards the tab last shown in that mode (Tutorial too, if that was the last one), saved per mode with the rest of the progress (`Progress.lastTab`, key `tab.<mode>`). Never Tutorial by default. *Why:* the lessons are found by their tab; a returning player goes back to where they were. Until 2026-12-03 the list opened on Tutorial, and on Very easy once every lesson was ticked. Detective lists the everyday packs, Christmas the Christmas pack, Cats the cats' pack (`catPacks`, shipped 2026-12-02; until then the everyday cases told as cats).
- **The menu has no mode switch**: on the main page, on a list and in a case it keeps heads or letters, Grid numbers, Sound, Vibration (APP-UX-018), Language, Glossary, Licences (APP-UX-024) and, since 2026-12-05, About (APP-UX-023). A case is told in the mode of the door it was opened from (a Christmas case always as Christmas, APP-GAM-013).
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
- [x] Five different heads on every door, all drawn, inside the door at 360x780 and 411x914 (`test/screens/doors_test.dart`, 2026-12-04)
- [x] Since 2026-12-08 the doors 28 apart, with 28 above the first and below the last, the page scrolling to the last door at 360x780, 411x914 and 360x560 (`test/screens/motion_test.dart`, `test/screens/home_rules_test.dart`; spread to fill the page without a scroll from 2026-12-04 to 2026-12-08)
- [x] Each door shows every rule line of its mode under its heads, a head beside each line, inside the door, in every language, upright (360x780, 411x914) and on its side (914x411, 640x360), nothing overflowing; a tap on a rule line opens the mode (`test/screens/home_rules_test.dart`, 2026-12-08); with the art, a drawn head beside every rule (`test/screens/doors_test.dart`)
- [x] Seen in pictures, scrolled to the top, the middle and the foot, at 412x915 and 914x411 in English, German, Polish and Portuguese (Brazil) (`output/home_rules/`, written by `test/screens/home_rules_test.dart` with RUBY_SHOTS, 2026-12-08)
- [x] A case ticked behind one door is not ticked behind another; a lesson ticked behind one door is ticked behind all (`test/screens/doors_test.dart`, `test/services/progress_test.dart`)
- [x] Old ticks are moved as said above, and the everyday ticks copied into Cats before 2026-12-03 are dropped (`test/services/progress_test.dart`, 2026-12-03)
- [x] The cases made ahead are kept per mode (`test/services/ready_cases_test.dart`)
- [x] Seen in pictures at 360x780 and 411x914 (`output/shots/doors/`, written by the doors test with RUBY_SHOTS)
- [ ] Judged on a phone by the owner (docs/testing/ManualTestPlan.md)
- [x] The Cats door lists the cats' own pack (DATA, the ruby round; `packsFor` in `lib/services/packs.dart`: `Mode.cat => catPacks`)

## Implementation
`HomeScreen` (the doors, `doorGap`, `doorWidth`, the scroll keyed `home-scroll`) and `ModeListScreen` (one mode's list; `openingTab` and the tab saved on each change, 2026-12-03) in `lib/screens/home_screen.dart`; `Progress.lastTab` / `setLastTab`; `ModeDoor` in `lib/widgets/mode_door.dart` (its `rules` under the heads); `ModeRules` and `rulesHeads` in `lib/widgets/mode_rules.dart`; `packsFor` and `tiersOf` in `lib/services/packs.dart`; the ticks per mode and their move in `lib/services/progress.dart` (`solvedIn`, `splitOldTicks`); `ReadyCases` keyed by level and mode; `AppMenu` without modes; `themeFor` in `lib/screens/app_theme.dart`.

## Related Tests
`test/screens/doors_test.dart`; `test/screens/home_rules_test.dart`; `test/screens/motion_test.dart`; `test/services/progress_test.dart`; `test/services/ready_cases_test.dart`.

## Related Requirements
- [APP-UX-015](APP-UX-015.md) — Each Mode Has Its Own Look
- [APP-UX-021](APP-UX-021.md) — The Game Opens Without Blank Boxes (the splash, the doors after their art)
- [APP-UX-028](APP-UX-028.md) — The Rules of Each Mode (on the doors since 2026-12-08)
- [APP-GAM-013](../gam/APP-GAM-013.md) — Three Tellings (the menu's mode switch, superseded here)
- [APP-GAM-008](../gam/APP-GAM-008.md) — Tutorial
- [APP-GAM-018](../gam/APP-GAM-018.md) — A Random Case Is Ready at Once
- [APP-UX-025](APP-UX-025.md) — No Case Titles: the Number, and the Find Once Solved

## Related Docs
- [features/Modes.md](../../../features/Modes.md)
- [features/Screens.md](../../../features/Screens.md)
