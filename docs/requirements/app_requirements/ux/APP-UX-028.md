# APP-UX-028 — The Rules of Each Mode in the Menu, and Who Can Be on an Object on Its Card

**Tags:** UX, Clarity, Copy, Menu, Modes
**Status:** 🟡 Built, not judged on a phone (written 2026-12-05)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
**The rules in the menu.** The three-dots menu (`lib/screens/app_menu.dart`) has three entries before the glossary, the same on every screen: "Detective rules", "Cat rules", "Christmas rules" (Romanian "Reguli: detectiv", "Reguli: pisici", "Reguli: Crăciun"; `Wording.rulesMenuLabel`). Each has the game's lightbulb as its icon (`UiArt.hint`, the bulb of a case's rule lines, APP-UX-027; a Material bulb while it is not drawn). Each opens a card (`RulesCard` in `lib/screens/rules_card.dart`) on the drawn paper card, as the list of languages and About are (APP-UX-012), with the entry's name as its title, one line per rule (`Wording.modeRules`, approved English of 2026-12-05) and a Close button:

- Detective: Never two people in one row or one column. / Nobody stands on furniture that fills a square. / The one who found the ruby was the only person in its area. (Owner, 2026-12-07, problems 109 and 110; "The thief was the only person in an area with the ruby." until then.)
- Cats: Never two cats in one row or one column. / Cats can also sit on tables, shelves and other furniture. / Cats don't go in the water. / The cat alone in an area with the mouse found it.
- Christmas: Never two friends in one row or one column. / Reindeer stay out of houses, shops, halls and vehicles. / Frosty never goes indoors or into vehicles. / The friend alone in an area with the lost thing found it. (The lines merged with the vehicles, owner, 2026-12-05, "Merged into the rule"; docs/features/Modes.md. These menu lines stay general; a case's own rule lines name its areas and objects since 2026-12-05, problem 102, GEN-071, GEN-073.) The first line of each mode reads "Never two ... in one row or one column." since 2026-12-06 (owner, review walkthrough: a grid may have an empty column; "One person in each row and column." until then).

Beside each line, 40 pixels, the head of whom it is about (`rulesHeads`): a detective's head for a person, a cat's for a cat, the mouse, a reindeer (Dasher), Frosty, a Christmas friend (Juniper), and for the find the mode's first find (the ruby, the mouse, the present). The heads are those of the doors of the main page where they can be (APP-UX-017). While a drawing is missing a plain Material icon stands in its place.

**Who can be on an object, on its card.** The card of an object opened from a case (a long press on it in cross mode, or a tap on an object's name; `ObjectCard` in `lib/widgets/term_picture.dart`) says under the object's name who can be on it **in the mode being played, and only that mode** (`Wording.objectUseLines`): "People can be inside it, in the front or the back." (a Detective car), "People can only be on the seat at the back." (the tractor), "People can stand on it." (a chair), "Nobody can be here." (a table), "Cats can sit on top of it." (a vehicle or a furniture top in Cats), "Friends can be inside it, in the front or the back." and "Reindeer and Frosty can't be here." (a Christmas car). These lines take the place of the one sentence of before ("Someone can be on it.", "It fills its square: nobody can be there."); the size line of an object of more than one square that someone can be on stays. The card in the glossary, opened from no case, is as before.

## Why
Owner, 2026-12-05, problem 87, ruling "Three menu entries": the rules of a mode were told only by the lessons and the rule lines of a case, and a player who had forgotten one had nowhere to read them all. *Why one entry per mode and not the mode in play* (the owner's choice among the options): the menu is the same on the main page, where no mode is in play. *Why the heads*: "each line with the head of who it is about", the owner's words of the ruling; a rule about the reindeer is found by its reindeer. *Why the lightbulb for the icon* (the agent's choice, no new art asked): it is the drawing of the rule lines of a case.

The object's card: owner, 2026-12-05, V4, ruling "This mode only" on a preview of the card: the old sentence could not say that a cat sits on top of a table that blocks a person (GEN-073), nor where in a car someone can be; the lines of the other modes would only confuse. The tractor's seat: the same day, people stand only on the seat square, at the back (the engine's rule, GEN-073's round; the drawing's seat, see Implementation).

## Acceptance Criteria
- [x] The menu shows the three entries before the glossary, in English and Romanian; each opens its card with every rule line and a head beside each, and Close shuts it (`test/screens/rules_menu_test.dart`, 2026-12-05)
- [x] The card of an object opened from a case shows the lines of its mode only (`test/widgets/object_use_test.dart`, 2026-12-05)
- [x] Seen in pictures at 411 by 914, each rules card in English and Romanian, and an object's card (`output/round_1205b/view/`, 2026-12-05)
- [ ] Judged on a phone by the owner

## Implementation
`AppMenu` in `lib/screens/app_menu.dart`; `showRules`, `RulesCard`, `rulesHeads` in `lib/screens/rules_card.dart`; `ObjectCard` in `lib/widgets/term_picture.dart`; the words `rulesMenuLabel`, `modeRules`, `objectUseLines` of each `lib/engine/lang/<xx>/`. Every drawing of the tractor has its seat at the right end when it lies across (`wide/tractor_h1`, `_h2`, `wide/tractor`) and at the top when it stands (`_v1`, `_v2`), and the tractor is neither mounted (GEN-050) nor backed (APP-UX-016), so the grid never mirrors it: the seat square the engine allows must be the right one of a lying tractor and the top one of a standing one.

## Related Requirements
- [APP-UX-027](APP-UX-027.md) — A Case's Rules Are Plain Sentences Behind a Lightbulb
- [APP-UX-004](APP-UX-004.md) — the glossary and the cards of objects
- [APP-UX-017](APP-UX-017.md) — the doors and their heads

## Related Docs
- [features/Modes.md](../../../features/Modes.md)
- [features/Glossary.md](../../../features/Glossary.md)
