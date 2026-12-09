# APP-UX-028 — The Rules of Each Mode on Its Door, and Who Can Be on an Object on Its Card

**Tags:** UX, Clarity, Copy, Menu, Modes
**Status:** 🟡 Built, not judged on a phone (written 2026-12-05)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
**The rules on the doors of the main page** (owner, 2026-12-08, for release bravo: "the main page with 3 modes (detective cat and christmas) should contain the rules that currently appear in the three dot menu. I mean the panels should contain the rules inline below the characters"; ruling "Door + rules card"; APP-UX-017). Each door of the main page shows, under its five heads, one line per rule of its mode (`Wording.modeRules`, approved English of 2026-12-05; `ModeRules` in `lib/widgets/mode_rules.dart`) in the door's own ink on its own paper. **The three-dots menu has no rules entries since that day**: the "Detective rules", "Cat rules" and "Christmas rules" entries and their card are removed (`Wording.rulesMenuLabel` is no longer shown). *Why:* the owner's words; the rules are read before a mode is chosen, where a new player looks, and the menu is one entry shorter on every screen. The rule lines of a case behind its lightbulb (APP-UX-027) stay as they are. (From 2026-12-05 to 2026-12-08 the rules were three menu entries, each opening a card; docs/History.md.) The lines:

- Detective: Never two people in one row or one column. / Nobody stands on furniture that fills a square. / The only person in the same area as the ruby found it. / Each case may add its own rule, shown above the statements. (Owner, 2026-12-08: one pattern in every mode, "The only ... in the same area as ... found it."; "The one who found the ruby was the only person in its area." from 2026-12-07, problems 109 and 110; "The thief was the only person in an area with the ruby." before.)
- Cats: Never two cats in one row or one column. / Cats can also sit on tables, shelves and other furniture. / Cats don't go in the water. / The only cat in the same area as the mouse found it. / Each case may add its own rule, shown above the statements. (Owner, 2026-12-08; "The cat alone in an area with the mouse found it." until then.)
- Christmas: Never two characters in one row or one column. / Reindeer stay out of houses, shops, halls and vehicles. / Frosty never goes indoors or into vehicles. / The only character in the same area as the lost thing found it. / Each case may add its own rule, shown above the statements. (Owner, 2026-12-08; "The character alone in an area with the lost thing found it." until then. The lines merged with the vehicles, owner, 2026-12-05, "Merged into the rule"; docs/features/Modes.md. These menu lines stay general; a case's own rule lines name its areas and objects since 2026-12-05, problem 102, GEN-071, GEN-073.) The first line of each mode reads "Never two ... in one row or one column." since 2026-12-06 (owner, review walkthrough: a grid may have an empty column; "One person in each row and column." until then).

**The last line of every door (owner, 2026-12-09, R18: "Each case may add its own rule, shown above the statements." on all three doors).** Until that day the line was on the Christmas door only and said "..., shown under the grid.". *Why:* in landscape a case's rules stand beside the grid, not under it, and they always stand above the statements; and Detective and Cats cases have their own rules too (no touching, one false statement: lessons 12 and 13), so their doors lacked the line (campaign report R18). Every language says it (`caseRuleLine` in each `_ui` file); its head is the mode's cast (person, cat, character).

Beside each line, 40 pixels, the head of whom it is about (`rulesHeads`): a detective's head for a person, a cat's for a cat, the mouse, a reindeer (Dasher), Frosty, a Christmas character (Juniper; the picture key stays 'friend'), and for the find the mode's first find (the ruby, the mouse, the present). The heads are those of the doors of the main page where they can be (APP-UX-017). While a drawing is missing a plain Material icon stands in its place.

**The lines are set tight** (owner, 2026-12-08, on the pictures of the doors: "TIGHTER. Normal line spacing inside a rule and a small gap between rules, so the panels come out about a third shorter"): a rule's lines at 1.1 times the font size (`ModeRules.lineHeight`; the theme's body text has 1.5), 2 pixels above and below each rule (`ModeRules.ruleRoom`, 4 before), and 8 pixels under the heads, above and below the rules (`ModeDoor.rulesGap`; 16, 8 and 14 before). *Why:* the owner's words; a shorter door shows more of the page at once. The doors at 412 by 915 in English went from 403, 475 and 567 pixels (Detective, Cats, Christmas) to 329, 397 and 453, about a fifth shorter: the rest of the height is the door's bar, its heads and the 40-pixel heads beside the rules, which the ruling left as they are.

**Who can be on an object, on its card.** The card of an object opened from a case (a long press on it in cross mode, or a tap on an object's name; `ObjectCard` in `lib/widgets/term_picture.dart`) says under the object's name who can be on it **in the mode being played, and only that mode** (`Wording.objectUseLines`): "People can be inside it, in the front or the back." (a Detective car), "People can only be on the seat at the back." (the tractor), "People can stand on it." (a chair), "Nobody can be here." (a table), "Cats can sit on top of it." (a vehicle or a furniture top in Cats), "Characters can be inside it, in the front or the back." and "Reindeer and Frosty can't be here." (a Christmas car). These lines take the place of the one sentence of before ("Someone can be on it.", "It fills its square: nobody can be there."); the size line of an object of more than one square that someone can be on stays. The card in the glossary, opened from no case, is as before.

## Why
Owner, 2026-12-05, problem 87: the rules of a mode were told only by the lessons and the rule lines of a case, and a player who had forgotten one had nowhere to read them all. *Why the heads*: "each line with the head of who it is about", the owner's words of that ruling; a rule about the reindeer is found by its reindeer. Owner, 2026-12-08: the rules move from the menu to the doors (above), where every player sees them.

The object's card: owner, 2026-12-05, V4, ruling "This mode only" on a preview of the card: the old sentence could not say that a cat sits on top of a table that blocks a person (GEN-073), nor where in a car someone can be; the lines of the other modes would only confuse. The tractor's seat: the same day, people stand only on the seat square, at the back (the engine's rule, GEN-073's round; the drawing's seat, see Implementation).

## Acceptance Criteria
- [x] Each door of the main page shows every rule line of its mode with a head beside each, in every language (`test/screens/home_rules_test.dart`, 2026-12-08; until then the menu's cards, `test/screens/rules_menu_test.dart`, 2026-12-05)
- [x] The menu has no rules entries, on the main page or a list (`test/screens/home_rules_test.dart`, 2026-12-08)
- [x] Every rule of every mode, in every language, is about somebody the door can draw, whose drawing is in `assets/art/` (`test/screens/home_rules_test.dart`)
- [x] The card of an object opened from a case shows the lines of its mode only (`test/widgets/object_use_test.dart`, 2026-12-05)
- [x] Seen in pictures at 411 by 914, an object's card (`output/round_1205b/view/`, 2026-12-05); the rules on the doors at 412x915 and 914x411 in English, German, Polish and Portuguese (`output/home_rules/`, 2026-12-08)
- [ ] Judged on a phone by the owner

## Implementation
`ModeRules`, `rulesHeads` in `lib/widgets/mode_rules.dart`, given to each `ModeDoor` by `HomeScreen` (`lib/screens/home_screen.dart`); `AppMenu` in `lib/screens/app_menu.dart` without rules entries (`showRules` and `RulesCard`, `lib/screens/rules_card.dart`, removed 2026-12-08); `ObjectCard` in `lib/widgets/term_picture.dart`; the words `rulesMenuLabel`, `modeRules`, `objectUseLines` of each `lib/engine/lang/<xx>/`. Every drawing of the tractor has its seat at the right end when it lies across (`wide/tractor_h1`, `_h2`, `wide/tractor`) and at the top when it stands (`_v1`, `_v2`), and the tractor is neither mounted (GEN-050) nor backed (APP-UX-016), so the grid never mirrors it: the seat square the engine allows must be the right one of a lying tractor and the top one of a standing one.

## Related Requirements
- [APP-UX-027](APP-UX-027.md) — A Case's Rules Are Plain Sentences Behind a Lightbulb
- [APP-UX-004](APP-UX-004.md) — the glossary and the cards of objects
- [APP-UX-017](APP-UX-017.md) — the doors and their heads

## Related Docs
- [features/Modes.md](../../../features/Modes.md)
- [features/Glossary.md](../../../features/Glossary.md)
