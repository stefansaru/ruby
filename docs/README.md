# Documentation map

Each file has one job. When two files disagree, the one named here as the owner of
the subject is right and the other is fixed.

Conventions (2026-11-24, taken from pushy and amethyst because they kept those
projects' docs true):

- Every rule carries its reason and its date.
- Present tense means now. What is no longer true moves to [History.md](History.md).
- Counts that live in code (how many cases, how many tests) are stated only where they
  are a decision or a measurement, with a date; elsewhere the doc names the file that
  holds them. (Revised 2026-11-25: the rule now says what is done.)
- Outstanding work is only in [../TODO.md](../TODO.md), and its finished items, with
  their numbers, in [../DONE.md](../DONE.md) (owner, 2026-12-08); known faults only in
  [../OpenIssues.md](../OpenIssues.md).

## The game

| File | Owns |
|---|---|
| [GameRules.md](GameRules.md) | The rules, the words with one meaning, every clue and case rule. The authority on behaviour. |
| [Techniques.md](Techniques.md) | The solving techniques, in order of difficulty; what each hint will explain. |
| [Settings.md](Settings.md) | The places, their areas and objects, and the naming rule. |
| [Levels.md](Levels.md) | The case text format, what a shipped case must satisfy, tiers, packs. |
| [Glossary.md](Glossary.md) | Terms used in docs and code. |

## The code

| File | Owns |
|---|---|
| [Architecture.md](Architecture.md) | Layers, files, tools, how a case flows from generator to pack. |
| [Testing.md](Testing.md) | The gates and the reason for each. |
| [testing/Tests.md](testing/Tests.md) | Inventory of the test files. |
| [testing/Coverage.md](testing/Coverage.md) | Line coverage per folder and file, the coverage floor (gate 5), and the lines left uncovered with their reasons. |
| [testing/ManualTestPlan.md](testing/ManualTestPlan.md) | Checks a person runs. |
| [testing/Exploratory.md](testing/Exploratory.md) | The rules explored by tests that draw their own inputs, the second witness, planted bugs, and charters for exploring by hand. |
| [testing/ClueCensus.md](testing/ClueCensus.md) | How often each family of statement is drawn over the shipped packs, which the generator never draws, and the proposed weights (TODO 5). |
| [Performance.md](Performance.md) | Measured generator and solver times. |
| [Art.md](Art.md) | What must be drawn, sheet formats, the art pipeline. |
| [Borders.md](Borders.md) | The walls, low edges and soft blends on the board instead of the dark area line: the owner's rulings R1 to R6 and Q1 to Q4, the area classes, the connection table, the pieces, the planner and the painter (built 2026-12-13 on branch `bravo-borders`, behind the `drawnBorders` switch); section 12 owns THE z-order of a grid, every layer bottom to top. |
| [ArtPipeline.md](ArtPipeline.md) | The PixelLab art process since 2026-12-13: eleven stages from plan to the phone, a gate each, the automatic checker (`tool/pixellab/check_art.py`), every lesson learned (L1 to L33) and History's period step. |
| [Sound.md](Sound.md) | The sound effects: the list and the style, the prompts, and how a file gets into the game. |
| [Licences.md](Licences.md) | What ships with the game that somebody else made: the four fonts and the packages, with their licences. |
| [architecture/ads/Ads.md](architecture/ads/Ads.md) | Retired 2026-11-25: the game carries no ads. Kept as a pointer. |

## Features (designs; see TODO for what is built)

| File | Owns |
|---|---|
| [features/Modes.md](features/Modes.md) | Detective, cat (cats and a mouse) and Christmas mode: the research, what changes, the proposed copy, what is open. Also the three-dots menu and heads or letters. |
| [features/Screens.md](features/Screens.md) | Landscape, tablets, Google TV and other sizes: what works, what does not, what each needs. |
| [features/Tutorial.md](features/Tutorial.md) | The Tutorial tab: the fifteen lessons, what each shows, how a lesson and its walkthrough steps are written and checked, the three tellings. |
| [features/BoardLife.md](features/BoardLife.md) | How the board draws the style guide (docs/ArtStyle.md): the drawing order with the heads last, a drawing on the art grid of 32 and its rise, the shadows shaped and lit, the reflections on ice and water, the floats, flames, creatures and weather, the Motion switch, the cost on a phone. |
| [features/Glossary.md](features/Glossary.md) | The glossary: the terms, their computed pictures, the linked words of a statement, the cards of objects. |
| [features/Translation.md](features/Translation.md) | The eight languages: which are built, why a language is code, the wording layer, the catalogue of everything it must say, what checks a language, the review prompts. |
| [features/Books.md](features/Books.md) | The printed and downloadable books: parts, cases, how they are made, the KDP and Etsy files, what is not done. |
| [features/BookCodes.md](features/BookCodes.md) | The codes of the book cases: the database, the drawing rule, freezing a book into the game, the Book door, the checks. |
| [features/Hints.md](features/Hints.md) | Hints (free): the hint told on the game's own grid one reason at a time, what a wrong placement is told, extra statements, what is left of the hint ladder. |
| [features/Feedback.md](features/Feedback.md) | Rating and feedback (the page, the email, Rate the game), Share the game, the store's review card once after the tenth solve, the Tutorial first for a new player. |
| [features/Notes.md](features/Notes.md) | Per-suspect notes and marks. |
| [features/DailyCase.md](features/DailyCase.md) | The shared daily case. |

## Why and for whom

| File | Owns |
|---|---|
| [strategy/VisionMissionValues.md](strategy/VisionMissionValues.md) | Vision, mission, values. |
| [strategy/Objectives.md](strategy/Objectives.md) | Measurable goals. |
| [strategy/MarketResearch.md](strategy/MarketResearch.md) | The genre, the twelve competitors, prices and models of rivals, sources. |
| [strategy/TargetAudience.md](strategy/TargetAudience.md) | Who plays, how, and what they pay for. |
| [strategy/PainPointsAndConcepts.md](strategy/PainPointsAndConcepts.md) | What players complain about and our answer to each. |
| [strategy/RiskAnalysis.md](strategy/RiskAnalysis.md) | Risks and mitigations. |
| [strategy/Monetisation.md](strategy/Monetisation.md) | No ads; paid once at the store (USD 3.49), nothing sold inside; price, comparables, what we will not do. |
| [marketing/](marketing/) | Launch campaign, reel scripts, store listing draft. |

## Requirements and process

| File | Owns |
|---|---|
| [requirements/Requirements.md](requirements/Requirements.md) | Entry point: strategy, app and process requirements, one file per id. |
| [requirements/gen/README.md](requirements/gen/README.md) | The machine-checked engine and generator register (GEN ids). |
| [process/CommitChecklist.md](process/CommitChecklist.md) | What to run before a commit. |
| [process/AddingALanguage.md](process/AddingALanguage.md) | The guide for a translator: which files, in what order, how to check, look at and review one language. |
| [process/DoneLog.md](process/DoneLog.md) | Finished work, by date. |
| [process/ArchitectureReview_2026-12-13.md](process/ArchitectureReview_2026-12-13.md) | The architecture review and robustness pass of stage 5: layering, sizes, duplicates, dead code, start-up, memory and the APK, what was done, the ranked proposals. |
| [process/Building.md](process/Building.md) | Building on another computer (the Mac mini): what git holds, the release key. |
| [process/ReleaseProcedure.md](process/ReleaseProcedure.md) | How a release goes out: one version for the app, Sapphire and the books, the pictures and texts, the release folder, publishing on Play, itch.io, KDP, Etsy and the website. |
| [process/Releases.md](process/Releases.md) | The codenames, versions and builds of every Play upload. |
| [History.md](History.md) | Decisions reversed and things no longer true. |
