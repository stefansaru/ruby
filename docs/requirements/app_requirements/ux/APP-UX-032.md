# APP-UX-032 — A Tap on a Square Nobody Can Take Says Why, in the Mode's Words

**Tags:** UX, Copy, Case screen, Modes
**Status:** 🟡 Built, not judged on a phone (written 2026-12-05)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A tap that would place somebody on a square nobody can take (an object that blocks, the water of a Cats case) places nobody and shows a notice card under the grid (`NoticeCard`, `lib/screens/hint_bar.dart`), saying:

- **Detective and Christmas:** "Nobody can stand there." (`Wording.noticeBlocked`), as before.
- **Cats, on the water** (a closed square, GEN-070): the water rule, "Cats don't go in the water." / "Pisicile nu intră în apă." (`Wording.catsWaterRule`, the same sentence as the case's rule line and the rules on the Cats door (the cat rules card of the menu until 2026-12-08); in the rule line its word for the water is a link to the water since 2026-12-07, problem 111, `catsWaterLine`, while the notice stays plain).
- **Cats, anywhere else** (an object no cat can be on): "No cat can go there." / "Nicio pisică nu poate sta acolo." (`Wording.noticeNoCat`).

The English and Romanian are approved; the French, Spanish, Polish and Portuguese are agent drafts (TODO 142).

## Why
Owner, 2026-12-05, problem 97: "instead of "Nobody can stand there" perhaps we should say something like "No cats are there"", and "please do not show the X on the water, i mean we already give the hint"; ruled by multiple choice: the cat notice as above (approved copy), and "Say the rule" for the water (GEN-070): the tap that finds the water closed is told the rule it met. The water's cross, gone on 2026-12-05, came back on 2026-12-07 (owner, problem 120, "X on water too": the crosses of a taken row or column fall on the water as on any square); the tap still says the rule. *Why "go there" and not "are there"* (the approved copy): the square is refused, it is not a statement about where the cats are.

## Acceptance Criteria
- [x] In a Cats case a tap on the water says the water rule and a tap on another blocked square "No cat can go there."; Detective and Christmas say "Nobody can stand there.", in English and Romanian (`test/screens/cat_notice_test.dart`, 2026-12-05)
- [x] Every language has both sentences, the water rule the same as its rule line (`test/screens/cat_notice_test.dart`)
- [x] Seen in pictures at 411 by 914, English and Romanian (`output/round_1205c/`, 2026-12-05)
- [ ] Judged on a phone by the owner

## Implementation
`_placeOrLift` in `lib/screens/case_screen.dart`; `noticeNoCat`, `catsWaterRule` in each `lib/engine/lang/<xx>/<xx>_ui.dart`.

## Related Requirements
- [GEN-070](../../gen/GEN-070.md) — the closed water of a Cats case
- [APP-UX-027](APP-UX-027.md) — the rule lines
- [APP-UX-015](APP-UX-015.md) — the notice's corner ornaments
