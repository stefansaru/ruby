# APP-UX-027 — A Case's Rules Are Plain Sentences Behind a Lightbulb

**Tags:** UX, Clarity, Copy, Case screen, Modes
**Status:** 🟡 Built, not judged on a phone (written 2026-12-05)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The rules of a case that go beyond the base rules (`Wording.rules`: the empty rows or columns, no two next to each other, one false statement, the closed water of a Cats case, GEN-070, and the Christmas rules of GEN-071) show above the statements as **plain sentences**, with no "Rule:" word before them in any language ("Cats don't go in the water.", "Pisicile nu intră în apă."). Since the night of 2026-12-05 (problem 102) the Christmas lines and the cats' climbing line name the case's own areas and objects ("Reindeer stay only in the Paddock.", "Frosty doesn't go in the Kitchen.", "Cats can also sit on the table and the shelf."; GEN-071, GEN-073; until then "Reindeer stay out of houses, shops and halls.", "Frosty never goes indoors.").

- **A lightbulb on the left of each.** The game's lightbulb drawing (`UiArt.hint`, the one of the bar's hint button and of a card's "one more statement"), small (20 px, the size of a statement's tick or cross), stands to the left of each rule line, at the height of its first line; the rule's words start on the same edge as the statements' words (`RuleLine` in `lib/screens/person_card.dart`).
- **Everywhere the same words.** A hint step that rests on a rule says the same sentence (GEN-071); the glossary's **On** told of the cats and the "How to play" of the books say "Cats don't go in the water." too; the books set a rule behind the same lightbulb (`tool/make_book.py`), without "Rule:".
- The rule lines stay a spot a lesson's step can light (`SpotKind.rules`).
- **The case rules are a group of their own** (owner, 2026-12-11, night, batch 10: item 157 asked again on `output/scratch/more37/rules_group.png`, "B. Rules as their own group"; built 2026-12-12): a small heading **"Case rules"** in capitals, in the mode's colour, above the rule lines and the statements about everyone, and **"Statements"** above the people's cards (new headings in every language, `Wording.rulesHeading`, `statementsHeading`; `StatementList` in `lib/screens/statement_list.dart`). A case with neither a rule line nor a statement about everyone has no heading: there is nothing to set apart. *Why:* APP-UX-007 (retired 2026-12-01) had asked for the case-wide clues to be visibly apart from the people's statements, and no other requirement carried it (TODO 157).

## Why
Owner, 2026-12-05, problem 86: "please simplify the rules text in all languages instead of 'Regula: Nicio pisica nu intra in apa' we should have simply 'Pisicile nu intra in apa', same goes for the other rules. We should have a lightbulb before the rule text, to the left of it". The English cat line "Cats don't go in the water." approved the same day; the Christmas lines stay as approved on 2026-12-05 (they were plain already). *Why the hint's lightbulb* (the agent's reading of "a lightbulb"): it is the drawing the player already reads as "help, something true to know"; a new drawing would be one more thing to learn. *Why no "Rule:" word at all, not only on the cat line*: "same goes for the other rules". Until that day each line read "Rule: ..." (`Wording.ruleLine`, removed).

## Acceptance Criteria
- [x] Every rule line on the case screen is a lightbulb and the plain sentence; no "Rule:" in any language (`test/screens/rule_line_test.dart`, `test/screens/edges_test.dart`, 2026-12-05)
- [x] Seen in pictures at 411 by 914, Cats and Christmas, English and Romanian (`output/round_1205/rules2/`, 2026-12-05)
- [x] The rules as their own group under "Case rules", the cards under "Statements"; no headings with nothing to set apart (`test/screens/hint_pictures_test.dart`, 2026-12-12)
- [ ] Judged on a phone by the owner

## Implementation
`RuleLine` in `lib/screens/person_card.dart`, used by `lib/screens/case_screen.dart`; the sentences in `rules` of each `lib/engine/lang/<xx>/<xx>_statements.dart`.

## Related Requirements
- [GEN-070](../../gen/GEN-070.md) — the closed water of a Cats case and its rule line
- [GEN-071](../../gen/GEN-071.md) — the Christmas rules and their rule lines
- [APP-GAM-006](../gam/APP-GAM-006.md) — the hint, whose lightbulb this is

## Related Docs
- [features/Translation.md](../../../features/Translation.md)
- [features/Modes.md](../../../features/Modes.md)
