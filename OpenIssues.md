# Open issues

One list of everything known to be wrong, rough or accepted with a risk. An item is
deleted when it is fixed. Work to do is in [TODO.md](TODO.md); this file is for
faults and for decisions not to fix.

Dated 2026-11-24, revised 2026-11-25 and by the docs audit of 2026-12-01. Numbers are
not reused: 1.1 (objects in areas where they make no sense) was fixed on 2026-11-25 by
GEN-029 and deleted; 2.5 (English only, wording built in code) was fixed on 2026-12-01
by the wording layer (TODO 43) and deleted; 1.2 (two-grid cases dealt areas at random) was fixed on
2026-12-02 by GEN-057 (rooms pinned to grids, TODO 7) and deleted by the docs sync of 2026-12-13.

## 1. Content

1.3 **Nobody has judged the cases for fun.** They are proven unique and solvable
without guessing; whether they are enjoyable is unmeasured. TODO 1.

1.4 **Expert cases lean on one technique.** Most expert cases need "what if"; liar cases are the only other
expert flavour.

1.5 **Some clue types are never drawn** although the engine supports them. TODO 5.

## 2. Engine

2.1 **The logic solver is weaker than a strong human on counting.** It reasons about
"exactly N in an area" per clue, not across clues. Cases that need more are thrown
away at the logic gate, so this costs yield, not correctness.

2.2 **"What if" is bounded** to people with two or three squares left and does not
nest. Deliberate: a hint must be something a person would do.

2.3 **A clue with no technique of its own** ("more people in A than in B", the
opposite of a company clue in liar cases) falls back to a bounded search and keeps
the square when the search runs out. Sound, but such a step is hard to explain as a
hint.

2.4 **On a cut-corner grid there are more than four corners.** A square beside a cut
counts as a corner of the grid. Documented as the rule; TODO 8 asks the owner.

## 3. Product

3.1 **The name collides** with "Cluedoku: Detective Sudoku" and will change; it is
still the working title everywhere. TODO 49.

3.2 **Generated art is itself a risk.** Players in this genre mark apps down for
AI-looking art; our art comes from prompts. Mitigation is in docs/Art.md and
docs/strategy/RiskAnalysis.md; it is not proven.

3.3 **Hint text is unapproved draft copy** (`describeStep`, and the sentences of the
hint on the grid, TODO 128). The sentences in docs/Techniques.md are proposals. TODO
24, 58.

3.4 **The playable draft is a draft.** Solved ticks, opened extras and, since
2026-12-13, a half-solved board are saved (APP-GAM-012); what was built on 2026-12-12 and
13 (the PixelLab art, the critters, the filters, Recent, resume) has not been judged on a
phone (TODO 268). Revised 2026-12-13. TODO 14 to 22, 25, 127 and 148.

3.5 **Eight of the ten languages are unreviewed agent drafts**, and they are on the
menu (2026-12-01; German and Italian since 2026-12-07 and 08, revised 2026-12-13). No
native speaker has read French, German, Italian, Polish, Portuguese (Brazil and
Portugal), Romanian or Spanish (ChatGPT and Gemini cross-read them on 2026-12-12). TODO 142. By the owner’s ruling of 2026-12-01 they stay
on the menu as drafts while the owner tests; before any release only reviewed languages
remain (APP-L10N-002).

## 4. Accepted — do not re-raise

4.1 **The packs are source files, not assets.** They make the repository diff large
when regenerated. Accepted for the compile-time and test-time safety.

4.2 **The tutorial and easy tiers have the same technique range** (clue and single,
GEN-032). The easiest tier (id `tutorial`, shown as "Very easy") is told apart by its 4x4
size; the guided lessons are the Tutorial tab (docs/features/Tutorial.md).

4.3 **`solution` names a grid by number while `open` names it by name** in the case
format. Harmless; changing it would rewrite every pack.
