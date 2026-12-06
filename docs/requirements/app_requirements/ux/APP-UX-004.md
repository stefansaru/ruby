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
- [x] While an object's card opened from a case is up, every square of every object of that kind on the grid is highlighted (owner, 2026-12-04, input/problem67: "the respective squares with the object should be highlighted"). All objects of the kind, not one: the word in a statement names a kind ("a counter"), and the statement is about any of them. They go when the card is put away (`test/screens/object_lit_test.dart`)
- [x] **The highlight is a spotlight, not a border** (owner, 2026-12-04, `input/problem72.jpeg`: "Highlight not with red but with being seen through the grayed area. I think like a highlighted area, above the respective object. please remove the red border"): the grey that dims the game behind the card has a hole over each of those squares, with a soft edge, so the objects show through undimmed, lit above the grey; there is no ring round them. The grey is the card's own (the sheet's barrier is clear and the case screen draws the grey with its holes, `ObjectSpotlight`), and it comes and goes with the card, on the card's own clock. A hint's rings round the objects its step names are unchanged (APP-GAM-006). *Why:* the owner's words; the orange ring of 2026-12-04 (problem 67) read as a warning, red on a dimmed board (`test/screens/object_lit_test.dart`; seen in `output/shots/spotlight_1204/`)
- [x] **A long press on any square with an object opens that object's card** (owner, 2026-12-04: "when longpressing on any cell of the grid we should describe what the object in that cell is, if there is an object, if not then nothing should happen"; ruled by multiple choice the same day: the card of the object on it, sittable or blocking; for an object of several squares, its card), with every square of that kind lit through the grey while it is up, as when the card is opened from a word of a statement (the item above). **On a square with no object nothing happens**, and no cross is put: the player's crosses moved to X mode (APP-GAM-017; in X mode a press held on a square with no object starts a stroke, as a touch there does). A tap is unchanged ("Nobody can stand there." on a blocking object). Not while a lesson's walkthrough leads (no step asks for it). *Why:* the player sees an object on the grid and wants to know what it is and whether it can be stood on, without finding the word in a statement first. Earlier the same day the long press opened the card of a blocking object only ("Only blocking objects") and crossed a chair or a towel; that ruling is replaced (docs/History.md). Which squares open a card is the engine's (`objectLinkAt`, `lib/engine/glossary.dart`); `test/screens/notes_test.dart`
- [x] **A vehicle's card says its size alone** (since 2026-12-05): a car, a bus, a tractor, a boat or any other kind of `vehicleKinds` (`lib/engine/objects.dart`) covering more than one square says "It covers 2 squares." and not "If someone is standing on one of the squares, it is considered "on" the car..."; every other long object somebody can be on keeps that sentence. *Why:* owner, 2026-12-05 (GEN-078): people are "in" a vehicle, not "on" it, and opened from a case the card says where in it they can be, for the mode being played only (APP-UX-028). In Cats a vehicle keeps its "on" sentence: a cat sits on top of it (`test/widgets/object_card_test.dart`)
- [x] **The lit squares sit on the objects at any zoom** (owner, 2026-12-05, problem 107: "When i zoomed in and longpressed the barrel, the highlighted area appears misplaced"): the holes in the grey are measured through the grid's whole transform to the screen, the zoom and pan included, not from its top-left corner and its unzoomed size. The same holds for every rect a lesson lights on a grid. *Why:* zoomed, the grid is drawn larger than its laid-out size, so a hole measured from the unzoomed size fell beside the object (`test/screens/object_lit_test.dart`)
- [ ] The guide shows the objects of the open case, or of its place (today: all places of the story in one alphabetical list; the books have it per chapter)
- [ ] Every object's card has its drawing (the long and cornered objects are cut since TODO 111 closed; open until seen on a phone)
- [ ] The copy is approved by the owner (TODO 101, 112)

## Implementation
`lib/engine/glossary.dart` (`objectOfLink`, `termsOfClue`, `linkedVictim`), `lib/widgets/term_picture.dart` (`ObjectCard`, `drawingsOfObject`, `showTerm`, `GlossaryScreen`), `ClueText.linked`, `lib/screens/app_menu.dart`. The spotlight of an object's card: `ObjectSpotlight` and `_objectHoles` in `lib/screens/case_screen.dart`, which take the lit squares from `LessonSpots.cellRects` (`lib/screens/lesson_spots.dart`) and cut them to the grids' window; every rect is carried to the screen through the grid's whole transform by `LessonSpots.onScreen`, the zoom and pan included (since 2026-12-05, problem 107). See `docs/features/Glossary.md`.

## Related Tests
- `test/data/glossary_test.dart`
- `test/widgets/glossary_test.dart`
- `test/widgets/object_card_test.dart`
- `test/screens/object_lit_test.dart` (the spotlight, zoomed too, 2026-12-05)

## Related Requirements
- [APP-AST-002](../../app_requirements/ast/APP-AST-002.md) — Objects Read at a Glance
- [APP-GAM-008](../../app_requirements/gam/APP-GAM-008.md) — Tutorial

## Related Docs
- [Glossary.md](../../../Glossary.md)
- [Settings.md](../../../Settings.md)
