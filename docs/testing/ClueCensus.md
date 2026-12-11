# The clue census

Written 2026-12-10 (night), for TODO 5: "Use the clue types the engine has but the
generator never draws: everyone except, two-axis exact offsets, 'on exactly 1 or 3 sides',
negated front/corner." Counted over the 3600 cases of the three packs as they were that
night (Detective, Cats and Christmas, 1200 each) by `dart run tool/clue_census.dart`
(the counting is `lib/gen/clue_census.dart`; `test/gen/clue_census_test.dart` holds that
every statement of every pack is of a family named here). **No weight was changed that
night**: the proposals at the end wait for the owner.

A **family** is a clue word of the case text (`is`, `only`, `allothers`, `count`,
`group`) with the kind of its test (`in` one area, `in|` two or more, `on`, `beside`,
`beside x2` for "on exactly two sides", `front door`, `row`, `sees`, `line row`...),
plain or `not`; or a statement without a test (a relation by its kind and axes, `alone`,
`alonewith`, `others` by who is counted, `more`). The engine can hold 196 such families;
the generator (`listCandidates` in `lib/gen/gen_clues.dart`) offers 43 of them. "Share" is
the family's part of every statement, the cards and the extras together.

## The table (2026-12-10)

| Family | Detective | Cats | Christmas | Cards | Extras | All | Share |
|---|---:|---:|---:|---:|---:|---:|---:|
| `is in|` | 1873 | 1797 | 1705 | 1484 | 3891 | 5375 | 10.85% |
| `is beside` | 1623 | 1510 | 1522 | 3709 | 946 | 4655 | 9.39% |
| `is line col` | 1404 | 1375 | 1345 | 1896 | 2228 | 4124 | 8.32% |
| `is line row` | 1336 | 1302 | 1326 | 1797 | 2167 | 3964 | 8.00% |
| `is not sees` | 1207 | 1267 | 1165 | 632 | 3007 | 3639 | 7.34% |
| `is in` | 1312 | 1131 | 1152 | 2133 | 1462 | 3595 | 7.25% |
| `is row` | 1134 | 1052 | 1083 | 2196 | 1073 | 3269 | 6.60% |
| `is col` | 1117 | 1083 | 1053 | 2171 | 1082 | 3253 | 6.56% |
| `is on` | 451 | 844 | 398 | 1513 | 180 | 1693 | 3.42% |
| `is sees` | 568 | 514 | 535 | 816 | 801 | 1617 | 3.26% |
| `offset (one axis)` | 512 | 508 | 477 | 1497 | 0 | 1497 | 3.02% |
| `only beside` | 514 | 459 | 477 | 1157 | 293 | 1450 | 2.93% |
| `dir (one axis)` | 297 | 306 | 305 | 908 | 0 | 908 | 1.83% |
| `dir (both axes)` | 270 | 275 | 284 | 829 | 0 | 829 | 1.67% |
| `is areacorner` | 281 | 239 | 279 | 371 | 428 | 799 | 1.61% |
| `is not border` | 246 | 251 | 221 | 223 | 495 | 718 | 1.45% |
| `dist` | 235 | 227 | 226 | 688 | 0 | 688 | 1.39% |
| `is border` | 219 | 211 | 218 | 319 | 329 | 648 | 1.31% |
| `with` | 238 | 231 | 178 | 647 | 0 | 647 | 1.31% |
| `is not beside` | 198 | 173 | 239 | 610 | 0 | 610 | 1.23% |
| `is front window` | 176 | 205 | 205 | 412 | 174 | 586 | 1.18% |
| `count on` | 156 | 262 | 124 | 542 | 0 | 542 | 1.09% |
| `others m|f` | 185 | 165 | 157 | 507 | 0 | 507 | 1.02% |
| `alonewith` | 174 | 175 | 105 | 454 | 0 | 454 | 0.92% |
| `only on` | 126 | 229 | 98 | 390 | 63 | 453 | 0.91% |
| `is corner` | 146 | 134 | 142 | 348 | 74 | 422 | 0.85% |
| `others look` | 100 | 110 | 147 | 357 | 0 | 357 | 0.72% |
| `is not in` | 111 | 79 | 124 | 314 | 0 | 314 | 0.63% |
| `alone` | 99 | 116 | 96 | 311 | 0 | 311 | 0.63% |
| `notwith` | 92 | 99 | 103 | 294 | 0 | 294 | 0.59% |
| `is front door` | 97 | 77 | 103 | 244 | 33 | 277 | 0.56% |
| `more` | 79 | 53 | 61 | 193 | 0 | 193 | 0.39% |
| `is not on` | 45 | 86 | 45 | 176 | 0 | 176 | 0.36% |
| `group not border` | 64 | 46 | 61 | 171 | 0 | 171 | 0.35% |
| `diag` | 48 | 46 | 57 | 151 | 0 | 151 | 0.30% |
| `others any` | 43 | 43 | 45 | 131 | 0 | 131 | 0.26% |
| `group border` | 26 | 30 | 36 | 92 | 0 | 92 | 0.19% |
| `is beside x2` | 25 | 23 | 15 | 54 | 9 | 63 | 0.13% |
| `is grid` | 16 | 10 | 12 | 6 | 32 | 38 | 0.08% |
| `samegrid` | 8 | 6 | 5 | 19 | 0 | 19 | 0.04% |
| `samepos` | 8 | 6 | 4 | 18 | 0 | 18 | 0.04% |
| `group beside` | 2 | 5 | 2 | 9 | 0 | 9 | 0.02% |
| `group on` | 1 | 0 | 0 | 1 | 0 | 1 | 0.00% |

3600 cases, 49,557 statements (43 families drawn of 196).

What the table shows besides the never-drawn:

- **The extras are of eight families.** An extra must narrow its speaker's own squares
  (GEN-062), so no relation, no "alone", no count and no `not in` is ever an extra; `is
  in|` ("in the Kitchen or the Hall"), `is not sees` and the two `line` families make up
  three quarters of the extras. A player who opens every lightbulb reads mostly those.
- **The relations are a fifth of the cards** (`offset`, `dir`, `dist`, `diag`, `with`,
  `notwith`: 4,586 of 23,000-odd card statements), within GEN-025's third.
- **`group` is nearly absent** (273 statements, 0.55%, weight 2 from Hard): it needs two
  to n-2 people of one sex or look who all keep one test, which few scenes have.
- The two-grid families (`is grid`, `samegrid`, `samepos`) are rare because few cases have
  two grids, not because of their weights.

## Drawn in fewer than one statement in a hundred

`is not in` 0.63%, `is not on` 0.36%, `is beside x2` 0.13%, `is front door` 0.56%,
`is grid` 0.08%, `is corner` 0.85%, `only on` 0.91%, `group on` 0.00%, `group beside`
0.02%, `group border` 0.19%, `group not border` 0.35%, `diag` 0.30%, `notwith` 0.59%,
`samegrid` 0.04%, `samepos` 0.04%, `alone` 0.63%, `alonewith` 0.92%, `others any` 0.26%,
`others look` 0.72%, `more` 0.39%.

## Never drawn

The four of TODO 5, as the engine names them:

| TODO 5 says | Family | What `listCandidates` offers instead |
|---|---|---|
| everyone except | `allothers <test>` (`AllOthers`) | nothing: no `allothers` is ever listed |
| two-axis exact offsets | `offset (both axes)` (`Rel.offset` with `a` and `b`) | one axis at a time, three rows at most |
| on exactly 1 or 3 sides | `is beside x1`, `is beside x3` (`BesideKind.exactly`) | `beside x2` only |
| negated front and corner | `is not front door`, `is not front window`, `is not corner`, `is not areacorner` | `not in`, `not on`, `not beside`, `not border`, `not sees` |

And the rest, by clue word (the full lists are what the tool prints):

- `is`: `not in|`, `not beside x2`, `not row`, `not col`, `not grid`, `not line row`,
  `not line col` (and the four above).
- `only` (the only one who...): every test but `on` and `beside`.
- `count` (exactly N people...): every test but `on`.
- `group` (every man / everyone with a hat...): every test but `on`, `beside`, `border`
  and `not border`.
- `allothers`: every test.

## Ruled (2026-12-11, morning; TODO 340)

The owner, by multiple choice: "Add at Hard and up". Built in `listCandidates`
(`lib/gen/gen_clues.dart`), every one from Hard (the two-axis offsets too, a tier lower
than proposed below): `Family.allOthers` (weight 1; on and beside a kind), `beside x3` in
`besideExactly`, `not front door`, `not front window` and `not areacorner` in `notTest`,
the offsets on both axes (each within three) in `offset`. In the packs made that morning:
176 `not front`, 211 `not areacorner`, 380 two-axis offsets; **no `allothers` and no
`beside x3`**: of the 600 Hard, Expert and Very hard cases, neither is true in any (every
other person on one kind does not happen; three of one kind round a square is ruled out by
GEN-056 nearly everywhere). They stay in the pool, harmless, for a scene that makes them
true. `beside x3` is drawn since the packs of the evening of 2026-12-11 (the draws moved
with GEN-097's door statements and GEN-099): one Very hard case says someone had a hedge
on exactly three sides.

## Proposed weights (for the owner; nothing changed on 2026-12-10)

Each would change the packs (GEN-016: a new candidate in the pool changes every draw), so
they are for the next regeneration, after a ruling. Every one needs its sentence in every
language (`test/lang/` names what each lacks) and a row in docs/GameRules.md where the
meaning is new to the player.

1. **Everyone except** (`AllOthers`, Hard and up, weight 1): offer `allothers on <kind>`
   and `allothers beside <kind>` beside their `only` twins, when the speaker is the one
   person NOT on (beside) the kind. The engine, the atoms, the wording ("Everyone except
   her was on a chair.") and the glossary have it already; only the pool lacks it. Weight 1
   because it is `only` read backwards and the two should not crowd the counting tier.
2. **Two-axis offsets** (`Rel.offset` with both axes, Expert and up, weight 1, inside the
   relative third of GEN-025): "two rows above and one column left of Ben". Within `Family.offset`
   so the cap on relative statements counts it; keep both offsets within three, like the
   one-axis ones. A sentence of two numbers is the hardest to read in the game, hence the
   top tiers only.
3. **On exactly three sides** (`beside x3`, Hard and up, inside `Family.besideExactly`,
   weight 1 as today): offered when the count is 3, which needs three objects of one kind
   round a square: rare geometry, so it adds variety at no cost. **Not "exactly one
   side"**: on most squares beside one object the count is one, so `beside x1` would read
   as `beside` with a number in it and take its draws.
4. **Negated front and area corner** (inside `Family.notTest`, weight 2 as today): `not
   front door`, `not front window` and `not areacorner`; the family's weight is shared,
   so the pool grows but the share of `not` statements stays. **Not `not corner`**: it rules
   out four squares of a grid and reads as filler.
5. **Of the rare ones, raise nothing by weight:** `group` is rare for want of scenes, not of
   weight; the two-grid families for want of two-grid cases; `is beside x2` for want of
   squares with two of a kind. `alone`, `alonewith`, `others any` and `more` are the
   counting tier's own and their shares follow the tiers' sizes.

## How to remake the table

`dart run tool/clue_census.dart --out <file>` writes the table, the rare list and the
never-drawn list; paste the table here and date the heading. The test prints the same.
