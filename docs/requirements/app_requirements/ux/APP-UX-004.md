# APP-UX-004 — Glossary and Object Guide in the Game

**Tags:** UX, Clarity, Help
**Status:** 🟡 Glossary built, copy proposed; objects have cards and a list, but there is no guide to the objects of the open case (written 2026-11-24, glossary 2026-11-27, objects 2026-12-01)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-01)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
From any case the player can open a glossary of the words clues use (beside, alone, with, alone with, corner, border, and the rest), each with a small picture, and a guide to the case's objects showing which can be stood on and which block.

## Why
The book the genre comes from needs a glossary page and an objects page; an app can put them one tap away. The market leader added an object catalogue after launch.

## Acceptance Criteria
- [x] Every term used by a clue template has a glossary entry (checked by machine over every shipped statement)
- [x] An entry shows a small grid with the allowed squares lit, computed from the rule (owner, 2026-11-27)
- [x] The glossary is reachable without leaving the case: the key words of a statement are bold links to their entry (owner, 2026-11-27)
- [x] The glossary is in the menu of the case screen as well as of the case list (2026-12-01)
- [x] Every object of the places of the story being told has a card that says whether someone can be on it or it blocks, and how many squares it covers; the Glossary page lists them under the terms, and an object word in a statement opens its card (2026-12-01); "the story being told" is the mode's own places: the everyday ones for Detective, the cats' twelve for Cats, the Christmas twelve for Christmas (`placesOfMode`; until 2026-12-03 Cats listed the everyday places' objects, docs audit 2026-12-03 item 8; `test/widgets/glossary_test.dart`)
- [x] The plain words "area" and "grid" open cards of their own, with computed pictures, wherever a statement, the find's card, a hint or a lesson says them (owner, 2026-12-02, looking at "The Lost Axe": "wherever a statement, the find's card, a hint or a lesson says area or grid ... the word is tappable and opens a card"; approved copy in docs/features/Glossary.md). Lessons: their text carries the marks (tool/lessons.txt)
- [x] An object's card opened from a case shows every drawing of that kind present on the grid, side by side, mirrored or not as drawn; from the Glossary page both drawings where both exist (owner, 2026-12-02, input/problem34: "when pressing over the name of an object, e.g. pig and there are two kinds of pigs depicted on the grid, both pig images should appear")
- [x] While an object's card opened from a case is up, every square of every object of that kind on the grid is ringed, as a hint rings the objects its statement names (owner, 2026-12-04, input/problem67: "the respective squares with the object should be highlighted"). All objects of the kind, not one: the word in a statement names a kind ("a counter"), and the statement is about any of them. Over an open hint the rings are added to the step's; they go when the card is put away (`test/screens/object_lit_test.dart`)
- [x] **A long press on a square of an object that blocks opens that object's card** (owner, 2026-12-04, by multiple choice: "Long press opens the card", then "Only blocking objects": "a long press opens the card only on objects nobody can be on (counters, trees, tables); on a chair, bed, towel etc. the long press puts an X as before"), with every square of that kind ringed while it is up, as when the card is opened from a word of a statement (the item above). A tap is unchanged ("Nobody can stand there."); a long press on bare floor or on an object a person can be on still starts a stroke of the player's crosses (APP-GAM-017), and a stroke never starts on a blocking object. *Why only blocking ones* (the owner's second ruling): a chair or a towel is a square a person may be on, where the player wants their cross; a blocking object takes no cross, so the press was free there. Not while a lesson's walkthrough leads (no step asks for it). *Why:* the player sees an object on the grid and wants to know what it is and whether it can be stood on, without finding the word in a statement first. Which squares open a card is the engine's (`objectLinkAt`, `lib/engine/glossary.dart`); `test/screens/notes_test.dart`, `test/data/glossary_test.dart`
- [ ] The guide shows the objects of the open case, or of its place (today: all places of the story in one alphabetical list; the books have it per chapter)
- [ ] Every object's card has its drawing (the long and cornered objects are cut since TODO 111 closed; open until seen on a phone)
- [ ] The copy is approved by the owner (TODO 101, 112)

## Implementation
`lib/engine/glossary.dart` (`objectOfLink`, `termsOfClue`, `linkedVictim`), `lib/widgets/term_picture.dart` (`ObjectCard`, `drawingsOfObject`, `showTerm`, `GlossaryScreen`), `ClueText.linked`, `lib/screens/app_menu.dart`. See `docs/features/Glossary.md`.

## Related Tests
- `test/data/glossary_test.dart`
- `test/widgets/glossary_test.dart`
- `test/widgets/object_card_test.dart`

## Related Requirements
- [APP-AST-002](../../app_requirements/ast/APP-AST-002.md) — Objects Read at a Glance
- [APP-GAM-008](../../app_requirements/gam/APP-GAM-008.md) — Tutorial

## Related Docs
- [Glossary.md](../../../Glossary.md)
- [Settings.md](../../../Settings.md)
