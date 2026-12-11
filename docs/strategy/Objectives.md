# Objectives

Written 2026-11-24. **v1 means "must be true before the first Google Play
release"**; v2 is what follows. Targets marked *(proposed)* are the agent's
starting figures and wait for an owner ruling; they are goals, not counts of
what exists. Do not read a current count from this page: the case packs in
`lib/data/` and the test run are the source for what exists.

## v1 goals

| Id | Goal | Measure | Carried by |
|---|---|---|---|
| G1 | Every shipped case is fair | 100% of shipped cases have exactly one solution and are solved by the logical solver without guessing, checked by tests on every run | STRAT-MIS-002, GEN register |
| G2 | Clues cannot be misread | Every clue type has one documented machine meaning, a wording template and an in-game preview; zero open wording defects at release | STRAT-VAL-001, APP-UX-002, APP-UX-003 |
| G3 | Enough to play | Case packs for all five tiers across all twelve settings; 436 cases are built (2026-11-25; about 200 was proposed on 2026-11-24); the launch figure is the owner's to set | STRAT-OBJ-001 |
| G4 | Honest money | No ads of any kind (owner ruling 2026-11-25). Paid once at the store, USD 3.49, everything open, nothing sold inside the game (owner ruling 2026-12-07; [Monetisation.md](Monetisation.md); until then a free download with one in-app unlock) | STRAT-MIS-001 |
| G5 | Notes that hold a deduction | Per-suspect candidate marks and crosses, with undo | APP-GAM-003 |
| G6 | Hints that teach | Each hint names the technique and the square | APP-GAM-006 |
| G7 | Quality gates | `flutter analyze` clean and `flutter test` green on every commit; generator dry-run reproduces the shipped packs | STRAT-OBJ-002, PROC-CMT-001 |
| G8 | Readable on a small phone | Every object and token readable on a 360 dp wide screen; no meaning carried by colour alone | APP-ACC-001, APP-AST-002 |
| G9 | Cleared to publish | Name and trademark check done; content rating confirmed for the lost-and-found theme (a theft until 2026-12-07, a murder theme until 2026-12-02, GEN-059) | STRAT-RSK-001, STRAT-RSK-003 |

## v2 directions

| Id | Direction | Note |
|---|---|---|
| H1 | ~~Daily case with streak~~ and a spoiler-free share card | The daily case and its streak were dropped on 2026-12-11 (see "Not planned" below); the share card stays open (TODO 48) |
| H2 | Languages | Overtaken on 2026-12-01: the owner chose eight languages (English UK and US, French, Polish, Portuguese of Brazil and of Portugal, Romanian, Spanish; Dutch and German are not among them), and all eight are in the game, six as unreviewed drafts (docs/features/Translation.md, TODO 142). Until then the plan was Spanish, Dutch and German first, the markets where the books sold out |
| H3 | Paid extras, if any | None: since 2026-12-07 nothing is sold inside the game (G4), and future packs come with the app unless the owner says otherwise when one is announced ([Monetisation.md](Monetisation.md)). Until 2026-12-08 this row asked whether extra statements or hints would ever be sold |
| H4 | Later rules | Two-time-slot timeline, testimony revealed as you place, weapon and motive, locked doors, conditional clues |
| H5 | iOS release | The scaffold includes iOS; nothing is tested there yet |
| H6 | Website page on jini.solutions | Kept in TODO.md by owner decision 2026-11-24 |

## Not planned (owner rulings)

| What | Ruled | Why |
|---|---|---|
| Notifications of any kind (reminders, "come back", new cases) | 2026-12-11 | The owner: "I don't think I'll want notifications enabled or daily puzzles". The game is bought once and played when the player wants: nothing calls them back. It also keeps the app free of the notification permission. |
| A daily case, with its streak and calendar | 2026-12-11 | The same words. Three competitors have one ([DailyCase.md](../features/DailyCase.md), kept as the record of the idea); a daily case asks the player to return on a schedule, which a paid, everything-open game does not need. Was v2 direction H1. |
