# APP-GAM-008 — Tutorial

**Tags:** Gameplay, Onboarding
**Status:** 🟡 Built, copy proposed (written 2026-11-24, built 2026-11-26)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-01)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The first tab of the case list is a Tutorial of hand-written lessons, each a small case that shows one thing, with a walkthrough of steps that light one part of the screen at a time. The lessons cover the controls, every rule, every word of the glossary and every clue family the generator draws, and give tips for when the player is stuck. A step that explains has a Next button; a step that asks for a move waits for the player to make it. Every step can be skipped. The lessons are told with the cast of the chosen mode. (Owner, 2026-11-26. Until then the requirement asked for guided first cases and a card the first time a later rule appears; the card is still open, see below.)

## Why
A newcomer has five minutes and will not read a rules page. Competitors that introduce one clue type at a time are praised for it.

## Acceptance Criteria
- [x] A player can finish the first case without leaving the case screen
- [x] Every clue family the generator draws, both case rules and every control of the case screen appear in a lesson
- [x] The tutorial can be skipped and replayed
- [x] Every lesson has one solution, is solved by logic, and its steps fit its case (checked by machine)
- [ ] The copy is approved by the owner (TODO 99)
- [x] A word of a statement can be looked up in a glossary from the case (APP-UX-004; built 2026-11-27, "in" and the object words since 2026-12-01)
- [ ] A new word met in an ordinary case is introduced there by itself (TODO 100)

"How to play" was a sheet in the menu beside the Tutorial until 2026-12-01. The owner took it out of the app; the lessons are the one place the game is taught.

Since the night of 2026-12-01 (159 steps): lesson 2 teaches the hint on the grid in three steps ("Stuck?" waits for the lamp, "The marks" for the next reason, "Place {C}" for the one green mark; `Act.hint`, `Act.hintNext`), a piece that turns green or red is part of lessons 2 and 4, columns are numbers in every text, a square is named through `{sq:D3}` (APP-GAM-014), and a lesson always shows the numbers round its grid (APP-UX-010). About 75 lines of copy were retold and wait for approval with the rest (TODO 99, 128).

## Implementation
`lib/engine/lesson.dart` (the model and `lessonProblems`), `lib/lessons/` (the lessons, written by `tool/write_lessons.py` from `tool/lessons.txt`, and their three tellings), `lib/widgets/walkthrough.dart` (the overlay), `CaseScreen.lesson` and the Tutorial tab in `lib/screens/`. See `docs/features/Tutorial.md`.

## Related Tests
- `test/data/lessons_test.dart`
- `test/screens/lesson_test.dart`
- `test/lessons/lesson_words_test.dart`

## Related Requirements
- [APP-UX-004](../../app_requirements/ux/APP-UX-004.md) — Glossary and Object Guide in the Game

## Related Docs
- [features/Tutorial.md](../../../features/Tutorial.md)
- [GameRules.md](../../../GameRules.md)
- [Glossary.md](../../../Glossary.md)
