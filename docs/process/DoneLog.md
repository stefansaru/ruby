# Done Log

Finished work, oldest first (by round, in the order the rounds landed). An item closed in `TODO.md` moves here with its
number, the date and, once committed, the commit. `TODO.md` holds only
outstanding work.

## Round 1 — foundations (2026-11-24)

Scope set by the owner on 2026-11-24: documentation, Flutter scaffold, the
pure-Dart engine and solver, the generator, a first set of generated case
packs, and tests. No playable UI and no ad code in this round.

Done on 2026-11-24:

- **Engine** (`lib/engine/`, pure Dart): the case model; clue types with one
  `holds` each; the case text format, whose parser is the validator; clue
  pieces shared by both solvers (`atoms.dart`); the exact solver (one solution
  or not); the logic solver (named techniques, recorded steps, accepts the
  player's placements); English clue wording.
- **Generator** (`lib/gen/`): scenes from twelve settings, clue choice until
  one placement is left, dropping of unneeded clues, six gates with a funnel,
  the campaign of pinned slots, pack rendering, and the honest check of a
  stored case (`gen_check.dart`).
- **Tools** (`tool/`): `generate_cases.dart` (with `--dry-run`, `--only`,
  `--probe`, `--verbose`), `check_cases.dart`, `show_case.dart`,
  `bench_gen.dart`, `write_sprite_prompts.py`.
- **Case packs** (`lib/data/cases_<tier>.dart`): tutorial, easy, normal, hard
  and expert, including two-grid, non-square, cut-corner, one-liar and
  no-touch cases. The dry run reproduces them byte for byte and every case
  passes the sweep. Counts live in `lib/gen/gen_campaign.dart`.
- **Tests** (`test/`, inventory in `docs/testing/Tests.md`): engine, generator,
  every shipped case, the layer rules, and the GEN register kept in step with
  the tests. Analyzer clean, suite green.
- **Docs:** game rules, techniques, levels, settings, glossary, art needs and
  draft sprite prompts, manual test plan, test inventory, and the GEN register
  (`docs/requirements/gen/`).

- Research: the source book's rules, glossary, FAQ and puzzle anatomy read
  from the owner's photos (kept in the ignored `input/` folder); twelve
  competing Play listings; the conventions of pushy, amethyst and day_ok.
- Owner decisions recorded: round scope; cosy bloodless murder tone; v1 rule
  set (core, multiple grids, irregular grids, new rules); pixel art through
  the pushy pipeline; website page deferred to TODO.
- Flutter project created (`com.jinisolutions.ruby`; Android, iOS, web);
  `input/` and `output/` ignored.
- Strategy docs: vision, mission and values; objectives; market research;
  target audience; pain points and concepts; risk analysis; monetisation.
- Feature designs (not built): hints, notes, daily case; advertising design.
- Marketing drafts: launch campaign, reel scripts, store listing.
- Process: commit checklist, this log.
- Requirements register: strategy, app and process layers, one file per id.

The first commit and push: 703bdc8, "Detective Sudoku round 1: docs, engine, generator,
case packs". The later rounds are not committed (2026-11-25).

Not built in this round, and not claimed: any playable screen, notes, hint
text or hint screen, coins, ads, the daily case, art, sound, translations, the
store release and the website page. They are in `TODO.md`.

## After the first play on a phone (2026-11-24)

- TODO 6 closed: each area lists the objects that belong in it; the generator and
  the shipped-case check keep to the list (GEN-029).
- The victim is always a V, listed last (GEN-030), and placed last by the solver
  and the hints (GEN-031).
- Easy cases need clue and single only; last in line moved to normal (GEN-032).
  All five packs regenerated.
- Playable draft: crosses on the row and column of a placed person; the hint says
  who and why before it gives the square.

## After the second play on a phone (2026-11-25)

- Train lamp replaced by a suitcase; titles from the setting (GEN-033); no unused doors or
  windows (GEN-034); extra statements in the case format and the generator (GEN-035);
  100 cases each in tutorial, easy, normal and hard; all packs regenerated.
- Statements as a checklist with tick and cross (GEN-036); "+" for one more statement;
  placed cards greyed; next person selected and scrolled to; tap on a placed person lifts
  them; hint card shorter and closable; area names on the grid.
- Cases made on request (GEN-037) with a button under each pack.
- Detective and cat mode as a wording switch; "How to play" sheet.
- Progress, mode and opened extras saved on the device (TODO 19, the saving part).
- Owner ruling: no ads. TODO items 27, 29 to 34 and 36 (coins, consent, banner, rewarded
  video, ad health, ad ids, audio check, AdMob account) are dropped, not done. Monetisation rewritten.
- Research recorded: non-murder puzzle books (docs/features/Modes.md); prices and audience
  (docs/strategy/Monetisation.md, TargetAudience.md, MarketResearch.md).

## The audit (2026-11-25)

- Docs audit: 15 groups of findings applied (stale "not built" statements, the full
  list of what `checkShipped` refuses, requirement statuses, "Covered by" lines, the
  sprite tool and Art.md learning the suitcase).
- Architecture audit: play decisions moved into `CaseSession`; shared rules given one
  home; `Tier` and `usedOpenings` moved to the engine; the architecture test rewritten
  as allowlists; `readHeader` for the case list.
- Code review: grid clipping on wide and short screens, taps after solving, liar and
  two-grid hints, the random button, parser values that can never be true, tool
  arguments, saved numbers that make no sense, starting without storage.
- Tests: 145 to 208; line coverage 95.6% to 99.96%.

## Exploratory tests (2026-11-25)

- A second witness for the rules (`test/support/oracle.dart`) and 35 exploratory tests in
  `test/explore/`: engine against oracle, solvers against the slow search, mirrors, a
  random player, sentences against clues, damaged text, random taps (GEN-038 to 041).
- `tool/plant_bugs.py`: 32 planted bugs, all caught after three gaps were closed.
- docs/testing/Exploratory.md: the rules explored, how to run deep, charters for a person.

## First art in the game (2026-11-25)

- Nine images from the owner in `sprites/`: floors, sit / indoor / outdoor objects, wide
  objects, people, icon, store banner, TV banner (TODO 38 in part, 39, 77).
- `tool/cut_sheets.py` cuts them into `assets/art/` (69 files) and the launcher icons.
- `lib/widgets/art.dart` loads them; the grid draws floors, objects (wide ones turned when
  upright), doors, windows and tokens with a letter badge; the cards show the token.
- `lib/data/floors.dart` is the one copy of "which floor an area has"; the prompt writer
  reads it.
- Prompts: cats sheet, TV banner, one combined file; wide objects top-down only.

## Art fixes after the first build with art, and Christmas mode (2026-11-26)

- Area names painted last; letter on the pawn's chest; faint disc (APP-UX-008).
- Cat mode is cats and a hidden mouse ("found the mouse").
- Cutter stopgaps: four dark floors lightened, the victim laid down without stars
  (APP-AST-004). Prompts for terrain, people and cats rewritten; `REDO` set.
- Christmas mode (APP-GAM-013, GEN-042): `Mode.christmas`, `lost` line in the case format,
  four places and a cast of eight in `lib/data/christmas.dart`, a generated pack of 48
  cases, menu entry and its own list, four art prompts, the cutter knows the sheets.
- `output/prompts/every_prompt.txt`: all fifteen prompts in one file.
- Evening: the eight new sheets cut and in the game (cats and mouse in cat mode, the
  Christmas cast, lost things, objects, sleigh and floors); `letterSpot` per token;
  art tests widened to cats and Christmas (TODO 38, 91, 92).

## Four finds per mode, Christmas levels (2026-11-26, later)

- `Find`, `findOf`, `countsVictimAsSomebody` in `lib/engine/wording.dart`: detective cases
  take turns through victim, wallet, gun, necklace; cat cases through mouse, kitten, fish,
  ball of wool. The packs are unchanged; 48 cases stay with somebody (GEN-043).
- Statements that count the silent piece name the thing; cards, hints and the solved line
  follow the find. The same wording serves the Christmas things.
- Christmas pack regenerated: 100 cases in four levels, level tabs, a random Christmas
  case per level (`randomChristmasConfig`, `RandomCases.christmasInBackground`).
- Art: `things` prompt (six drawings), the cutter knows the sheet, `Art.token` looks in
  `things/`; a thing without a drawing is a disc with "?".
- Tests: `test/engine/finds_test.dart`, Christmas levels and random case, two screen tests.

## Things sheet in, the letter below the face (2026-11-26, night)

- `sprites/things.png` from the owner, cut to `assets/art/things/`, listed in `pubspec.yaml`.
- The letter spot: `letterSpotRadius` 0.17 (was 0.2), every `letterSpot` moved down so
  its top is below the chin; the card avatar uses the same numbers.
- Prompts: `plate_rule` asks for a large blank plate in the lower half of every pawn;
  `people`, `cats` and `christmas_people` are in `REDO` and their prompts are drafts again.
- Later the same night: two rounds of new token sheets had discs of differing sizes, so
  the prompts ask for no disc at all (`letter_rule`) and for a standing victim; the cutter
  lays a standing victim down by itself (`VICTIM_STANDS` is gone).
- The sheets without a disc arrived (`input/new4`) and are cut; the victim is laid down by
  the cutter; `letterSpotRadius` 0.19 and new `letterSpot` numbers.

## Tutorial tab, Very easy (2026-11-26, night)

- The easiest tier is labelled "Very easy" (`tierLabel`); its id, cases and ticks are unchanged.
- Thirteen hand-written lessons (`tool/lessons.txt`, steps in `tool/write_lessons.py`,
  written to `lib/lessons/lessons.dart`), 161 steps; `lib/engine/lesson.dart` holds the
  model and `lessonProblems`; `lib/lessons/telling.dart` tells a lesson with the cast of
  the mode.
- `WalkthroughOverlay`: dimmed screen, holes, a card with Skip and Next or "Your move";
  `CaseScreen.lesson`; the Tutorial tab first in every mode.
- `findOf`: a lesson is about the first find of its mode. `tool/check_cases.dart` also
  checks the lessons. Architecture test: `lib/lessons/` may import engine and data.
- Tests: `test/data/lessons_test.dart`, `test/screens/lesson_test.dart`; older screen
  tests open the "Very easy" tab first.

## Glossary with pictures, linked words, the first books (2026-11-27)

- `lib/engine/glossary.dart`: 27 terms; a picture is a tiny scene and its lit squares are
  computed with `Clue.holds`; `termsOfClue`, `linkClue`, `linkedClue`.
- `lib/widgets/term_picture.dart` (picture, sheet, page), `ClueText.linked`; the case
  screen links the key words of every statement; menu entry "What the words mean".
- `CaseGrid(onPaper: true)` for printed maps; the grid names its font.
- Books: `lib/gen/gen_book.dart`, `tool/make_book_cases.dart`,
  `test/book/book_test.dart`, `tool/make_book.py` (Word files, PDFs exported by Word,
  promo squares). First full set written to `output/<stamp>/`.
- The generator accepts sides up to 15 (`GenConfig`). Measured: 10x10 expert in 1 to 5
  seconds, 12x12 in 20 to 60 seconds, 13x13 no case within 25 minutes.
- Docs: `features/Glossary.md`, `features/Books.md`, `Settings.md` "Proposed places".

## Very hard pack, sixteen more places, the translation brief (2026-11-27)

- Tier `huge`, shown as "Very hard": 60 cases, 20 each of 10x10, 11x11 and 12x12
  (`lib/data/cases_huge.dart`). No random case of it on the phone
  (`RandomCases.canMake`). The five older packs and the Christmas pack are unchanged.
- `lib/data/more_settings.dart`: sixteen places that wait for drawings, with
  `SettingDef.christmas` in place of seasons; `allSettings`, `floorOf`. In no pack.
  A place name may be several words (the grid is written with underscores).
- Three art prompts for the twenty-two new objects (`tool/write_sprite_prompts.py`).
- `tool/list_sentences.dart` and the brief for a translation reviewer
  (`output/translation/translation_review_prompt.md`), `docs/features/Translation.md`.
- A background study of why the generator does not reach 13x13 (`output/optimize/`).

## Mixed statements, doors onto buildings, the hint as a page (2026-11-29)

After the owner played normal-001 and a beach case on the phone (`input/problem7` to
`problem9`).

- GEN-025 rewritten: direction, offset, diagonal and distance are one kind of statement,
  and at most a third of a case, rounded up (`Family.relative`, `relativeCap`,
  `isRelative` in `lib/gen/gen_clues.dart`; the variety gate; `checkShipped`). The
  chooser draws a kind the case already has less often. A suspect's extra statements add
  one relative statement at most.
- GEN-044, new: a door needs an indoor area on one side and never opens onto water
  (`doorFits` in `lib/data/christmas.dart`, `_drawOpenings`, `misplacedDoor`).
- Every pack made again under both rules; no case is the one it was, so ticks saved on a
  phone point at other cases.
- The hint is a page (`lib/screens/hint_screen.dart`) told from `hintStory`
  (`lib/engine/hint_story.dart`): numbered steps, each a sentence over a small map with
  green squares, red crosses, arrows, a lit line, ringed objects; the last step covered
  until "Show the square". `GridPicture` and `GridPictureView` in
  `lib/widgets/term_picture.dart` draw the glossary's pictures and these. Inside a
  lesson's walkthrough the old two-tap card stays.
- Tests: `test/engine/hint_story_test.dart`; GEN-025 and GEN-044 in
  `test/gen/gen_test.dart`; the hint tests of `test/screens/play_test.dart` rewritten.

## The pinned button, one menu, heads or letters, long objects (2026-12-01)

After the owner played the build of 2026-11-30. What is no longer true is in
`docs/History.md`, section 2026-12-01.

- **Random case** on every tab: `_randomBar` in `lib/screens/home_screen.dart` pins
  "Generate a random case" under the Tutorial tab (a Very easy case) and every tier, Very
  hard included, in the three modes. `RandomCases.cancel` gives a wait up;
  `RandomCases.canMake` is removed. Words: `randomLabel`, `randomMaking`,
  `randomMakingLong`, `randomCancel`.
- **One menu**, `lib/screens/app_menu.dart` (`AppMenu`), on the case list and in a case:
  the three modes, Heads or Letters, Glossary. "How to play" is out of the app; "What the
  words mean" is "Glossary". Changing the mode in a case tells it again at once; a lesson
  offers no modes.
- **Heads or letters** (`Progress.heads`, saved as `tokens`): `pieceOf`, `Piece` and
  `Art.head` in `lib/widgets/art.dart`, `paintPiece` and `PieceView` in
  `lib/widgets/piece.dart`. The head is cut out of the whole figure until the head sheets
  exist. `letterSpot` is left to the books.
- **Dense tile floor**: `denseFloors` and `Art.floorRepeat`; the grid draws the tile
  floor three by three per square.
- **Glossary**: the term "In" (28 terms); object words of a statement are links
  (`linkObjects`, `objectOfLink`); `ObjectCard`, and a section "Objects" on the Glossary
  page. TODO 69 closed by GEN-046 (below); APP-UX-004 moved on, not finished.
- **GEN-045**, new: a landmark stands once in an area (`landmarks`, `KindSpec.once`).
- **GEN-046**, new: long and cornered objects (`Shape`, `KindSpec.shape`, `_lies` in
  `lib/gen/gen_scene.dart`, `lib/engine/objects.dart`, `misshapenObject`). Nine objects:
  long table, counter, bookcase, hedge, long sofa, long bench, fence, corner sofa, corner
  counter, in areas of the twelve everyday and the four Christmas places. The parser
  refuses an object of more than three squares.
- **Frost is Frosty**; the Christmas title adjective "Frosty" is "Icy".
- **All seven packs made again** (496 cases in six tiers, 100 Christmas cases).
- **Art** (`docs/Art.md` section 12): prompts for new images in
  `output/prompts/new_2026-12-01.txt`; the cutter knows them. None is drawn. (Five
  that morning; twelve by the evening: `heads_women_1`, `heads_women_2`, `heads_men_1`,
  `heads_men_2`, `heads_cats_1`, `heads_cats_2`, `heads_christmas`, `overlays`,
  `christmas_lost`, `objects_long`, `floor_tile`, `floor_festive_carpet`.)
- **Tests**: the menu test and "the random case button is under every list" in
  `test/screens/play_test.dart`; the wait and Cancel in `test/data/huge_test.dart`;
  objects and "in" in `test/widgets/glossary_test.dart`; heads, letters and tiles in
  `test/widgets/art_test.dart`; GEN-045 and GEN-046 in `test/gen/gen_test.dart` and
  `test/data/packs_test.dart`; `test/screens/look_shots_test.dart` writes pictures of
  the screens when `RUBY_SHOTS` is set.
- **Docs**: every doc that spoke of these subjects; `Settings.md` tables written again
  from the code, with the Christmas places for the first time; MT-18 in the manual plan.
- **Planned and not built**: the "Language" menu entry and eight languages
  (`docs/features/Translation.md`, TODO 115).

## A hundred everywhere, five hundred at Christmas, looks, on is not beside (2026-12-01, afternoon)

The owner's second round of rulings of the day. What is no longer true is in
`docs/History.md`, "The afternoon of 2026-12-01".

- **GEN-047** carried through: the object someone is on is not beside them, is not seen
  by them and is not in their row. No liar says "beside" the kind of object they are on.
  `test/data/packs_test.dart` reads every pack for it.
- **Expert and Very hard: 100 cases each** (`_plan`: 34/22/22/22 and 34/33/33).
  `_hugeReseed` searched again for 100 slots: 37 are moved on.
- **Christmas: 500 cases on five levels** with the shapes of the everyday levels
  (`christmasTiers`, `_christmasShapes`, `christmasCampaign`, `christmasSlot`,
  `randomChristmasConfig`), **ten lost things** and **fifty adjectives** (500 different
  titles), **looks**: glasses and scarves (`looksOf`, `_christmasPeople`,
  `CastMember.wears`, `checkShipped`). GEN-042 rewritten.
- **Looks drawn by the game**: `PieceLook`, `LookTemplate`, `paintLooks` and the marks on
  lettered discs (`lib/widgets/art.dart`, `lib/widgets/piece.dart`). Stand-ins until the
  `overlays` sheet is drawn.
- **Very hard on request**: a seed is given up after 30 seconds
  (`RandomCases.seedLimit`); `tool/try_slot.dart` also tries a Christmas slot and a
  random seed.
- **All seven packs made again**: 600 everyday cases in six tiers, 500 Christmas cases in
  five. Measured: tutorial under 1 s, easy 2 s, normal 10 s, hard 6 s, expert 11 s,
  christmas 20 s, huge 4 min 23 s. Counts in `output/progress/stats_2026-12-01.txt`: a
  long or cornered object in 804 of the 1100 cases; a look counted in 30 of the
  Christmas Hard cases and 27 of the Christmas Expert ones; no statement about men,
  women or hats at Christmas; no area with two of a landmark; no case over a third
  relative.
- **Tests**: see `docs/testing/Tests.md`, "Added in the second round of 2026-12-01". The
  whole suite ran in about forty seconds after the Very hard seeds of the tests were
  pinned (it had been over forty minutes).
- **Docs**: Levels, Modes, GameRules, both glossaries, GEN-042, GEN-047, APP-UX-008,
  APP-ACC-001, Architecture, Tests, MT-19 in the manual plan, History, TODO 116 to 118.
- **Not done**: no drawing of a head, a look or a new lost thing exists; the folders
  `people_heads/`, `cats_heads/`, `christmas_heads/` and `overlays/` are not in
  `pubspec.yaml` (a folder that does not exist cannot be listed); nothing of this round
  has been seen on a phone.

## The wording layer, English (UK) and (US), the Language menu (2026-12-01, evening)

The owner's ruling of the day: eight languages chosen in the menu, everything
translated, drafts by the agent, a review prompt per language. This round built the
layer and the two Englishes, so that the other six can each be written in their own
folder. `docs/features/Translation.md`, `docs/process/AddingALanguage.md`.

- **The layer** (`lib/engine/lang/`): `Language`; `Wording`, one member per thing the
  game says; `WordingBase`; the marks (`**bold**`, `[[term|words]]`); `words`, the
  wording in use, and `setLanguage`; `catalogue()`, the list of everything a wording
  must say (3,203 entries); `WordingTodo` and a stub for each of French, Polish,
  Portuguese (two), Romanian, Spanish.
- **English (UK)** moved from `wording.dart`, `glossary.dart` and the screens into
  `lang/en/`, unchanged: every sentence, link, title, hint, glossary text and lesson
  step of all 1113 cases and lessons was dumped before and after (94,064 lines) and the
  two files are identical.
- **English (US)**: the differences only (`en_us.dart`); TODO 119 lists them.
- **Screens and widgets** hold no word: home, case, hint page, glossary, object cards,
  walkthrough, menu, the names drawn on the grid.
- **The Language entry** in the three-dots menu with a list of flag and name, the tick
  on the one in use; the whole app changes at once; `Progress.language` saves it;
  a fresh install takes the phone's language or English (US); `flutter_localizations`
  for Flutter's own words.
- **Glossary links** are marks written by the wording; the regular expressions are gone.
- **Lessons**: a line is translated by a table keyed by its English; a placeholder may
  ask for a form (`{V:acc}`).
- **Titles**: `lib/data/title_words.dart`; a language builds a title from its parts.
- **Tests** (`test/lang/`, `test/support/`): 37 more, about 12 seconds of work, no
  longer on the clock (the files run side by side: the suite took 29 s before and
  30 s after). See `docs/testing/Tests.md`.
- **Tools**: `tool/write_review.dart`; `test/screens/language_shots_test.dart` writes
  pictures of one language.
- **Written to `output/translation/`**: `review_en-GB.md`, `review_en-GB_forms.md`,
  `review_en-US.md`, `review_all.md`.
- **No pack changed**: the dry run says "unchanged" for all seven.
- **Not done**: the six languages; any review; a look on a phone; the books in another
  language. The book export could not be compared before and after: the book cases in
  `output/book/cases/` are of 2026-11-26 and no longer parse (TODO 114); the functions
  it calls are covered by the dump.

## The owner's third round of 2026-12-01 (late evening)

Not committed. The progress note is `output/progress/round2_2026-12-01.md`.

- **The new art is in the game.** `pubspec.yaml` lists the four new folders (TODO 118);
  heads of one's own, used whole; looks from numbered series by the person's letter;
  a drawing per way a long object lies, with variants, and the first drawing turned
  where one is missing; the tile floor at its own size (`denseFloors` empty). Closes the
  agent's part of TODO 111.
- **The silent piece has a gold ring** in every mode and both views (the agent's
  choice, TODO 122).
- **The same looks and the same statements in every mode**: hat, glasses and scarf;
  Christmas counts men and women; what is lost is a thing (`Person.isThing`). GEN-042
  rewritten.
- **Christmas: twelve in the cast, six levels, 600 cases, a toy drum for the reindeer,
  sixty adjectives.** `wears` is the five hats drawn into today's heads.
- **Long objects in every room.** The plan of 45 objects applied to the sixteen places:
  27 new kinds, eleven new landmarks, digits as codes in four places, and a new way an
  area chooses its kinds (GEN-045, GEN-046).
- **All seven packs made again**, with 32 pinned seeds for Very hard and 26 for
  Christmas Very hard: 1200 cases, all sound (`tool/check_cases.dart`).
- **Fonts and licences** (built by the coordinator that evening): tests, `docs/Licences.md`,
  and two faults in `themeFor` mended (the pixel fonts were not enlarged in a release
  build; changing the font failed an assertion in a debug build).
- **English**: "some reeds" for the one plural object; nothing new differs in American
  English.
- Tests 412 (348 that afternoon); pictures in `output/shots_r2/`.

## The owner's fourth round of 2026-12-01 (night): fonts, numbers, right and wrong, hints on the grid

Not committed. The progress note is `output/progress/app_round_2026-12-01.md`. Requirements
written first: APP-UX-009, APP-UX-010, APP-GAM-014, APP-GAM-015, APP-GAM-006 rewritten.
Nothing has been seen on a phone (TODO 127); the copy is proposed (TODO 128).

- **A. The fonts are fixed.** `lib/theme/faces.dart` (the four faces by their job,
  `boldOf`); `themeFor()` in `lib/main.dart`; `ClueText`; the painters. VT323 for text,
  Jersey 15 for everything bold, Geist Pixel (Square) for letters on the grid, Tiny5 for
  area names and grid numbers. The "Font" entry, `Progress.font`, `fontLabel`,
  `fontDeviceLabel` and `deviceFont` are gone. Geist Pixel is declared in `pubspec.yaml`
  and its licence is the fourth on the licence page (`fontLicenceFiles`). Closes TODO 126
  as moot.
- **B. The numbered grid.** Columns are numbers in every statement, hint, card, lesson
  and glossary text; `Wording.square` and `WordingBase.squareName` ("column 2, row 3").
  `GridGeometry` (`lib/widgets/case_grid.dart`) with a margin of 0.22 of a square on four
  sides, small numbers in Tiny5, and none of either when `Progress.gridNumbers` is off
  (menu entry "Grid numbers", key `grid_numbers`). `GridPicture.numbers` for the
  glossary. The lessons: `{sq:D3}` (`lessonWord('sq', ...)`), about 75 lines retold in
  `tool/write_lessons.py`, `lib/lessons/lessons.dart` written again (159 steps). A lesson
  always shows its numbers.
- **C. Right and wrong at once.** `Standing`, `standingGreen`, `standingRed` and the
  badge in `lib/widgets/piece.dart`; the grid and the card pass `CaseSession.misplaced`.
  `CaseSession.tap` keeps the selection after a wrong placement and the screen does not
  scroll; `crossedOut` counts only people on their own squares; the ring for a clash is
  gone. `Clash` and `CaseDef.clashOf` in `lib/engine/model.dart`.
- **D. Hints on the game's own grid.** `lib/engine/hint_story.dart` rewritten as
  `hintWalk` (`HintWalk`, `WalkStep`, `WalkCause`, `WrongReason`); nine members of
  `Wording` for its sentences, seven of the hint page removed
  (`lib/engine/lang/words.dart`, `en/en_story.dart`, `catalogue.dart`). `GridMarks` and
  the marks layer of `case_grid.dart`; the lamp, `_hintBar`, `_marks` and the pulse in
  `lib/screens/case_screen.dart`. `lib/screens/hint_screen.dart`,
  `test/engine/hint_story_test.dart` and `test/screens/hint_shots_test.dart` deleted;
  `GridPicture` lost what only the page used. Lesson 2 walks the hint (`Act.hintNext` in
  `lib/engine/lesson.dart`). Closes TODO 107 as moot.
- **Also:** `Art` takes the drawings of a look that exist, whatever their numbers
  (`lib/widgets/art.dart`); the book test writes answer squares as "column 2, row 3"
  (`test/book/book_test.dart`; the books themselves were not made again, TODO 131).
- **Tests:** new `test/engine/hint_walk_test.dart`, `test/screens/hint_bar_test.dart`,
  `numbers_test.dart`, `fonts_test.dart`, `test/widgets/standing_test.dart`,
  `test/lessons/lesson_words_test.dart`, helpers `test/support/taps.dart`,
  `lesson_play.dart`, `fonts.dart`; `menu_test.dart` and `lesson_test.dart` rewritten;
  the wording, walk and shots tests follow. Pictures in `output/shots/app_round/`.
- **Measured** on the packs as made again that night: 8540 hint walks over 1213 cases,
  4.32 steps on average, 32 at most, one ended by the fallback step
  (`christmas-expert-077`, a liar case the solver cannot go on from once three people
  are placed; TODO 133). Before the remake: none, 4.37 on average, 34 at most.
- **After the art and the packs came in the same night:** `Art` takes the drawings of a
  look from the files that exist (`hat_01`, `hat_02`, `hat_04` is a series of three; it
  used to end at the first gap), `test/widgets/standing_test.dart`; the object card says
  "It covers 2 or 3 squares." for an object of two sizes and leaves out "Someone on one
  of them is on it, not beside it." for one that blocks (`Wording.objectCovers(squares,
  {most, sit})`, `test/widgets/object_card_test.dart`); the tick of a badge is two
  lines, not a path, so that the tabs of the area names stay the only paths on a grid.
- **Gates on the settled tree:** analyze clean; 441 tests pass; 1213 cases sound;
  release APK built (not installed).

## 2026-12-01 (night) — the generator's round 3: rooms that show their thing

Written here by the app agent from the generator agent's note
(`output/progress/round3_gen_2026-12-01.md`), which was not allowed to edit this file.

- **GEN-048, new:** a room named after a thing shows at least one of it
  (`AreaSpec.must` in `lib/data/settings.dart` and `christmas.dart`; `drawScene` lays a
  must kind first; `checkShipped` refuses a bare room, `bareRoom`). 66 of the 102 areas
  have a must set. All 102 rooms were read one by one and the owner approved the
  recommendations (`output/room_audit_2026-12-01.md`).
- **GEN-046, amended:** one object name may have more than one shape: a fence is straight
  or turns a corner, a hedge covers two squares or three (`KindSpec.also`,
  `objectSquareCounts`).
- **Data:** nine new objects (pine tree, apple tree, rose bush, dune, duck, swim ring,
  beach ball, paint pot, big rock); the hotel's "Room 1" and "Room 2" are "Suite" and
  "Attic"; the Dunes lie on sand; the Christmas cast is cut bare (`CastMember.wears`
  empty), every look is laid on by the game. English names: the key `fir tree` is shown
  as "Christmas tree"; American English says "paint can" for the paint pot.
- **Packs:** all seven made again (600 everyday and 600 Christmas cases, 13 lessons
  unchanged); 0 of 4074 areas with a must set are bare; `check_cases`: all 1213 sound.
  Ticks saved on a phone point at other cases again.
- **Lessons:** exempt from GEN-048 and not refurnished (TODO 135).

## 2026-12-01 — the fifth round: the magnifying glass, sound, a seam for the art of the screens

- **APP-GAM-016, new: the magnifying glass.** `CaseSession.lastPiece` and `lastSquare`
  say when (one piece waits, the others are right, the board leaves one square) and
  where. `CaseScreen` waits five seconds without a touch (a `Listener` round the
  screen), then the glass pops in; any touch takes it away; the last piece on that
  square: it lingers 0.45 s, pops out, and the piece pulses (38 times, then rests).
  Drawn by the grid (`_GridPainter._glass`), so it is enlarged with it; a glass of the
  game's own to the geometry of the drawing to come (`UiArt`, docs/Art.md 12.10).
  1180 of the 1213 cases show it; 33 leave several squares and do not.
- **APP-UX-011, new: sound.** `lib/services/sounds.dart` (`Sfx`, `Sounds`,
  `effectsOfTap`), the package `audioplayers` (MIT), `Progress.sound` and the menu
  entry "Sound", the calls in the three screens, `tool/convert_sounds.py`
  (`sounds/` to `assets/sounds/`, WAV mono 22 kHz, with ffmpeg). No file exists yet.
- **A seam for the art of the screens:** `Art.ui_(name)` and `lib/widgets/ui_art.dart`;
  used for the badge of a placed piece, the marks of a statement and the glass. The
  places still to switch are TODO 139.
- **Follow-ups:** the zoom's reset button is in the bar; a pinch with a hint open is
  tested; "Last step" in the bar of a long hint; `test/screens/lesson_test.dart` was
  never committed, so there is nothing to diff it against (TODO 141).
- **For the translators:** `docs/process/AddingALanguage.md` has the full list of the
  members of `Wording`, what the hint sentences ask of a grammar, and the commands as
  tried on the stub `fr`.
- **Tests:** `test/engine/last_square_test.dart`, `test/screens/magnifier_test.dart`,
  `test/services/sounds_test.dart`, one more in `zoom_test.dart`. Pictures:
  `output/shots/app_round/glass_*.png`.

## 2026-12-01 (night) — the shared wording layer after the six translations

Two agents in turn (the first was stopped by a usage limit; notes in
`output/progress/layer_fixes_2026-12-01.md`).

- **Room names with their place** (`name`/`forms` take `place`): Cabin, Hall, Path, Pond
  and Yard said per place where a language needs it, in all six languages.
- **Agreement and story** passed where the translators needed them: the person to
  `noticeMisplaced`/`noticeFitsButWrong`, the object to `objectSits`/`objectBlocks`/
  `objectCovers`, the mode to `rules` and `packLine`; a lesson's `teaches` line is
  filled like its steps. `sortKey` for the glossary's order.
- **The owner's ruling of the evening (approved, with its one English change)**: cats
  counted as cat/male/female, Christmas as friend/boy/girl, in every language; a counted
  mouse is no cat. English, French and Polish rewritten for it (Spanish, Portuguese and
  Romanian had it); Polish cats "samiec/samica", "zwierzak" with the mouse; Polish
  "pan/pani" and "postać" kept at Christmas (TODO 145).
- **Layouts for long words**: the walkthrough card and the hint bar wrap; a long title
  takes two lines in the app bar (`lib/widgets/bar_title.dart`).
- **Loose ends**: art_test's `awaited` emptied (every drawing exists),
  `- assets/art/ui/` in `pubspec.yaml`, `drawnLostThings` 10, `letterSpot` removed,
  layer_test knows a stub by its class. TODO 132 closed.
- **Review files**: "Forms most worth a native eye" at the top of each,
  `review_pt-PT_differences.md`; all regenerated.
- **For the owner**: TODO 142 (native review), 143 (cast names, options in
  Translation.md), 144 (English copy found by the translators), 145, 146, 147 (books
  again).
- **Tests**: `test/lang/story_words_test.dart` (new), `test/screens/narrow_test.dart`
  (new), the witness `test/explore/words_test.dart` reads the cats and Christmas (W6),
  English expectations of `christmas_test.dart`, `lessons_test.dart` and
  `finds_test.dart` moved to the ruling; a shot of the longest title per language in
  `language_shots_test.dart`.

## 2026-12-01 — the sixth round: the screens in the game's own pixel art

The owner asked for "the UI elements ... in the same pixelated style"; the art was cut
the same day (docs/Art.md 12.10). APP-UX-012.

- **TODO 139 closed.** Every place it listed draws with the art: paper behind the list,
  the case and the glossary; the wooden bar with drawn icons at the top of every
  screen (the back arrow through the theme); drawn tabs; the random bar with a pixel
  button and the dice; list rows ending in the solved seal or an arrow; the menu's
  icons on a pale menu with a dark edge; the list of languages on a card; a person's
  card as a panel (pale, red frame when selected, grey when done), its "+", the
  "Incorrectly placed." warning; the statement marks at 20 px; the hint bar, the
  notices and the lesson card as the pinned note with a pixel Next and a drawn
  close; the solved card framed, with the rosette, the green stamp with the words
  written in at its tilt, and the star burst played once (not with reduced motion);
  the magnifier's lens clips the piece under it.
- **The kit**: `lib/widgets/ui_art.dart` (`UiIcon`, `NineSlice`, `PaperBackground`,
  `PixelButton`, `PixelAppBar`, `PixelTabBar`, `SolvedStamp`), `readPanels` and
  `Art.panel` in `art.dart`. Every widget falls back to its Material drawing.
- **Accessibility**: the "+" and the two close buttons had a compact density that
  made them 40 px; now 48. Contrast of every text on every panel checked by a test.
- **Tests**: `test/widgets/ui_art_test.dart` (new, 11), pictures in
  `test/screens/ui_art_shots_test.dart` (new; `output/shots/ui_art/`); the tests
  that found the bar's buttons by their Material icon find them by tooltip.

## 2026-12-01 (night) — the docs audit

Audit 1 of 4 (the owner asked: "please audit the docs to make sure they are still up to
date and consistent"; ruling: fix all, report after). Notes in
`output/progress/audit_docs_2026-12-01.md`.

- **TODO items found done and marked closed:** 44 and 45 (the six languages and their
  names, written as agent drafts; the review is 142), 90 (the `ui` art, with TODO 139),
  95 ("person" wording, settled by the ruling of the evening), 114 and 147 (the books
  made again on 2026-12-01), 121 (the thirty-one images, all cut). 41 and 105 point to
  138 and 142. New: 151 to 153 (the books before a sale, a printed proof, the books' copy).
- **CLAUDE.md "State"** rewritten from the code: the screens are drawn, the books were
  made again, sound has no file, six languages are unreviewed.
- The list "Waiting on the owner right now" is rewritten short; it and "Parked" are at
  the end of TODO.md, after the items 133 onwards, which have a heading of their own.

## 2026-12-01 (late) — the owner's rulings by multiple choice

Eight rulings (progress note `output/progress/rulings_late_2026-12-01.md`); each is
recorded with its date in the requirement it touches, and what stopped being true is in
`docs/History.md`.

- **Languages:** the six drafts stay on the menu while the owner tests; only reviewed
  languages go into a release (APP-L10N-002 amended; TODO 119, 142, 115). Cast names
  stay English for now (TODO 143 closed). Polish "pan/pani" and "postać" at Christmas
  accepted (TODO 145 closed; Modes.md, Translation.md).
- **Statement ticks:** automatic, as built (GEN-036); APP-UX-007 retired. Its case-wide
  group is TODO 157.
- **Start again asks first** (APP-GAM-005): "Clear the board?" with "Clear" and
  "Cancel" on the drawn card (`askClearBoard`, `lib/screens/case_screen.dart`), not on
  an empty board (`CaseSession.empty`), not inside a walkthrough step (lesson 2 stays
  as it was). Three new wording members in all eight languages.
- **No submit** (APP-GAM-002; TODO 67 closed). **All open** (APP-GAM-009): the unlock by
  order retired; `test/screens/unlock_test.dart` opens every case of every pack.
- **The sixteen waiting places**: prepared by another agent, added later (TODO 103).
- **"Generate another"** on the solved card of a case made on request (owner's request
  of the same night; GEN-037): another case of the same level and story replaces the
  solved one, with the home button's wait, Cancel and notice. `Wording.randomAnother`
  in all eight languages.
- For the owner, from the robustness audit: TODO 156 (two decisions the case screen
  makes itself).
- **Tests:** `test/screens/restart_test.dart` (new, 11), `test/screens/unlock_test.dart`
  (new, 2); `test/support/walk.dart` sees the question in every language and places
  pieces by tapping the top of a card (a tap in the middle could land on a linked word
  in a long language); `test/screens/play_test.dart` answers the question.

## 2026-12-01 (late) — ticks among the placed, two drawings of a kind

Two rulings of the owner (progress note `output/progress/app_ticks_variants_2026-12-01.md`).

- **Ticks among the placed** (GEN-036 rewritten): `CaseSession.markOf` ticks a
  statement about everybody else ("the only one", "everyone except", "alone", "alone
  with", "others", counts, groups, "more in A than in B") when it holds among the people
  placed; the tick can turn into a cross. Crosses only when no later placement can mend
  them (a count passed or out of reach), so a correct board still shows none. A relation
  and "alone with" wait for the people they name; a general statement for somebody it
  speaks of. `victimMark` the same way. The hint walk and the magnifying glass do not
  read marks (checked).
- **Two drawings of a kind** (APP-UX-013, new): `variantsOf` in `lib/widgets/art.dart`;
  objects drawn alike alternate in a room and never share a drawing where they touch.
  `Art.object(kind, variant)` looks for `objects/<name>_2.png` (none cut yet; the art
  agent writes their prompts). The glossary shows the first drawing; the books draw
  their maps with `CaseGrid` and follow.
- **Tests:** `session_test` (five new), `art_test` (two new, one gone), `play_test` P6,
  `round3_test` (two changed); `tool/plant_bugs.py` two bugs rewritten.
- **Docs:** GEN-036, APP-UX-013 and its row in Requirements.md, Screens.md, Hints.md,
  Architecture.md, Exploratory.md, Tests.md, ManualTestPlan MT-29, History, TODO.

## Problems 20 to 23 (2026-12-01, night)

- GEN-049: no "beside / on N sides / sees / in her row" a kind said of someone standing on
  that kind (problem 20); 43 shipped statements removed by remaking the packs.
- Counters only in food rooms; shelves only in kitchens, pantries, shops and stores; the
  bookcase in the Library, Bank and Halls (problems 21, 23; 20 rooms).
- GEN-036 rewritten: ticks judged on the people placed; a tick may turn into a cross,
  a cross is final (problem 22).
- APP-UX-013: objects of a kind alternate their two drawings in a room; touching ones
  never share one.
- All seven packs and both Very hard seed tables made again (36 and 28 pinned); five
  gates green.


## The view round (2026-12-01, evening; problems 24 to 31)

- **Pieces** (APP-GAM-015 amended, APP-UX-014 new): no tick on a right piece, a cross on
  a wrong one; faces whole with an edge of green or red hugging their shape, white
  outside it, the silent piece's gold kept; letters black on the cards, the disc in the
  middle of its square and the letter's ink in the middle of the disc
  (`lib/widgets/ink.dart`).
- **Crosses** black, in `boardInk` with the walls; **the player's own crosses** by a long
  press (APP-GAM-017, `CaseSession.notes`, `toggleNote`).
- **Numbers round the grid** at an even distance from the border on all four sides
  (APP-UX-010 amended).
- **Solved card**: one button across it; "Back to the list" gone (APP-UX-012).
- **Sound** (APP-UX-011): the media stream on Android (it was the ringtone stream, muted
  on vibrate), ambient on iOS, one player per effect, failures logged in debug.
- **TODO**: 138 updated; 163 (a look per mode), 164 (dune), 165 (keep a board in
  progress), 166 (judge on the phone), 167 (cross badge or dashed edge) new.
- **Tests**: `ink_test`, `notes_test`, `view_round_shots_test` new; `standing_test`
  rewritten; `session_test`, `sounds_test` added to; `magnifier_test`, `edges_test`,
  `restart_test` changed. Docs: History, Tests.md, ManualTestPlan MT-30 to MT-32,
  Sound.md, Screens.md, Notes.md, the requirements and their index.

## The hint round (2026-12-01, evening; the hint agent)

- Problems 24 to 29: one step per statement, highlights, a true crossing sentence,
  Previous, the Parasol dependency fix; new `test/engine/hint_reach_test.dart`; walks
  4.76 steps on average, 32 at most, no fallback.

## The view round, later items (2026-12-01, evening; problem 32 and two rulings)

- The silent piece is a letter in the letters view (`V`; `?` at Christmas), its drawing
  with faces and on printed maps (`pieceOf(drawnThing:)`, `pieceLetter` = the id).
- The cards' "+" is the lightbulb (`UiArt.hint`).
- The object card's sentence for objects of several squares one can be on: the owner's
  English for the bed with each object's name; es, fr, pl, pt, ro the same meaning.

## Problem 33 (2026-12-01, night)

- GEN-050: only the diving board has a fixed end (Art.md 12.17); the generator, the pack
  check and a mirrored drawing (`lib/widgets/anchors.dart`) keep its plate on the pool's
  edge; 25 Hotel cases remade, Very hard seeds 70 -> 5 and 94 -> 4; gates green.

## The lessons round (2026-12-02; the lessons agent)

- The owner's rulings of 2026-12-02 on the lessons (APP-GAM-008, amended): one card at
  the end (tips in the solved card, `LessonStep.tip`, the "Solved" steps gone), the card
  never over a lit place (measured, checked at 360 x 780 and 411 x 914 for every step),
  Back asks "Leave the lesson?" (eight languages), a missed tap pulses and shakes
  (reduced motion respected), lesson 9's two lines as approved, lesson 11 lights one
  square, lesson 4's barrel lit. New `test/lessons/lesson_screen_test.dart`.

## The generator's misfits round (2026-12-02; the generator agent)

- The emulator sweep's misfits removed per the owner's rulings, every room audited
  against its drawings, GEN-051 a pier touches water, all packs made again, both Very
  hard seed tables searched (28 and 31 slots), gates green.
- The owner's second ruling, "Please remove all the misfits": every borderline object
  out of the pack places and the waiting places; the bookshelf and the kitchen worktop
  in as kinds (names in all languages, agent drafts); the service counter only in the
  waiting places until its lying drawing comes; fourteen rooms listed for a drawing; all
  packs made again with both seed tables searched.

## The play round (2026-12-02; the play-screen agent)

- Tabs under people, doors and windows, see-through over objects, a minimum size and an
  ellipsis; a "Wrong square:" line in 8 languages from the hint's first reason
  (`lib/engine/wrong_square.dart`); random cases made ahead
  (`lib/services/ready_cases.dart`, APP-GAM-018); row numbers once between two grids;
  doors and windows kept out of the number margin; object drawings clipped to their
  squares; list counts consistent across modes.

## The looks of the modes (2026-12-02; the themes agent)

- APP-UX-015, approach (c) as the owner chose: a `ModeLook` theme extension per mode
  (paper, ink, accent, where the ornaments go), the app's theme following the mode and
  the art, the ornaments of `assets/art/ui/ornaments/<mode>/` laid by their
  `ornaments.json` (a band of the wood above the bar's title, the top corners of the
  hint note and of the solved card), a drawing of the kit per mode as `<name>_<mode>`.
  Christmas complete, cats with what is drawn; the peeking cats show by themselves when
  cut. New `test/widgets/mode_look_test.dart`, `test/screens/mode_look_screens_test.dart`,
  pictures in `output/shots/themes/`; the two ornament folders added to `pubspec.yaml`.

## The hint order round (2026-12-02; the hint agent)

- TODO 184 and 185 closed: GEN-052 written first (a walk uses nothing it has not shown),
  APP-GAM-006 amended; `lib/engine/hint_support.dart` works out what each square a
  solver step rules out rests on; `hintWalk` tells the closure of what the person's
  squares need, shows only what follows from what was shown, and others' marks as
  shown; `deadEnd` in the solver; a permanent leap test (`hint_honest_test.dart`). The
  campaign sweep: 0 steps resting on something not shown (before 1296 and 1569 walks).
- From TODO 186: a dead end names its contradiction, a group names its people and lines,
  "its area" for the victim's rule, areas of "more ... than ..." and of the lie lit, a
  statement told again merged where nothing in between needs it, "Wrong square: that
  breaks her statement (about X)", wrong-square walks only what the square rests on.
- TODO 175: lesson 2's two hint steps shortened (owner's ruling), the lesson card 4 px
  tighter; nothing scrolls at 360 x 780.

## The map viewers' round (2026-12-02 evening; the generator agent)

- The owner's rulings on the three map viewers (`output/campaign_2026-12-02/viewer_*.md`):
  GEN-053 (a footbridge crosses water), GEN-054 (an outdoor room reaches the open air),
  GEN-055 (water rooms of four squares), GEN-056 (two of a kind in a room at most, long
  ones of a kind never touch), GEN-057 (grid names agree with their rooms; TODO 7 closed),
  GEN-058 (only what belongs on ice on an ice floor), GEN-051 at two squares; the long
  bench, corner bench and hedge shown in their first drawing where the second
  contradicts the room, touching one-square objects always differ (APP-UX-013); the
  Camp's Field grass; the hotel's school desk out (the Lobby has the service counter).
- New kinds from input/new14: the service counter lying (TODO 182 closed), cargo pallet,
  cargo net, haystack, work table, rock pool, beach grass, lane rope, ball basket; names
  in every language (drafts).
- All seven packs made again, both Very hard seed tables searched in full; before and
  after counts in `output/mapsense_2026-12-02/`. Extras that would make a case harder
  for the logic solver are let go (GEN-035; hard-068 broke GEN-039 S3).

- (Hint order round, evening of 2026-12-02) TODO 129 closed by the owner ("Leave them long, as long as they explain clearly step by step, what is going on"); the group sentence in the owner's simpler form in all eight languages; "dead end" no longer said to a player (the fallback: "One square for **Anna** cannot work, so it is ruled out.").
- (Hint order round, final) The campaign sweep on the remade packs: 0 leaps (S1, S2), 0 unnamed groups or dead ends, 0 "that area", 0 unlit areas, 0 bare "Wrong square." for a broken statement; one walk with no reason left (hard-006 from one board, the solver stops: TODO 191). `RUBY_HONEST_ALL`: 0 leaps over every board along the solver's order.

## The play screen round (2026-12-02; the play-screen agent, B1)

- Undo with a full history in the engine (`CaseSession.undo`, `canUndo`; a copy of the
  board before each action): placement, lift, a cross, a whole stroke of crosses, Start
  again; not on a solved board. An undo arrow in the case bar, faint when off; its icon a
  stand-in drawn in code (`PixelUndo`) until `icon_undo` is drawn (TODO 192). New word
  `undoButton` in all eight languages (drafts). APP-GAM-005 (the existing undo id, used
  rather than a new one).
- Press and drag for the player's crosses, erasing when begun on a cross
  (`startNotes`, `strokeNote`, `endNotes`; the grid reports long-press moves). APP-GAM-017
  amended.
- The case bar: `[back][start again]` title `[undo][hint][menu]` (`PixelAppBar.leading`).
  APP-UX-012.
- Every area tab see-through, the name edged eight ways (`tabNameEdge`); solid on paper.
  APP-UX-008.
- No white halo and no gold edge round a thing to find; heads keep theirs. APP-UX-014.
- On solving, a statement card cut by the top of the list is scrolled whole into view,
  so no card looks covered by the solved card.
- Pictures: `output/shots/play_screen/` (`test/screens/play_screen_shots_test.dart`).

## Objects with a back (2026-12-02; B2)

- APP-UX-016: objects with a back face the nearer wall (`lib/widgets/facing.dart`,
  `backedKinds`, Art.md 12.23). 10 kinds, 19 drawings in the table, 506 of 1596 backed
  objects in the packs mirrored. Packs unchanged.

## The glossary's area and grid (2026-12-02; B4)

- Glossary cards "Area" and "Grid" (the owner's copy) with computed pictures, in eight
  languages (six drafts); every "area" and "grid" a statement, the find's card or a hint
  says is a link; the object card shows every drawing of that kind on the grid
  (problem 34); TODO 191 fixed in the solver.

## Start again without a question (2026-12-02; B1)

- Owner: "No question, Undo is enough". `_restart` clears at once; `askClearBoard` and
  the words `restartAsk`, `restartClear`, `restartCancel` removed from all eight
  languages. "Undo" approved as written (TODO 195). `CaseGrid.solidTabs` for the books
  (tabs solid apart from `onPaper`).

## Lessons 14 and 15 (2026-12-02, B5)

- Lessons 14 (subset, then last in line, one free square) and 15 (crossing squares:
  rectangle corners; three squares lining up with one), each needed by the logic solver and
  asserted; drafts in six languages; glossary link marks in 26 lesson texts in all languages;
  pictures of every new step checked.

## Books (2026-12-02, B3)

- Owner's book rulings: A4 KDP with mirror margins 1.5/1.8/2.4/1.7 cm, practice grid on each
  case's first page, portraits without a circle, running head with mode and place; fresh
  batch `output/20261202_203125/` looked at; Etsy PDFs kept under 20 MB; make_book about
  twice as fast.

## The three doors (2026-12-02, C3; APP-UX-017)

- The main page with three big doors, Detective, Cats, Christmas, each in its mode's look
  (`HomeScreen`, `ModeDoor`); each door opens its own list (`ModeListScreen`) with the
  Tutorial tab and its levels; the menu without the mode switch; progress per mode
  (`solved.<mode>`, `solved.lessons`, extras of the cats under `extras.cat.<id>`) with the
  old ticks shared out once; the cases made ahead per mode; `packsFor(mode)` for DATA's
  cat pack; `themeFor` moved to `lib/screens/app_theme.dart`; the app's label "Ruby
  Detective Sudoku" on Android and iOS. Pictures `output/shots/doors/`.
- The screens, widgets and services moved off the old victim names (ENGINE's renames,
  GEN-059): `isSilent`, `silentMark`, `silentLine`; the ruby and the other new finds are a
  lettered disc in the gold ring until drawn; the cat treat bag maps to the file
  `cat_treat_bag`; the translator's brief says "A cosy mystery logic puzzle: something
  was stolen".

## The ruby round (2026-12-02, night)

- ENGINE: GEN-059 (no victim; the find never a person to the rules), GEN-060 (no crime words,
  scanned), ten finds per mode in equal turn, the approved copy in 8 languages, the silent
  piece's own names in the code, "key" singular, "what was hidden" for cats.
- SOLVER: technique "one free square" (weight 2) with its hint; soundness checked against the
  exact solver; 262 of 1200 old cases used it.
- DATA: cats.dart (12 places), Christmas 12 places, GEN-061..064, extras rules, 1800 cases
  (600 per mode), all three Very hard seed tables; sweep 0 guesses, 0 leaps; map rules 0.
- SCREENS: three doors (APP-UX-017), progress per mode, no mode switch in the menu, app name.
- LESSONS: retold for the ruby, a new lesson 9, every statement needed, map rules kept,
  lesson 14 uses one free square, "more in one area" taught again in lesson 8.
- BOOKS + STORE: books remade (output/20261202_225136/), store listing draft 3, reel scripts.
- ART: 18 prompts (things, cat things, winter things, redraws, icon and banner).

## The drawn kinds in the packs, the book finds (2026-12-03, DATA)

- The kinds drawn on the night of 2026-12-02 out of `awaited` (GEN-064): scratching post,
  cat bed, food bowl, cardboard box, chimney, cat tunnel, skylight, snow bank, tool bench;
  the Cat Cafe's Nap Room out of `awaitedAreas`; the tool bench also in Detective's Home
  Garage and the drying rack in the Workshop's Paint Room. Rooms that now meet the
  minimums: the Garages of Home, Grandma's House and the cats' Home, the Stable's and Winter
  Park's Frozen Ponds, the Open Ice. Still waiting: the Play Room, the Roofs, and below the
  minimums the Ice Rink, Skating Rink, Hay Loft, the Snow Train's and Train's Engines, the
  Cave (TODO 213).
- Every pack whose places changed made again: 54 Detective cases (Home), 251 Cats, 343
  Christmas; the Very hard seeds of those places searched again (32, 21 and 30 of the
  hundred moved on). Names of the new kinds and the Nap Room in French, Spanish, Polish,
  Portuguese and Romanian: agent drafts (TODO 142).
- TODO 209 done: a book case's id ends in its number in the whole book, so every book has
  all ten finds of its mode, six times each (`bookCampaign`; test in
  `test/book/book_plan_test.dart`). The books' cases were made again
  (`output/book/cases/`).
- Gates green; campaign sweep over 1815 cases (70 649 walks): no guess, no leap
  (`output/campaign_drawn_2026-12-03/sweep/summary.md`); map rules 0
  (`output/mapsense_measure.dart`).
- Titles audited (owner, problem46, "Audit all titles"; GEN-033 amended): every title
  names its find (Detective: the stolen thing, by the id's number, as Cats) with an
  adjective that fits it (`titleAdjectivesFor`, only words every language has); no title
  twice in a level; `titleFault` in `checkShipped`. Before: 592 Detective titles named
  nothing on the map, 8 more and 283 Cats and 267 Christmas had an adjective that did not
  fit; after: 0 (`output/ruby_data/title_audit.dart`). Title nouns for the eight new
  stolen things in five languages (drafts, TODO 142). Packs and books made again: the
  same scenes, new titles.

## The tutorial's strip and the placement pulse (2026-12-03, tutorial UI)

The owner's rulings of 2026-12-03 on `input/problem40` to `45` (APP-GAM-008, APP-GAM-015):

- A lesson's step is a strip under the top bar (`WalkthroughStrip`); the map keeps its size
  and the map, hint bar, notices and cards scroll as one page under it, each step scrolling
  what it lights into view; a lit thing is lit as far as it is seen, never under the strip.
  `WalkthroughOverlay` is the dim alone, with the strip left clear.
- Previous / Next / X with the hint bar's buttons; Next reads "Your move", off, while a step
  waits; Previous puts the step before back as it was (`CaseSession.snapshot` /
  `restore`, one per step), its move taken back.
- The X closes the walkthrough; "Resume tutorial" (at the step reached, with that step's
  board) or "Start tutorial" (from step 1) the width of the screen at the bottom; none on a
  solved lesson. `walkSkip` gone; `walkStart` and `walkResume` in all eight languages
  (English proposed, seven drafts, TODO 142).
- No random-case bar under the Tutorial tab (it stays, with Cancel, while a case is made).
- A placed piece pulses, in every case: twice when right, then the list scrolls to the next
  card; once when wrong, nothing scrolls; reduced motion: no pulse, the list jumps; in a
  lesson the list is left to the step.
- `case_screen.dart` passed the 2000-line cap and was split, behaviour unchanged:
  `hint_bar.dart` (HintBar, NoticeCard, hintMarks), `solved_card.dart`, `lesson_page.dart`,
  `ask_dialog.dart` under `lib/screens/`.
- New: TODO 216, 217 (judge on a phone). Pictures: `output/shots/tutorial_ui/`.
- The evening's follow-up (owner's rulings of 2026-12-03): titles end "in the" an area of
  the map that is not the find's ("Keep, but add a place word"), no title twice in a mode,
  42 characters at most in every language (`titleMostChars`; long title nouns shortened
  in five languages, drafts); the fence lies only across ("Hedge instead", GEN-046) and
  the hedge joined the Farms' Field, Yard and Orchard, the Camp's Field, both Playgrounds,
  the Sledge Hill and the Tulip Beds ("Add the hedge there"; TODO 213 closed); the round
  7 drawings (`docs/Art.md` 12.27) un-held the ice sculpture, coal heap, stalagmites, cat
  tree, window seat and washing line, the Play Room and the Roofs on their roof tiles.
  Very hard seeds searched again for every place whose draws changed (31, 29 and 34 of
  the hundred moved on); every pack and the books made again.

## The afternoon and evening round (2026-12-03, GRID, SCREENS, WORDS, DATA, ART, PLAY)

The owner's rulings: `output/round_1203/decisions.md` (problems 46 to 65, the tutorial
audit A to D, input/new17 and new18). TODO 219 closed; also 189, 210, 212 and 215.

- GRID: problems 46 (the magnifying glass over the find on a solved board, handle away
  from the nearest edge, the whole glass inside the board), 47 (no outlines, the red
  corner X, heads 90% of the square; letters on one neutral disc), 50 (one cross style),
  51 (the board's order, dark grey grid lines), audit A3 (tabs over pieces, finds, glass
  and lit outlines), A5 (cat heads that look alike never in one case). APP-GAM-015, 016,
  017, APP-UX-008, 014. New tests: `glass_test`, `board_order_test`, `grid_shots_test`.
- SCREENS: audit A1 (a lesson step lights, then tags, then the whole map, as far as they
  fit: `lesson_focus.dart`), A4 (the tips box cut at a whole line, an arrow while more is
  below), A7 and B7 (the last lesson's end line, back to the cases, replay); problems 48
  and 53 (corner ornaments on the panel's corners), 55 and 56 (the top of each mode's bar
  and doors: snow, roof tiles with a peeking cat, the detective's hat and glass);
  `case_screen.dart` split again (`lesson_spots.dart`). Re-render of every lesson step:
  5728 pictures, 0 problems (`output/tutorial_audit/renders2/`). APP-GAM-008, APP-UX-015,
  017.
- WORDS: audit B (all lesson lines), A2 and A5 in the lessons (one undrawn name per sex
  at most), C (drafts in six folders); cat statements count the mouse; Santa and Mrs Claus
  named in every language; "potted plant"; the new wrong-square forms; problems 48 and 59
  (Romanian), 54 (the sentence "but was not on it"); the three end-of-tutorial keys; the
  area and cat words of the later rulings (es "Playa", fr "Entrée", pt "Entrada", softer
  male/female words); the four train kinds and the other new kinds named ("bunk bed",
  "seat with a table", approved); `vibrationLabel` everywhere. Store "gentle", the
  Christmas book's "friends", the running head "CATS" (TODO 212). GEN-041 amended.
- DATA: GEN-065 (every case one puzzle with only its shown statements: `shownOnlyFault`
  in `checkShipped`, `test/data/shown_only_test.dart`; problem 57 explained, its case
  unique; problem 61 explained, unique, no guess) and GEN-066 ("had X in his column" false
  on an X; `LineHas.test` and the oracle). Trains (problems 52, 60): no bed, sofa, rug or
  long bench; the bunk berth, seat pair table, luggage rack and dining table in both
  trains, the Sleeper back. Un-held: the toboggan (Ice Rink, Skating Rink, Open Ice,
  Sledge Hill), the feed bin (Stalls, Hay Loft), the reception desk (the hotel Lobby, in
  place of the service counter; TODO 189, 210). The cat book visits `catSettings` (TODO
  215, GEN-061). No title twice in the game (GEN-033). The Very hard slots of the three
  packs searched again; packs and books made again. The sweep's "object not lit" check
  fixed (566 false findings to 0); 70,722 walks, none cites an extra.
- ART: prompts of round 8 (`tool/sprite_prompts_round8.py`, `tool/cut_sheets_round8.py`);
  cut and accepted: things_ruby (the icon's ruby, problem 58), objects_train_1,
  objects_long_63, 64 and 65 (lying bunk berths 1.6), ui_tops, the banner
  (`sprites/feature_graphic.png`, 1024 x 500); the toboggan, feed bin and reception desk
  drawn; the last three sounds (27 of 27); the nine reeds files kept as the owner edited
  them (`HAND_EDITED`, problem 62). `docs/Art.md` 12.28 to 12.30.
- PLAY: problems 63 (the cats' paw prints inside the solved card), 64 ("right" at 80%),
  65 (the last case of a level: "Generate another", APP-GAM-018); haptics (APP-UX-018,
  `lib/services/haptics.dart`: tick, light, strong; a "Vibration" switch under "Sound",
  on by default; no new package).
- The coordinator: lessons 2 and 4 say "lift her off" / "lift him off" ("it" for the
  ruby or mouse); the lost bell shown as "Sleigh bell" (`lib/engine/lang/base.dart`); the
  GameRules row for GEN-066; `ink_test` for the neutral letter disc.
- New: TODO 220 to 224.

## The docs audit (2026-12-03, docs)

The owner's ruling of 2026-12-03: "Fix clear ones, ask on the rest". The docs were read
against the code and the tests; the stale facts were corrected (the report, with what is
left for the owner, is `output/doc_audit_2026-12-03.md`). Items of `TODO.md` found done
and closed:

- TODO 66: "in the Path" now reads "on the Path": `enOnAreas` and `areaPrep` in
  `lib/engine/lang/en/en_statements.dart` (tutorial audit B8, owner 2026-12-03).
- TODO 160: the service counter (Bank and its must, Shop, Gift Shop, Mail Room, Post
  Office) and the library bookshelf (Library and its must, Halls) are in their rooms
  (`lib/data/settings.dart`, `lib/data/christmas.dart`; TODO 182).
- TODO 181: every room it named meets the minimums (Garage, Cave, Engine coal heap, Hay
  Loft, Frozen Pond, Ice Rink; `test/data/mapping_test.dart`); the train rooms still
  below them are TODO 221.
- TODO 207, all but its tail: the Cats door lists the cats' own pack (`packsFor`,
  `Mode.cat => catPacks`, `lib/services/packs.dart`) and random cat cases are made by
  `RandomCases.catInBackground`. Dropping the old cat ticks stays as TODO 207.
- TODO 41: its rest ("the files") is done, all 27 in `assets/sounds/`; hearing them is
  TODO 138.
- TODO 141: `test/screens/lesson_test.dart` has been committed since (94131a9, 645eb4f,
  a7b26ca).

## The old cat ticks, magnifier_out, the Cats glossary (2026-12-03, evening, APPFIX)

- TODO 207 (owner, 2026-12-03: "Drop the old ticks"): `Progress.splitOldTicks` gives an
  everyday tick of before to Detective only (a `cat-` tick to Cats), and at start Cats
  keeps only the ticks of its own cases and saves them so (`lib/services/progress.dart`,
  APP-UX-017; `test/services/progress_test.dart`).
- `magnifier_out` has a use (owner, 2026-12-03: "Find a use for it"): it plays when the
  idle magnifying glass hides because the player acts, not when it goes to the find
  (`_hideGlass` in `lib/screens/case_screen.dart`; APP-GAM-016, APP-UX-011;
  `test/screens/magnifier_test.dart`). Docs audit item 10.
- The glossary's objects follow the mode's places: the cats' twelve in Cats
  (`placesOfMode` in `lib/widgets/term_picture.dart`; APP-UX-004;
  `test/widgets/glossary_test.dart`). Docs audit item 8.
- The reduced-motion test of the glass no longer says "steady ring": the found piece
  lies still under the glass of the solved board (`test/screens/magnifier_test.dart`;
  the comments of `steady` in `case_screen.dart` and `case_grid.dart`). Docs audit item 3.
- APP-AST-004 wording: the find lies on the floor (the file is still `people/victim.png`;
  `test/widgets/art_test.dart` test renamed). The doc comment of `wrongSquare` in
  `words.dart` quotes "Wrong square: this square is not in row 3."

## The generator's speed (2026-12-03, evening, SPEED)

The owner, 2026-12-03: "a code robustness and algorithm optimization to hopefully
decrease level generation time"; asked whether the packs may change: "Yes, new puzzles are
fine" (same guarantees). Notes and raw runs: `output/progress/speed_2026-12-03.md`,
`output/progress/speed/`.

- Exact solver with shadow and tables (`lib/engine/exact_solver.dart`): same solutions in
  the same order as the plain search (all eight packs byte for byte before the other
  changes); the plain search kept as `solveExactPlain` (fallback past 30 people, areas or
  filled lines; the tests' witness). `test/engine/exact_solver_test.dart`.
- Per-draw search budget (GEN-067, new): `SearchBudget`, 4 000 000 squares a draw by
  default (`drawSearchBudget`), and `addRoundSearch`, 5 000 squares a round of adding; a
  draw whose search runs out is given up and the next drawn. The seed tables
  `_hugeReseed`, `_christmasReseed` and `_catReseed` are gone: every slot uses its own
  seed.
- `chooseClues` writes each statement's notation and key once per draw; the logic
  solver's `_supported` keeps the rows and columns taken as flags (5386 solves compared
  with the old solver: 0 differ, 28 s against 41 s).
- Profiling hook: `GenProfile` passed to `generateCase` (no clock in `lib/gen`, GEN-016);
  `tool/profile_gen.dart` holds the clocks.
- `test/engine/one_free_square_test.dart` at full strength again: every board, the Cats
  pack too, bounded by a `SearchBudget` of 5 million squares (4 to 18 s).
- Full build 644 s -> 111 s under the profiling conditions; the real `dart run
  tool/generate_cases.dart` 88 s (`docs/Performance.md`).
- Packs regenerated: cases changed (titles aside) normal 9, hard 16, expert 8, Very hard
  50, Christmas 78, Cats 87; tutorial and easy unchanged. Statements per case, extras,
  solver steps and the technique mix as before.
- Gates: analyze clean, 1014 tests passed, dry run unchanged, `check_cases` 1995 cases
  sound, coverage of the core 99.05 %; campaign sweep passed (4858 soft findings of the
  same kinds as before); map-sense counts ruled out stay 0.

## Mode colours, the hat, the door gap, the opening tab (2026-12-03, night, MODECOLOUR)

The owner, 2026-12-03 (problem 63; rulings in `output/round_1203/decisions.md`, "Home page
and mode colours"). Notes: `output/progress/modecolour_2026-12-03.md`; pictures
`output/shots/modecolour_1203/`.

- Mode colours recoloured in code (carmine / caramel+peach / pine+berry), hat as tall as
  the band, doors 28 apart, lists open on Easy then remember (APP-UX-015, APP-UX-017;
  requirements, `docs/features/Modes.md` and `Screens.md` written first).
- Colours: `ModeLook.bar/barRim/tabOn/tabOnInk/button/buttonInk/tints`
  (`lib/theme/mode_look.dart`); `lib/theme/recolour.dart` (shade mapping, WCAG contrast);
  `Art.load` makes the recoloured panels and `Art.panelOf` serves them
  (`lib/widgets/art.dart`); the selected tab's word and the button's word per mode
  (`lib/widgets/ui_art.dart`); the door's fallback colour.
- Contrast measured: cream on carmine #960018 7.8; on the cats' caramel #935A33 4.8; on
  pine #1F5A3A 7.0; on berry #A3203A 6.4; cat ink on peach #F7C59F 9.5, on apricot #EFA56B
  7.2. **For the owner:** the cats' bar is #935A33, darker than your #B8794A, because cream
  text on #B8794A has a contrast of 3.1, below the 4.5 needed; #B8794A is kept as the bar's
  rim.
- Hat: `Art.opaqueBox` and `markRect`: the drawn part of `top_detective_mark` at 0.9 of
  the band.
- Door gap: `HomeScreen.doorGap` 28 (was 14).
- Opening tab: `openingTab`, `_TabMemory` (`lib/screens/home_screen.dart`),
  `Progress.lastTab` / `setLastTab` (key `tab.<mode>`).
- Tests: `test/widgets/mode_colours_test.dart` (new); `test/screens/doors_test.dart`
  (lists open on Easy; the opening tab remembered; the door gap).
- Left: the owner judges it on a phone (TODO 220).

## The vibration and undo icon prompt (2026-12-03, night, ICONS)

The owner: "The other small icons please add them to the all_prompts". Notes:
`output/progress/icons_2026-12-03.md`.

- `tool/sprite_prompts_round9.py`: section 3, sheet `ui_icons_3` (2 x 2, 1:1, fourth cell
  empty): `icon_vibration` (an upright phone, plain teal screen, two upright marks each
  side), `icon_vibration_off` (the same phone, no marks, the red bar of sound off) and
  `icon_undo` (TODO 192's hook arrow, not the circle of start again); attach `ui_icons_1`
  and `ui_icons_2`. In `SHEETS` after the two train sheets.
- `tool/cut_sheets_round9.py`: `cut_icons` writes `assets/art/ui/icon_vibration.png`,
  `icon_vibration_off.png` and `icon_undo.png` (128 x 128); tried on a made-up sheet, 3 of
  3.
- `output/prompts/all_prompts.txt` holds 3 prompts, the icons third;
  `output/prompts/ui_icons_3.txt`; `docs/Art.md` 12.32. `icon_prompt.md` untouched.
- Left: the drawing (TODO 192, 222).

## Five heads, the hat, the cat on the ridge, "C Deep mode colour" (2026-12-04, DESIGN)

The owner, 2026-12-04 (problem 64; rulings in `output/round_1203/decisions.md`, "Problem
64 and new19"). Notes: `output/progress/design_2026-12-04.md`; pictures
`output/shots/design_1204/` (`final/`, `compare_final.png`).

- Five heads per door (`HomeScreen.doorHeads`, `ModeDoor.headGap`; APP-UX-017), the hat
  1.5x the band standing on its foot (`ModeLook.markHeight`, `markRect`, `rise` 24), the
  cat on the roof's ridge (`peekRect`, `ModeLook.ridge`, `peekHeight`; APP-UX-015).
- Research and three style directions rendered side by side; the owner chose "C Deep mode
  colour": oxblood / caramel-brown / pine bars, one brass for tabs and buttons, the
  detective's quiet stripe instead of the plaid, the selected card's frame in the mode's
  muted colour (`ModeLook.stripe`, `selected`, `frames`, `recolourHue`); A, B and the
  style switch deleted. APP-UX-015 rewritten; `docs/features/Modes.md`, `Screens.md`.
- Tests: `mode_colours_test`, `mode_look_test`, `doors_test`, `design_shots_test`.
- Left: the owner judges it on a phone (TODO 220); the unused plaid file (TODO 229).

## The new app icon and the train's second objects (2026-12-04, ART)

The owner, 2026-12-04 (`input/new19`; follow-up rulings under "Problems 65 and 66").
Notes: `output/progress/art_2026-12-04.md`; pictures `output/shots/art_round9/`.

- **TODO 225 closed:** the new app icon (question mark and ruby, kept as
  `sprites/icon_question.png`) on Android (legacy and adaptive, white background as in
  amethyst), iOS, web and the 512 px store icon, cut by `tool/cut_icon.py` (APP-AST-005,
  `test/app_icon_test.dart`, `docs/Art.md` 12.33). Seeing it on the phone moved to TODO 220.
- The pile of trunks and the mail bags in both Luggage Cars, the bar counter and the
  serving trolley in both Dining Cars (14 files; `trainKinds`, `backedKinds`); names in
  every language (owner: "pile of trunks", "mail bags"; US "serving cart"); packs and
  books made again (TODO 221).
- The short drawings asked again (`objects_long_67`) and the Engine's new objects
  prompted (`objects_train_3`: control desk x3, driver's seat x2; `objects_long_68`: the
  long control console), with their cutters; `docs/Settings.md`, `docs/Art.md` 12.34 and
  12.35, GEN-064 (TODO 226, 227).
- "Keep 15, fix the generator": look statements drawn twice as often at Christmas from
  Hard on (`countsLook`, `lookBoost`, GEN-042, `test/gen/look_weight_test.dart`); the
  Christmas pack and the books made again.
- Gates: analyze clean, 1026 tests passed, dry run unchanged, `check_cases` 1995 cases
  sound, coverage of the core 99.14 %; campaign sweep passed (4794 soft findings).

## One pixel size: crisp drawing, area names and numbers, bigger card heads (2026-12-04, PIXEL)

The owner, 2026-12-04 (problem 65; rulings under "Problems 65 and 66" and "Pixel trial").
Notes: `output/progress/pixel_2026-12-04.md`; pictures `output/pixel_try/`.

- `tool/pixel_pass.py` (`measure`, `run`, `check`; after pushy's `pixelate`) tried on a
  copy of every drawing (`output/pixel_try/art/`); the owner: "Don't apply".
- Margin numbers and area names on the art's pixel, 0.235 of a square with an 8.2 px
  floor (`numberSizeOf`, `tabFontOf`, `GridGeometry.edgeOf`, `lib/widgets/case_grid.dart`);
  grid art, pieces and icons drawn nearest-pixel (`artFilter`); card heads 68 px
  (`cardPieceSize`); long titles try three lines before scaling down. APP-UX-019 (new),
  APP-UX-008, 010, 014 amended; `docs/Art.md` 12.36.
- Tests: `test/widgets/pixel_size_test.dart`, `test/screens/card_head_test.dart` (new);
  `tabs_test`, `numbers_test`, `ink_test`.
- Left: judged on a phone (TODO 220); a third variant for one-square objects (TODO 228);
  the glossary's pictures (TODO 230).

## The sprite audit: 80 art pixels a square, seven sheets to draw again (2026-12-04, LOWRES)

The owner, 2026-12-04 ("Sprite audit": "determine what would be the optimal resolution to
display in each tile"; "All seven sheets"; "Change it"). Notes:
`output/progress/lowres_2026-12-04.md`; `output/lowres_1204/list.md`, `measure.csv`.

- Every drawing traced to the sheet piece it was cut from (876 of 888 byte for byte) and
  its art pixel measured there; target 80 art pixels a square, band 60 to 120
  (`docs/Art.md` 12.37).
- Seven redraw sheets, 52 drawings (`tool/sprite_prompts_round9.py` section 7), in
  `output/prompts/all_prompts.txt` (now 11 prompts); `cut_fine` in
  `tool/cut_sheets_round9.py`, tried on made-up sheets; the STYLE line of every prompt
  changed (docs/History.md).
- Left: the drawings (TODO 226).

## input/new20: the eleven sheets cut, the modern Engine (2026-12-04, NEW20)

The owner's eleven drawings of the day's first list (`input/new20`). Notes:
`output/progress/new20_2026-12-04.md`; contact sheets `output/new20_check/`.

- **TODO 192, 222 closed:** `ui_icons_3` cut (`icon_undo`, `icon_vibration`,
  `icon_vibration_off`); `UiArt.vibrationOff`, the menu swaps it in when the switch is off
  (APP-UX-018, APP-GAM-005 amended; `haptics_test`).
- Accepted and cut: `objects_train_3`, `objects_long_67` (TODO 221: the pile of trunks, the
  mail bags standing, the bar counter lying), `objects_long_68`, `objects_variants_1_fine`,
  `objects_variants_6_fine`, `objects_long_fine_1` (seat pair table h1, v1, h2),
  `objects_long_fine_2`, `objects_long_fine_3` (long bench); the old files in
  `output/old/`. Refused, the old files kept: `objects_variants_7_fine`, `things_2_fine`
  (no finer), the air mattress, the seat pair table standing and both bunk berths standing;
  asked again as prompts 6 to 8 (TODO 226). The cutter settings (`NEW20_EVEN`,
  `NEW20_SHARE`, `FINE_REFUSED`, `NOT_CUT`) in `tool/sprite_prompts_round9.py` section 9;
  a full scratch cut equals the files in use byte for byte (888) but for the hand-edited
  reeds and `wide/fallen_tree_v1.png`.
- **TODO 227 closed:** both Engines modern: control desk (i, the Engine's must, three
  drawings), driver's seat (p, can be stood on), control console (q, two squares,
  backed); stove, log pile and coal heap out of both trains; names in six languages
  (English approved). GEN-046, GEN-064, `docs/Settings.md`, `docs/Art.md` 12.39.
- **TODO 228 closed:** `oneSquareDrawings`; `variantsOf` and `objectName` know three
  drawings (APP-UX-013).
- Every pack and the books made again. Gates: analyze clean, 1036 tests passed, dry run
  unchanged, `check_cases` 1995 cases sound, core coverage 99.13 %; campaign sweep 1815
  cases, no guess or leap.

## The crowded drawings (2026-12-04, CROWDED)

The owner, 2026-12-04: "some of the objects e.g. counters with things on it are way too
detailed ... too crowded". Notes: `output/progress/crowded_2026-12-04.md`;
`output/crowded_1204/list.md`.

- All 530 board drawings looked at at 40 px a square with a clutter measure: 51 drawings
  of 15 kinds truly crowded.
- Five simpler sheets (`objects_simple_1`, `objects_long_simple_1` to `_4`) in
  `tool/sprite_prompts_round9.py` section 8, prompts 1 to 5 of `all_prompts.txt`;
  `cut_simple` in `tool/cut_sheets_round9.py`, tried on made-up sheets; `docs/Art.md`
  12.38.
- Left: the drawings (TODO 226), the second tier (TODO 233).

## The normalise tool, tried on a copy (2026-12-04, NORMALISE)

The owner's idea of 2026-12-04 (each drawing at its own resolution, smaller files). Notes:
`output/progress/normalise_2026-12-04.md`; pictures `output/normalise_try/`.

- `tool/normalise_art.py` (`run`, `check`; `on_save`, `note_source`, `write_sizes` for the
  cutters), tried on a snapshot of `assets/art`: 28.9 MB to 5.0 MB; no loader change
  needed. `cutters.patch` and `loader.patch` written, not applied; `assets/` unchanged.
- The owner: "Yes, at the end, as tried". Left: the run (TODO 231).

## Problems 67, 68, 69: rings for an object's card, the centred glass, hint explanations (2026-12-04, P67)

The owner's problems 67 to 69 (2026-12-04). Notes: `output/progress/p67_2026-12-04.md`;
pictures `output/shots/p67/`.

- GEN-068 (new): a hint step citing a statement about others names each of the person's
  squares it takes (one to three) and says why; a "beside" step names the squares that are
  on such an object, "on is not beside" (`_Walk._explain` in `lib/engine/hint_story.dart`,
  `Wording.hintSquareOut`, `Wording.hintOnNotBeside` in all eight languages). English
  approved by the owner; seven languages are drafts (TODO 142). Fixture normal-086 in
  `test/engine/hint_why_test.dart`; sweep of all packs: 20,382 steps, 743 with a named
  square, 272 with the on-note.
- The hint's Close in the top right corner (`lib/screens/hint_bar.dart`;
  `docs/features/Hints.md`).
- Problem 67: while an object's card is up, every square of every object of that kind is
  ringed (`objectSquares`, `withObjectLit`; APP-UX-004, `docs/features/Glossary.md`).
- Problem 68: the glass centred on the find, smaller at an edge (`glassFit`), arriving in
  1.4 s with the find zooming from 2.0 to 1.2 (APP-GAM-016).
- Left: judged on a phone (TODO 220).

## Motion: doors land, a door opens, rows slide, the board drawn, the solved celebration (2026-12-04, ANIM)

The owner, 2026-12-04 night ("Spread to fill the screen", "Everywhere in Detective",
"From the nearest edge", and the motions chosen). Notes: `output/progress/anim_2026-12-04.md`;
frames `output/shots/anim_1204/`.

- APP-UX-020 (new): motion is short, a tap finishes it, reduced motion shows none.
  APP-UX-011, APP-UX-015, APP-UX-017 and APP-GAM-015 amended.
- Phase 1: the doors spread to fill the screen and land from left and right (seeded,
  in by 960 ms); a door opens into its list (`DoorRoute`, 320 ms); the rows slide in
  (`lib/widgets/motion.dart`, `lib/widgets/door_route.dart`). No hat or glass in Detective;
  a brass rule on its door.
- Phase 2: the board drawn on a new case (floors and walls swept, objects flying from the
  nearest edge with a squash, at most 1.8 s; `BoardEntrance` in
  `lib/widgets/board_motion.dart`), the placement bounce and the wrong piece's shake, the
  stamp's slam, the solved celebration (sparkles, snow or paw prints from the find;
  `CaseMotion` in `lib/screens/case_motion.dart`).
- Three sounds (`door_land`, `board_land`, `sparkle`) in `lib/services/sounds.dart`, their
  prompts 28 to 30 of `output/prompts/sfx_prompts.txt`; `docs/Sound.md`,
  `docs/features/Screens.md`.
- Tests: `test/screens/motion_test.dart` (7), `test/screens/board_motion_test.dart` (9).
- Left: the sounds (TODO 226), judged on a phone (TODO 220), the unused mark (TODO 232).

## Two red tests, long press opens the card, the vibration (2026-12-04, FIX)

Notes: `output/progress/fix_2026-12-04.md`; pictures `output/shots/long_press_1204/`.

- `glossary_test` APP-UX-004: the GEN-068 sentence stripped the links from its phrase in
  en, es, fr, pt and ro; the links kept (owner ruling 2026-12-02: area and grid tappable
  wherever a hint says them).
- `lesson_screen_test` A1 at 360x780: `HintBar` leaves out its row of buttons on a
  lesson's last hint step (52 px saved); `docs/features/Hints.md`, APP-GAM-008.
- Long press on a square that holds an object opens its card with its squares ringed
  (`objectLinkAt` in `lib/engine/glossary.dart`, `_noteCell` in
  `lib/screens/case_screen.dart`); no stroke starts there (APP-UX-004, APP-GAM-017,
  `docs/features/Glossary.md`; `test/screens/notes_test.dart`).
- GEN-068 copy approved, recorded in GEN-068 and `en_story.dart`.
- Left: judged on a phone (TODO 220).

## The vibration through the game's own channel; a hand-edited drawing kept (2026-12-04)

- The buzzes through the game's own Android channel (`com.jinisolutions.ruby/vibration`
  in `MainActivity.kt`, as amethyst does: haptic feedback with FLAG_IGNORE_GLOBAL_SETTING;
  VIBRATE permission), so they work with the phone's "touch feedback" off (APP-UX-018;
  owner: "vibration doesn't work").
- `wide/fallen_tree_v1.png` protected as hand-edited (`HAND_EDITED`,
  `tool/cut_sheets_extra.py`), beside the reeds, so no cut writes over it.
- Left: the vibration judged on a phone (TODO 220).

## input/new21: the simpler drawings cut, three tries refused (2026-12-04, NEW21)

The owner's seven drawings for the eight prompts of `output/prompts/all_art_prompts.txt`
(`input/new21`; `objects_long_simple_4`, the corner desk, did not come). Scratch cut,
measures and contact sheets at 40 px a square: `output/new21_check/`; `docs/Art.md` 12.40.

- Accepted and cut (51 files, the old ones in `output/old/`): `objects_simple_1` (eleven
  one-square drawings), `objects_long_simple_1` and `_2` (counter, long table, kitchen
  worktop, work table, drying rack, tool bench, both variants both ways), the corner counter
  variant 1 of `objects_long_simple_3`, the four air mattresses of `objects_long_fine_4`
  (70 to 89 art pixels a square, against 42 to 44).
- Refused, the old files kept: `objects_variants_7_fine_2` and `things_2_fine_2` (no finer
  a second time; held in `output/new21_check/held/`, asked a third time), the corner counter
  variant 2 (rings not in the corner, one quarter wrong), the red seats and both bunk berths
  standing (asked again on `objects_long_simple_3_2` and `objects_long_fine_5`).
- `cells_by_row` in `tool/cut_sheets.py` (spec `by_row`) for sheets whose rows are split
  each their own way; section 10 of `tool/sprite_prompts_round9.py` (`NEW21_BY_ROW`,
  `NEW21_REFUSED`, `NEW21_LONG_REFUSED`, the two new sheets, a standing look for the bunk
  berth's prompt); `cut_third` in `tool/cut_sheets_round9.py`. The finer redraw of
  `skeleton_2` is no longer asked: the simpler one replaced it.
- `all_art_prompts.txt` now holds five prompts (TODO 226).
- Gates: analyze clean, 1067 tests passed, dry run unchanged, `check_cases` 1995 cases
  sound, core coverage 99.04 %.

## Translation review prompts with context (2026-12-04, TODO 142)

The owner: "please provide all_translation_review_prompts that contains the translated
strings in the given application context"; by multiple choice: for an AI chatbot first,
one file per language and an index, the screen, the limit and real examples for every
string, a primer pasted first with rendered pictures, pictures per language
(docs/features/Translation.md, "The review prompts").

- `lib/engine/lang/where_seen.dart`: a `Where` (screen > spot, limit at 360 dp) for every
  catalogue entry, every word of the screens, every kind of name, case titles and lesson
  lines; `test/lang/where_seen_test.dart`.
- `Saying.on` and `Wants` in the catalogue: the lines of a case and the hints that name
  only people and the case's thing are said again about a real shipped case.
- `lib/services/review_prompts.dart`: the primer `00_context.md`, a file per reviewed
  language (en-US and pt-PT as differences) and the index `README.md`;
  `nativeEyePicks` taken out of `worthANativeEye` (`translation.dart`) to share it;
  `test/services/review_prompts_test.dart`.
- `tool/write_review.dart prompts` writes `output/prompts/all_translation_review_prompts/`;
  `test/screens/review_shots_test.dart` renders its pictures when `RUBY_REVIEW_SHOTS` is
  set (nine in English, four per language, all looked at). The hint that names the
  person ("**Bea** was not in a row or column that is already taken.") is in them as
  worded today.
- The earlier prompts (`<code>`, `all`, `ai`) are kept.

## The hint names the person, four equal gaps, the en-US review (2026-12-04)

- Problem 70: the hint step of the taken rows and columns names the person: "**Bea** was
  not in a row or column that is already taken." (owner: "containing the name too"), in
  every language, Polish with the person's gender (docs/features/Hints.md).
- The main page: four equal gaps, above the first door, between the doors and below the
  last (owner: "4 equidistant spaces"; APP-UX-017; `HomeScreen.spread`).
- The prompt files: `all_art_prompts.txt` (was `all_prompts.txt`), `all_sfx_prompts.txt`
  with only the sounds still owed and `every_sfx_prompt.txt` with all of them.
- The en-US review's rulings (docs/features/Translation.md): lesson 2 says "That square is
  in the Sea"; the long-object card and lesson 2's subtitle kept; the primer says what is
  chosen on purpose. Installed on the phone before the lesson change.

## Names apart, one sentence for a long blocking object, no Romanian diminutive (2026-12-04, problems 73, 74, 76, 77)

- Problems 73 and 77 (owner, by multiple choice: "Rename, all languages"): English
  "small bookshelf", "wide bookcase", "berry bush" ("rose bush" stays); Romanian "raft
  mic de cărți", "dulap lat cu cărți", "tufă de trandafiri", "tufiș cu boabe"; the other
  languages agent drafts of the same idea (Spanish "estantería pequeña", "estantería
  ancha", "arbusto de bayas"; French "petite bibliothèque", "bibliothèque large",
  "buisson à baies"; Polish "mała półka na książki", "szeroka biblioteczka", "krzak z
  jagodami"; Portuguese "estante pequena", "estante larga", "arbusto de bagas"). The
  kinds keep their ids; no pack changed for it. New GEN-069 and
  `test/lang/object_names_test.dart`; the other alike pairs it found wait for the owner
  (`waitingForTheOwner`, docs/features/Translation.md).
- Problem 76 (owner: "should write there "occupies both" in case of two, no need to
  write twice"): the card of an object that blocks says one sentence with its size, "It
  fills both its squares: nobody can be there." (`objectBlocks(object, {squares,
  most})`, every language; `ObjectCard` no longer adds "It covers" for one that blocks).
- Problem 74 (owner: "don't use bird diminutive at all in Romanian, because this sounds
  vulgar"): the toy bird's title word is "Pasăre de jucărie", no longer the diminutive;
  `test/lang/ro_diminutive_test.dart`. The longer Romanian title changes 15 titles of
  the cat pack (the 42-character limit, GEN-033): the pack is NOT made again yet, so the
  dry run of the generator reports `cases_cat.dart` as differing until it is.
- The review prompts written again (`dart run tool/write_review.dart prompts`).

## Cats have their own rules: the cat table, no cat in the water (2026-12-04, problems 76, 78; GEN-070)

- Owner: "for cats mode there should be a different rule on occupiable objects. Cats can
  occupy very many objects e.g. tree, cat tree, bookcase maybe, etc.. but not
  swimmingpool or bathtub"; problem 78: "Dana appears to be in the water". Rulings on
  `output/cat_rules/proposal_2026-12-04.md`: the table "As proposed", "Boats and
  bridges allowed", "in" for six kinds, "Change the shared boards", Detective unchanged.
- The cat table `catCanBeOn` (lib/data/cats.dart, 51 kinds a cat can be on, 51 not); a
  Cats case reads it (`GenConfig.cats`, `drawScene`); its rooms of water are closed: a
  `closed` line in the case text (`parseCase`, `writeCase`, docs/Levels.md),
  `CaseDef.canOccupy` false on bare closed floor, `CaseDef.isClosed`; the oracle reads it;
  the grid crosses closed squares from the start (`case_grid.dart`, one loop); the
  glossary's object list reads the cat table in Cats (`term_picture.dart`, one line).
  Every row and column of a Cats case keeps two squares a cat can take (`narrowLine`,
  scene drawn again). `catRuleFault` in every shipped check. New GEN-070; Cats clauses in
  GEN-002, 003, 031, 046, 047, 049, 053, 055, 066.
- "In" for tree, apple tree, cardboard box, basket, cat tunnel, cat bed in every language
  (`enInKinds`, `frInKinds` "dans/dedans", `esInKinds` "en", `roInKinds` "într-un";
  Polish a preposition and locative for every kind a cat can be on; Portuguese "em").
- The cat pack made again (600, 25 s): 0 cats or finds on bare water (150 cases had one
  before), 112 pieces on a boat, raft or footbridge, 284 on a kind only a cat can be on
  (50 in a tree); blocked squares 17.6 % (closed water 4.0 %). This also made the
  Romanian toy-bird titles (TODO 234). Detective and Christmas packs unchanged.
- The lessons, one set for three modes: rose bushes for the Home trees (01, 13, 14),
  berry bushes, a pig and a well for the Farm's trees, barrel and crate (04), bins for the
  City trees (11), the Dunes for lesson 02's Sea, the Bar for lesson 08's Pool; every
  language's lesson lines moved with them (agent drafts).

## The case bar without a title, X mode, the long press opens any object's card (2026-12-04)

- The case bar has no title; back, start again, X, undo, hint, menu stand at equal
  distances (`CaseBar`, `lib/screens/case_bar.dart`; APP-UX-012). The title shows under
  the bar for three seconds when its top or a gap between buttons is tapped, and once as a
  case opens (`showTitleOnOpen`, the agent's proposal; APP-UX-022).
- X mode (APP-GAM-017): the X button left of undo, a Material stand-in (pencil and a
  small X; on, on a golden disc) until `icon_x_mode` / `icon_x_mode_on` are cut (TODO
  236). On, a tap crosses or uncrosses and a drag paints (erasing when it began on a
  cross); each cross changed wobbles the button (not with reduced motion); it goes when
  the case is solved, also by an Undo.
- A long press opens the card of any object on its square (sittable or blocking) and
  does nothing on a square with no object (APP-UX-004); it no longer crosses.
- `PersonCard` and `StatementLine` moved to `lib/screens/person_card.dart` (the case
  screen's 2000-line cap). New word `xModeButton` in every language ("X mode"; the
  other languages agent drafts). No lesson taught the long-press cross: no lesson line
  changed. Pictures: `output/shots/case_bar/`.

## Cats words, no canoe, the Spanish review, problem 80's test (2026-12-04)

- The canoe blocks for cats (owner, "No canoe"; `catCanBeOn`: 50 kinds a cat can be on,
  52 not); GEN-070, GEN-053, GameRules, Modes, Settings.
- The Cats wording, approved ("Approve all"), every language: object cards, the long
  object's sentence, the glossary's On, the books' How to play, and the case rule "No cat
  goes in the water." (Translation.md, rulings of 2026-12-04).
- Four approved English changes in every language (grid, sides, alone with, lesson 9).
- The Spanish review applied per the owner's rulings; tabs measured at 360 dp; what was
  skipped is TODO 241. The review prompt's pattern of another story fixed.
- `test/lang/area_names_test.dart` (problem 80) with 256 pairs waiting for the owner;
  proposals in `output/translation/area_object_pairs_2026-12-04.md` (TODO 240).
- Every pack made again: the cat pack 47 puzzles changed (the canoe) and 9 titles; titles
  only elsewhere (Christmas 39, Detective 7: Spanish area names under GEN-033). The cat
  book's cases made again. Review prompts written again.

## The X icon and the place tops, input/new23 (2026-12-04)

- Item 236 closed: `ui_icons_4` cut to `ui/icon_x_mode.png` and `icon_x_mode_on.png`; the
  X button draws them (the stand-in stays for when they are not loaded).
- Item 237, most of it: 27 of the 31 place strips accepted and cut to
  `assets/art/ui/place_tops/` with `place_tops.json` by the new cutter
  `tool/cut_sheets_round10.py`; the case screen lays its place's strip on top of its bar,
  in place of the mode's top, over the whole width at its own ratio (at most 64 dp), above
  the buttons; a tap on it shows the title (APP-UX-022). The lists and doors keep the
  mode's top. `place_tops_christmas_3` refused (a painted green band, glows) and asked
  again (prompt 14, "Second try"). docs/Art.md 12.43b; test
  `test/screens/place_tops_test.dart`; pictures `output/shots/place_tops/`.

## input/new23, the object sheets; rope and anchor on the Ship (2026-12-04)

- Of the six object sheets of `input/new23` (docs/Art.md 12.43) four accepted and cut (19
  files): `things_2_fine_2` (the Detective finds and the toy drum at 98 to 129 art pixels a
  square, against 42 to 68), `objects_long_simple_3_2` (corner counter variant 2),
  `objects_long_fine_5` (the seats and both berths standing; cut `even`) and `objects_deck`
  (`cut_deck`, new in `tool/cut_sheets_round9.py`). Refused: `objects_variants_7_fine_2` (a
  third time no finer; asked a fourth time with `things_2_fine_2` as the pixel model) and
  `objects_long_simple_4` (the corner desk, diagonal view; asked again with the corner
  counter as the model). Checks and contact sheets: `output/new23_objects/`.
- Item 239 closed: the Ship's Deck and Bow hold `rope coil` and `anchor winch` ("rope",
  "anchor"), the lifeboat is gone; names in every language, the cat table, docs/Settings.md.
  Packs made again: 48 Detective cases (8 per level, all Ship) and 47 Cats cases changed,
  Christmas unchanged; the Detective and Cats books made again (5 cases each). The prompt
  writer lets the lifeboat's drawing pass (`RETIRED_KINDS`) and the two decks have two long
  kinds (`FEW_LONG`, `fewLong`). `all_art_prompts.txt`: 3 prompts.

## Problem 80 applied: area names apart from their objects (2026-12-04)

- Item 240 closed. The owner approved the final list (2026-12-04, "Approve all" for
  English and Romanian; Portuguese kitchen "Keep both, allowed overlap"; missed pairs "Yes,
  widen the test and fix"): `output/translation/area_renames_final_2026-12-04.md`.
- English shows its own area names through `enAreas` (en_gb.dart; the key every case
  stores stays): Hills, Shore, Yard, Garden, Lane, Lawn, Path, Park, Fire Circle,
  Campsite, Tool Shed, Tulips, Evergreens, Shed, Lake, Pavement (US Sidewalk), Woods, Base
  Station, Restaurant, Baggage Car, Loft, Storehouse, Skating Rink, Square, Art Room, Toy
  Room, Slope; US Sorting Room. Objects: worktop (US countertop), billiard table,
  chairlift. `enOnAreas` gains the Kiosk Corner and the Tents, loses the Ski Lift.
- Romanian, French, Polish, Portuguese and Spanish renamed in their own tables (gender,
  number and prepositions with them); the ski lift is a chair lift in every language
  (drawn so). The beach lesson says "the Hills" (and each language's word).
- `test/lang/area_names_test.dart` reads stems of three letters and words without their
  accents; `waitingForTheOwner` is empty; the approved overlaps and the false matches are
  listed one by one with a reason.
- Packs made again: only titles changed (87: Detective 10, Cats 21, Christmas 57, counted
  against packs made from the same code before the renames); no puzzle changed.

## The normalise run (2026-12-05, TODO 231)

The owner, 2026-12-05: "yes, run the normalise now" (before the last sheets of TODO 226).
`docs/Art.md` 12.44; log, table and pictures `output/normalise_run_2026-12-05/`.

- `assets/art` backed up to `output/art_backup_2026-12-05/`, then `tool/normalise_art.py
  run` on it as tried, and `check` (934 files, 0 wrong): 31.0 MB to 7.2 MB.
- The cutters' hook in (`save_png` and `note_source` in `tool/cut_sheets_extra.py`;
  `fit`, `on_chart`, `cut_floors` and `sizes.json` at the end of `main` in
  `tool/cut_sheets.py`; `cutters.patch` applied by hand where `HAND_EDITED` had changed).
- `loader.patch` applied: `PieceLook`'s doc comment, two tests of
  `test/widgets/art_test.dart` no longer assume 128, a new APP-UX-019 shape test (an L
  under `wide/` is 2 x 2 squares); the pubspec test reads folders only (`sizes.json`).
- Gates green: analyze clean; 1154 tests; dry run unchanged; 1995 cases sound; core
  coverage 99.11 %.

## input/new24, the corner desk (2026-12-05)

`docs/Art.md` 12.45. Owner's rulings: "Cut oak, re-ask cream"; "Refuse both, re-ask".

- `objects_long_simple_4`: the oak corner desk cut over `wide/corner_desk.png` and
  `corner_desk_*1.png`, simpler (one screen, one lamp, one stack of books); the cream row
  refused and asked again as `objects_long_simple_4_2`.
- `objects_variants_7_fine_2` (fifth try) and `place_tops_christmas_3` (third try)
  refused and asked again; `output/prompts/all_art_prompts.txt` written again (3 prompts).

## 2026-12-05: About, the licences page, no case titles

- **About** (owner; APP-UX-023): the menu's last entry opens a paper card with the game's
  name, the version and build from the app (`package_info_plus`), "Jini Solutions is a
  small independent app studio in Bucharest, Romania." and jini.solutions, which opens
  in the browser (`url_launcher`). `lib/screens/about_card.dart`.
- **The licences page** (owner; APP-UX-024): the game's own, with the thanks line, a
  search and the ticks Title, Content and Case sensitive, "Nothing found."; no game name
  and no "Powered by Flutter". `lib/screens/licences_screen.dart`.
- **No case titles** (owner; APP-UX-025): a level's row is its number and its line, and
  once solved the drawing of its find in place of the seal; the case bar says "Case 12 ·
  Easy" (APP-UX-022); the books head a case "Case 12" and their contents name its
  place. The titles stay in the packs and the generator (GEN-033 unchanged); lessons
  keep theirs.
- The words in all eight languages (seven agent drafts). Pictures in
  `output/round_1205/`.

## Christmas rules, furniture groups, the shops and the room audit (2026-12-05, problems 81 to 84; GEN-071, GEN-072)

- Owner: "let's make christmas mode special too, like we did the cat mode ... I would like
  reindeer to not be inside people buildings/house/cafe but they can be inside barn,
  etc.. Similar to the snowman Frosty, which can't be inside the house at all."; rulings
  "Animal places only", "Never indoors", "Rule line + area mark", English lines approved.
  Rooms for animals as data (`AreaSpec.animals`), who stays where (`CastMember.stays`);
  per-person rules in the engine (`CaseDef.barred`, the `barred` line of the case text),
  read by both solvers, the hint (a step that uses a rule says it), the check and the
  second witness; the generator writes the rules from the data and seats the cast to
  keep them. Before: 568 of 1176 reindeer and 177 of 315 Frostys stood indoors where
  barred; after, none; 522 of 600 Christmas cases show a rule. GEN-071.
- Furniture groups (problem 81, "Furniture groups"): a table or long table with a chair or
  a stool beside it, a desk with a chair, a sofa with a rug or an armchair, where the
  room lists them; heads with a partner from 4-8 % to 100 %, cafes with three tables from
  17 to none. GEN-072.
- The Chocolate Shop and the Coffee House without the stove, the museum case and the
  bread counter (problems 82 to 84): drawn kinds until their own drawings come.
- The room audit (`output/audit_1205/objects_by_area.md`, "Approve all"): 31 removals and
  swaps and 3 additions in 24 rooms with drawn kinds; the rest waits for its drawing or
  for the long desk's name (docs/Settings.md, TODO 244).
- Every pack made again (all eight files) and the three books' cases; lesson 10 at
  Christmas puts Frosty indoors (TODO 243, owner).
- Later the same day (TODO 243 a, c): "Tap a room's name": a tap on a barred room's name
  shows its lines in the notice card, nothing new drawn on the grid; the tabs' layout
  shared by the painter and the tap (`areaTabs`, `areaTabAt`). APP-UX-026. "Swap Frosty
  out": the Christmas telling of a lesson casts nobody a rule would keep out of a room;
  lesson 10 has Ginger in the Hall. Pictures `output/round_1205/rules/`.
- Later still (problem 86): the rules of a case are plain sentences behind the game's
  lightbulb, no "Rule:" in any language (`Wording.ruleLine` removed; `RuleLine` in
  `lib/screens/person_card.dart`); the cats' water "Cats don't go in the water." (Romanian
  "Pisicile nu intră în apă."; the other five languages the same plain form), also in the
  glossary's On and the books' How to play; the books set a rule behind the same bulb.
  APP-UX-027 (new), GEN-070 and GEN-071 amended; `test/screens/rule_line_test.dart`;
  pictures `output/round_1205/rules2/`.
- Problem 85, "Out now + toy counter": the museum display case left the City Shop, the
  Paris and Rooftops Bakeries, the Toy Shop and the Department Store (long table, long
  table, service counter as must, long sofa in their places; docs/Settings.md); 259 of the
  1800 cases changed, the books' cases made again; the toy counter prompted
  (`objects_long_toys_1`, docs/Art.md 12.47), and the prompt writer brought back to a
  clean exit.

## The cats' notices, benches and window seats on a wall, the case's own rule lines, the zoomed spotlight (2026-12-05, night; problems 96 to 108)

Written into this log by the docs audit of 2026-12-06. Not seen on a phone (TODO 252).

- **Problem 97, the Cats water and the corner kitties.** No cross on the water of a Cats
  case, from the start, from a cat placed in its row or column, or by the player ("please
  do not show the X on the water"; ruled "Say the rule"); a tap on the water says "Cats
  don't go in the water.", on another square no cat can take "No cat can go there."
  (approved), Detective and Christmas "Nobody can stand there." as before (APP-UX-032 new,
  GEN-070 amended; `test/screens/cat_notice_test.dart`). The peeking cats over the cards
  rise by 0.69 of their height, chin on the card's edge (`ModeLook.cornerLift`;
  APP-UX-015). Pictures `output/round_1205c/`.
- **Problem 100**: the snow of the Christmas solved card rises by 0.3 of its height, the
  mound on the corner and the icicles in the card (APP-UX-015).
- **Problem 96, white inside drawings**: the owner fixes them by hand; `tool/hand_fixed.py`
  and `assets/art/hand_fixed.txt` keep every cutter, `normalise_art.py` and `pixel_pass.py`
  off a file fixed by hand (docs/Art.md 12.50, TODO 248).
- **Problems 98 and 99, the benches.** A corner bench has at least one back on its area's
  edge (GEN-079 new, ruled "One back on a wall"; `cornerBackOnEdge`, the scene draw's
  filter, `looseBack` in the ship check; `test/gen/corner_back_test.dart`): 205 corner
  benches in 170 cases before, 74 cases with one free of every edge; 190 in 161 after,
  none free. Both benches prompted again slim (`tool/sprite_prompts_round13.py`,
  `output/prompts_1205/bench_prompts.txt`; docs/Art.md 12.51; TODO 249).
- **Problems 101 and 103, names**: the Frozen Lake's Boat House is "Hambar", "Remise",
  "Szopa"; the kind `clock` is a street clock, "ceas stradal", "relógio de rua"
  (docs/features/Translation.md).
- **Problem 102, the case's own rule lines** (owner: "cand caracterele au restrictii sa
  scriem care sunt"; forms "Shorter list" and "List, or 'all but'", approved): a Christmas
  rule names the case's areas, the shorter of the barred and the open list, and its
  objects ("Reindeer stay only in the Paddock.", "Reindeer don't go in the Kitchen, never
  on the chair or the sleigh."); the cats' line names the case's furniture tops ("Cats can
  also sit on the table and the shelf.", "... every object except the fridge.", "...
  every object."). Decided once in `lib/engine/lang/base.dart` (`barredLine`,
  `climbLine`), said by every language (the four drafts: TODO 142); the menu's rules cards
  stay general. GEN-071, GEN-073 amended; `test/lang/case_rule_lines_test.dart`.
- **Problems 105 and 106, the reindeer** (ruled "Ground-like things only"): no room of the
  Snow Train is for animals (its Luggage Car was), so a train case casts no reindeer; a
  Christmas slot whose grid needs more of the cast than its place is open to goes to the
  next place (`christmasPlaceFor`; a Snow Train takes no Very hard grid, GEN-028's test
  says so); a reindeer is on nothing one sits on but rugs, hay bales, logs, fallen trees
  and footbridges (`reindeerGround`). Open points: TODO 250.
- **Problem 107, the spotlight when zoomed**: the holes of an object card's spotlight are
  carried to the screen through the grid's zoom and pan (`LessonSpots.onScreen`) and cut
  to the window the grids are seen through (`_objectHoles`); a lesson's lit squares too
  (APP-UX-004; `test/screens/object_lit_test.dart`).
- **Problem 108, the window seat and the names.** A window seat stands indoors with its
  window on an outer wall, the grid's outline or a room outdoors (GEN-080 new, ruled
  "Generator + mirror"; `windowWall`, the scene draw's filter, `looseWindowSeat`;
  `test/gen/window_seat_test.dart`); the grid mirrors a standing one whose wall is at the
  right (`windowSeatFacing`, APP-UX-016), and both standing drawings were moved flush with
  their wall by hand (docs/Art.md 12.53). 33 seats in 25 cases before, 11 on an outer
  wall; 14 in 13 cases after, all on one. The Rooftops' Fire Escape is the **Balcony** in
  data and every language ("Balcony everywhere"), the Romanian Attic "Mansardă"; an audit
  of every name in the seven languages fixed the clear errors and lists the doubtful ones
  for the owner (`output/translation/name_audit_2026-12-05.md`, "Fix clear, list
  doubtful"; docs/features/Translation.md; TODO 251).
- **The hint's lightbulb** cut again from the owner's sheet `input/new28`
  (`cut_hint_bulb`, docs/Art.md 12.52); before and after in `output/round_1205e/`.
- Every pack made again (and the three books' cases) for GEN-079, GEN-080 and the
  reindeer. Gates of 2026-12-06 00:06 (`output/progress/gates_1206.txt`): analyze clean,
  1288 tests passed, every pack unchanged by a dry run; core coverage 99.09 % and all 1995
  cases sound in the run after GEN-079.

## Lost and found, the tall bookcase (2026-12-07, problems 109, 110 and 112)

- Detective says "lost" and "found" instead of "stolen", "took" and "thief", in all eight
  languages (owner: "This shifts the game perspective over on a more positive side";
  GEN-059, GEN-060): the finds (`detectiveFinds` "lost", "found"; every language's table),
  the card, the solved line (the object with its own "on" or "in", no more "from"), How to
  play, the rules sheet, the counting hint, `{culprit}` in the lessons, the glossary, the
  books' words (`tool/make_book.py`, `test/book/book_test.dart`), the review prompts.
  "Stolen" left the title words; in each Detective find's list a fitting word took its
  place, and sixteen titles of `cases_normal.dart` and `cases_huge.dart` changed (the only
  packs made again). New test `test/lang/no_theft_words_test.dart`: a theft word list per
  language over everything a player reads. Store and reel copy proposed, not changed
  (TODO 263).
- The bookcase is "tall" in every language: en "tall bookcase", ro "bibliotecă înaltă",
  es "estantería alta", fr "bibliothèque haute", pl "wysoka biblioteczka", pt "estante
  alta" (owner, problem 112).

## German (2026-12-07, owner: "please translate to German and Italian")

- German written as a full language in `lib/engine/lang/de/` (names, titles, statements,
  story and hints, screens, glossary, the fifteen lessons) and put on the menu as a draft
  (TODO 142); `Language.de` in the shared list. Shared tests extended for it: the theft
  words, the story words, the GEN-069 size pairs, two false matches of the area test, the
  layer test's list. Read by ChatGPT only (owner, the same day); what both readers agreed
  on applied, the rest for the owner (TODO 264, `output/translation/ai/de_owner_list.md`).

## Italian (2026-12-07, owner: "please translate to German and Italian")

- Italian written as a full language in `lib/engine/lang/it/` (names, titles, statements,
  story and hints, screens, glossary, the fifteen lessons) and put on the menu as a draft
  (TODO 142); `Language.it` in the shared list. Shared tests extended for it: the theft
  words, the story words, the GEN-069 size pairs, one approved overlap and eight false
  matches of the area test, the layer test's list; the review tooling knows it. Every
  shipped title fits 42 characters in Italian and none reads like another, so Italian
  changes no pack (GEN-033). Read by ChatGPT only, in three parts (the whole file timed
  out); about 148 of some 200 rows applied, the rest for the owner (TODO 265,
  `output/translation/ai/it_owner_list.md`).

## Crosses on the water, the water link, the statue, whole tabs (2026-12-07, evening; problems 120 to 123)

- The water of a Cats case takes the game's crosses of a taken row or column and the
  player's, as any square (owner, problem 120, "X on water too"; `CaseDef.takesCross`,
  GEN-070); still nobody stands there. Reverses problem 97 (2026-12-05).
- The water word of the cats' water line is a `water:<area>` link: a tap lights only the
  bare water, not a raft or a boat on it, and opens the area's card as before (problem
  121; `waterLink`, `waterLinkOf`, `areaSquares`).
- A cat can be on the statue (problem 122; `catCanBeOn`); people cannot. Packs made
  again: 29 Cats cases changed; the books' cases made again (`--force`).
- A tab is the room's whole name, in every language (problem 123; Romanian "Cameră de
  somn" for "Somn", Spanish "Sala de siesta" for "Siesta", 27 tabs in packs and ten
  Romanian ones in no pack; docs/features/Translation.md). 31 titles of the Detective and
  Christmas packs named another area (GEN-033's 42 characters), the puzzles the same.
  New test `test/lang/area_tags_test.dart`.

## Area names flat at the best spot, one click per object, the jingle, "Ruby" under the icon (2026-12-07, night; problems 124, 125, 128)

- An area's name goes whole and flat at the best spot: its top rows, else its bottom rows
  (the tab standing on the bottom wall inside the area), else its other rows, a spot clear
  of objects first; turned or cut only when no flat spot holds it (owner, "Whole name,
  flat, best spot"; APP-UX-008; `areaTabs`, `AreaTab.bottom`). Over every pack case,
  flat / turned / cut: en-GB 8962 / 595 / 32 before, 9503 / 86 / 0 after; ro 8839 / 702 /
  48 before, 9482 / 99 / 8 after. Pictures in `output/p124/`.
- While a board is drawn, one click per object, in step, on sixteen SoundPool players;
  the case-solved jingle always plays: not dropped by the cap of three, nor late, got
  ready at start, two players (owner, "One click per object, in step"; APP-UX-011,
  APP-UX-030).
- The name under the icon is "Ruby" on Android and iOS (APP-AST-005); the working title
  stays (TODO 49).
- The doors' pops at the app's start no longer pile up (owner: "They pile up / clip";
  APP-UX-030 rule 7): `door_land` at 0.5 (was 0.7) on the SoundPool pool; at most one pop
  a frame and 90 ms apart, a pop owed after the landing from a timer; the other effects
  got ready only once the doors have popped. Summed peak of three pops on the same
  sample 1.156 before, 0.826 after; at their 180 ms offsets 0.465 before, 0.333 after.
  Not heard on a phone.

## The owner's walkthrough of the open decisions (2026-12-08)

Every open translation row and tester question ruled by the owner by multiple choice (the
testers' questions by the coordinator under the owner's permission) and applied; the
rulings, with their reasons, in docs/features/Translation.md, "The owner's walkthrough
of 2026-12-08"; what they replaced in docs/History.md. All non-English text agent drafts
(TODO 142).

- Romanian: the 22 open rows of 2026-12-07 (17 taken, the mitten "mănușă de lână", three
  kept), "Dacă numărăm și ..." in every counting frame and lesson 9, "În față".
- The six names undone on 2026-12-07 applied (Spanish "Campamento", "Patio", "Jardín";
  Polish "Klatka schodowa"; Brazil "Loja de Departamentos", "Cabana de Pesca"; Portugal
  "coroa de Natal"), with the overlaps `flats|Stairwell / steps` (pl) and Romanian Flower
  Rows / flower bed and / flower stall.
- In every language: the cake stand is a cake; Winter City's Uptown is the Old Town;
  British "Block of Flats" (US "Apartment Building"); the hint's "must be on"; "Wrong
  square: the hint shows why."; the Area card one sentence; "Cats can be in it." for a
  kind a cat is in, and the Cats "On" card's "a tall bookcase ... Being in ... counts as
  being on it"; the Christmas rules card's fifth line "Each case may add its own rule,
  shown under the grid.".
- The testers' questions: Italian "Molto difficile", "Sala del riposo", the rule line's
  "e non salgono mai ..."; Spanish "cajón de madera", "y meterse en las cajas de cartón";
  Polish "jako", "na nim / na niej / na nich"; Portuguese each object's own "em cima" /
  "dentro" in the Cats line (`ptInKinds`), "por isso" in Brazil's hints, "Nunca há duas
  pessoas na mesma linha nem na mesma coluna."; German "können darauf sein",
  "Lektionen".
- The packs made again: 27 titles changed (Detective huge 1, Cats 5, Christmas 21), the
  puzzles the same (only `title` lines differ); the lessons not (`tool/lessons.txt`
  unchanged). Tests updated: the two Romanian rule-line expectations, the Spanish
  crate's pair out of the alike list. Left: TODO 267.

## The cleanup pass (2026-12-08)

The owner, 2026-12-08: "yes please do the cleanup pass ... please close the things that
are already done e.g. the paid app (266), we can approve the new store and reel lines
(263a)". Docs only; no code, pack or test changed.

- **TODO.md**: every one of the 178 open items checked against the code, the docs, the
  DoneLog and the git log. Closed in place (marked `[x]` with the date and a pointer;
  the numbers stay, the old text follows "Was:"): 16 done (51, 54, 78, 88, 115, 138,
  159, 164, 172, 211, 223, 237, 251, 253, 263, 266), 9 obsolete (35, 56, 57, 61, 80, 84,
  94, 97, 122: the in-app purchase, the free part, the murder and the gold ring), 60
  merged. Two new items hold what the merged ones left: **268, things still to judge
  on a phone** (34 items: 26, 60, 64, 89, 109, 110, 113, 117, 120, 124, 127, 137, 148,
  158, 163, 166, 167, 169, 171, 173, 179, 180, 188, 194, 196, 197, 205, 216, 217, 220,
  241, 252, 261, 267) and **269, copy still to approve** (19 items: 16, 24, 58, 93, 99,
  106, 108, 112, 116, 119, 123, 128, 134, 140, 144, 153, 170, 175, 201); six went into
  the native review, 142 (105, 146, 168, 183, 198, 243), and 165 into 81. Rewritten to
  what is left: 9, 14, 15, 19, 50, 52, 102, 149, 186, 187, 226, 238, 244, 245, and the
  sections "Resume here" and "Waiting on the owner right now" (the old ones in
  History.md). 95 items are open, the two new ones among them.
- **TODO 266, the paid app** (owner, 2026-12-07: created as Paid in the Play Console,
  USD 3.49): Monetisation.md's "Price" and "Revenue sketch" redone for a paid app (per
  1,000 sales, 15% fee, $2.50 blended net, assumptions named); its open list cut to
  local prices, family sharing and future packs. APP-PAY-001 to 003 retired (⛔, with
  the reason), STRAT-MIS-001 rewritten as "Paid Once, Everything Open" (⚠️ Partial),
  APP-GAM-009, STRAT-VAL-002, APP-PRV-003 amended; "free to try" and the unlock gone
  from Objectives, PainPointsAndConcepts, RiskAnalysis (R13 rewritten, R14 retired),
  TargetAudience, VisionMissionValues, MarketResearch, Campaign_Launch, Ads.md, Art.md,
  Modes.md, Architecture.md, README.md and the manual test plan (MT-14). In the game
  only a comment says "No purchase yet" (`lib/main.dart`), left as it is.
- **TODO 263, lost and found**: the proposed store and reel lines approved by the owner
  and put in place (`StoreListing_Draft.md` draft 4, `ReelScripts.md` E1 and E2); the
  App Store keyword field is 77 characters. Lines no proposal covered (short description
  A, hooks 1 and 2, E3's "Free to try") are marked and listed in TODO 269. The books
  carry the new words since today's batch, `output/20261208_085232/`.

## The landscape solved card, DONE.md (2026-12-08)

- Landscape solved card: the button was off screen (owner's report, input/1.jpeg). Ruled
  "Compact card, button always seen": in landscape the rosette and stamp in one short row
  beside the sentence (0.75, or 0.6 on a narrower column; above it at 640x360), the button
  pinned at the card's bottom, the sentence scrolling inside the card at whole lines; the
  card may take 75% of the column beside the grid; small portrait phones get the same
  compact card. APP-UX-033 amended; `test/screens/landscape_solved_test.dart` (10
  languages x 3 modes x 5 sizes, Next case, Generate another, Next lesson with tips);
  pictures in `output/landscape_solved/`.
- The 146 finished items of TODO.md moved to the new DONE.md, numbers kept (owner: "Please
  move from the TODO.md all the things that are done, and put them into DONE.md").
- Store short description A, reel hooks 1 and 2 and ending E3 approved anew (lost and
  found, pay once); family sharing on and Google's local prices (Monetisation.md); bravo
  keeps the ten languages of alpha, the fifteen more go to charlie (Releases.md).
- German and Italian walkthrough applied (TODO 264, 265): Museumsshop, glückbringend,
  Straße in Indien; Italian sides count, distance, rules cards, Stalla, Negozio di
  giocattoli, Vagone ristorante, al chiaro di luna / sotto le stelle / brillante
  (Twinkling "scintillante"); Paris Crossroads is Paris in every language; English
  "Nobody except ... and neither was the ruby", "at most one per row and column", lesson
  1 "was alone in an area with", lesson 13 "One False Statement", all languages; packs
  remade, 30 titles changed, 119 Cats grid labels Paris_Crossroads to Paris.
- The en-US book review (ChatGPT; owner's multiple choice) applied to the game and the
  books in every language: the no-touching line names the people and the find, the
  one-false-statement line names the people's cards, "Nobody wearing a scarf ...", "No one
  was in the canoe, and the wallet wasn't there either.", "at the Campsite", "in First
  Class", More in two sentences ("Count the people and the piggy bank. The total ...");
  lessons 8 and 12 re-keyed in all languages; packs made again, titles only (a few train
  and Christmas titles); docs/features/Translation.md, "The en-US book review of
  2026-12-08". The new lines in the eight other languages are agent drafts (TODO 142).
- The books in every language (APP-L10N-004): the books' own words moved into the
  wording layer for all ten languages, reviewed twice by ChatGPT; pictures per language
  with heads shared; files `<book>_<lang>_vol1_<size>.pdf`; only the latest batch kept,
  `_work` deleted; `tool/make_books.py` runs it all, `--lang`, `--targets`, `--jobs`
  (Word in parallel). The owner's rulings on the en-US review: a new rules page with a
  3x3 worked example, a tips page, the footer "At most one person per row and column.",
  clearer glossary texts (carried into the game's glossary too, owner: "Yes, game too"),
  the Grid and Area pictures, larger and darker small type, cards inside the 0.6 in
  margin, bigger practice grids, the rock drawings under one name. The owner's list:
  Polish "postacie" kept, Italian "una piccola croce", the rest as recommended.

## The rules on the doors of the main page (2026-12-08)

- The rules of each mode stand on its door of the main page, under the heads, a head
  beside each line, and the page scrolls up and down, upright and on its side (owner, for
  release bravo: "the panels should contain the rules inline below the characters and the
  whole page should be swipeable up and down"; rulings "Door + rules card", "The three
  panels stacked"). The three rules entries of the menu and their card are gone
  (`lib/screens/rules_card.dart` removed; `ModeRules`, `rulesHeads` in
  `lib/widgets/mode_rules.dart`). APP-UX-017, APP-UX-028 and APP-UX-033 amended;
  `test/screens/home_rules_test.dart` (every language, upright and on its side); pictures
  in `output/home_rules/`.

## Six points from the phone (2026-12-08, evening)

The owner's screenshots `input/1.jpeg` to `input/6.jpeg`, ruled the same evening:

- Cats never stand on anything holding water (GEN-081, `waterKinds`): the bathtub blocks a
  cat again; the Cats pack made again (57 of 600 cases changed); Detective and Christmas
  as before.
- Romanian "pe hol" for the Hall and the Lobby; ChatGPT's check of every Romanian area's
  preposition, two more applied (docs/features/Translation.md).
- "Wrong square." alone for a square only a hint's walk rules out, every language
  (APP-GAM-015).
- The crossing step in the owner's words, every language (GEN-068, docs/Techniques.md).
- An area's name whole on its first empty squares (APP-UX-008, `tabSpot`); pictures in
  `output/area_tags/`.
- The card of an area headed "Area: House", its text a definition, every language.
- The German Christmas and the Portuguese rule lines of the find (ChatGPT's notes the
  owner took).

Progress note: `output/progress/six_points_20261208.md`.

## The exploratory campaign of the night of 2026-12-08 (merged 2026-12-09, branch explore-fixes)

Six agents played the game in widget tests, each on its own screens, modes and languages
(A Detective on phones, B Cats on foldables, C Christmas on a phablet, D tablets, E lessons
and menus, F edge cases and machine scans); their findings and the owner's decisions are in
`output/explore_campaign/REPORT.md`. Fixed:

- An open hint in landscape: its count, two lines of its sentence and Previous and Next
  stand on the screen at every step (three quarters of the column beside the grid, never
  under 300 pixels; the whole bar scrolls below 260). Four agents found it (A, B F01, C F01,
  F F01 and F02) and fixed it four ways; the merge kept F's (`HintBar.room`,
  `HintBar.roomyLeast`) and every agent's sizes and languages in
  `test/screens/landscape_hint_test.dart` and `test/screens/hint_bar_test.dart` (APP-UX-033).
- A placement step in a hint strikes every mark of the hinted person in its row and column,
  as its sentence says ("so row 4 and column 3 are taken"); before, the marks stood in 134 of
  the 147 wrong-piece walks of the Detective packs (A F02, GEN-052,
  `test/engine/hint_taken_test.dart`). No sentence and no pack changed.
- The solved stamp breaks a long line in two inside its frame instead of shrinking it to
  about 6 pixels ("Sprawa rozwiązana", "Enquête résolue" at 1280 by 800; D F04,
  `lib/widgets/ui_art.dart`, `test/widgets/ui_art_test.dart`).
- The agents' harnesses in `test/exploratory/` (skipped unless `RUBY_EXPLORE` is set).

## Tablets, the glossary's search, the menu and the lists (2026-12-09)

The owner's rulings of 2026-12-09 (output/progress/rulings_20261209.md) on N4, R04 b, R22 a,
R23 a, R25 a and R49 a; `test/screens/tablet_test.dart`, pictures `output/round9_tablet/`
(800x1280, 1280x800, 1024x1366, 412x915, 915x412, 673x841; English, German, Polish).

- The glossary has a search box (APP-UX-004): terms, objects and, while searching, areas by
  their name; capitals and accents ignored (`searchKey`, `searchMatches`); "Search the
  glossary" in every language (`glossarySearchHint`, ChatGPT-checked), "Nothing found." when
  nothing matches.
- A long object's drawing is as tall as the others on its card (APP-UX-004, R49).
- The type of a tablet grows with its shorter side, up to 1.4 (APP-ACC-002, R04 b); the
  two columns of cards on the case screen are left to the case screen's round
  (`twoCardColumns`).
- The lists are tiles in two or three columns from 700 wide, the place over its size and
  count (APP-UX-017, R23); a phone's row drops its count when the line does not fit (R25).
- The menu's rows are denser on a phone on its side and the Language list opens on the
  language in use (APP-UX-017, R22).

## The case screen and the grid after the rulings of 2026-12-09 (morning)

The owner's rulings of 2026-12-09 on the case screen and the grid
(`output/progress/rulings_20261209.md`); pictures in `output/round9_ui/`
(`test/screens/round9_shots_test.dart`):

- Area tags (N5, N6, R45; APP-UX-008): at the area's top left under its top wall, over
  objects; on the bottom wall only for a one-square-wide area with an object on top; never
  mid-area; down the column when the name does not fit across (cut only when neither
  fits: English 0, Romanian 12 over every pack case); off a head to the bottom wall; above
  a lesson's dim and lit outline (`tabPlace`, `areaTabs`, `WalkthroughOverlay.tags`).
- A tap on a tag opens the area's card in every mode and never places (R15); with a
  barred piece selected, only its line (R47; APP-UX-026).
- The card's lightbulb under the head (N3); no-break spaces in the head line (R46;
  APP-UX-029).
- Landscape (APP-UX-033): no stamp on the solved card (N2); the grids' column as wide as
  the grids (R09); no notice beside an open hint (R05); input/7 checked gone at 915 by 412
  and 931 by 418 (N1).
- The X button on the pressed panel while X mode is on (R20; APP-GAM-017); "?" for the
  find in Letters in every mode (R21; APP-UX-008); the glass's handle away from a head
  (R48; APP-GAM-016).

## Book codes (2026-12-09)

Built from the concept the owner approved on the night of 2026-12-08 and the rulings of
2026-12-09 (docs/features/BookCodes.md; GEN-082, GEN-083, APP-UX-035, APP-L10N-005):

- The engine reads a typed code (`lib/engine/book_code.dart`): digits of any script,
  separators dropped, O and I read as digits, a letter a fault, more than six digits never
  cut; found, a typing mistake (within two digits of a known code) or unknown.
- The database of codes `lib/data/books/book_codes.json`, the Dart file made from it, the
  frozen books `vol001_ed001.dart` to `vol003_ed001.dart`, the registry `books.dart`, the
  baseline `test/golden/books/issued_codes.txt`; the drawing rule, the freeze, the frozen
  sweep and the typo audit in `lib/gen/book_codes.dart`; `tool/freeze_book.dart`. Volumes
  1 (Detective), 2 (Cats) and 3 (Christmas), edition 1, frozen as DRAFTS from the books of
  the night: 180 codes, at least 3 digits apart (Detective case 1 `639-966`, case 48
  `424-890`).
- The Book door last on the main page, its page with the box and the cards, the last three
  opened; a book case in its own story, the doors' mode unchanged, only "Back" once solved;
  "Book code" in the menu with the leave question; ticks under `solved.books`.
- The approved English in every language (agent drafts, checked by ChatGPT,
  `output/translation/ai/book_codes_copy_chatgpt.md`); the book's `code` per case and the
  lines `appCode` and `stuckCode` in `book.json`.

## The owner's rulings on the campaign: engine, hints, generator, lessons (2026-12-09)

From `output/progress/rulings_20261209.md` (R ids of `output/explore_campaign/REPORT.md`):

- **R01** An object's card says each Christmas rule's own line ("No reindeer can be here.",
  "Frosty cannot be here."); "Reindeer and Frosty can't be here." only when both rules bar
  the object (GEN-078, `WordingBase.objectUseLines`).
- **R02** Gate `fairLie`: a liar case whose lie breaks the case's rule or a statement about
  everyone is refused (GEN-084, `lieGivenAway`). 11 liar cases redrawn (Expert 2, Christmas
  8, Cats 1).
- **R14 b** Extras that add nothing beside their speaker's other statements, the later
  extras and the case's rule are let go after the draw (`dropUselessExtras`, GEN-062);
  the statements on the cards stay. Packs: 806 cases lose extras only.
- **R10 b** A liar case's hint names the liar at its last step (`solveLieLast`, GEN-026).
- **R11 a** The walk after a bare "Wrong square." opens "This square breaks none of
  {name}'s statements; here is why it is still wrong:" (every language).
- **R12 a** A counting step says its premise: "Only **Frosty** can still be on a **log**."
  (GEN-068, every language).
- **R13 a** A statement used again later in a walk is told with its earlier use when
  nothing told in between is needed (GEN-052): walks telling a statement twice 434 → 295
  of 12,720.
- **R03 a, R06 a, R19** Lessons: fireplaces and potted plants block (an umbrella on the
  beach), lesson 8 step 11 reasons forwards, lesson 2 says the card's lightbulb is not the
  hint; every language, ChatGPT checked (`output/translation/ai/review_20261209_engine_hints_lessons.md`).
- **R30** GEN-070: a cat may be on the bus (since 2026-12-05).

## The merge of the night's six branches, and the cat table (2026-12-09, afternoon)

- **The merge** (TODO 271): the six branches of the rulings of 2026-12-09 merged into main
  after a Windows update had restarted the computer at 02:37 with the engine agent
  unfinished (its gates were green; committed as found). GEN-082 was taken twice: the book
  codes keep it, the liar rule R02 is GEN-084. `levelOf` and `levelOfPack`, the same
  function moved out of `case_screen.dart` by two agents, are one (`levelOfPack`). The
  menu on its side made dense for real: a `ListTileTheme` round the button never reached
  the menu's route, so its ticked rows kept 48 px; the values now go on the `Theme`, and
  with the Book code row the menu fits 915x412 again. The books' cases made again and
  frozen again as drafts after R14 (68 of 180 new codes).
- **The cat table** (TODO 272; R16; `output/cat_rules/audit_2026-12-09.md`, owner "yes, do
  the cat table", "the canoe wording is fine"): a cat sits in a canoe and in a cart. The
  water line takes the list of what floats (`CatFloat` boat, raft, canoe; `orList`):
  "Cats don't go in the water, but they can sit in a boat, on a raft or in a canoe." in
  every language (the canoe's words agent drafts: de "in einem Kanu", fr "dans un canoë",
  es and it "en/in una canoa", pl "w kajaku", pt "dentro de uma canoa", ro "într-o canoe").
  The Cats pack drawn again; 8 Cats book cases changed, new draft codes. GEN-070,
  GameRules, Modes, GEN-053, GEN-073, History.
- **TODO**: every request of the owner goes into TODO.md as soon as it is clear (owner,
  after the restart); section 13 lists the rulings of 2026-12-09.

## The book layout requests of 2026-12-09 (afternoon; TODO 278-281 and 286)

On branch `worktree-agent-ac30ea51c0d3d8c0d`, in the owner's words on the books of
`output/20261209_085026/`; docs/features/Books.md, "The owner's layout requests of
2026-12-09, afternoon"; the English books made with it in `output/20261209_104855/`
(nine PDFs, every check passed). Progress note `output/progress/books_layout_20261209.md`.

- **278, the solutions:** "Case 48" and "page 98" side by side, centred over each solved
  grid; the case's code as bare digits under the grid (`.sol .h`, `.sol .code`).
- **279, no Notes pages:** the cases of a chapter printed in the order with the fewest
  gaps before a spread and nearest the generator's (`Book.in_page_order`, a search over
  the chapter's cases as a set and the side of the page), and **numbered in page order**;
  a Notes page only where every order leaves a gap, which the run names. Left: the
  chapters of spreads only (three first pages and five spreads are 13 pages, so of two
  such chapters in a row one opens its first spread on a right page): 3 Notes pages in
  the English Detective and Christmas books, 4 in Cats, 3 to 7 in the other languages,
  for the owner (a fourth opener page, the Notes page at a chapter's end, or the
  progression of 282). Also for the owner: the numbers now differ by language where the
  6x6 spreads differ, and the frozen books number by the generator's order (287).
- **280:** a chapter's list of cases at the body's 16 points.
- **281:** the rows of a page of words at even vertical spacing, the words shared out
  over the pages (`words_split`); the books' own pictures and lines for "Statements
  about everyone", "No touching" and "One false statement" (`bookPictures` in
  test/book/book_test.dart, drawn with the game's `GridPictureView`): the engine's own
  sentence and rule line under the first two, and a new book line under the third,
  `BookLine.liarExample`, PROPOSED COPY awaiting the owner ("Ben said he was in **row
  4**. He is in row 3, so his statement is the **false** one."), with agent drafts in the
  other nine languages.
- **286:** "What you will see on the grid" on two pages (the objects one can be on; the
  objects that fill their square, and the areas), drawings 26 mm, a tile with two variants
  as wide as two, the columns by the count (`SEE_COLUMNS`); a drawing never wider than its
  share of the tile (the first run put a 26 mm drawing past the margin in seven columns).
- **Found:** since the book codes of the morning, `book_test.dart` hid the language's
  `code` with the case's, so every language's maps and solved maps were filed under the
  case's code and drawn once, in English: the books of `output/20261209_085026/` show
  English area names on every map of every language. Fixed (`caseCode`); the maps must be
  drawn again for every language (no `--reuse-pictures`, or delete `maps/` and `solved/`).
  And a Christmas Notes page overflowed by a line under a tall strip: the ruled lines are
  clipped at the foot of their room now.
- **The evening's two follow-ups (owner):** six solved grids a page in two columns of three
  (the nine were cramped for 7x7 and 8x8; Gemini's review; a book's solutions ten pages).
  And one page order for every language: a one-page case that needs a spread in any
  language built is a spread in all (`union_spreads`, measured on the one-page case
  pages alone), the order is computed once (`page_order`) and written to
  `output/book/order/<book>.txt` (header "# page order, union of 6x6 spreads over: ...",
  then one generator id a line) for the freeze to number the frozen cases the same way;
  `py -3 tool/make_book.py --order-only` writes it from the book.json present, lays
  nothing out and needs no code, and a batch checks every book against it. For that,
  `book_test.dart` no longer fails on a case not frozen as printed: it writes the case
  without a code and names it, and a batch of PDFs fails on a case without a code. Nine a
  page and the per-language order are in History.md.

## The book icon on a book case (2026-12-09, evening; TODO 285)

On branch `worktree-agent-aef7c1e6f5428fa62`, from main's c632965; progress note
`output/progress/book_icon_20261209.md`. Requirement APP-UX-036 (new).

- **The icon** (`lib/screens/book_mark.dart`, `CaseBar.bookMark`): on a case whose text
  is a frozen book case (`BookCases.ofText`, by the text with trailing whitespace dropped,
  so a case opened from a level list, from the Book door or by code is the same), a small
  book at the right end of the bar's drawn top, over no button; at the top of the side
  bar in landscape, the buttons centred under it; at the right end of the buttons' row
  while the bar has no band (the art not loaded). None on a pack case or a lesson. The
  menu's bookshelf drawing on a cream disc stands in for the owner's art (270 (d)).
- **The card:** on the drawn paper with an X; "Volume 1 · Edition 1 · Case 48", "This
  level is in the printed book: Volume 1, Edition 1, Case 48. Find out more on our
  website.", the underlined address jini.solutions/ruby opening
  https://jini.solutions/ruby through the About card's `openLink` (url_launcher was
  already a dependency; nothing added to docs/Licences.md). PROPOSED English copy (the
  owner approves copy); the words `bookMarkButton` ("In the printed book"),
  `bookMarkTitle`, `bookMarkBody` and `bookEdition` in the wording layer, the catalogue,
  `where_seen` and the tests' marked wording; agent drafts in German, Spanish, French,
  Italian, Polish, Portuguese (both) and Romanian, read by nobody (TODO 142).
- **`case_screen.dart` passed 2000 lines** with the icon: the drag of X mode moved out
  into `lib/widgets/x_drag.dart` (`XDrag`), unchanged in behaviour; the file is at 1976.
- **Tests:** `test/screens/book_mark_test.dart` (APP-UX-036): the icon by code, by text
  alone, with a trailing newline, not on a pack case; the card's three lines, the link's
  address, the X; with the art at 360x780, 412x915 and 915x412 the icon inside the bar,
  above or over the buttons' row, covering no button; pictures with RUBY_SHOTS.
- Docs: APP-UX-036 and its row in Requirements.md; Screens.md and BookCodes.md sections;
  Architecture.md rows for the two new files; Tests.md row; TODO 285 to DONE.md.

## 120 levels a book, 200 a level in the game, the books' levels in the game (2026-12-09, afternoon and evening)

The owner's requests of the afternoon (TODO section 14), on the rebuilt books: "analyze the
game progression in terms of complexity ... for each of the twelve places an increase in
complexity ... like on a gauss bell"; "In total let's do 120 levels, 10 per location";
"in the game let's increase the count to 200 per difficulty level"; "We should include all
the book levels in the app". Ruled by multiple choice the same day: the top of a book is
Hard; all three books; all six levels in all three modes; each book level inside the 200 of
its level.

- **The progression** (TODO 282): a research note with the engine's tier ladder, three
  principles (a sawtooth with a breather at every chapter, one new thing at a time, a bell
  leaning easy rather than the trade's equal thirds) and a 12x10 table
  (`output/concepts/progression/proposal_2026-12-09.md`); ChatGPT and Gemini reviewed it
  (`output/translation/ai/progression_review_*_2026-12-09.md`): both found chapter 1
  bringing a new size and a new level in one case, both would shorten the middle Easy
  runs, both keep Hard at 23 and would save the "One false statement" and "No touching"
  examples for an Expert volume; Gemini also retired 5x5 after chapter 3, told chapters 9
  and 10 apart, kept Normal at 7x7 in chapters 11 and 12, asked for the looks after the
  first Hard cases and for six solutions a page. Version 2 takes all of it: 6 Very easy, 47
  Easy, 44 Normal, 23 Hard; the owner ruled it, with the looks from chapter 6 and the two
  examples deferred (`_everyday` in `lib/gen/gen_book.dart`, `bookCases` 120;
  `test/book/book_plan_test.dart` holds every rule; Books.md "120 cases a book", History).
- **Two hundred a level** (TODO 283): `_plan` doubled in every shape, `christmasTitleCount`
  120 (the Christmas pack threw past 600 cases). Measured: the 3600 regenerate in 155 s
  (Very hard 41, Cats 53, Christmas 40); 4.2 MB of Dart source with the frozen books.
- **The books' cases in the packs** (TODO 284, GEN-085): `lib/gen/gen_packs.dart`
  (`frozenFor`, `layOut`, `renderLaidOutPack`): the frozen cases of a mode's book are spread
  evenly through the pack of their level, in the book's order, each in a generator slot that
  is not made (its id leaves a gap); the text byte for byte and the id kept, so the code's
  hash, the solved tick and the book icon (APP-UX-036) all find it. `tool/generate_cases.dart`
  lays every pack out so, and titles the packs after the frozen cases (GEN-033);
  `lib/data/cases.dart` sorts a book case into its level by the frozen data. Tests
  `test/gen/gen_packs_test.dart`, `test/data/packs_hold_books_test.dart`. Today: Very easy 6,
  Easy 47, Normal 44, Hard 23 of the Detective packs; 120 each in the Cats and Christmas
  packs; none in Expert or Very hard.
- **One page order for every language** (TODO 289): the layout agent's `--order-only`
  (401f696) writes `output/book/order/<book>.txt` from the union of the 6x6 spreads of all
  ten languages (Detective 10, Cats 22, Christmas 32 such cases); `tool/freeze_book.dart`
  reads it (`--order`) and numbers the frozen cases by it, so "Volume 1 · Case 48" is one
  level everywhere. Build order since: cases, pictures and words (a case not yet frozen
  gets no code), `--order-only`, the freeze, the words again (`RUBY_BOOK_REUSE`), the PDFs.
- **The freeze of the evening**: volumes 1 to 3, edition 1, drafts, 120 cases each; 115 codes
  drawn and 55 withdrawn per book (the 5 kept are cases whose text did not change).
- **The maps bug** (TODO 290): every language's maps had been drawn once, in English, under
  the case's code (c632965 fixed it); the maps and solved maps of every language were drawn
  again (19 min for the ten languages).
- Also merged: the book icon and its card (APP-UX-036, a69ff6f; English copy PROPOSED) and
  the layout requests 278-281, 286, 288 (c632965, 401f696).

- **TODO 291, the Etsy files under 20 MB with 120 cases** (the first 120-case build made
  them 32.6 to 33.9 MB): for the Etsy target only, maps 560 pixels at quality 60 (900 at
  72), the practice grid 520 pixels in eight greys (720 in sixteen), the solved maps 300
  (400), the place strips at their own pixels (enlarged three times they were 1.7 MB a
  book, and twice no less). English, A4 and Letter alike: Detective 18.2 MB (32.6
  before), Cats 18.8 (33.9), Christmas 18.9 (32.9). A map is printed at 114 to 164 dots an inch (183
  to 264 before), the practice grid 111 to 152, a solved map 116. The KDP files are
  untouched. `--into` is made absolute (a relative one made every Chrome run fail
  without a word).
- **TODO 292, the build and the drive:** `tool/make_books.py` prints the free space,
  refuses to start under 15 GB, and a whole run removes the older batches before it
  builds (`remove_batches`, `free_gb` in `tool/book_files.py`). And the KDP pictures: maps
  1300 pixels at quality 88 (1600 at 92), the practice grid 1000 (1300), the solved maps
  640 (700): 279 to 405 dots an inch on a map as printed, nothing a print shows; English
  A4: Detective 74.3 MB (108 before), Cats 77.0 (112), Christmas 75.1 (108).

## The temp folder leak of the book tool (2026-12-09, night; TODO 293)

- The drive ran out of space twice during the evening's builds. Beyond the batches and the
  cache, `%TEMP%` held 57 GB of the book tool's leftovers: every headless Chrome run left a
  `scoped_dir<pid>_*` folder (a `CRX_INSTALL` tree) and an 8.5 MB `.tmp` file, Chrome's
  component updater downloading a component into a fresh profile and the process ending
  before it tidied up; 3562 folders and 7727 files after two days.
- `chrome` in `tool/make_book.py`: `--disable-component-update`, `--disable-extensions`,
  `--disable-background-networking`, `--disable-sync`, `--disable-default-apps`,
  `--no-pings`, and TEMP/TMP/TMPDIR pointed at a `chrome_tmp` beside the run's profile,
  removed after the run. Verified with `--order-only` over ten languages: nothing left in
  `%TEMP%`, no `chrome_tmp` left. `make_one` removes its `_work` folder as soon as its PDF
  is checked (kept with `--keep` or on a problem). Books.md "How it is made".
- Deleted by hand: the leftovers (59 GB), two PDF batches, `output/book_cache`; the owner
  emptied Downloads: 173 GB free, 19 before.

## The owner's requests of 2026-12-10, morning (TODO 295 to 299, and 226)

- **TODO 226, the standing washing line:** `input/clothes.png` cut over
  `wide/washing_line_v1.png` with round 15's cutter (docs/Art.md 12.57); thin as drawn,
  kept by the owner's ruling.
- **TODO 295, the rules page:** the three word cards gone; "Examples" after step 3 with
  three numbered boxes, one per step (`example_read.png`, `example_place.png` drawn by
  `book_test.dart` as `GridPicture`s; `BookModeLine.exampleRead`, `examplePlace`,
  proposed copy; `BookLine.examples`); `howto_terms` and `FIRST_TERMS` out of the tool.
- **TODO 296, the stuck page:** `BookLine.stuckApp` in place of `stuckCode` (the page
  number of the solutions filled in, the website a link: `linked`, `WEBSITE`).
- **TODO 297, the solutions:** `CaseGrid(numbers: false, glass: find)` for the solved
  maps, the glass drawn on paper too; "Case 35 · page 62 · App code 840-339" over each
  grid; `tabPlace(hung:)` so that no name stands on a wall another name hangs from
  (`areaTabs` passes the first square of every area; `tab_spot_test`, `tab_place_test`;
  APP-UX-008).
- **TODO 298, the copyright page:** `page_copyright`, `k-copyright`, `YEAR`; nine
  `BookLine`s; the draft read by ChatGPT and Gemini
  (`output/translation/ai/copyright_review_*_2026-12-10.md`), proposed copy.
- **TODO 299:** the KDP sizes of 2026-12-08 again (1600, 1300, 700 at quality 92).
- Nine languages drafted by an agent (`lib/engine/lang/*/*_book.dart`; the choices to show
  the native readers in `output/progress/books_20261210.md`); `languages_test.dart` and
  `book_words_test.dart` know the `{page}` and `{year}` marks. Books.md "The owner's
  requests of 2026-12-10"; History.md 2026-12-10; BookCodes.md; APP-L10N-005.
- **TODO 300 (night):** pictures of all ten languages drawn anew; `--order-only`, then
  `freeze_book.dart --book=all --draft` (the copyright page moved every page by one, so
  the page order and the printed numbers changed; 0 codes drawn); `generate_cases.dart`
  (four packs changed where the renumbered book cases sit); gates green (1808 tests,
  99.10%); `output/20261210_015848/`: 120 PDFs, no problem, Etsy 18.4 to 19.2 MB, KDP
  113 to 118 MB.
- **TODO 301 (the owner, on the PDFs of 300):** the engine's note, the faces' credit and
  the publisher line struck from the copyright page: three `BookLine`s gone from
  `words.dart` and from every `*_book.dart` (French loses its `bookLine` override that
  kept the credit out of `frTypo`); `page_copyright` prints the rights, the rights
  sentence, the licence on the download and the website; `book_words_test` no longer
  looks for the faces. Books.md item 4, History.md 2026-12-10. The batch made again with
  the pictures reused (`--reuse-pictures --jobs 4`, 13.5 minutes): `output/20261210_080357/`,
  120 PDFs, no problem reported; the one Notes page is in the Christmas book, before case
  41. Committed and pushed at the owner's word (2118427).

### The owner's requests of 2026-12-10, mid-morning (TODO 302 to 309)

- **TODO 302 (input/1, the books):** the cats' climbing line left out of a case's rule
  lines in the books (`book_test.dart`, `'rules'`: it names what "Cats can be on:" lists);
  the statements about everyone behind a lightbulb (`case_top`), the yellow box gone
  (`.general`). Books.md item 1 of the new section; History.md.
- **TODO 303 (input/2):** `book-cat-02-19` (Cats, Normal, case 12) has one solution by both
  solvers (`output/scratch/case12.dart`); the last step is the find's own column; the
  game's wording of that rule is thin: proposed copy for the owner (TODO 310).
- **TODO 304 (input/3):** `catsBathWord` in every language (`*_ui.dart`), linked by
  `catsWaterLine` to the bath's card (`_linkWord`); `case_rule_lines_test` expects the bath
  link, `cat_water_test` checks the word and the link in every language.
- **TODO 305:** measured over every walk of every pack and lesson
  (`output/scratch/walk_measure.dart`: 25,585 walks, 121,243 steps): 666 own statements
  in 643 walks took nothing the taken lines and the other told statements did not; the
  walk now leaves such a statement out (`_Walk.tell`, part 1; `hint_walk_test` checks that
  a told statement takes something of its own and an untold one is covered). The 42,873
  solver steps that narrow somebody else first are GEN-052's chain and stay. Hints.md
  "The order of the reasons" 2; APP-GAM-006 (1).
- **TODO 306 to 309:** two web agents read kdp.amazon.com (`output/kdp/kdp_facts_2026-12-10.md`);
  `tool/book_cover.py` (geometry, the cover's HTML, the guide PNG, the settings sheet),
  called by `make_one` and `proof` for the KDP target; ChatGPT and Gemini reviewed the
  algorithm (`output/translation/ai/kdp_cover_review_*_2026-12-10.md`), their four
  corrections taken. Books.md "The cover and KDP's settings". The English detective
  proof's cover, guide and sheet sent to the owner. Gates green (99.10%); the batch
  made again with the pictures reused, `output/20261210_094016/` (13.8 minutes, no
  problem): 120 PDFs, and for every KDP book its cover, guide and settings sheet under
  `<lang>/kdp_cover/`. Nothing committed yet.

### The owner on the Cats book, late morning of 2026-12-10 (TODO 312 to 314)

- **TODO 313 (case 17, "make the 'raft' bolded too"):** `catsFloatWord` in every
  language, linked by `catsWaterLine` with `_kindLink`; `case_rule_lines_test` expects
  the float links and words.
- **TODO 312 (input/2.png; the owner first wrote "Detective"):** the squeezed names
  came from `least()` taking the fewest squares that held the name at 60% width. Ruled
  "Full width first, then the bottom wall": `tabPlace(fitsFull:)`, `standingLow`;
  `areaTabs` passes `fitOn(n) == 100`; `tab_spot_test` (the owner's three shapes),
  `tab_place_test` (problems 124 and 125 and input/5 move to the bottom wall where
  the top row is one square). Ruled "50% opaque" for print: `tabPrinted` in
  case_grid.dart. APP-UX-008, History.md.
- **TODO 314 (GEN-086):** `homeRoomRank`, `homeRoomsOk` in gen_scene.dart, checked in
  `drawScene` right after the sizes (no random call before the rejection);
  `test/gen/home_rooms_test.dart`; the register row. Then the whole pipeline again:
  book cases (`--force`), pictures of every language, `--order-only`, the draft freeze,
  `generate_cases`, the batch (`output/progress/regen_20261210.log`). That first run
  rejected a scene that broke the rule and ran nine pack slots and one Cats book slot out
  of their 1500 draws (the cat book had 119 cases, so nothing was frozen and the batch
  printed its books without codes); `homeRoomOrder` now moves the names between the
  regions drawn instead, at no draw, and the chain ran again
  (`output/progress/regen2_20261210.log`): every slot made, the three books frozen (9, 28
  and 17 codes drawn), `output/20261210_115227/`, 120 PDFs and 30 covers with the QR code,
  no problem, 24.8 minutes. The English Cats book and its cover sent to the owner. The
  gates then named five tests: GEN-086 compared rooms across the two grids of hard-121
  (the rule is per grid: the test and GEN-086.md say so now); three screen tests read
  `casePacks[...].first` and the first cases changed (they now pick a case by what they
  need: a bare corner square, an object in the top-left third; the corner tap moved under
  the area's tag); `tabs_test` expected solid printed tabs and `tab_spot_test` the
  Playground's name down its column (TODO 312). Gates green (1812 tests, 99.11%);
  committed and pushed (d910731); the release build installed on the phone (TODO 319, 320).
  After noon the owner asked again for the gates and the latest build (TODO 321): nothing
  had changed since f90e8a0 (docs only), the gates stood green on this code, and the same
  build of 12:43 was installed again as an update.

### The owner at noon, 2026-12-10 (TODO 315 to 318)

- **TODO 315:** `BookModeLine.sub`, Mode.cat, in every `*_book.dart` ("Logic puzzles with
  cats"; Portugal takes Brazil's line). Books.md item 8.
- **TODO 316:** `qr_data_uri`, `.qr` on the back cover above the website line
  (`tool/book_cover.py`); the `segno` package is needed and its install was refused to the
  agent by the permission classifier: the owner installs it, until then the cover prints
  without the code and the run says so.
- **TODO 317 and 318, investigated:** `output/scratch/light_mock.py` over two book maps
  (`output/concepts/home`, `output/concepts/farm`); the note
  `output/concepts/lighting_tall_2026-12-10.md`; no place is at night. Waiting on rulings.

### The lighting built, afternoon of 2026-12-10 (TODO 317; APP-UX-037)

The owner: "let's do the lighting first: 15% dim, shadows indoors only." Built as
APP-UX-037: `lib/widgets/grid_light.dart`, pure (which squares are indoors by the place
data's `AreaSpec.indoor`, looked up by the case's setting and the room's name, since the
engine reads no place data and the case text carries no look; the wall shadows on the top
and left edges of indoor squares; the lights, objects of `lightKinds` standing indoors),
and `paintShade` there, called by the painter of `case_grid.dart` (which the 2000-line rule keeps it out of) between the objects and what a hint lights: the dim square
by square (a path would be taken for a tab by `tabs_test`) in a layer of its own, each
light cutting a fading disc out of it (`BlendMode.dstOut`), a cream glow clipped to the
squares indoors, then the shadow strips with a linear fade. First pictures showed the
city's street lamps glowing into a shop through its wall: a light counts only indoors, and
the campfire left the kinds. Pictures of the home, the cabin, the workshop and Grandma's
drawn with the art by a scratch test (`output/scratch/light_shot_test.dart`,
`output/scratch/light/`). Six tests in `test/widgets/grid_light_test.dart`. Windows as
lights, night, and the kinds and reach themselves wait on the owner. Gates green (1818
tests, 99.11%); the release build installed on the phone as an update; committed and pushed.

- **TODO 322, the same afternoon:** "let's go with no night, just windows letting daylight
  in. Also please note that as i recall, there was a sofa window chair object, that should
  let light in too." `GridLight.daylight`: a window of an `open` line between a room
  indoors and the outdoors or the grid's edge (from whichever side the line names it; not
  between two rooms, not a door), and the window seat along both its squares from its outer
  wall (`windowSeatWall`, GEN-080). `paintShade` lifts the dim from the middle of the wall,
  the window's reach half a square more per square it spans, with a pale glow where a lamp's
  is warm. Pictures of the flats and the cat cafe (window seats) and the home (windows).
  Night ruled out. APP-UX-037 says so.
- **TODO 324, late afternoon:** the owner, of the build: "i can't see or tell what difference
  does the daylight, or interior lighting." A before/after sheet with the difference
  amplified (`output/scratch/light_pair_test.dart`, `output/scratch/pair/`) showed why: a
  grid that is all indoors is dimmed evenly and the eye adapts; only the strips and the
  lights give contrast. Three strengths rendered side by side by swapping the constants and
  restoring them (`output/scratch/variants/`); the owner chose C: dim 35%, strips 52%, glow
  42%. Then "stop the light effect near the wall": a light's disc is clipped to its room and
  to the rooms a door in its wall opens onto (`GridLight.through`; ruled for lamps too, and
  "through a door"). The scratch renders load the game's fonts since, so the area names
  show (owner: "no need to hide the names"). `glass_test` counted every circle as a ring:
  it now skips the light's gradient discs.

### One rule per door, late afternoon of 2026-12-10 (TODO 323; APP-UX-028)

The owner: "reduce the text on the main window, in each door we should leave only one
bullet, for perspective only": the row rule for the detectives, the water line for the
cats, the Frosty line at Christmas. Asked where the other rules go: "Nowhere"; the wording:
"The approved lines as they are"; the head beside the line: "Keep the head".
`Wording.doorRule` picks one row of `modeRules` (the first, the third, the third; a test
checks the row is the water line and the Frosty line in every language), `HomeScreen`
hands that one row to `ModeRules`. `modeRules` keeps every line in every language, read by
the `test/lang/` tests and ready should a card want them. The three doors now fit 360x780
in English (755 pixels): the scroll test runs at 360x560. History.md keeps the full-rules
doors of 2026-12-08 to 2026-12-10. Gates green (1821 tests, 99.11%); installed on the
phone; committed and pushed.

- **TODO 325:** the books made again without `--reuse-pictures` (`py -3 tool/make_books.py
  --skip-cases --jobs 4`, 24.8 minutes, `output/20261210_172135/`): the shade is on every
  case page and, through the title page's map, on every cover. The English Cats book and
  cover sent.
- **TODO 326:** the closing docs of 325 committed and pushed (bca7306); the build of
  d81dbe6 installed again on the phone.
- **TODO 327 (investigated, waiting on the owner):** the light in every shipped case
  measured (`output/scratch/light_audit.dart`): 8386 of 10561 rooms indoors are dark,
  2579 of the 3500 cases with indoor rooms show no light at all, because GEN-034 keeps a
  window only when a clue uses it (and only on the outline, one per room at 45%) and only
  8 of the 42 places list a lamp that stands indoors. The ways and their costs, with four
  cases drawn three ways (`output/scratch/more/`), in
  `output/concepts/light_sources_2026-12-10.md`: windows for every room with an outer
  wall first (generator, no art), lamps indoors second (data, then art), a view-only
  ceiling light as the fallback.
- **TODO 328 and 329 (the lighting, evening):** the owner's rulings, by multiple choice
  and in words, taken one by one: the fir tree a light; daylight reaching 2.5 squares, a
  lamp 1.6; windows stay clues and every room indoors gets them (one per four pieces of
  outer wall, at most three, GEN-087; GEN-034 now for doors only); the window seat's window
  written into its wall by the generator (GEN-080); a lamp in a room with no window where
  its place lists one (GEN-088); three levels of shade, 8% in the open, 20% in the
  half-open rooms (`halfOpenRooms`, every group offered taken), 32% indoors ("8, 16, 24
  perhaps" drawn first, then "let's try 8 / 20 / 32, then apply everywhere"); lamps and
  windows lift to the open air's level only, the daylight without glow, the lamp's glow
  30%; shadows 48% indoors, 30% under half a roof, none in the open; a street lamp or
  lantern in the open a small halo (0.8 squares, 20%); the campfire no light. Built in
  `lib/widgets/grid_light.dart` (`Shade`, `GridLight.levels`), `lib/gen/gen_scene.dart`
  (`_drawOpenings`: seats, then windows, then the doors where no window took the wall;
  the lamp rule in the object laying), `lib/engine/openings.dart` (`usedOpenings` keeps
  every window), `lib/widgets/case_grid.dart` (no wall window drawn on a seat); the light
  kinds moved to the place data (`lightKinds`). Examples drawn before each step
  (`output/scratch/more2/`, `more3/`; the owner: "Please generate some examples before
  applying everywhere", and "put the new drawings into a new folder each time"). Every
  pack made again three times that evening (a door and a window on one wall; the door
  giving way to the window). Three pack-bound tests mended (a Christmas sentence's "in
  First Class", the hint walk of a Very easy case, the hint note's one-step walk). The
  lamp drawings asked (`tool/sprite_prompts_round16.py`, sheet `objects_lamps`;
  docs/Art.md 12.58); four places have no kind code left for them (TODO 328). Gates
  green (1825 tests, core coverage 99.09%); not committed and not installed, neither
  asked. TODO 330 (room shapes) analysed the same evening and a first prototype drawn
  (`output/scratch/more4/`), then taken out of the code on the owner's answer; the
  owner's notes of that hour on the rooms, the doors, the train and the objects wait in
  TODO 330 to 332.
- **TODO 335, and the label point of 331 (the night, in a worktree):** on the owner's
  `output/scratch/more3/cat-expert-082-360.png` ("the windows appear in front of the room
  labels ... The area label should appear on top of the windows"; "the Roof Terrace label
  appears stretched"): the painter draws the doors and windows before the area names, so
  the tabs are the last layer of the board (APP-UX-008 steps 9 and 10 turned round; from
  2026-12-02 until then the openings lay over the tabs as "thin bars" that were thought
  to hide no letter, which a window in every room indoors, GEN-087, undid); and a name is
  never set narrower than 80% of the Tiny face's width (`tabLeastWidth` in
  `lib/widgets/area_tabs.dart`, 60% before): a place that does not hold the name at 80%
  is passed over for the next of `tabPlace`'s, and the name is cut with an ellipsis only
  when none holds it, so "Roof Terrace", one square wide under its sunbed, runs up its
  column whole. The owner's board rebuilt five by five in `test/widgets/tab_fixtures.dart`
  (`roofTerrace`), tested at the size where 60% held and 80% did not, cut on a board too
  small for the column, and no name under 80% at any size; the sweep over every pack case
  counts the narrowest name (80 in English and Romanian; Romanian 20 cut, as before). The
  order tests (`board_order_test.dart`, `tabs_test.dart`) turned round with it.
- **TODO 330 and the house part of 331 (the night):** `lib/data/layout.dart` (`OpenAir`, `House`,
  `TrainLayout`, `Waterside`), `SettingDef.layout` and `GenConfig.layout` (GEN-089; the old
  growth moved whole into `growBlobs`, the packs unchanged by the move); `layoutHouse` and
  `planDoors` in `lib/gen/gen_layout.dart` (GEN-090, GEN-091); `usedOpenings` keeps every door
  of a planned place; GEN-086 measures rooms indoors only and not the spine; the Hall
  downstairs and the Landing upstairs in the three homes, with names in every language
  (agent drafts) and lesson 10's upstairs Hall renamed; the audit of every place in packs
  (`output/concepts/arrangement_audit_2026-12-10.md`) by two Explore subagents; the image
  tool in the MCP (`generate_image`), the lamp sheet drawn by Gemini in one try and cut
  (six draft files in assets/art/objects/), the coarse floors measured and drawn finer, the
  tabs over the windows and the 80% floor, CI with the coverage gate, the build scripts,
  Letter for KDP, the books measured: all by subagents in worktrees, merged. Every pack made
  again; gates green (1830 tests, core coverage 99.09%).
- **The train part of 331, and 334 (the night):** `layoutTrain` in `lib/gen/gen_layout.dart`
  (GEN-092): the cars one band across the longer side, two deep (three from seven), the
  Engine two squares at an end, the Platform band on a drawn side, the far side one or two
  areas side by side; `planDoors` with the plan's exits (from a car that is not the Engine,
  onto the Platform only). Data: Platform, Pine Wood, Shore and Meadow for the Train, Platform,
  Pine Wood, Shore and Field (snow) for the Snow Train, their kinds from the drawn ones (no
  bench: problems 52 and 60; no log pile: the modern Engine's rule), their floors, their
  names in every language (agent drafts); the clothes rack retired from First Class
  (`retiredKinds`) but listed for the frozen books; the Snow Train casts Frosty and the
  reindeer again (GEN-071). Tests mended for the new rooms (the lamp's areas, the barred
  line's "in First Class", the floor lookup by place). Pictures `output/scratch/more6/`.
  CI pinned to Flutter 3.47.0 (every run since 2026-12-02 had failed at analyze on the
  newest stable; TODO 55).
- **The waterside part of 331 (the night):** `layoutWaterside` in `lib/gen/gen_layout.dart`
  (GEN-093): the canal a band one wide from edge to edge, straight or turning once, the
  bank along one side, every room indoors a rectangle set where it leaves the free squares
  in as many pieces as before, a seed of the open air in every piece and the growth of the
  open air over the rest (`growBlobs` with a `grow` set); the Flower Market on it; every
  pack made again; pictures `output/scratch/more7/`.
- **The back-on-wall part of 332, and 204 (the night):** `wallBackedKinds` in
  lib/data/settings.dart and `backOnWall` in `drawScene`'s laying (GEN-079 as amended): a
  bed, sofa, piano, bathtub, worktop, berth, paired seat, bar counter or console is laid
  only under the wall above it (lying or one square; a one-square one may have the wall
  beside it) or against the wall left or right of it (standing); every pack made again;
  the test `test/gen/wall_back_test.dart` holds every generated case to it. The clean
  clone analyses clean on the desk, so CI's analyze failure is in its environment; the
  log waits for the owner (TODO 55). In the same commit: the Landing is an area of
  two-grid cases only (`AreaSpec.onlyWithGrids`, GEN-057 amended: a bungalow has no
  landing); a house plan's room notched past an L by a cut corner is drawn again
  (`rectangleOrL` in gen_layout.dart, found by the GEN-090 sweep on hard-181); the undo
  and Grid-numbers screen tests choose a case that fits their assumptions instead of the
  first one.
- **TODO 186, 3, 5, 25 (the night; a worktree agent):** the hint sweep's generator four
  asked a second way in `lib/gen/gen_check.dart` and swept over the 3600 pack cases
  (`test/gen/hint_sweep_test.dart`): `extrasNameSquare` finds 153 Christmas suspects whose
  lightbulbs with the card and the case's rule leave one square (measured, not enforced;
  the fix proposed in GEN-062), `mirroredStatement` none, `spareOnlyStatements` 2520 kept
  for GEN-019's exception; item 186 closed. Item 3 closed: the car and the boat are drawn
  with a head place on both squares (Art.md 12.12) and the tractor alone was restricted
  (GEN-077); `test/gen/vehicle_seats_test.dart` holds the two lists apart. The clue census
  (`lib/gen/clue_census.dart`, `tool/clue_census.dart`, docs/testing/ClueCensus.md): 43 of
  196 families drawn, the four of item 5 never, twenty under 1%, weights proposed and none
  changed. The hint ladder's rest written as proposals in Hints.md (labels per technique,
  three pictures of why, squares for a chosen person); nothing built. No pack changed, no
  random call moved.
- **The morning of 2026-12-11, the night's branches merged:** the hints round (186, 3
  closed; the clue census; the hint ladder proposals), the objects round of 332 (the
  wide drawings measured and redrawn narrower as AI drafts, the bar bigger, blank tables
  and twelve tops, `lib/data/table_tops.dart`; `assets/art/tops/` shipped in pubspec) and
  the lamps of 328 (46 rooms in 23 places list a floor lamp, a table lamp or a candle;
  the names in every language as drafts; four places have no free code, TODO 337). The
  regeneration drew one fact told from both sides (christmas-hard-110), so the GEN-063
  guard the hints round proposed went in: `chooseClues`, `chooseExtras` and
  `checkShipped` refuse a mirrored statement. The kind asked for as "a table lamp" is
  named **reading lamp** (its key, its files `reading_lamp*.png`, its translations):
  the key and the English name are one word again, and "table" is a word of nearly
  every place (GEN-069). German says Standlampe, not Stehlampe (GEN-060 reads "stehl").
  The fuzz test's mirror check skips a case with a seat (GEN-077: a standing tractor
  mirrored top to bottom moves its seat). Every pack made again.
- **The Greenhouse's windows (331, night of 2026-12-11):** a room of glass (`glassRooms`,
  the Greenhouse) has a window for every two pieces of outer wall, six at most (GEN-087
  amended; owner on more4/flowers-3: "the greenhouse should have more windows"); pictures
  `output/scratch/more9/`; every pack made again. CI's test step gets `--timeout 3x`.
- **Eight more places as a house (331, night of 2026-12-11):** the School, the Hotel, the
  Museum, the Apartment Building, the Cat Cafe, the Cabin, the Workshop (no spine) and the
  Christmas School take a House plan with weights from the arrangement audit (GEN-090,
  GEN-091); pictures `output/scratch/more10/`; every pack made again. Found on the way:
  a spineless floor laid its rooms as one-square strips (now two strips, GEN-090
  amended); the plan does not fit a grid under five a side nor, at Christmas, a cast
  that must stand outdoors deeper than the band (35 Christmas slots made no case):
  such grids grow free (`fits` in drawScene, GEN-090 amended). `GenConfig.copyWith`
  takes a layout.
- **The towns (331, night of 2026-12-11):** the City, Paris, the Village and Winter City as a
  town: the street the spine, outdoors and two wide, the shops on both sides each with its
  own door onto it, the squares and parks at the ends of the rows (`House(band: false)`,
  GEN-090 and GEN-091 amended); pictures `output/scratch/more11/`; every pack made again.
  Found on the way: a building with no bare wall to the street was joined through its
  neighbour (now the scene is drawn again, `planDoors(chain: false)`); Winter City at
  8 x 8 made no case while the Bus Stop (weight 1) had no room for its bus (weight 2,
  the Kiosk Corner likewise).
- **Seven more places on the town plan (331, night of 2026-12-11):** the Park and Winter
  Park along their path, the Forest along its path, the Farm and the cats' Farm round
  their yard, the Ship along its deck, the Stable as blocks in two strips; pictures
  `output/scratch/more12/`; every pack made again.
- **The Stable's doors (331, morning of 2026-12-11):** the night's run stopped at 02:29
  (Windows Update restarted the computer) with 37 Christmas slots unmade, all the Stable
  from 8 x 8: with no street, the town rule asked every room to open onto the first one.
  A town grid with no street of its own now has its doors as a house (GEN-091 amended);
  Stable scenes from 0 to about 85% of draws at 8 x 8 and up; every pack made again.
- **The owner's rulings of the morning of 2026-12-11 (multiple choice):** keep every plan
  of the night (331); ponds get a narrow neck (338); capital letters as kind codes (337);
  the other blank tables before the tops are wired (332); the AI drawings of the night
  kept as drafts (lamps, finer floors, narrow objects, the bar, blanks and tops); the
  GEN-062 extras dropped (339); the five clue families from Hard up (340); the Snow
  Train's Frosty and reindeer outside, and the clothes rack listed until the next book
  freeze, both accepted. The build of the morning installed on the phone.
- **CI's one red test (55, morning of 2026-12-11):** read with `gh` (installed and signed
  in that morning): only `ink_test.dart`, the gap round the grid numbers, where Linux
  draws the foot of the "1" apart from its stem; the measure now skips a pale row thinner
  than a logical pixel (fb4383b).
- **The generator batch of the rulings (337, 339, 340, morning of 2026-12-11):** a kind
  code may be a capital letter; the five full places list their lamps (`Z` floor lamp,
  `Y` reading lamp, `X` candle) in the rooms the night named. A speaker's extras never
  give the square away with the case's rules (GEN-062 enforced: `dropUselessExtras` lets
  the last one go, `checkShipped` asks `extrasNameSquare`). Five statement forms join the
  pool from Hard: 176 `not front`, 211 `not areacorner`, 380 two-axis offsets in the
  packs; `allothers` and `beside x3` are true in no Hard case and so never drawn. Every
  pack made again.
- **The daily case dropped (46, 47), notifications ruled out (owner, 2026-12-11):**
  docs/strategy/Objectives.md, "Not planned"; APP-GAM-010 and DailyCase.md kept as the
  record. TODO 5 closed by 340.
- **The stream (338, GEN-094, 2026-12-11):** the owner asked for a stream one square wide
  with a bridge across; the plank bridge drawn by Gemini (three tries, 0.31 USD), the
  stream laid by the `House` plan as a whole line between two lines no area crosses, two
  bridges each; 272 pack cases have one. The six lamp drawings of the night still carry
  their glow as a pale cloud: listed for the owner to crop, and cropped by the owner
  that morning. Every pack made again. The stream's bridges take a free lower-case
  letter or digit per place (a capital only where those have run out); the cats' water
  line links every water of the case (`water:3,5`: the cats' Farm has a Pond and a
  Stream).
- **The art no longer used, taken out (owner, 2026-12-11):** 39 files, `people/` and the
  whole figures of the cats and the Christmas cast, the un-numbered overlays, the second
  ruby, the gun, the lock mark (docs/Art.md 12.64); the eight drawn but unplaced objects
  kept for the owner to place.
- **The books' cases unfrozen (342, 2026-12-11):** owner: "We should have an homogenous
  set of grids for both the books and the app, so it's ok to keep working on them, no
  need to freeze anything. I will tell you when the release happens". The 360 book slots
  are made by the generator with the packs, in the places the frozen cases held, under
  every rule (GEN-085 amended); `make_book_cases.dart` takes the books' cases from the
  packs; a book code names its slot and keeps it (GEN-082 and GEN-083 amended,
  `book_codes.json` format 2, no hash; `tool/freeze_book.dart` became
  `tool/number_book.dart`, no `--final`). Gone: `vol001_ed001.dart` to `vol003_ed001.dart`,
  the frozen sweep, SHA-256, the `book-` exemptions of GEN-062 and of the window, lamp,
  wall, plan and stream tests, and the trains' clothes rack with `retiredKinds`. Every
  pack made again; the codes kept, the printed PDFs of before now older than the app.
- **One ship's wheel per room, and the drawn objects placed (owner, 2026-12-11):** the
  ship's wheel and the waterfall are landmarks (GEN-045). Placed by the owner's multiple
  choice, each on a free code: the park bench (Park Lawn and Path, `1`; Winter Park's
  Snowy Lawn and Snowy Path, `0`), the waterfall (Park Pond `2`, Forest Lake `0`), the
  bamboo (Park Lawn and Rose Garden `3`, Forest Clearing `1`), the fallen pillar (Museum
  Hall and Gallery, `r`), the long desk (City Bank `0`, Hotel Lobby `6`), the lifeboat
  back on the Ship's Deck (`q`). The cat table and the water kinds take them (GEN-070,
  GEN-081), the long desk is a desk top with a chair (GEN-073, GEN-072); names in every
  language are agent drafts; "bench / park bench" waits for the owner (GEN-069). The
  tram and the coal heap stay unplaced. Every pack made again.
- **No vague object names (owner, 2026-12-11, in words: "When two objects such as bench
  and 'park bench' exist, please rename 'bench' to 'somethingsomething_bench' e.g.
  'garden_bench' in order to avoid having vague objects"; by multiple choice, "Same-thing
  pairs"):** bench → garden bench, table → small table, counter → sales counter, sofa →
  two-seat sofa, desk → school desk, rug → round rug, lamp → street lamp, seat → train
  seat, rock → small rock, in every place and mode (`lib/data`, the helper sets of the
  generator and the view), the lessons' cases (`tool/lessons.txt`), the tests' cases, and
  every language (agent drafts, keyed by the new names). 27 drawings renamed with `git mv`
  (`objects/garden_bench.png`, `wide/two-seat_sofa_h1.png`...), `assets/art/sizes.json`
  and `lib/widgets/facing.dart` with them. The pairs of the nine left GEN-069's waiting
  lists; the garden bench in a garden is an approved overlap of
  `test/lang/area_names_test.dart`. docs/Settings.md (the naming rule). Every pack made
  again.
- **The lessons say the new names (owner, 2026-12-11, by multiple choice, "Update them"):**
  after the renames the lessons' boards held a round rug, a two-seat sofa and a garden
  bench while their sentences still said "the rug", "the sofa", "a bench". 13 English
  lines of `tool/write_lessons.py` now name the kinds as the board does (lessons 3, 10,
  11, 14 and 15), `lib/lessons/lessons.dart` written again, and every language's lesson
  table re-keyed with its own name of the kind and its forms (de "Zweiersofa", "runden
  Teppich"; fr "tapis rond"; pl "na okrągłym dywanie"; ro "covorul rotund"...: 13 lines in
  each, 6 in pt-PT; agent drafts). No pack changed.
- **The Vintage places: the Steam Train, the Ocean Liner, the Grand Hotel (owner,
  2026-12-11, by multiple choice on the concept `output/concepts/period_model_2026-12-11.md`;
  GEN-095):** a place in a second period is a copy with a base: `periodCopy`
  (`lib/data/vintage.dart`) takes the base's grid names, plan, rooms and kinds with their
  codes and changes only what it lists; `SettingDef.base` names the base. The Steam Train
  (`train_vintage`): the Engine without the control desk and console, with the coal heap
  back (code h; its must the heap or the driver's seat; 64 of its 152 pack cases show the
  heap); the Ocean Liner (`ship_vintage`): trunks and suitcases in the Cabin and the Hold;
  the Grand Hotel (`hotel_vintage`): a tea trolley in the Lobby and the Bar, suitcases and
  trunks in the Lobby. No title words; the base's floors (`floorOf`, `baseOf`) and strip
  (`placeTopOf`, book.json's `strip` for `tool/make_book.py`); Vintage in `periods.dart`.
  Names in every language (agent drafts); plurals of the eight kinds a Cats rule line can
  now name; thirteen rows of the cat table (GEN-070, an agent's reading). They follow the
  twelve of today in `settings` and `catSettings` (fifteen each, plain rotation); the
  books keep twelve chapters, the three twins in their bases' chapters (Detective 7, 8,
  10; Cats 6, the Ocean Liner only), the slots' ids and codes kept. The old drawings they
  use that the period audit makes modern copied into `assets/art/vintage/` (28 files:
  suitcase, trunk, serving trolley, dining table, crate, barrel, trunk stack, mail sacks,
  reception desk) with their `sizes.json` rows. Every pack made again (Detective and Cats
  wholly; three Christmas titles, whose readings follow the packs before them).
- **The stool in place of the chair; the bookcase never stands (owner, 2026-12-11, by
  multiple choice on pilot round 3's verdict, "A stool instead" and "Never stand it"):**
  the kind `chair` is gone. In every place that listed only the chair it is now the
  `stool`, on the chair's code; where a place listed both (the Flower Market, the
  Workshop, Winter Town, Winter City, the Ski Resort; and the waiting Arena, Cairo, India,
  London) the chair's code left its rooms for the stool's. The stool is the partner of
  tables and desks (`furnitureGroups`), left `backedKinds` (no back) and the cat table
  keeps its one row. `objects/chair.png` and `chair_2.png` removed with their
  `sizes.json` rows and `drawnBacks` entries; the stool's two drawings serve. The chair's
  words dropped in every language (each had a stool already); the lessons' boards and 22
  English lesson lines say stool, `lessons.dart` written again, and every language's
  lesson table and glossary re-keyed and reworded to its stool (de "Hocker", fr
  "tabouret", es "taburete", it "sgabello", pl "stołek", pt "banquinho", ro "taburet";
  agent drafts). The bookcase joined the fence in `acrossOnly` (GEN-046): it lies only
  across, the check refuses a standing one, and `wide/bookcase_v1.png`, `_v2.png` went
  with their `sizes.json` rows. docs/Settings.md (the dated rule, the place tables),
  docs/GameRules.md (the examples), GEN-046. Every pack made again
  (`output/progress/stool_bookcase_generate.log`).

## The phone review of 2026-12-11: no case titles, and "Book code" during a case (APP-UX-039)

- **No case title anywhere (owner, 2026-12-11: "In the Detective case 'The lost pocket
  watch in the cafe' please remove these titles, and just use the Case number and the
  difficulty level and the App Code"; settled as everywhere):** a book case of a level
  list showed its title under the bar, because its id (`book-detective-10-48`) names no
  level and `caseBarLine` fell back to the title. A case is now named by its number in its
  level's list and the level, found by its id in every door's packs (`casePlace`,
  `lib/services/packs.dart`; `caseName`, `lib/screens/case_bar.dart`), however it was
  opened, and a book case adds "App code 482-913" (`Wording.appCodeLine`, the books'
  `BookLine.appCode`): under the bar on two lines (a case opened by its code said "Volume
  1 · Case 48" there until then), under a list row's line, and on the Book door's card in
  place of the title. The solved card names nothing, as before; the books already printed
  no title. The generator still writes the title line; retiring its title words (which
  remakes every pack) is left in TODO.md.
- **"Book code" during a case (owner, 2026-12-11: "show the same window as when you click
  the book icon ... show the App code too ... a button 'Play a grid from a book' which
  would ask you if you want to quit the current game"):** in a case's menu it opens the
  book icon's card, which since then also names the case and its app code and ends with
  "Play a grid from a book"; on a case of no book the card says "This case is not in a
  printed book." with no code. The button asks "Quit the current case?" (No / Yes, not on
  a solved case); Yes goes to the Book door's page, box ready, in the case's place.
  `AppMenu.leaveFirst` and `askLeaveCase` gave way to `AppMenu.onBookCode` and
  `askQuitCase`; `caseLeaveAsk` stays in the languages, unused, for the owner to rule on.
- New words in every language (agent drafts, 2026-12-11): `bookNotInBook`,
  `bookPlayFromBook` (the owner's English), `bookQuitAsk`, `yesButton`, `noButton`; the
  English other than the owner's words is PROPOSED copy. Tests:
  `test/screens/case_names_test.dart` (new), `case_bar_test.dart`, `book_screen_test.dart`.
  Docs: APP-UX-039, docs/features/Screens.md, BookCodes.md, Books.md.
- **The water apart, the cave with no opening, a vertical room in the houses (owner,
  2026-12-11, the phone review of the Detective redraw; "more22"):**
  - "The stream should not be adjacent to lake, in general water masses should not be
    adjacent to each other": GEN-096 (new). `layoutHouseWithStream` lays the stream on a
    line whose banks hold no other water; where no line is dry the pond or lake changes
    places with an area of the open air of four squares or more away from the line (no
    random call), else the grid has no stream as before. `drawScene` draws again a scene
    with two areas of water side by side (`_waterTouches`); `checkShipped` refuses one
    (`waterBesideWater`). Packs: 191 of 3600 cases had water beside water, now 0; cases
    with a stream in the stream places 296 of 657 before, 263 of 657 after.
  - "In case 108 Easy the cave should have no door and no window", ruled for every
    natural space: `naturalRooms` (settings.dart: the Cave; the Grotto and the Tent
    waiting). `doorFits` refuses a door in its wall (GEN-044), `planDoors` leaves it out of
    the tree (GEN-091), `_drawOpenings` gives it no window (GEN-087), and it lays its candle
    wherever it lies (GEN-088); `naturalOpening` in `checkShipped`. Packs: 265 openings on
    76 caves before, 0 on 73 after.
  - "Detective Case 70 Easy has linear rooms which look a bit off, perhaps we should have
    a vertical room too, for variety": GEN-090 amended. A house with a band draws one plan
    in three: the corridor, the spine along an outer wall with three rooms or fewer beside
    it each running the house's depth, or a room across the house at one end; a plan that
    does not fit gives way to the corridor; towns unchanged. House grids of two rooms or
    more whose every room runs the house's whole length: packs 63 of 946 (6.7%) before,
    45 of 949 (4.7%) after; a `drawScene` sweep (House places, 5 to 9 a side, 40 seeds)
    14.4% before, 8.6% after.
  - Tests: `test/gen/natural_water_test.dart` (new), `house_plan_test.dart` (the variants;
    the town's doors leave the Cave out), `windows_test.dart` (no window in a cave, its
    light wherever it lies). Docs: GEN-044, 087, 088, 090, 091, 094, 096, docs/Settings.md.
    Every pack made again (`output/progress/generate_more22_2026-12-11.log`); book cases
    rewritten; pictures before and after in `output/scratch/more22/`.
- **The Detective redraw in the game as drafts, and the phone review's art points (owner,
  2026-12-11, on the phone, TODO.md "The phone review of the Detective redraw and the new
  board"):** the fifteen Detective places drawn to the guide copied over `assets/art`
  (`objects/`, `wide/`, `floors/`, `people_heads/`, `vintage/`, `tops/`: 570 files replaced,
  84 new), each with a `sizes.json` row (`"how": "grid32"`, its squares and rise); the art
  test checks those on the 32 grid and counts the heads without their blink frames; the
  forest and soil floors lifted two steps for APP-AST-004. Drawn again first, every drawing
  touched up by hand with its fix script and log (`output/prompts_style/fixes_rd/pr/`, 231
  drawings; 14 Gemini pictures, 1.73 USD): Adam a man and Carl without drawn-in glasses,
  with blink frames; the berry bush with berries, the hedge a clipped box, reeds with
  cattails, beach grass in tufts; the boat, canoe and lifeboat without paddles; the
  deckchair's line between back and seat; a blank twin for every counter and table drawing
  of the Detective places and the normal ones made simpler (the blank with one or two
  tops), the tops drawn again with five new (cash register, card terminal, plates, bell,
  screen); the door and window at 21 x 21 (the board's pixel in the view's 0.66 box); the
  waterfall's three frames; the bee's dark stripe. docs/Art.md 12.67, docs/ArtStyle.md 8
  and 18. Review sheets `output/scratch/more24/pr_*.png`.
- **The second phone review, the board's part (owner, 2026-12-11, evening, TODO.md "The second
  phone review"):** the water's waves sway left and right as arcs over still streaks, with a lit
  shore and soft glints (three prototypes researched and made, the second built; Easy 26 and 70);
  a float's reflection from its water line, darker and longer; the sparrow faces its way; snails
  on any grass outdoors and on stone or paving after a shower; drawn frames `<name>_f1`... for any
  object, a flame's at random and unevenly, and a flame's light that flickers gently (the candle's
  and fountain's frames are the art agent's); the tops at one square on the measured top face of
  their table, one a square of a straight table (Normal 94's plates no longer under the
  tabletop); the diving board's foot paved; the plank bridge centred; a gravel path and a forest
  floor of moss and needles painted by code; the train's sway 0.4 of a pixel over 5 s; a shadow
  that starts at the foot of what casts it (Easy 80's apple tree) and an L that casts each arm
  from its own foot (Normal 98's hedge). APP-UX-038 point 7, docs/features/BoardLife.md 10,
  docs/ArtStyle.md 10.2, 11, 12 and 18. Tests: `test/widgets/board_review2_test.dart`,
  `board_ground_test.dart`. Pictures and GIFs: `output/scratch/more26/`.
- **The rulings on the second review's pictures (owner, 2026-12-11, late evening):** waves that
  live (born small, travel a few pixels one way, shrink and fade, born again elsewhere; no
  glints), the forest floor two steps lighter, stone paving for path floors in built places
  (school, Flower Market, Paris, Cairo, Indian Street, London), gravel in nature. BoardLife.md
  11; GIFs `output/scratch/more33/`. The open door laid at its drawing's width (a whole square
  for the open door of 32) and the wall left open across its doorway (GEN-097).
- **Open and closed doors, the door and window cards, the flower bush, counters facing the
  room (owner, 2026-12-11, evening, TODO.md "The second phone review"):** a door is open
  or closed (GEN-097): a closed door stops the view like its wall, an open one and a
  window let it through, "in front of" counts every door. `Opening.closed`,
  `CaseDef.viewPasses`, `Sees`; the text's seventh word `closed` (a door without it is
  open, as every door was); the oracle reads it on its own; the generator closes about two
  doors in five by a hash (`doorClosed`, no random call): 3784 of 9339 doors closed in the
  packs, 82 statements about seeing that hold only by a door's state. The glossary's "see"
  in ten languages: "A wall stops the view unless it has a window or an open door just
  there." (was "... a door or a window ..."), and lesson 11's line the same way. A long
  press on a square with no object and a door or window on a side opens its card (terms
  `opendoor`, `closeddoor`, `window`; English proposed copy, nine agent drafts); the
  books' `book.json` lists the three beside a place's objects. The board draws an open
  door with `objects/door_open` when it is there, else `objects/door`; a closed door no
  longer joins two rooms for the light. "Rose bush" is "flower bush" everywhere (key,
  names in every language, lessons, the drawings `git mv`ed); the area key "Rose Garden"
  kept (shown "Garden" in English). A counter (`counterKinds`) is never laid across its
  room's bottom wall (GEN-098, Easy 81). Every pack made again (2788 of 3600 cases
  changed, 60 of them by the rename only), book cases rewritten; tests
  `test/gen/doors_test.dart`. Pictures in `output/scratch/more28/`.
- **The second phone review's drawings, by hand (owner, 2026-12-11, evening, TODO.md "The second
  phone review"):** drawn pixel by pixel on the guide's grid as drafts (`output/pr2/`, one script a
  drawing; no AI picture): the open door (`objects/door_open.png`, the leaf swung about 40
  degrees on the closed door's 21 x 21 canvas); the flower bush (`flower_bush.png`, `_2`: big
  blooms of five petals with yellow hearts; `rose_bush*.png` deleted); the 17 tops to the new
  contract (one board square at the game's pixel, the thing at its real size, its foot on row
  24; docs/ArtStyle.md 1.1); the stool smaller (16 x 21, was 22 x 30); the deckchair (frame,
  crossbar, sagging canvas, legs); the rope coil (two turns, a groove, a twist, the loose end);
  the driver seat in brown and olive leather (was near black); the reeds without their water box
  (clumps, ripples, a lily pad); the L hedge as one clipped box with one outline (eight corners,
  from the straight hedges' colours and texture); the candle's three flames (`candle_f1`..`f3`,
  `candle.png` given its flame back) and the fountain's three jets (`fountain_f1`..`f3`).
  `sizes.json` rows for each. docs/Art.md 12.68, docs/ArtStyle.md 1.1, 7, 8, 11. Review sheets
  `output/scratch/more27/`.
- **The owner's rulings on the second phone review's drawings (2026-12-11, night):** the open
  door at 60 degrees on a canvas of one square (`objects/door_open.png` 32 x 32, laid in one
  square; the view's box to change); the berry bush's berries round; frames for the candelabra
  (`candle_2_f1`..`f3`, `candle_2.png` given its flames back) and the round fountain
  (`fountain_2_f1`..`f3`); the deck hatch (`deck_hatch.png`, `_2`) in place of the rope coil,
  `rope_coil*.png` deleted. docs/Art.md 12.69. Review sheets `output/scratch/more32/`.
- **The second phone review, the board's part (owner, 2026-12-11, evening, TODO.md "The second
  phone review"):** the water's waves sway left and right as arcs over still streaks, with a lit
  shore and soft glints (three prototypes researched and made, the second built; Easy 26 and 70);
  a float's reflection from its water line, darker and longer; the sparrow faces its way; snails
  on any grass outdoors and on stone or paving after a shower; drawn frames `<name>_f1`... for any
  object, a flame's at random and unevenly, and a flame's light that flickers gently (the candle's
  and fountain's frames are the art agent's); the tops at one square on the measured top face of
  their table, one a square of a straight table (Normal 94's plates no longer under the
  tabletop); the diving board's foot paved; the plank bridge centred; a gravel path and a forest
  floor of moss and needles painted by code; the train's sway 0.4 of a pixel over 5 s; a shadow
  that starts at the foot of what casts it (Easy 80's apple tree) and an L that casts each arm
  from its own foot (Normal 98's hedge). APP-UX-038 point 7, docs/features/BoardLife.md 10,
  docs/ArtStyle.md 10.2, 11, 12 and 18. Tests: `test/widgets/board_review2_test.dart`,
  `board_ground_test.dart`. Pictures and GIFs: `output/scratch/more26/`.
- **The audit of every drawing, first pass (owner, 2026-12-11, evening; TODO.md "The audit
  of every drawing"):** 974 files measured and 623 laid on silhouette contact sheets; the
  Detective drafts clean as pixels, the other modes' 80-pixel drawings the old style. The
  owner's fill rule recorded (walls edge to edge, rugs and mats most of the square,
  counters open). 23 drawings touched up by hand (`output/scratch/more29/tools/fixes.py`,
  before and after in `output/scratch/more29/fixes/`, all in `hand_fixed.txt`): the
  standing hedge full width, the fence taller, the round rug a circle from above, the mat
  taller with its fringe, the air mattress lying seen from above, the second vase, the
  second pine's trunk, two leftover grid lines, ink specks, the Christmas star's cream rim.
  The redraws it needs listed for the owner. docs/Art.md 12.68.
  - The heads (owner, the same evening: "The eyes look odd for almost all of them"): three
    face styles shown, C and one head template chosen (docs/ArtStyle.md 13.1);
    `people_heads/victim.png` deleted (the art test counts 52 heads). The heads themselves
    are being drawn again from AI sheets (a first redraw by rule was rejected).
- **The owner's rulings on the sheets of 12.69 (2026-12-11, night):** the deck hatch in metal
  grey with a big bar handle; the berry bush drawn again with pointed jagged leaves, many small
  berries and hanging bunches; the candelabra (`candle_2.png` and its three frames) in light
  brass. docs/Art.md 12.71. Review sheets `output/scratch/more34/`.
- **Art round 4: the audit's redraws, the simpler drawings, the mode doors (owner, 2026-12-11,
  night, batches 2, 3, 7 and 10; the emulator audit):** the flower bush with five big blooms and
  leaves between; the standing whiteboard and volleyball net facing the camera; the control
  console, the standing clothes rack, the roll cage (one cage), the larder shelves (on the 32
  grid, filling their two squares), the safe, the sunbed and the Vintage crate, trunk, suitcase
  and serving trolley from ChatGPT sheets reduced to the grid and the palette; the second
  washstand, the park bench, the long desks, `service_counter_v2`, `display_case_h2` and the
  train's dining tables by hand, simpler; every hedge's top teal with leaf clumps; the corner
  bench's standing arm a bench seen from above; three mode doors `ui/door_detective`,
  `door_cats`, `door_christmas` (192 x 128, not wired in); `ui/stamp_red` and `ui/mark_star`
  deleted. 0.80 USD of pictures. docs/Art.md 12.72; sheets `output/scratch/more38/`.
- **Art round 5, the owner's verdict on round 4 (2026-12-12):** by hand in the farm pack's
  minimal way, a contour round every part: the flower bush's petals defined, the console's
  buttons framed, identical T-shirts on the clothes rack, the safe, sink and sunbed dimmer with
  contours, the park bench lying seen from the top, the Vintage trolley and its teapot, the
  larder shelves redone (plain jars and lids, cheese wedges), the desk's monitor higher, a dome
  bell, two outlined things in the display case, cups with a handle loop; the snail's
  body in a warm rose; eight narrow tops for counters that run down the board. docs/Art.md 12.73;
  sheets `output/scratch/more41/`.
- **More door clues, people behind the counters where staff stand, the deck hatch (owner,
  2026-12-11, evening, TODO.md "The second phone review" and "The audit of every
  drawing"):** where the tier tells of seeing (Expert and Very hard) and the case has a door,
  the generator takes first two true "see" statements whose truth turns on a door, open or
  closed, draws the others more often and judges the two last when dropping what is not
  needed (GEN-097 as amended; `seeHinges`, `clueHinges`, `doorBoost`): such statements went
  from 82 in all the packs to 456, and the Expert and Very hard cases with a door that have
  one among their own statements from 47 of 1127 (4%) to 387 of 1139 (34%; 27% to 45% at
  each level of each mode, 6 to 17 of them on a closed door). The counters where staff stand
  (`behindKinds`: shop, sales, service, bar, bank teller, praline and toy counters, the
  reception desk, the coffee bar, the corner café counter) are a third kind class, `behind`
  in the case text (GEN-099; `ObjectKind.behind`): one can be on their square, behind them,
  in Detective and Christmas; Cats keeps them as furniture tops a cat climbs. The rules read
  them as any kind one is on; the wording says "behind" in ten languages ("She was behind
  the sales counter.", "Nobody was behind the bar counter.", "... but was not behind it.";
  the card "People can stand behind it."; the nine other languages agent drafts); a new
  glossary term `behind` with its picture; `behindFault` in `checkShipped`. The board draws
  a counter lying across one row lower in its square, lifts the head behind it and draws the
  counter's front again over its chin (`behindDrop`, `behindLift`, `behindFront`,
  `BoardObjects.lowCounter`). The rope coil is the **deck hatch** on both ships and the Pier
  (owner: "The rope still looks like shit. Maybe we can draw something else instead?", then
  by multiple choice): data, cat table, the flat things of the board, names in every
  language ("hatch" in English sentences), the prompt, `sizes.json`, the drawings `git mv`ed
  to `objects/deck_hatch*.png` (still the rope's until the art agent draws the hatch). Every
  pack made again (1565 of 3600 cases changed), book cases rewritten; tests
  `test/gen/behind_test.dart`, `test/gen/doors_test.dart`. Pictures and statements in
  `output/scratch/more31/`.
    `people_heads/victim.png` deleted (the art test counts 52 heads). After a first redraw
    by rule was rejected, all 52 heads and blinks, the Christmas cast and the looks were
    drawn again from AI sheets (ChatGPT and Gemini, 0.92 USD) at 29 x 29 and touched up to
    the template; 22 faces put back on their own skin tones (v3); the cats keep their
    80-pixel looks (`overlays/cats/`, `Art.looks(cat:)`). docs/Art.md 12.68.

## The sounds made by code (2026-12-11, night; WP-001, TODO "The sounds reworked")

- **All 30 clips made again as one family (owner, 2026-12-11, evening: "retro, vintage, low
  bit, simple, soothing beeping sounds ... every interaction with the UI should have a soft
  retro beep"):** `tool/make_sounds.py` synthesises them with the Python standard library
  only: a sixteen-step triangle, a pulse with rounded edges, a bell triangle; 2 ms attacks,
  half-cosine releases, pitches of C major, glides in steps, no noise; 22 050 Hz mono 16 bit
  as before. One loudness: the loudest 50 ms of each at -15 dBFS RMS, peaks at most -3 dBFS
  (`door_land` set by its peak, 0.56, for the three doors that may meet). The Detective's
  door is a soft bugle call, G4 C5 E5 G5, in place of the "hollow thud"; a second call
  (`detective_sting_b`, not in the game) for the owner to choose.
- **The head silence measured (owner: "Perhaps some trimming needs to happen at the
  beginning of each audio clip"):** the old files had 0.5 to 7.8 ms of silence before -40
  dBFS (`cat_meow` 22 ms), but some swelled slowly (`lesson_next` heard at 171 ms,
  `christmas_bell` 65 ms); every new clip is heard within 3 ms. `board_land` was already
  heard within 2 ms, so a board click that still feels late on the phone is in the
  playing, not the file: left to the owner as a question, the Dart code unchanged.
- The lengths keep to what the pacing tests ask of the files (doors over 300 ms, the board's
  click between 230 and about 350 ms, the find and the jingle over 840 ms): the doors' and
  the board's clips end in silence. A new test, `test/services/sound_clips_test.dart`: every
  clip heard within 5 ms, one loudness, each made by the script. docs/Sound.md section 9
  (the before/after table, the clips, how to run it). Old and new side by side for the
  owner in `output/scratch/sounds/`. Not heard on a phone yet.

## The sounds softer and more digital vintage (2026-12-12; TODO "The sounds reworked")

- **The owner, on hearing the first family made by code:** keep the four-note Detective
  call (`detective_sting_b` and `--extras` dropped); "Make them more soft digital vintage".
  `tool/make_sounds.py` now plays an early handheld's chip gently: a triangle and a square
  (a narrow pulse for the Cats' door and the bugle) only, no bell partials; every clip
  worked out at 11 025 Hz in 6-bit samples and each sample held twice into the 22 050 Hz
  file (the grain); the volume in sixteen levels once a frame (120 a second), so tails step
  down; sweeps as three or four notes of the chord; low-passes at 3.2 kHz and 6 kHz; the
  loudest 50 ms at -18 dBFS RMS (was -15), peaks under -6 dBFS (was -3), `door_land` still
  0.56 for the three doors. Every clip still heard within 2 ms; the lengths the pacing
  tests need kept. `test/services/sound_clips_test.dart` holds the new loudness.
- APP-UX-011 and docs/Licences.md: the sound effects are the project's own, made by
  `tool/make_sounds.py` since 2026-12-12; the ElevenLabs files and their terms no longer
  apply. docs/Sound.md section 9 rewritten (the owner's words, the three rounds' heads,
  the clips). Round 3 beside the others in `output/scratch/sounds/new2/`.
## The emulator audit of build 309ad73 (2026-12-12)

Done on 2026-12-12 (TODO.md, "The emulator audit of build 309ad73"; the board view only;
docs/features/BoardLife.md 12; pictures before and after in `output/scratch/more40/`; tests
`test/widgets/board_audit_test.dart`): doors and windows drawn before the heads (an open
door's plank over Ginger, a window over Ben's chin); the X of a wrong piece drawn last, over a
counter's front; a name that cannot leave a head drawn at 45%; the tops of a table cut at its
own squares, stepped down out of a name and under the squares' top, the room's next top taken
when one is too wide or too tall, else drawn smaller on whole device pixels (`shrunkPixel`);
snails only on free squares, beside a plant, on a hard floor only in a shower and up to 3 s
after; the flame's light 0.84 to 1.10 and its frames 80 to 240 ms, always another frame
(`flameFrameAt`); the sparrow's flight 1.2 s over 30 pixels from either side, facing its way.
`test/explore/review2_render.dart` takes `christmas-<level>:<n>`, `cat-<level>:<n>` and
`RUBY_SWAP`. Left: the snail's body colours (art), the owner's ruling on tops for narrow
counters.
## The app codes in the books checked against the code list (2026-12-11, night; TODO 270 (b))

- **Owner (Batch 5, the books):** "yes, print the App code on each book case's heading
  line (right-aligned, and with the solution) and check it against the code list." The
  printing was already there (heading line since 2026-12-09, over the solution since
  2026-12-10); new is the check. `tool/book_html_check.py` (`code_list`, `check_codes`)
  reads every code back from each case's heading page and each solutions page of the PDF
  and holds it, in order, to `lib/data/books/book_codes.json`: the newest edition of the
  book's volume, its appearances by case number and the slot each code names. A missing
  code, another code, a case the list lacks or a code of another slot fails the run.
  `tool/make_book.py` says which cases each page prints (`Book.coded`) and runs the check
  on every PDF; the run prints "app codes: 240 printed for 240 case places".
- **What it found:** the code list's case numbers, from 2026-12-10, no longer follow the
  page order of the current packs and words (and a build with English alone has another
  order again). Numbered afresh in the worktree, the three English KDP A4 books passed;
  the renumbering was not committed (book work waits for the app's design; the owner says
  when). Pages of two cases per book and the PDFs in `output/scratch/more39/`; the
  published books were not rebuilt. docs/features/Books.md and BookCodes.md.

## The mode doors drawn, and no standing volleyball net (2026-12-12; TODO "Art round 4 ... ruled")

- **The doors** (owner: "the three mode doors wired into the main page"; APP-UX-017): the
  drawn doors `ui/door_detective`, `door_cats`, `door_christmas` stand on each mode's door
  in place of its five heads, 192 x 128 one to one (`ModeDoor.picture`,
  `ModeDoor.pictureSize`, `HomeScreen.doorPictures`; `doorHeads` gone). The room is kept
  while the art loads. Tests: `test/screens/doors_test.dart`, `home_rules_test.dart`.
  Pictures `output/scratch/more43/before/` and `after/`.
- **The nets** (owner: "no vertical nets please, just use something else instead";
  GEN-046): the volleyball net joined the fence and the bookcase in `acrossOnly`; its two
  standing drawings deleted; `test/data/fence_test.dart` holds every pack to it and the
  check to refusing one. Packs made again: 382 of 3600 cases changed; nets in 117 cases
  (129 before).
## The narrow tops picked by the view (2026-12-12; TODO "The board fixes of the emulator audit")

- **Owner (ruling the audit's question, 2026-12-12):** "Small items for them": a counter
  standing down the board, whose narrow face no top fits, gets small tops at full pixel
  size. The eight drawings came with art round 5 (`assets/art/tops/narrow_*.png`).
- **Built:** `lib/data/table_tops.dart` lists them (`narrowTopNames`) and which a kind or a
  room carries (`narrowKindTops`, `narrowTops`, `defaultNarrowTops`): a kitchen worktop a
  cup, a mug, the salt and pepper, a plant; a bar a cup, a mug, a vase; a desk a phone,
  books, a mug; a reception a phone, a plant, a vase; the reading rooms books, a candle, a
  mug; else a cup, a vase, a plant. `BoardObjects._topRects` takes them, the same way it
  takes the others (first that fits and stands clear, out of a name, cut at its squares),
  only where none of the place's own tops fits across at its own size and the table
  stands down the board (two squares or more in one column); they are drawn one square at
  the board's art pixel. A one-square table keeps its own tops (a cafe's plates, drawn a
  little smaller), a choice left to the owner. 470 standing tables of the Detective packs
  now carry narrow tops (kitchen worktops 206, bar counters 91, long tables 90, bank
  counters 52, serving counters 17, reception and long desks 7 each).
- **Pictures** before and after (Easy 70, Easy 195, Expert 30 and four tutorial cases) in
  `output/scratch/more44/`; tests `test/widgets/narrow_tops_test.dart`.
## The hint's names and pictures of why, the long press, and the case rules as a group (2026-12-12; batches 9 and 10, TODO 25 and 157)

- **A label per hint step** (owner, 2026-12-11, night, batch 9, "all as proposed" on
  docs/features/Hints.md): right of "Step n of m", the glossary title of the technique of
  every step of the solver (not on the person's own statements), in a thin frame; a tap
  opens its new glossary card. Ten cards `tech_*` (English from docs/Techniques.md's
  examples, proposed copy; the nine other languages agent drafts). `WalkStep.term`,
  `techniqueTerm`, `TechniqueLabel`.
- **The pictures of why:** a counting step that lights one area shows "have of need" on
  that area's tab (`StepCount`, `paintTabCount`; green when met); a group step draws its
  people's marks in their own colour (`WalkStep.group`, `GridMarks.tinted`); a dead end that
  leaves somebody with no square draws the squares the supposition took from them, struck
  with their letter, six at most, " …" after the sentence beyond (`DeadEnd.chain`,
  `WalkStep.chain`).
- **A long press on a person's card** shows the squares they can still be on at the
  board's first reading (`openSquares`, `CaseSession.openSquaresOf`: their own statements,
  the rules, the people placed right; not the solver's full set, which from the empty board
  is the answer) as black marks, with "**Cora** can still be on these squares." and Close.
- **The case rules as their own group** (batch 10, item 157): "CASE RULES" above the rule
  lines and statements about everyone, "STATEMENTS" above the cards (`StatementList`, new
  `lib/screens/statement_list.dart`; `Wording.rulesHeading`, `statementsHeading`); no
  heading in a case with neither.
- To stay under the 2000-line bound, the hint marks' painting left `case_grid.dart`
  (`lib/widgets/hint_marks_paint.dart`) and the list and three rectangle helpers left
  `case_screen.dart` (`statement_list.dart`, `lesson_spots.dart`). Tests
  `test/engine/hint_pictures_test.dart` (GEN-052), `test/screens/hint_pictures_test.dart`
  (APP-GAM-006, APP-UX-027); pictures in `output/scratch/more42/`. No pack changed.

## The AI cross-review of every language (2026-12-12; TODO 142 and 235, batches 4 and 11)

- **What** (owner, batch 4: "an AI cross-review": ChatGPT and Gemini review every
  language against each other, what both agree on applied; batch 11: the alike object
  names folded into it): every language's export (`output/translation/review_20261212/`,
  the prompts of `tool/write_review.dart prompts` with a brief for an independent review)
  sent to both, text only; answers in `output/translation/ai/r1212_*`. Applied only what
  both proposed for the same string in the same direction: de 12 strings, es 7, fr 7,
  it 10, pl 10, pt-BR 9, pt-PT 9, ro 7, en-US none; renamed where both found two object
  names alike and chose one name: es cat bed and sleigh, fr cat bed, pl bin, swing, sledge
  and feed bin, pt-BR hedge and sleigh, ro bin and small bookshelf. Two fixes for every
  language: the ocean liner's Cabin (`Words.placed` falls back from a Vintage copy to its
  base place) and the catalogue's "table" (now "small table"). Rows that undo an owner's
  ruling were held back and listed. docs/features/Translation.md, "AI cross-review
  2026-12-12"; `output/translation/ai/r1212_applied.md`.

## The Train as a Train Station (2026-12-12; TODO "The Train as a Train Station ... Ruled on the mock boards")

- **The plan (GEN-100, GEN-092 retired):** the Train, the Snow Train and the Steam Train are
  stations (`StationLayout`, `lib/data/layout.dart`): tracks one square wide down or across
  the grid, one track or two (one empty), the building as a band across the tracks' end, the
  platforms beside, the Garden and the Forecourt beyond; cars of two squares, three on a grid
  of nine or more. `layoutStation`, `stationDoors` in `lib/gen/gen_station.dart`; the
  Engine's nose and seat, the cars' "a square for a person", a building room's things laid
  by the cars first, a matching check and a look-ahead in the placement search (on a grid of
  fifteen the search without it did not end) in `drawScene`. An empty
  track is squares the grid lacks (`---`), chosen over an area under a blocking object: the
  engine and solvers know missing squares already, and no clue can name a "Track". A station
  grid is never cut at its corners.
- **Data and names:** the three places rewritten (`settings.dart`, `christmas.dart`, the
  Steam Train's copy in `vintage.dart` now differs by its drawings only); the new area names
  and the `train nose` in all nine other languages as agent drafts; floors and table tops.
- **The view:** `lib/widgets/station_paint.dart` (rails, shells, windows, couplers, the
  yellow line, buffer stops; docs/ArtStyle.md 20), the nose heading away from its cab
  (`Art.trainNose`), people at 0.78 inside a car, no sway (docs/features/BoardLife.md 13).
- **Art:** the three noses in four headings, drafts by hand (docs/Art.md 12.74), no AI cost.
- **Packs:** 251 station cases made again (all six Detective levels and Christmas); every
  other case byte for byte the same; the books' case lists made again.


## The station boards fixed (2026-12-12; TODO "The night check of 2026-12-12", owner: "fix the board problems")

- **Tall things** (docs/ArtStyle.md 9): a tall kind (`risingKinds`, the owner's list) no
  longer rises past the grid's top edge into the column numbers, over the rails or a cut
  corner, over an object in the square above, or into a car's shell from outside it or into
  another car (`BoardObjects.mayRise`); there a one-square one is drawn smaller, whole on its
  square, on whole device pixels, a longer one cut at its squares' top. The view and not the
  generator: refusing those squares to every tall kind would have changed nearly every case
  of every pack. The lamp "under the bin" of Very hard 52 was the lamp drawn after the bin
  (the order was right) whose rise covered the bin's foot, so that the bin read as its hat;
  the lamp "under a head" is the rule that heads come last, kept.
- **The terminus** (GEN-100 amended): the train stands with its last car at the buffer stops
  by the building and the Engine at the far end, its nose facing out along the open track; a
  buffer stop is drawn at the train's building end too. The tests hold every case of a
  station place and the layout over many seeds to it (`noseFacesOut`).
- **The view:** the Engine's name keeps to its cab, off the nose (`areaTabs`); the rails and
  sleepers show under a car, its sleepers' ends beside the shell and the rails faintly
  through its floor (`railsThroughFloor`, docs/ArtStyle.md 20).
- **Art, drafts by hand** (docs/Art.md 12.75): the train seat from the side (a low back, its
  cushion, a pedestal); the roll cage without its wire mesh.
- **Docs:** the stale train passages of Levels.md, GEN-089, GEN-057, the sway rows of
  ArtStyle.md and BoardLife.md, the old comments in christmas.dart (the dead `Platform` floor
  went with it) and gen_campaign.dart; what is no longer true in docs/History.md. TODO.md: the
  "board's part" block that was in twice removed, and the audit item's lost lines put back
  from b94b51b.
- **Tests:** `test/gen/gen_render_test.dart` (the pack writer, 2 of 19 lines tested before),
  `test/widgets/station_board_test.dart`, `test/gen/station_plan_test.dart` amended.
- **Packs:** the 251 station cases made again (70 Train, 81 Steam Train, 100 Snow Train);
  every other case byte for byte the same; the books' case lists made again. Pictures before
  and after in `output/scratch/more47/` (`before/`, `after/`, `after2/`).

## The trains two squares wide, with a gentle bob (2026-12-12; TODO "The night check of 2026-12-12", the owner's option A)

- **Generator** (GEN-100 amended): the train's track two lines deep, every car two squares
  wide and three long (one car two long more where the track has two left), the Engine two by
  two with the `train nose` one object of two squares across its front line and the `driver
  seat` on one square of its cab; an empty track one line deep (two such lines would want two
  people on the band's row); no building band on a grid whose track would hold the engine
  alone (a grid of four: engine and a 2 x 2 car). In a car: things on half its squares at
  most, each along one lane, two of a kind never in a row along a lane and only face to face
  across the aisle (`aisle` in `drawScene`; along a lane into the next car too, GEN-056 over
  a coupler); the GEN-056 check (`crowdedKind`) lets two face to face across the aisle. The matching check and the look-ahead kept; a
  station on 12 x 12 draws in under a second.
- **View:** shells over two lanes, a runner down each car's aisle, one bellows across both
  lanes between cars, the nose laid over its two squares (`BoardObjects.layout`,
  `Art.trainNose` heading away from the cab). People in a car stay at 0.78 (the rim is still
  on each square's outer side). **The bob:** every car and all in it, a device pixel up and
  down at most over 3.6 s, each car 0.9 rad behind the one before (`trainBobOf`); the
  platforms still; none on a still board.
- **Art, drafts by hand** (docs/Art.md 12.76): the three noses 64 x 32 in four headings.
- **Docs:** GEN-100, Settings.md, ArtStyle.md 20, BoardLife.md 9 and 13, Art.md 12.76,
  History.md ("The station's cars one square wide").
- **Tests:** `test/gen/station_plan_test.dart` (two wide, the aisle rule, the timing),
  `station_board_test.dart`, `board_ground_test.dart` (the bob), `board_review2_test.dart`,
  `modes_test.dart`, `vintage_test.dart`.
- **Packs:** the 251 station cases made again (70 Train, 81 Steam Train, 100 Snow Train);
  every other case the same; the books' case lists made again. Pictures in
  `output/scratch/more49/` (`r1/`, the bob in `bob_huge-142_pair.png`).

## The sounds on one live engine, flutter_soloud (2026-12-12; TODO "the switch to flutter_soloud")

Owner, 2026-12-12: the effects come a fraction of a second after what is seen; amethyst's
fix was one live audio engine. Owner: "yes, switch the sounds to flutter_soloud now".

- **Package:** `flutter_soloud` ^5.1.1 (locked at 5.1.1, amethyst's version; MIT) in place
  of `audioplayers`, which nothing else used and is gone from `pubspec.yaml`.
- **`SoundEngine`** (`lib/services/sounds.dart`): `SoLoud.init` once at start; every effect
  read from the bundle and decoded into memory (`rootBundle.load` + `loadMem`,
  `LoadMode.memory`, never `loadAsset`); each play `SoLoud.play`, fire and forget; the
  device's idle timeout off while the game is on screen, zero when hidden (`Sounds.hide`,
  `Sounds.show` on `AppLifecycleListener` in `lib/main.dart`). `engineSettingsFor`: Android
  low latency, 48 kHz, 1024 frames; iOS 48 kHz, 4096 frames, low latency off (amethyst's).
  The iPhone's "ambient" category in `ios/Runner/AppDelegate.swift` (SoLoud leaves the
  session to the app; not built on a Mac yet).
- **Kept:** `AudioSounds` and its slots (the cap of three, `case_solved` always, the
  150 ms drop, `Sfx.voices` now limits of voices), the doors first at start, the buzzes.
  `Sfx.lowLatency` renamed `Sfx.uncapped`; `Sounds.warmed` now every effect;
  `soundContext` and `wavLength` removed.
- **Docs:** Sound.md 7 and 8, APP-UX-011, APP-UX-030, Licences.md, Building.md,
  Coverage.md, History.md ("The sound effects on the audioplayers package").
- **Tests:** `test/services/sounds_test.dart` (the settings per platform, the ambient
  category, every effect warmed, the output kept awake and let go),
  `sound_pacing_test.dart` (the `wavLength` test gone), `test/screens/licences_test.dart`.
  A release APK built; not installed.

## The two-square waterfall, the counters across only, the books name the app (2026-12-12)

Owner, 2026-12-12: the waterfall keeps one square and gets a wider shape ("Make a wider
waterfall too if possible"; the books may change: "Let the books change"); on a mockup, the
straight staff counters lie only across; and a standing rule, "the books must match the app".

- **Data:** the waterfall `also: Shape.two` in the Forest's Lake and the Park's Pond (so in
  Cats mode too) and in `acrossOnly`; the shop, sales and bar counters, the bank teller
  counter, the reception desk and the coffee bar in `acrossOnly` (the corner cafe counter
  keeps its L). `KindSpec.stretches` (a one-square first shape with a long second); the
  generator lays such a name by its shapes, one square being one of its ways
  (`_lies[Shape.one]`).
- **View:** no new art. A two-square waterfall is drawn with the one-square drawing laid over
  both squares, still (`Art.long`); `awaitedLong` in `test/widgets/art_test.dart` names
  `wide/waterfall_h1` as awaited. The owner's rule for the old v1 (only beside an area's
  separator line or a wall) in docs/ArtSpecPixelLab.md 4 and docs/features/BoardLife.md.
- **Books:** the rule in docs/features/Books.md and docs/process/Releases.md; the copyright
  page prints "The cases match version {version} of the app." (`BookLine.appVersion`,
  PROPOSED COPY, nine agent drafts) with pubspec.yaml's version (`app_version`,
  `tool/make_book.py`). The release step is in TODO.
- **Docs:** GEN-046 and GEN-099 amended, docs/Settings.md.
- **Packs:** made again; 1414 cases changed (tutorial 73, easy 89, normal 99, hard 81,
  expert 90, huge 102, Christmas 352, Cats 528), 157 of them book cases (Detective 61, Cats
  54, Christmas 42; the two that held a waterfall, book-cat-03-23 and book-detective-11-106,
  among them). The books' case lists made again (`tool/make_book_cases.dart`).

## The Vintage places parked for History (2026-12-12)

Owner, 2026-12-12: "the Steam Train and Grand Hotel do NOT belong in Cats" (the answer to
the open question of DONE.md section 18), widened the same day: all three Vintage places
(the Steam Train, the Ocean Liner, the Grand Hotel) leave every pack before bravo, Detective
too, and come back later in a new fourth mode, History, after bravo.

- **Data:** the Cats half was already in force (commit 75908b1, 2026-12-11: no Vintage
  place in `catSettings`). `settings` is the twelve places of today (`todaySettings`);
  `vintagePlaces` moved into `allSettings` (`lib/data/christmas.dart`), so `findSetting`,
  the floors and every rule of a place still reach the copies; `bookSettings('detective')`
  is the twelve of today (`_withTwins` gone; `vintageTwins` kept for History).
  `lib/data/vintage.dart` and `assets/art/vintage/` unchanged. The cat table's rows for the
  Train's and the Hotel's kinds stand in no Cats place (a comment in `lib/data/cats.dart`).
- **Tests:** the counts of places and rooms in the packs back to 12 / 31 / 231, the book's
  chapter list, the Vintage rooms out of the pack-wide room lists, no Steam Train case in a
  pack (`vintage_test`, `modes_test`, `gen_test`, `mapping_test`, `book_plan_test`,
  `place_tops_test`).
- **Docs:** GEN-095 amended, docs/Settings.md "The Vintage places", docs/features/Books.md,
  docs/History.md, DONE.md section 18, TODO.md.
- **Packs:** the Detective packs made again, 850 of 1200 cases changed (tutorial 147, easy
  126, normal 132, hard 141, expert 152, huge 152), 30 of them book cases (the Detective
  book's chapters 7, 8 and 10); Cats and Christmas unchanged. The books' case lists made
  again (`tool/make_book_cases.dart`); the books themselves wait (owner).
## Counter names "Set A", "at Platform 2", the card "In / at" (2026-12-12)

Owner, 2026-12-12: corner counter -> kitchen corner counter, sales counter -> till counter,
service counter -> service desk, serving counter -> canteen counter, shop counter stays;
"He was in the Platform 2" is wrong, ruled "at Platform 2"; "then I think we can explain in
or at the same way, e.g. when you tap the highlighted 'at' should appear 'in / at'".

- **Data and wording:** the four kinds renamed in `lib/data/` (settings, cats, christmas,
  more_settings, vintage, table_tops; `behindKinds`, `counterKinds` and the other sets), in
  the case text, the glossary's example and every language's name table (the keys; each
  language keeps its own words, already distinct: e.g. French "comptoir de vente", Romanian
  "tejghea de colț", German "Essensausgabe"); en-US shows the till counter as "checkout
  counter" (proposed copy). The English Kitchen / kitchen corner counter and Canteen /
  canteen counter are approved overlaps in `test/lang/area_names_test.dart` (the owner's
  names, as Bar / bar counter); GEN-069 holds (no kind's name inside another).
- **Art:** the 53 files of the four kinds renamed in `assets/art/wide/` and
  `assets/art/vintage/wide/` (`kitchen_corner_counter*`, `till_counter*`, `service_desk*`,
  `canteen_counter*`), `sizes.json`, `hand_fixed.txt`, `tool/cut_sheets.py`,
  `tool/measure_widths.py`. `tool/pixellab` and `sprites/pixellab` are left to their own
  process.
- **Platforms:** `enAtAreas` and `enBareAreas` hold Platform 1, 2 and 3: "at Platform 2 or
  in the Ticket Hall"; the area forms of en-GB say the same. Italian "al Binario 2" and
  Romanian "la peronul 2" (agent drafts; "sul", "pe" until then); the other languages
  already said "am Gleis 2", "en el Andén 2", "sur le Quai 2", "na peronie 2", "na
  Plataforma 2".
- **Glossary:** the term `in` (every area preposition links it) titled "In / at" with a new
  text (proposed copy), and in each language its pair (docs/features/Glossary.md). The area
  "on" opens the same card; whether the title names it is put to the owner.
- **Packs:** made again, grids unchanged: 787 cases changed by the names only (tutorial 13,
  easy 18, normal 38, hard 36, expert 37, huge 56, Cats 350, Christmas 239), 73 of them book
  cases. The books' case lists made again (`tool/make_book_cases.dart`).

## The PixelLab art in the game (2026-12-12, worktree agent)

Owner, 2026-12-12: put the new PixelLab art into the game, so it can be seen on the phone.

- `tool/pixellab/install_art.py` lays every prompts.json entry's v1, v2... (corners/ first,
  else raw/) under its target files at 64 art pixels a square, with the blank-top variants,
  the mirrors, the first drawings of the long kinds, the drawn frames of the flames, the
  fountain and the waterfall, and the light floors: 983 files, each in
  `assets/art/sizes.json` as `"how": "pixellab64"`. The four renamed counters go under their
  new names.
- The view: `artGridOf` and `artPixelOf(cell, dpr, grid)` in `lib/widgets/board_objects.dart`;
  objects, long and cornered ones, plank bridges, the engine's nose and the tops at their own
  grid; on the grid of 64 any kind is drawn smaller or cut where the square above may not take
  its rise. `pixelLabFloors` and `codePaints` in `lib/widgets/floor_paint.dart`.
- Kept as before: 45 standing drawings wider than their column, the luggage rack, cargo net,
  cargo pallet, raft v2 and drying rack v1 (another kind inside), the till counter (no
  picture), ten floors too dark for a pawn (APP-AST-004), the window seat. docs/Art.md 13 lists them.
- Tests: art_test checks the grid of 64 (width 64 a square, rise up to a square);
  narrow_tops_test takes the PixelLab tops (they now fit a standing worktop at their own size).
- Board pictures before and after: output/scratch/more56/.

## "6: not a raft" and "7: draw couch on top of wall" (2026-12-12, worktree agent)

Owner, 2026-12-12, on the phone screenshots input/6.jpeg and 7.jpeg.

- **The raft:** every drawing of the raft kind a raft of logs, never the pedal boat (its own
  kind after bravo). `wide/raft_h2` and `raft_v1` (pedal boats of the Detective redraw) replaced
  by PixelLab log rafts at 64 a square (raft_lying_v2 with its props removed by one
  edit_image_pro_flash; raft_standing_v1 narrowed to four logs by hand); `raft_v2` removed (one
  standing drawing); `wide/raft` and `raft_h1` were already the log raft. The pedal boats in
  `sprites/pixellab/unused/pedal_boat_as_raft_*.png`; `test/widgets/raft_art_test.dart`
  (exact file list, no pedal boat by bytes or pixels, every file pixellab64). docs/Art.md 13.
- **The walls across the board drawn with the objects:** the line between rows r and r + 1
  after the objects standing on row r and above (the lip in front of them), before those on
  row r + 1 and below (the wall behind them, which their rise covers); walls down the board
  under every object as before (`wallLineOf`, case_grid.dart). A long object that may not
  rise (an object in the square above) now covers the wall at its back up to the wall's far
  edge instead of being cut at its squares' top (`wallAtTop`, board_objects.dart). Heads,
  doors and windows still go over it. `test/widgets/wall_order_test.dart` (the sofa's pixels
  win over the wall's; the call order); board_order_test takes only the walls down the board
  as "walls" before the objects. docs/ArtStyle.md 9. Before and after:
  output/scratch/more57/ (Cats book 1 case 8, the case of 7.jpeg; Cats Normal 25, 49).

## The art install completed: drop-ins and their code (2026-12-12, worktree agent)

Owner, 2026-12-12: "not all the animations and graphics seems to be in."

- **Drop-ins** (`tool/pixellab/install_dropins.py`, docs/Art.md 14): the scene animations as
  drawn frames per variant (1102 files written, 94 old frames removed), the water's nine
  frames, 28 critters and their motions under `life/`, the 31 place banners (2x copies,
  `place_tops.json` heights), the ten panels, the paper, the three mode doors and the two mode
  tops. Kept: the wrapping table standing (too wide).
- **Critters** (`lib/widgets/critters.dart`, BoardLife.md 14): every place's list, the squares
  each may use, one every 20 to 40 s for a few seconds, rare ones at most once in 3 minutes,
  none of Cats' finds in Cats, hiding in the rain and the snow, 1.5 x life size, scurrying off
  from a placed piece, hopping or flapping with a chirp when tapped (`Sfx.critter`, made by
  `tool/make_sounds.py`), none with reduced motion. `LifePlan.of` takes the mode.
- **Drawn scenes**: long and cornered drawings play their frames; each kind its pace
  (`frameMs`, `frameEvents`); `lifeStep` 40 ms for them and for tops with frames.
- **Water**: drawn from its frames (`drawnWater`, `waterFrameMs`), the painted waves kept
  behind the switch.
- **Seesaw**: its tilt frames only while ridden; its riders rise and fall by
  `seesawEndLift` (seesaw_ends.json), `BoardObjects.seesawLift`.
- **Tops**: the lantern and candle tops flicker and give a small light (`lightTops`,
  `paintShade`'s `tops`, `topLightShare`); `narrow_salt_pepper` renamed `narrow_coffees` in
  the code and the art, its steam playing. The ski lift sways.
- Tests: `test/widgets/critters_test.dart` (13); `sounds_test`, `board_review2_test` and
  `board_ground_test` updated for the new effect, the critters on the park's path and the
  train's quicker step. Pictures: `output/scratch/more58/`.

## "9: Hills", "10: the bicycle", "11: the rowboat" (2026-12-12, worktree agent)

Owner, 2026-12-12, on the phone screenshots input/9.jpeg, 10.jpeg, 11.jpeg.

- **Decor hills:** low soft mounds on the free squares of a hills area (beach Dunes and desert
  High Dunes: sand with beach grass; Christmas Sledge Hill: snow), 1 x 1, 2 across, 2 down,
  2 to 4 variants each, spread from the case id (about 30% bare), drawn after the floor and
  before everything else; not clue objects (`lib/widgets/board_decor.dart`, case_grid.dart).
  The dune object redrawn without its cactus. docs/ArtStyle.md 22.
- **The bicycle** a tenth of a square up from its square's bottom edge (`kindLift`,
  board_objects.dart).
- **The rowing boat** redrawn: oars inside along its sides; lying 128 x 64 in one row,
  standing 64 x 128. `tool/pixellab/install_hills.py`, docs/Art.md 13.
- Tests: `test/widgets/decor_hills_test.dart` (placement deterministic, inside its area, never
  under an object, no overlap, all sizes used; the drawings' sizes; no green in the dune; the
  bicycle's lift). PixelLab: 80 generations. Before and after: output/scratch/more61/ (Cats
  Very easy 7 beach, Cats Very easy 56 canal, Cats Easy 50 farm pond, and others).

## The owner's answers on the audit's wording (2026-12-12, worktree agent)

Owner, 2026-12-12, by multiple choice on the 40 "needs the owner" findings of
output/audit_2026-12-12/ (TODO.md, "go ahead with the findings", "Owner's answers").

- **English:** "at the Bus Stop / Base Station / Fire Circle", "on the Roofs / Landing / Canal
  Side / Boulevard / Avenue" (`enAtAreas`, `enOnAreas`; lesson 10's tip "on the Landing" in
  every language's key); the area "Parcels Office"; the object `steps` shown as "stairs", a
  plural (id, art and cases unchanged, so no pack was made again); en-US "cafeteria counter";
  hints "Statement:"; "Column 4 downstairs" (`enGridWhere`); "Frosty never goes in the
  Bakery or on the toboggan." (GEN-071); the glossary card "In / on / at" (and de, fr, it, ro).
- **Every language:** the card line "People can be on it." (GEN-078; es, fr, pl changed).
- **The case list** never shows the count of people (APP-UX-017; `PackLine` simplified).
- **Translations:** es, ro, de, it, fr, pt-PT as the audit proposed; ro grids said with
  `roGridAt`. ChatGPT and Gemini: de "am Teich / am See" and pt-PT "no Cais 1/2/3" applied,
  pl "pan / pani" kept (they differed). Not applied: es "1 persona más", ro "nicio altă
  pisică" (each changes the statement's meaning). docs/features/Translation.md.
- Tests: `test/lang/audit_answers_test.dart`, and the old lines updated where tests quoted them.

## The gameplay audit's "to fix" findings (2026-12-12, worktree agent)

Owner, 2026-12-12: "go ahead with the findings". Each id in output/audit_2026-12-12/fixed.md;
before and after in output/scratch/more59/ (`pairs/`).

- **Code:** no rise past the wall at the top of a room (A-09: up to the wall's far edge; a
  one-square tall thing drawn to fit its square and the wall), and the wall kept whole where a
  standing object of the other room stands beyond it (A-03, Easy 1's wardrobe and worktop):
  `mayRise`, `riseOverWall`, `wallKeptClear` (board_objects.dart; `wallAtTop` gone), tops of a
  table never over the wall at its top (A-18). Letters: the find drawn under the glass on a
  solved board (A-07). No "0 of 0" count badge (A-15, hint_story.dart). Tests: wall_order_test,
  station_board_test, letters_find_test, hint_pictures_test.
- **Words:** "If the crown were ..." (C-01); the card "In / on / at" with the approved text and
  "În / pe / la", "Dans / sur / à", "In / auf / an", "In / su / a" (C-02); "them", "They fill
  their square", "They cover", "the steps' other square" for the plural objects (C-12, C-13,
  C-16, C-18; `enPlurals` gains mail sacks, coffee sacks, steps, stalagmites); Portuguese
  "umas/nenhumas/numas" before a plural (C-17, C-51, C-52); the Polish locative of 96 objects
  (C-23; the plurals moved to `pl_plurals.dart`); the counter names in tool/pixellab's prompt
  files (C-22, ids kept). Test: test/lang/audit_20261212_test.dart; object_card_test,
  glossary_test.
- **Drawings** (PixelLab, 131 generations; drafts; old ones in sprites/pixellab/replaced/*_r7
  and unused/*_audit): one corner bench look (A-02); empty, straight display cases (A-04,
  A-17); straight standing wardrobes and long benches (B-07, B-09); leafy hedge corners (B-11);
  side-view lying cars (B-03); bare kitchen corner counters with square corners (B-04); straight
  sunbeds and lying snow banks (B-05, B-06); the standing work table's blank (B-08); visible
  bank teller glass (B-13); bare till counters (B-15); empty shelves (B-16); one lying boat
  (B-17); green bamboo from the standing redraws (B-18); an open feed bin (B-20); park benches
  seen from above and three squares long (B-21, A-08); one ice hole (B-24); the second garden
  bench darker (B-23); no door on the toy counter (B-25); snow piles and fallen trees without
  ground (B-27). Installed by a script that uses install_art's `lay`; sprites/pixellab updated
  so a later install_art run lays the same drawings.
- **Not done:** A-10, B-12, B-19 disputed; B-14, B-22 left to the agent installing the scene
  animations; A-11 eased only.

## The audit's branch merged into main (the night of 2026-12-12, worktree agent)

- **Boat:** main's redraw (oars along its sides, two lying drawings) kept; the audit had dropped
  the tilted `boat_h2` (B-17), which main's redraw already replaced, so nothing re-applied.
- **sizes.json:** the entries of both, main's for the boat.
- **sprites/pixellab/raw** (both changed 15 drawings): main's round-7 fix kept where it fixes the
  listed faults or both did (corner_counter_nw_v1, se_blank_v1/v2, long_bench_standing_v1/v2,
  snow_bank_lying_v1/v2, snow_pile_v1/v2), the audit's where main's left a fault (corner_counter
  se_v1/v2 square corners, hedge_ne_v1/v2 nothing at their foot, park_bench_lying_v1/v2 low and
  three squares; main's in replaced/*_r7main.png). Each .md says why. The installed game art is
  the audit's throughout (main's round 7 changed raw drafts only).
- **Words:** main's owner rulings and the audit's plurals both kept ("People can be on them.").
## Behind the counter (2026-12-12, night)

Owner, 2026-12-12 22:18 (input/behind_1-3.png): the props on the counters face the wrong way,
the counter changes brightness under a placed person, the card "Behind" lacks a picture. GEN-099
unchanged; no pack changed.

- **Art** (docs/Art.md 15): `tops/cash_register_back` and `tops/screen_back` on the staff
  counters (`kindTops`); the till counters' drawings with props laid from their blanks and the
  board's tops; the shop counters' registers and the coffee bars' espresso machines and grinders
  turned to show their backs (PixelLab edits); the old ones in `sprites/pixellab/replaced/*_r8`.
- **Brightness** (`case_grid.dart`): the counter's front, drawn again over the chin of the head
  behind it, was drawn after the room's shade and the hint's light, so the till's square of the
  beach café showed unshaded, brighter than its other half. It now takes the shade and the hint
  light again, on its own pixels only (a src-atop layer). `test/widgets/behind_shade_test.dart`
  (fails without the fix: c47f45 against 85562e).
- **Glossary** (docs/features/Glossary.md): the card "Behind" draws the till counter lying
  across its two squares and Anna's head behind it, ticks on both, crosses in front, no labels
  (`term_picture.dart`; `TermPicture.of` lets the speaker be placed).
  `test/widgets/behind_card_test.dart`; `behind_shots_test.dart` draws the beach café of the
  screenshots. Pictures: `output/scratch/more65/` (`before/`, `after/`).
## Cats: water objects, one sitting line; the person with one square left (2026-12-12, worktree agent)

Owner, 2026-12-12, input/8 and input/10, and the ruling on the next person.

- **8, the water covers what holds water (GEN-101):** `waterKinds` moved to settings.dart with
  `KindSpec.holdsWater`, the engine's copy `waterObjectKinds` / `holdsWater` /
  `catWaterSquares` in objects.dart (a test holds them equal); no new kind (no aquarium in any
  place). The water line is said with water or with such an object; the bath lines
  (`catsWaterBathRule`, `catsBathRule`, `catsBathWord`) went from every language. The card of
  such an object says "Cats don't get in: it holds water." (`ObjectUse.catsWater`, every
  language, agent drafts but the English). The word "water" lights `catWaterSquares`: the
  ducks, reeds and swim rings in the water too (they were dark because the link lit only
  bare squares since problem 121), never a raft or a boat; with no water area it opens the
  first water object's card (`cardOfLink`). A tap on such a square says the water rule.
- **10, one sitting line (GEN-102):** `catsNoSitKinds` in base.dart; "Cats can sit on every
  object except the planter and the bicycle.", the language's own "and", nothing when all
  allow a cat; `ClimbForm` and `climbLine` gone. The float clause ("but they can sit on a
  raft") stays: the raft stands in the water the rule closes. No lesson taught the old lines.
- **The person with one square left (APP-GAM-019):** `boardOpenSquares`, `oneSquareLeft` in
  session.dart, read by `tap`. From the board alone the open squares are the same for every
  waiting person, so it moves the selection exactly when one square is left, to the first
  waiting in the list's order; that is the person the old order chose too, so on a phone it
  shows only where the old order would not have.
- Packs made again: no case changed (the rule lines are wording, not case text).
- Tests: `test/engine/one_square_left_test.dart`, `test/screens/one_square_left_test.dart`,
  `test/gen/cat_water_test.dart`, `test/lang/case_rule_lines_test.dart` and the tests of the
  old lines updated. Pictures: output/scratch/more60/.
## Filters, "Hide grids" and the Recent door (2026-12-12, worktree agent)

Owner, 2026-12-12 night, TODO "Filters and Recent", with the answers to the multiple choice.

- **Mode lists** (APP-UX-040): the drawn filter icon (`assets/art/ui/icon_filter.png`, an agent
  draft) with its dot; the sheet (`lib/screens/filter_sheet.dart`) with "Hide grids", Location
  and Size chips of the level on show, Clear; the filter per mode in `ListFilters`
  (`filter.<mode>`), the rows keeping their numbers, an empty level's line and Clear. "Hide
  grids" off: an 80 px board in each row, solved once solved (`CasePicture`, which the Book
  page's card now uses too).
- **Book page** (APP-UX-041): the same icon and sheet with Book, Edition, Difficulty,
  Location; the printed cases it lets through listed as cards (`BookCases.printed`), lazily.
- **Recent** (APP-UX-042): the first door of the main page, bar and line only; its page
  (`lib/screens/recent_screen.dart`) lists the last 200 cases played (a piece placed) in any
  mode, lessons left out, newest first, stored as JSON under `recent.cases`
  (`lib/services/recent.dart`); `CaseScreen` calls `Recent.note` at the first piece placed.
- **Words**: twelve new strings in every language (PROPOSED English, agent drafts) and two
  made of existing words (`bookFilterName`, `recentLine`).
- **Found on the emulator and fixed**: "Farm" and "Home" stood twice in the Book page's
  Location (the detectives' and the cats' places of one name): one chip per name now
  (`placeChoices`). Pictures `output/scratch/more64/`.
- Tests: `test/screens/filters_recent_test.dart` (13); `doors_test`, `motion_test` and the
  marked wording updated for the fifth door and the new words.
## The standing redraws, the lighter floors, the minor fixes; critters off the objects (the night of 2026-12-12, worktree agent)

- **Art installed** (docs/Art.md 16): `install_art.py` then `install_dropins.py` (the animated
  drawings keep their frames on one canvas): the 41 standing redraws, the east train noses,
  log pile v2, the ten lighter floors (eight now laid from their tiles, `pixelLabFloors`), the
  round 7 minor fixes. Kept on purpose: the raft, the boat, the coffee bars and shop counters
  (Behind), the audit's bank teller counters, long benches, snow piles, lying snow banks and
  toy counter, the desks' front-view screen. Pictures `output/scratch/more67/`.
- **Critters** (owner, input/bird_hover.png: "Bird seems to hover above that bush"): never on
  an object's square nor just above any object (`critterRoom`; the snails too), the perched
  ones kept; a soft shadow under walkers, the frog and the snail, a faint one under a sitting
  flier (`critterShadow`). Tests in `test/widgets/critters_test.dart` (every case with a hedge
  and a tree, all modes; the shadows). docs/features/BoardLife.md 14.
## The second gameplay audit and its safe fixes (2026-12-13, night, worktree agent)

- **Audit**: about an hour of play on the emulator (release APK of f11bf34d): the five doors,
  each mode's lists and filter sheet (Hide grids on and off), the Book page and its filter,
  Recent after cases in three modes, cases solved in every mode from Easy to Very hard, hints,
  X mode, undo, restart, long presses, the glossary (behind, In / on / at, water), the menu
  (Heads/Letters, Romanian, Polish, English UK), a lesson, a random case, landscape. No crash.
  Report and questions: `output/audit_2026-12-13/report.md`; pictures `shots/`, `render/`.
- **Fixed**: the east train noses (back to the hand-drawn ones; docs/Art.md 17); the kitchen
  corner counter's se and sw turns recoloured to the ne turn's browns; a kind's own top laid
  once a table (no two tills, bells or papers); a long thing at the top of its room stops under
  the wall on every square of its top row once one is kept clear (docs/ArtStyle.md 9). Tests:
  `train_nose_art_test`, `corner_counter_look_test`, `kind_tops_once_test`, `wall_order_test`.

## A case left half done comes back as it was (2026-12-13, night, worktree agent)

TODO 81, APP-GAM-012 (audit A-05; the owner put it in bravo, 2026-12-12):

- The engine writes and reads a board as text: `CaseSession.toSaved` and `resume`
  (`lib/engine/session.dart`), with `caseFingerprint` of the case text so that a board saved
  before the packs were made again is never put on the new case. It keeps the pieces, the
  player's crosses, the selection and the last 50 boards of the undo history; `resume` checks
  every square against the case and refuses a solved board, changing nothing and never
  throwing.
- `SavedBoards` (`lib/services/saved_boards.dart`): one key per case (`board.<mode>:<id>`,
  `board.book:<code>`) and their list under `boards`, the case played last first, at most 200.
  `KeyValueStore` gained `remove`.
- `BoardKeeper` (`lib/screens/board_keeper.dart`): the case screen keeps the board after each
  placement, lift, cross, stroke, Undo and Start again, and when it goes; a solve or an empty
  board forgets it; a lesson has none.
- Quietest choices, listed for the owner under TODO 81: no word on opening, no mark in the
  lists, the open hint not kept.
- Tests: `test/engine/saved_board_test.dart`, `test/screens/resume_test.dart`; the magnifier
  test starts its second opening from a fresh store (the case would come back placed).

## The walls and borders on the board (2026-12-13, worktree agent, branch `bravo-borders`)

On the owner's bravo plan (the borders code on its own branch, judged on the phone before it goes
into main). docs/Borders.md moved out of drafts as the spec, with a section 0 "As built" and round
3 of questions; APP-UX-043.

- The pieces fixed from the PixelLab drafts by `tool/pixellab/fix_borders.py` into
  `assets/art/borders/` (docs/Art.md 21).
- `lib/data/borders.dart`: the area classes of docs/Borders.md 2 and the buildings.
- `lib/widgets/border_plan.dart`: the planner, one decision for every edge (outer, wall, car, low,
  blend, shade), the owner side, doors and windows from the case.
- `lib/widgets/border_paint.dart`: the painter at 64 art px a square, in the board's order (the
  shade apart and the soft edges on the floors, the new grid lines, the walls and low edges with
  the objects by line, the sunlight over the rooms' shade, the heads last); `drawnBorders` keeps
  the old look. `case_grid.dart` asks it; `BoardGround.floorOfSquare` draws a square's floor
  anywhere (R4, the fringes).
- Tests: `test/widgets/border_plan_test.dart` (every case of the packs), `border_paint_test.dart`
  (pixels of two boards), `border_shots_test.dart` (pictures with RUBY_SHOTS); six tests of the old
  look turn the switch off.
- Pictures: `output/scratch/more68/`.
## Docs, requirements, tests and coverage in sync (stage 4; 2026-12-13, night, worktree agent)

- CLAUDE.md's "State" brought from 2026-12-03 to 2026-12-13 (five doors: Recent, the three
  modes, Book; PixelLab art at 64, critters, ten languages, 31 sounds on flutter_soloud,
  resume, the next person, filters); the CI line (all five gates since 2026-12-10). What it
  said before is in docs/History.md.
- APP-UX-038 amended (the grid of 64 in point 2; point 8, the art install and the audits of
  2026-12-12 and 13); APP-UX-017 (five doors, Book code in the menu), APP-UX-011 (31 effects),
  GEN-100's index title. `wall_order_test` and `kind_tops_once_test` cite APP-UX-038.
- docs/Architecture.md and docs/testing/Tests.md caught up with 36 lib files and 104 test
  files that had no row; BoardLife's status and section 2 (the grid of 64), Sound.md,
  Testing.md (gate 3 at about 90 s; the book cases before gate 2), OpenIssues (1.2 fixed,
  3.4, 3.5), the manual test plan's MT-41.
- TODO.md: the input/8-11 entry merged twice folded into one; the finished entries of
  2026-12-12 (Behind, Filters and Recent, the bird, four of the night check) to DONE.md 19.
- Tests: the grid of 64 (`artGridOf`), the board's clock, every critter by its way, Recent's
  book, gone and solved rows, filters equal whatever their order and a store that cannot
  save, the two-answer question on the drawn card, a grid without its room and an unknown
  place (GEN-057). Coverage before and after: docs/testing/Coverage.md 3a.

## The architecture review and robustness pass (stage 5; 2026-12-13, night, worktree agent)

- docs/process/ArchitectureReview_2026-12-13.md: layering (the rule holds; two facts with two
  homes), sizes and the longest functions (TODO 68), duplicates, dead code, the case screen's
  state, start-up, memory and the APK (96 MB is three ABIs; the art is about 6 MB), the ranked
  proposals (TODO 345 to 355).
- Dead code removed: the victim/murderer TRANSITION aliases (`tool/show_case.dart` on the new
  names), `detectiveFindOfId`, `denied`, `unbold`, Romanian `aSuspect`, `BarTitle`,
  `StationWay`, `indoorAreas`, `catAwaitedFloorOfArea` (docs/History.md).
- Robustness: a device key holding no text reads as nothing; the store (5 s) and the splash list
  (3 s) give up instead of holding the launch screen; one broken drawing or measure is left out
  alone instead of losing all the art; a Recent case whose kept text no longer reads is left
  off; a mode with no level opens on its Tutorial tab. `test/services/robust_test.dart`, a test
  in `filters_recent_test.dart`.
- The art read and decoded sixteen at a time (1.30 s to 0.87 s on the desktop).
- Assets: six drawings no code can name (the refused tram, the cat ornament `paw`) and the unused
  `cupertino_icons` removed, 0.16 MB; `test/assets_used_test.dart` keeps every shipped drawing
  nameable. TODO 156 (done 2026-12-12) moved to DONE.md.

## The owner's morning findings (2026-12-13, worktree agent)

- **Recent** (APP-UX-042): a case enters the list when it is opened, not at the first piece
  placed (owner: "opening a map should push it to the last played queue"); a lesson still not.
- **Tall drawings whole** (docs/ArtStyle.md 9): in row 1 they rise over the board's top edge and
  over the column numbers, drawn over them (owner: "draw them as they are overlapping the top
  part on top of the column numbers"); the case screen leaves room above the grid for what rises
  past the numbers' margin (`GridHeadroom`); inside the board no drawing is shrunk or cut at a
  room's top any more (`mayRise`, `riseOverWall`, `wallKeptClear` removed; docs/History.md).
- **Corners**: an L of three squares drawn whole over its inner square (owner: "The corner object
  should be drawn on top of the square from row 2 col 5").
- **Floors**: stone as plain light asphalt, tile as a plain cream floor, no big square tiles
  (owner: "Basic asphalt should be ok"; R5).
- **Perches** (docs/features/BoardLife.md 15): `assets/art/perches.json`, 28 kinds, 110
  drawings; a perching critter sits exactly on a point of its object, never off the board; a
  kind without points gets no landing.
- **Hills**: the dark line off the sand decor mounds; the clue dune low and rounded with beach
  grass.
- **The beach's place top** redrawn legible (PixelLab, 30 generations, composed).
- **The book page** lists every printed case until a filter is set (owner's answer; APP-UX-041).
- Before and after: output/scratch/more69/ (before/, after/, banner/, perches/, floors/, dune/).

## Floats out of step, the surfboard a seat, on the Sand (2026-12-13, worktree agent)

- **Bobbing** (owner, 09:11 and the same morning: "Objects in the water should not bob
  synchronous"): every float on water bobs on its own pace (0.8 to 1.2 of 2.4 s) and phase,
  seeded by its first square (`bobPeriodOf`, `floatBob`); the surfboard and the beach ball joined
  `floatKinds`; a head on a float, and its reflection, rides with that float only. Reduced motion
  stops both. Two tests in `test/widgets/board_life_test.dart`.
- **The surfboard holds a person** (owner, 09:14): `sit: true` (the air mattress and the swim ring
  already were); its card says "People can be on it."; docs/Settings.md. Packs made again: 77
  Detective beach cases changed (8 of them book cases), Cats and Christmas none; the book cases
  rebuilt from the packs (no freeze since 2026-12-11, GEN-085; no test pinned frozen cases).
- **Prepositions** (owner, 09:30): English "on the Sand", "on the Forecourt", "at the Market";
  German "auf dem Sand" ("im Sand" read as buried); the other languages already read as on it.
- Pictures: output/scratch/more70/ (tutorial-098, Carl on the surfboard on the Sea, still and
  twelve alive frames; `surfboard_rider_up_level_down.png`).

## Walls round 4: the owner's findings 12 to 16 (2026-12-13, worktree agent, branch `bravo-borders`)

The owner's screenshots of the walls build (input/12-17.jpeg) and his answers on the mockups of
output/scratch/more71/, built on the branch (docs/Borders.md 9; not merged into main):

- **Walls**: inner walls 30% of a square centred on the line at 50%, outer 45% at 62%, the cap's
  edges a step darker; a room beside a train car keeps its wall; the stations' stone warm.
- **Doors**: open a plain gap as wide as the opening; closed a door of the place's kind (ten,
  Pillow, `tool/pixellab/draw_doors.py`). **Windows**: the wall cut down to the sill, the sides
  rising to the wall's top.
- **Corners**: rounded joins (20 px) on the solid low edges, outer and inner
  (`tool/pixellab/round_corners.py`).
- **Water**: the spilled ground in its own shade (no shadow over the bank); a breathing foam line.
- **Long press** on a door or window lights it while its card is up.
- **Wardrobe**: turns its back to the nearer wall (it was missing from the backed tables).
- **Train**: 2-wide noses (PixelLab, 30 generations, `tool/pixellab/wide_noses.py`); the car floor
  opaque; no window on an engine (GEN-103), lit as by four; packs made again (the station cases
  and the later draws of their tiers; Cats unchanged).
- **Grid lines** with more contrast.
- Tests: `border_paint_test` (heights, doors, foam, corners), `border_plan_test` (door pieces, a
  room beside a car), `object_lit_test` (the long press), `grid_light_test` and
  `station_plan_test` (GEN-103), `facing_test` (the wardrobe's sweep). Pictures:
  output/scratch/more72/ (r2/ before and after of the screenshots' boards, the sheets of every
  place). APK: output/apk/walls_branch_r2.apk.

## The book icon and its card as tables (2026-12-13, worktree agent)

- **The icon** (owner: "I want a new icon, in the exact same place, no circle around it"): one
  closed book drawn in the bar icons' style and palette (`assets/art/ui/icon_book.png`, 32 x 32
  art pixels at 4 x 4, by `tool/draw_book_icon.py`, the agent's until the owner's own; passes
  `tool/pixellab/check_art.py`), 28 px on no disc, centred where the disc was; the menu's "Book
  code" entry shows it too (the bookshelf drawing and `_Drawing` gone from the menu).
- **The card** (owner: "I think it contains duplicate information ... tabular form"): the
  heading Book with the X, a table Title ("Ruby Detective Sudoku", `appTitle`, the books' own),
  Volume, Edition, Case, App code; the heading App, Mode, Difficulty, Case (`casePlace`); "Find
  out more on our website.", the address, the button. The values of both tables in one column.
  The title line and the sentence that said volume, edition and case again are gone
  (`bookMarkTitle`, `bookMarkBody` retired). **No Page row**: the app records no page, and the
  page of a case differs by language (each language's words pages and spreads are fitted on their
  own in `tool/make_book.py`).
- **Words**: `bookFact` (Book, Title, Volume, Edition, Case, App code, App, Mode, Difficulty)
  and `bookMoreOnSite` in every language; English PROPOSED, the rest agent drafts (pt-PT "Código
  da app").
- Tests: `test/screens/book_mark_test.dart` (the icon on no disc, the tables' rows and values),
  `test/screens/case_names_test.dart`. APP-UX-036, docs/features/BookCodes.md, Screens.md, Art.md.
  Pictures: output/scratch/more73/ (360x780, 412x915, 915x412 bar and card; the icon beside the
  bar's others).

## Three small rulings: no auto-advance, the started mark, one of each top (2026-12-13, worktree agent)

- **No auto-advance** (owner): APP-GAM-019 retired; `boardOpenSquares` and `oneSquareLeft`
  gone from `lib/engine/session.dart`, `test/engine/one_square_left_test.dart` and
  `test/screens/one_square_left_test.dart` deleted, MT-41.7 dropped; docs/History.md says why
  (counted from the board alone it almost never changed the selection). A placement on its
  square selects the next person waiting in the list's order again.
- **The started mark** (owner: "a pulsating hourglass over a question mark" in the place of the
  found icon): `StartedMark` in `lib/screens/home_screen.dart`, `ui/mark_started` drawn by
  `tool/draw_started_icon.py` (passes check_art.py), breathing 88% to 100% over 1.6 s, still under
  reduced motion; `SavedBoards.changes` and `SavedBoards.has`. APP-GAM-012;
  `test/screens/started_mark_test.dart`. Picture: output/scratch/more73/started_icon.png.
- **One of each item per counter** (owner: no two teapots on one counter): `BoardObjects._topRects`
  lays every top once a table (only a kind's own tops before). APP-UX-038;
  `test/widgets/kind_tops_once_test.dart`.

## Five findings of 2026-12-13 late morning: decor, shadows in flight, the dune, "a hatch", the ladybird (worktree agent)

- **Decor never a clue kind** (owner 11:08, input/decor_beachgrass.png): the beach's Dunes get
  `decor/hills_beach_*` (shells, a starfish, a sand castle, a toy bucket and spade, flip-flops on
  low mounds of the floor's own sand), the desert's High Dunes `decor/hills_desert_*`
  (ripples, a tumbleweed, a dry twig, lizard tracks); the beach-grass `sand` set retired. What each
  drawing shows is `decorShows` (`lib/widgets/board_decor.dart`); the test reads it against the
  kinds of every place with that area, checks the ground against the area's floor and keeps beach
  things out of the desert. Snow mounds kept (question to the owner). PixelLab 60 generations;
  `tool/pixellab/sand_tones.py`. ArtStyle 22, Art.md 19; `test/widgets/decor_hills_test.dart`.
- **Shadows in flight** (owner): the opening animation draws each object's own shadow
  (`BoardCast.each`) moved by the same `flownTo` as the object, from the moment it comes in; one
  layer at the still board's strength. APP-UX-020; `test/widgets/board_life_test.dart`.
- **The dune** (owner 11:13, input/dune.png): a low dune in the floor's sand with a driftwood
  trunk and a brushwood sand fence, blocked, no kind inside. PixelLab 10 generations;
  `install_hills.py` no longer lays the protected boat.
- **"on a hatch"** (owner 11:18, input/solved_a_hatch.png): the solved line and the hint "on is
  not beside" say the indefinite article when the board holds two of the kind, in every language
  (Polish has none). GEN-074 amended, History.md; `test/lang/indefinite_solved_test.dart` (every
  shipped case whose find lies on one of two), `hint_why_test` updated.
- **The ladybird's flight** (owner): eight `fly` frames by `tool/draw_ladybird_flight.py`, covers
  open and still, the clear hind wings beating; at rest covers closed. Other winged critters
  checked, no other fault. Pictures: output/scratch/more74/.

## The copyright line and three translations (2026-12-13 midday, worktree agent)

- **The copyright page** (owner): "The cases match version {version} of the app. Find more
  about the app on our website." printed right above jini.solutions/ruby, in the nine book
  languages (agent drafts but English). `tool/make_book.py` `page_copyright`,
  `tool/book_style.css`, docs/features/Books.md. Rendered dry; books not built.
- **Three translations** (owner): asked of ChatGPT and Gemini, each then shown the other's
  answer. Romanian "Nu își împărțea zona cu nicio pisică femelă." / "Își împărțea zona cu exact
  2 ..." for every count of the others of a sex or a look ("nu mai era" read as "no longer").
  Polish "postać męska / postać żeńska" for the Christmas males and females ("pan / pani" until
  then), with `{one:maninny}` for the lesson line "Dokładnie 1 inna postać męska". Spanish "1
  más" left: the two disagree on "ocupante". Translation.md, Modes.md;
  `test/lang/midday_rewordings_test.dart`.
- **The ski resort, concept C** (owner, 2026-12-13, on output/scratch/more76; in bravo): the
  Ski Slope laid by a plan (`Resort`): pylons (new kind, nobody on it) on every second square
  of one column or row from the Summit to the Car Park, both ends pylons, ski chairs (new kind,
  a seat) between; the Piste (new area, groomed stripes, orange edge poles) along the lift in
  the Slope's place; the Base Station renamed the Car Park (snowy asphalt); the one-square ski
  lift retired (art kept). The cable drawn by code between consecutive pylons, the chairs hung
  from it, bobbing out of step with whoever sits on them. GEN-103 (`brokenLift` in every case
  check); wording in ten languages (agent drafts); art: pylon, ski chair, piste and snowy
  asphalt floors, PixelLab 35 generations (Art.md 20). Packs made again: the 98 Ski Slope cases
  of the Christmas pack changed (10 of them the book's), nothing else. Tests
  `test/gen/ski_lift_test.dart`, `test/widgets/ski_lift_view_test.dart`, board_life_test;
  pictures output/scratch/more77/.

## A batch of small rulings: window seat, train seats, Sledge Hill, bar counter, vanity, noses, top spots, Romanian (2026-12-13 afternoon, worktree agent)

- **Window seat** (B-12 option B): the seat still moved onto its wall, its own pane cut at the wall
  line's inner edge (`BoardObjects` clip), the wall's window drawn as every other window
  (`CaseGrid._openings` no longer skips it). History.md.
- **Train seats** (B-19 option B): two or more in a row of their area face each other in turn,
  one drawing and its mirror (`facingPairKinds`, `pairFacing`, `variantsOf`); one alone turns
  to the nearer wall; `train_seat_2`'s back corrected to the left.
- **Sledge Hill**: no decor (snow mounds out of `board_decor.dart` and assets; drafts kept;
  `install_hills.py` skips them).
- **Bar counter standing v2**: three taps (edit_image_pro_flash); **vanity unit standing v1**:
  redrawn with its mirror on the left (pro flash 64 x 128), the vanity unit backed. Old drafts
  in `sprites/pixellab/replaced/*_r9`.
- **Vintage nose north**: v1 kept for later; the 2-wide noses are only on `bravo-borders`, so
  nothing changed in main.
- **Top spots** (the owner's note on the toy counter): `assets/art/top_spots.json`
  (`tool/make_top_spots.py`), several points per blank counter or table drawing (86), where a
  top's foot stands, measured on the surface and checked on its pixels; the tops placement takes
  the free point nearest each part's middle (`lib/widgets/top_spots.dart`). The toy counter drawn
  blank (PixelLab took its bears off) with its teddies as its own tops (`tops/teddy_bear`, `_2`).
- **Romanian** (the owner, a Romanian speaker): "Era în aceeași zonă cu încă o pisică." / "Nu
  mai era nicio altă pisică în zona ei." for the count of the others; no "pisică femelă" there.
- Tests: `rulings_1213_test`, `top_spots_test`, `midday_rewordings_test`; facing, variants and
  decor tests follow. PixelLab 48 generations. Pictures: output/scratch/more78 (`compare_*.png`,
  `spots_all.png`, `compare_drawings_bar_vanity.png`).
- **Late additions the same afternoon:** the solved line puts the find "on" a staff counter in
  every language (harmless now that "behind the counter" is to go; `find_on_counter_test`); the
  reflection clip test (main already clips reflections to the water; the shore fringe of
  input/reflection_grass.png is the walls branch's, noted in TODO); the standing bamboo redrawn as
  an upright clump (input/bamboo_raft.png; PixelLab 18 generations, 66 in all this batch).
## Nobody behind the counters (2026-12-13 afternoon, worktree agent)

- **GEN-099 retired** (owner: "Let's drop the "behind counter" and replace it with "beside
  counter" because it is too confusing", then "Make sure nobody can be placed behind, only
  beside. It looks weird"): the seven counters where staff stand (`staffCounterKinds`, was
  `behindKinds`) block their squares in Detective and Christmas cases; Cats keeps them as
  furniture tops. `ObjectKind.behind`, the case text's `behind`, `behindFault` (now
  `staffCounterFault`), the behind wording and the card "Behind" in ten languages, and the
  board's low counter with the lifted head are gone. The drawings, the tills facing the staff
  and the straight ones lying only across stay. History.md, GameRules.md, Glossary.md,
  Settings.md, Levels.md, GEN-046, GEN-099.
- **Lessons 8 and 9**: their bar counter written `block`; nobody stood on it, so no lesson
  text, statement or solution changed. The lessons' cat test exempts the staff counters.
- **Packs made again**: 739 of 3600 cases changed (Very easy 57, Easy 73, Normal 88, Hard 73,
  Expert 78, Very hard 81, Christmas 289, Cats 0); book cases rewritten.
  `test/gen/staff_counter_test.dart`: no shipped case puts anyone on a staff counter.
- **Two faults the new packs showed**: Expert 144 (a liar case) had its empty-board hint walk
  place another person first, since the hint took its person from `solveLogic`'s order while
  the walk is told from `solveLieLast`'s (R10 b); `CaseSession` now takes a liar case's hint
  person from the lie-last order (GEN-052, GEN-026 both hold). `christmas_test` accepts "at the
  Bus Stop" in the solved line.

## Case list pictures cached, a Book filter, critter rules, flat Hills decor (2026-12-13 evening, worktree agent)

- **Pictures as images** (owner: with "Hide grids" off the list scrolled "very laggy"; each row
  built a live `CaseGrid`): `CasePicture` draws the still board once (`paintStillBoard`, the
  grid painter with no life, hint, glass or entrance) into a `ui.Image` at the row's size times
  the device pixel ratio, with two squares of room above for the tall drawings of the first row;
  `CasePictureCache` keeps 150 (LRU, clones handed out, one picture per slot so a solve or the
  heads/letters switch replaces it); the queue draws one after each frame, a row asks only once
  the list moves slowly enough; a faint placeholder and a 180 ms fade (none with reduced motion).
  The Book page and Recent use the same widget. Measured in a widget test (JIT, the UI thread's
  share only, `test/support/picture_scroll_bench.dart`): rows seen before 5.9 to 2.6 ms a frame,
  first sight 12.7 to 14.9 ms (there the test rasterises on the UI thread, which a phone does on
  its raster thread). No device measure (no adb on this machine).
- **Book filter**: Any / From the book / Not from the book under "Hide grids" (APP-UX-040).
- **Critters**: never resting with a foot in a square a person holds; one at a time per grid,
  a critter's visit that would meet a shower's snail left out.
- **Seagull**: its look at 560 ms a frame (`Critter.stopMs`).
- **Hills**: `floors/dunes` and flat decor only (`decorFlatThings`), by `tool/pixellab/flat_decor.py`;
  no PixelLab generations. Pictures: output/scratch/more81.

## Walls round 5 (the walls build r3): no sunlight, rooms walled at the edge (2026-12-13, worktree agent, branch `bravo-borders`)

The owner on walls_branch_r2.apk: "The light parallelograms look weird, I think we should take them
out. There should be walls on the edges of the grid." (rooms only). Main merged into the branch
first (Art.md: the borders section is now 21).

- **No sunlight**: the windows' light patches on the floor removed (`paintLight`, `sunlight`).
- **Rooms walled at the board's edge** (R6 amended, docs/Borders.md 10): the planner gives a room's
  outline edges its outer wall (face, side cap, lip; train cars excepted), the painter lays them
  (a side cap on the west edge, the face over the room's own floor, a window there opening on
  `daylight`); the outdoors stays open.
- **At the edge**: heads over the walls; the lip on the bottom edge drawn under its row's objects.
- **The shore** (owner, 13:51, input/shore_sawtooth.png): soft scallops that drift (two sine waves
  on the whole line, no sawtooth), the water's outer corners rounded (20 px), its inner corners a
  quarter disc of bank, the foam never over a bank.
- **Inside a car** (owner, 14:12, input/train_inside.png): the shells drawn before the objects, so a
  car's seats and tables stand over its rim, the heads over both. **The posts**: the street lamp,
  street clock and lantern stand 0.4 of a square up (`postLift`), rising into the square above and
  over the column numbers in row 1; the floor lamp left as it was (a question).
- Tests: `border_plan_test` (rooms walled on the outline, the outdoors not), `border_paint_test`
  (the cap and the top face on the edge, the garden open, a head over the edge wall; the shore's
  curves, drift and corners); `train_inside_test` (the seat over the rim, the lamp over the
  numbers). Pictures:
  output/scratch/more79/. APK: output/apk/walls_branch_r3.apk.

## Walls round 6 (the walls build r4), 2026-12-13, worktree agent, branch `bravo-borders`

Main merged first (the ski resort, the batch of rulings, top spots; the branch's engine-window
requirement renumbered GEN-104, main's GEN-103 being the ski lift; the window seat's window now
drawn in its wall as main ruled, B-12 B; packs made again).

- Every wall across centred on its line (outer face 15/29 above, lip 9/18), not on the edge or
  against a car; the stations' stone walls across solid as the lip with a foot shadow; land/land
  fringes toothed 3 to 8 px again; no rails down the middle of a car (the engine's floor opaque);
  the ladybird and the rat face the way they walk (`drawnLeft`). docs/Borders.md 11.
- Grid numbers under the grid and on its left only, the margins kept (APP-UX-010, its own commit).
- Tests: `border_paint_test` (the walls straddle their lines), `critters_test` (every walker faces
  its way), `ink_test`, `tabs_test`. Pictures output/scratch/more80/r2/. APK:
  output/apk/walls_branch_r4.apk.
- The z-order (owner, input/zorder_bottom.png): the lip on the board's bottom edge in front of its
  row's objects, its windows open on the room; THE order in docs/Borders.md 12; the audit of every
  place (output/scratch/more80/audit); the side walls' mockup A/B (output/scratch/more80/side_walls.png).

## The final walls round (round 7), 2026-12-13, worktree agent

- Main's merge of `bravo-borders` through the gates: one failure, the words test's witness lacked
  English's "Parcels Office" (a comparison on the Parcels in the merged pack).
- One wall per boundary: a wall down the board one cap, one material, centred on its line (inside
  only on the board's edge and against a car); no party-wall strip in a face. No wall shadows at
  all (APP-UX-037 item 4 and the faces' and lips' foot shadows). Corners closed: a wall down the
  board lengthened to the walls across it meets (`sideSpan`). The bottom wall on the edge whole,
  its windows opaque panes. Side walls A kept and tested. docs/Borders.md 13.
- Tabs, rule 6 of APP-UX-008: off the heads to a free corner, never beside another name; 2104 over
  a head of the solved packs before, 265 after.
- Water corners: straight banks and foam stop at an outer corner's curve, which meets each bank at
  its depth; toothed land edges taper to nothing at the water (easy-111).
- The corner bench opening upwards: its downward drawing turned a quarter (`turnedFromSouth`).
- Tests: `zorder_test` (the layers pair by pair, critters under heads), `tab_corner_test`,
  `corner_turn_test`, `border_paint_test` (the taper), `grid_light_test`. Pictures
  output/scratch/more82/ (before/after, easy-111 living, four contact sheets of every place). APK:
  output/apk/main_final_candidate.apk.

## The candidate's faults (2026-12-13 evening, worktree agent)

- The wall between the Station Cafe and the Waiting Room (Detective Normal 103): planned and drawn
  all along, the warm stone unseen on the planks; solid walls between two rooms (no car) have a
  pale line under the cap, a darker face and a dark foot, side caps dark edges and a pale line
  (`betweenRooms`, `roomWallLight`). Every station room pair of the packs is walled (train,
  snowtrain, the Vintage train, wintercity). docs/Borders.md 14.
- The hint's small letter discs never cover an area name (`smallMarkSpots`): the block leaves the
  lower right corner for the first place clear of every tab (Hard 7's "Engine").
- "Loading…" on the paper over the main page while the art loads (`LoadingCover`, APP-UX-021);
  new copy `loadingArt` in every language (English proposed, the rest agent drafts).
- Tests: `border_paint_test`, `border_plan_test`, `hint_chips_test`, `loading_cover_test`.
  Pictures output/scratch/more84/. APK: output/apk/bravo_candidate_2.apk.

## The tall drawings redrawn low (2026-12-13 evening, worktree agent, round r9)

- The owner's choices (input/tall_choices.txt, output/scratch/more83/tall_objects.html): the 35
  drawings marked Regenerate redrawn front-on to rise at most about a quarter square (16 art px) so
  they hide nothing behind them: trunk stacks, mail sacks, wardrobes, pastry case, bunk berth,
  piano, bookcases, display cases, barrier, fallen tree, ski rack v2, blackboard, larder shelves,
  coffee bar, toy rack, clothes racks, wrapping table (its frames made again), log piles, two-seat
  sofa, long sofa, steps, park bench v2, cargo pallets (sacks, no crates), skylight (exactly 128 x
  64), the bank teller blank (medium oak) and the lantern (its head on a wrought iron post, same
  height; its old flame frames retired, the view flickers its flame pixels).
- New apartment stairs (`wide/steps_stairs_*`), chosen by the area: `areaDrawings` in
  lib/widgets/art.dart, the Stairwell; `Art.long(style:)` falls back to the kind's own drawings.
  `art_test` checks it.
- `install_art.py` and `install_dropins.py` take `--only <targets>`; install_dropins pairs each
  target with the still install_art gives it (the lantern's v2 was being laid as objects/lantern).
- PixelLab: 3,372 generations at the start, 3,001 at the end (371 spent, Pro Flash at 5 or 6 an
  image). Old drafts in sprites/pixellab/replaced/*_r9; every new picture has its .md; check_art
  passes (one warning: steps v2 small). Pictures output/scratch/more85/.

## Part B: the still-used drawings out of the game or redrawn low (2026-12-13 night, worktree agent, round r10)

- The owner's choices for the 73 drawings still used somewhere (input/partB_choices.txt; usage in
  output/scratch/more83/partB_usage.html). Keep: nothing done. Move to sapphire and delete: every
  use re-pointed first, then the files taken out (47 with the bank teller counter's unreachable,
  tall h3 and h4) with the old book-only `wide/cargo_net` and `wide/window_seat` ("In principle
  delete the old low-pixel ones"): 0.2 MB.
- Re-pointing: `Art.wideName` (lib/widgets/art.dart): the kind's first drawing is `wide/<name>`
  where it is still there, else its board drawing `_h1` (`_ne1` for a cornered kind), else that
  way's blank (the bank teller, canteen and till counters, whose drawings with things on top left);
  `Art.wide`, the glossary card, the books' "What you will see" page (book_test writes the name) and
  `Art.long` for a way with no drawing of its own use it. The plank bridge's card and page show
  `plank_bridge_h` and `_v` (`Art.objectName`). The long desk's h2 became its h1. The Steam Train's
  mail sacks and trunk stacks are now copies of the shared drawings (GEN-095 keeps a Vintage copy);
  the Grand Hotel's reception desk and the station's till counter take the shared blanks. perches.json, top_spots.json,
  sizes.json and prompts.json `existing` lose the names of files no longer there.
- Redrawn low by PixelLab (create_object_pro_flash, one direction, the kind's kept drawing as style
  image, canvas 128 x 80 so the rise stays under 16 art px; installed with `install_art.py --only`):
  bed, blackboard, bunk berth, feed bin, larder shelves, long sofa, mail sacks, pastry case, piano
  and cargo pallet h2; tool bench h1 and h2; vanity unit h1 and h2 (none of its lying drawings was
  left); the two luggage racks, empty (64 a square; luggage is its own kind). Highest rise 9.
- The display case (owner, TODO): the four drawings redrawn with earrings, bracelets and a brooch
  instead of a red gem; lesson L34 in docs/ArtPipeline.md. Scan of the installed drawings'
  descriptions for find lookalikes: the market stall v2 (a framed picture), the safe v2 (a key
  handle), the phone boxes (a small crown), left for the owner.
- The drafts the owner moved out are `status: "not ok"` in their .md, so a full install never lays
  them again (a later draft moves up: the long desk's v2 is its h1).
- `test/widgets/art_files_test.dart`: no code, tool or art json names a drawing that is not there;
  the removed stay out; every kind of every place (the Vintage ones too) has its glossary drawing,
  its books' drawing and a drawing for every way it lies. `test/explore/glossary_shots_test.dart`
  pictures the cards (RUBY_SHOTS). Pictures output/scratch/more86/.
- PixelLab: 3,001 generations at the start, 2,859 at the end (142 spent: 24 images, four of them
  second tries: the blackboard came as a campfire, the larder as a fruit crate, the piano as a rug,
  the first long sofa white).
- The plank bridge card (owner, input/plank_bridge_card.png): the drawing and its placement were
  centred; the shore drawn into the water's square on the bank side made it look shifted over the
  grass, so a bridge is centred on the water that shows (`BoardObjects._bankShift`). The card from
  a long press takes its drawings from `BoardObjects.layout` (exactly the board's), the glossary
  card the kind's board drawing (an L's `_ne1`: the kitchen corner counter's card showed an older
  first drawing). `art_files_test` checks both over every kind, and that every object drawing is
  centred across its canvas (frames together, two pixels): only the upright fence v1 was not
  (moved to the middle).

## Drawings by area: the station chair and the area-fit audit (2026-12-14, worktree agent, more89)

- The owner, 2026-12-13 13:39 (input/station_chair.png): "The Chair in the station room should look
  like a station area specific chair". The train seat in the Waiting Room of the three stations is
  drawn as linked wooden waiting-room seats (v1) and a wooden station bench (v2),
  `objects/train_seat_station(_2)`. `areaDrawings` (lib/widgets/art.dart), until then for long
  kinds only (the Stairwell stairs), now chooses one-square drawings too (`Art.object`,
  `objectName` with a style) and a table's blank (`Art.blank`, `blankName`, the area's `_2_blank`
  for an odd variant). The seats of the Waiting Room alternate their drawings (front views, no back
  to turn); in the carriages they still face each other in turn.
- The standing rule ("In principle, the objects design must be representative of the design
  specific in their compatible destined areas"): every kind of every place listed with its areas
  (147 in two areas or more) and its drawings looked at. Drawn and wired: stadium seats for the
  Arena's Stands, a summer market stall for the Spice Lane, the Tea Stall and the Food Court (the
  stall's second drawing has Christmas garlands), an office desk for the office, police, post-room
  and arena areas (the pupil's desk). Fourteen more listed for the owner with thumbnails:
  output/scratch/more89/area_fit.md and area_fit.png. Lesson L35 in docs/ArtPipeline.md, a line
  in docs/ArtSpecPixelLab.md 4.
- PixelLab: 2,859 generations at the start, 2,819 at the end (4 calls of 16 candidates). Drafts
  and their .md in sprites/pixellab/raw; check_art passes. Before and after boards (easy-031,
  easy-019, christmas-easy-068, christmas-huge-094) in output/scratch/more89/. No pack changes.

## Random cases follow the filter; Recent's rows as the Book page's cards (2026-12-14, worktree agent, more90)

- The owner, 2026-12-14: "Generate a random case" uses the mode's filter. While the filter has
  places or sizes, the case made on request is drawn among them: its place one of the chosen
  places that holds the shape, its grids one of the level's own shapes chosen (`randomConfigFor`
  with `places` and `sizes`, GEN-105); a field that leaves nothing in that level is let go; no
  filter, the draw of before seed for seed (no pack changes). `ReadyCases` reads the filter: a
  case made ahead is taken only when it passes; one made now goes to
  `RandomCases.filteredInBackground`. "Generate another" on a random case follows it too.
- Random cases were already in Recent with their text; a test now makes one with a filter on, from
  the level button, and opens it again from Recent as a random case of its level.
- Recent's rows are cards as the Book page's (APP-UX-042): the board picture at 112 px from the
  picture cache (solved when solved), whatever "Hide grids" says, the name in bold over mode and
  place, and the lists' row end (`caseRowEnd`): the find once solved, the hourglass of a case left
  half done. Picture: output/scratch/more90/recent_1.png.

## The final bravo batch (2026-12-14, worktree agent)

- Heads in depth order, capped at a quarter (the owner's "capped" mockup of
  output/scratch/more87): the front walls below a head's row and the objects of lower rows rising
  into it take the head out of its lowest quarter only (`headsInDepth`, `head_depth.dart`); a head
  in a train car, under the glass or on paper stays whole. docs/Borders.md 12; `heads_depth_test`.
- Swimmers: a person in the water with nothing under it bobs one art pixel, slowly, each out of
  step, with flat rings spreading round it in four steps (one still ring with motion off;
  `swims`, `swimBobAt`, `ripplesAt`, `paintRipples`). Reflections only where every square directly
  below is the same floor (`floorBelow`): none on the last row or over land. `swimmers_test`.
- Low edges on their boundary at steps (cat-easy-019, the owner's pier neck): strips owned below or
  right mirrored, outer corners filled beyond the curve with the ground across, inner corners into
  the corner point (`round_corners.py`); a deck's piles only over water and ice, its plank alone on
  land (`deck_land_edge`). Two areas on one grass ground parted by the bush line; the Summit roped
  off with orange posts (`marker_poles`). docs/Borders.md 15.
- Windows of every wall glass (a sheen and two streaks over the floor seen through; a wall down the
  board's window was a solid sill). The crawlers seen from above cast their shadow under their body;
  the dune, the snow bank and the snow pile cast none (`flatKinds`).
- L drawings: the corner sofa opening to the top left its downward drawing turned (backs outside);
  every unturned L laid to cover its squares (the kitchen corner counter's top row looked free).
  Sheet of every L kind in four corners: output/scratch/more88/L_sheet.png.
- The glossary's small grids numbered below and left only; "Row and column" says "written below and
  to the left of the grid" in ten languages (nine agent drafts). A grid word of a statement (column
  N, row N, corner, edge) lights its squares and its card shows only its text (`gridWordSquares`,
  `showTermLit`). Every ski chair one drawing.
- Pictures: output/scratch/more88/ (`*_before_vs_after.png`; living boards at 0.6 and 1.4 s;
  `ell/`; the owner's generated beach cases rebuilt in `bravo_shots_test`). Not done this round: the
  "beside" wording (hint step, card, statement phrase) and the straight multi-square drawings drawn
  low in their frames (see TODO).

## Drawings cover their squares; "beside" says its area (2026-12-14, worktree agent, bravo final round, more91)

- Footprints (owner, 2026-12-14 00:22 and 01:17: every drawing visibly covers exactly the squares
  it blocks; the snow bank fills its squares). Of the 417 straight two- and three-square drawings
  on the grid of 64, 348 left free floor on their squares (content starting up to 116 art pixels
  below their top, or ends 10 to 30 pixels short). `tool/pixellab/fill_footprints.py` stretched
  346 of them by nearest neighbour (frames with their stills): ends to 3 pixels of the canvas, a
  lying drawing's top to 2 below its squares, a standing one's top end to 3; at most 1.6 times an
  axis (heaps more: the snow bank 2.2, the haystack and park bench 2, the log pile 1.8, the
  tractor 1.7). Left: the rafts (protected), the window seat (on its wall), and the surfboard and
  lane rope lying are stretched along only (thin by nature). Three standing drawings were too
  short to stretch and were redrawn by PixelLab (pro flash 64 x 192, 18 generations): the bus v2,
  the park bench v2, the steps v1 (drafts and .md in sprites/pixellab/raw, the old ones in
  replaced/ as `_r11`). Top spots and perches remade; a counter's top stands on its spot or a
  step down from it (`top_spots_test`). `footprint_art_test` holds every such drawing to six art
  pixels. Contact sheets before and after: output/scratch/more91/footprints_01..15.png. Corners
  not touched.
- "Beside" (owner, 2026-12-14 00:26, input/beside_same_area.png, and the refinement; GEN-106): a
  statement about being beside an object, not beside one or on exactly N sides adds ", in the
  same area as the plank bridge" where an object of that kind borders another area one can
  stand in (`besideCrossesAreas`); a hint step names such areas ("The **Path** is another area,
  so its squares are not **beside** it.", `besideOtherAreas`); the 'beside' card says "in the
  same area; across an area's border it does not count". Every language (agent drafts outside
  English). No case changes; the books' text follows from the engine.
- L corners cover their squares (owner, 2026-12-14 00:22, input/kitchen_L_offset.png: the
  kitchen corner counter on rows 3-4 drawn half a square low, its top row free-looking): 60 L
  drawings remapped by `tool/pixellab/fill_ell_footprints.py`, piecewise on each axis (nearest
  neighbour): outer edges to three art pixels of the squares' sides, the inner edges of leg and
  arm onto the line between the squares, what shows above the top (a tap) kept as a small rise.
  Kitchen corner counter, corner sofa, corner bench, corner desk, corner cafe counter, hedge and
  flower bed (frames with their stills); fence and reeds left. Top spots and perches remade.
  `ell_footprint_art_test` measures the same edges within six art pixels. Sheets of every L kind
  in the four corners before and after: output/scratch/more92/.

## The owner's findings 18 to 25 (2026-12-14, worktree agent, bravo final 4, more93)

- Floors calm (18, 19): the snowy path and the snowy forest redrawn by PixelLab (`create_tiles_pro`,
  "calm, very low contrast"), dimmed under the snow, the forest a pale pine green; cobbles redrawn;
  straw, meadow, metal, rock, forest at half their contrast (`tool/pixellab/calm_floors.py`, the old
  ones kept as `sprites/pixellab/tiles/r11/was_*.png`); check_art.py reads `assets/art/floors` as
  floors. ArtPipeline L36.
- Floor styles (22, 23, 25): `floors/wood_2` (ash), `wood_3` (herringbone), `carpet_2`/`_3`, `tile_2`,
  `stone_2`, `metal_2`, `deck_2`, `festive_carpet_2`, `straw_2`; `floorStyles` gives touching areas of
  one floor different drawings; `floor_styles_test` over every pack case.
- Every lamp flickers (18): every light kind is a fire kind; `glowFrames`/`lightFrames` for a
  drawing with little or no flame; `lamp_flicker_test`.
- Walls (18, 20): one level along a room's wall line (`_insideLines`); a front window shows the
  room's floor; weather clipped off the walls' bands (`wallBands`, `behindWalls`); edge windows the
  mode's page colour (`BorderPainter.page`); `findings_18_20_test`. The Piste's poles removed (19).
- Cats' names (21): `catCast`, `CaseSession.told`, one table per language; `cat_names_test`.
- Apartment stairs (24): `wide/steps_apartment_h1/_h2/_v1/_v2`, the Stairwell's area style.
- PixelLab: 48 generations (two tile sheets, three pro flash objects). APK
  output/apk/bravo_final_4.apk.

## Pine Point; "in its area"; the bravo release candidate (2026-12-14, worktree agent)

- The frozen lake's "Island" is "Pine Point" (owner, 2026-12-14): the area key in
  `lib/data/christmas.dart`, "on" in English, and each language's name (agent drafts):
  Kiefernlandzunge, Punta de los pinos, Pointe aux pins, Punta dei pini, Sosnowy cypel, Promontório dos
  pinheiros, Promontoriul cu pini. Critters, sprite notes and docs follow. The Christmas pack
  regenerated (its case text names the area) and the book cases rebuilt.
- "Beside" where the statement already says "the" object: ", in its area" ("She was beside the
  round rug, in its area."); with "a" it stays ", in the same area as the plank bridge" (owner,
  2026-12-14; GEN-106). Every language: in its area, the pronoun agreeing with the object where
  needed (agent drafts). `beside_area_test`, `definite_article_test`.
- The Romanian cats' names listed for a native check: output/scratch/ro_cat_names.txt.
- Release APK output/apk/bravo_rc.apk.

## Cat names reviewed with ChatGPT; bravo rc2 (2026-12-14, worktree agent)

- The owner rejected the Romanian Bianca, Ema, Ionuț, Iris, Jasmina and Jimmy and asked for all
  the languages' cat names to be reviewed with ChatGPT (typical, gentle pet-cat names, the right
  letter and sex, not people's names). Two rounds per language; the agent decided where they
  differed (trademarks out: Felix, Hobbes, Elmo, Binx, Figaro in English, Hobbit). Every
  `<lang>_cat_names.dart` rewritten, the English (UK) keys in `lib/engine/cat_names.dart`
  changed (the looks' names Amber, Inky, Luna, Biscuit, Casper, Kipper kept), the Polish forms
  in `pl_people.dart`. Record: docs/features/Translation.md, "Cat names"; lists:
  output/scratch/cat_names_all.txt. No pack or book changed.
- Release APK output/apk/bravo_rc2.apk.

## Board scenes on the mode doors; bravo rc3 (2026-12-14, worktree agent, more94)

- The owner's ruling of 2026-12-14: the three door pictures of the main page are tiny board scenes
  that show the rule under them (APP-UX-017). Each is a small case of `lib/data/door_scenes.dart`
  (three rows by four, its silent piece in the solution and not shown) drawn by `CaseGrid` with
  the new `scene` (no crosses, no area names, nobody selected, the grid lines at 35%) and `tints`
  (rows and columns washed under the people), in `DoorScene` (`lib/widgets/door_scene.dart`), at
  `ModeDoor.pictureSize`: the doors keep their sizes upright, small and on their side.
- Detective: Anna inside the Living Room beside its door, Ben in the Garden, rows and columns in
  gold and blue; the floor lamp breathes. Cats: a cat on the Orchard's meadow beside the Pond
  (closed), a duck bobbing, the water rippling. Christmas: Frosty on the Snowy Lane below the
  Bakery's door, fir tree, lantern, sledge; the id `door-frosty` snows from the start (the first id
  tried, `door-christmas`, has no weather).
- Tests: `test/widgets/door_scene_test.dart` (the scenes read and show their rule; each door builds
  its scene, alive, and still with reduced motion; the main page at 412x915, 360x780, 915x412);
  `doors_test` checks the scene in place of the drawing. No pack or book change.
- A scene's clock follows `BoardLife.allowed` as it changes (the start-up test of `edges_test`
  turns it off after `main` turned it on, or the doors never settle). `GridMarks` moved to
  `lib/widgets/grid_marks.dart` (exported by `case_grid.dart`), which stays under 2000 lines.

## Seven area variants: station clock and barrier, cafe lamp, back-room cupboard, hall coat rack, stable and pier fences, gym net (2026-12-16, worktree agent, more99)

- The owner, 2026-12-16 (TODO, "keep or draw an area variant, per row of area_fit.md"): the seven
  clearest misfits of output/scratch/more89/area_fit.md drawn as DRAFTS and wired by area in
  `areaDrawings` (lib/widgets/art.dart): the clock in the Ticket Hall and Waiting Room (a longcase
  regulator, a pedestal clock), the barrier on the Christmas station's Platforms and in the
  Station Hall (painted station green, a railing), the reading lamp in the Cafes, the Bistro, the
  Bookshop, the Rental Hut and the Chocolate Shop (a table lamp on a cafe sideboard), the wardrobe
  in the Laundry, Basement, Store Room and Tack Room (a pine cupboard, a metal cabinet), the
  clothes rack in the Halls and Landings (coat racks, lying across only), the fence in the Stalls
  (stall boards) and on the Pier and Jetty (a rail, a rope), the volleyball net in the Gym (steel
  posts, no guy ropes). The Pantry and the Cellar of area_fit.md no longer list the wardrobe; the
  Basement does. The other seven wait for after bravo.
- PixelLab: 2,687 generations at the start, 2,657 at the end, 3 calls (the clocks and lamps at
  64, the cupboards and coat racks lying and standing at 128; all four standing candidates came
  out turned or as front views and were not used). The rest free: the barriers, nets and standing cupboards recoloured from the
  kinds' own drafts; the fences drawn in code (docs/Art.md 23). The long ones stretched over their
  squares by fill_footprints.py. Drafts and their .md in
  sprites/pixellab/raw, check_art passes (two "small" warnings, as their sources).
- `art_test`: a long kind's area style may be drawn across only (`acrossOnly`: the coat rack, the
  gym net), standing it shows the kind's own. Before and after boards of thirteen pack cases,
  the contact sheet `new_drawings.png`, the candidates and the scripts in
  output/scratch/more99/. No pack changes.

## The open items before bravo, by the owner's multiple choice (2026-12-16)

- The case played last, left half done, shows a pulsing magnifying glass over the question mark
  at the end of its row (owner: "only the last played, but pulsating magnifying glass over the
  question mark"); the other started cases keep the hourglass. `ui/mark_last` drawn by the agent
  (`tool/draw_last_icon.py`, the question mark of `mark_started`, the board magnifier's brass);
  `StartedMark(last:)`, `Recent.isLast`; the level lists listen to `Recent.cases`; the Recent
  page's first row. APP-GAM-012; `started_mark_test`.
- The window copy draws the object behind as the board does: ridden (a seesaw tilts) and moved by
  its car's bob and its float's lift (owner: "fix before bravo"); `paintOnSquare(ridden:, shift:)`,
  one shift for the board's loop and the pane. docs/Borders.md 12.4; `window_copy_test`.
- The z-order pairs the audit of 2026-12-15 left untested (owner: "now, before bravo"):
  `zorder_test` (the critter row by row; the shade between the objects and the heads; the rain
  between the heads and the crosses, read off the calls with the canvas's transform followed),
  `front_window_test` (front and side windows are holes). docs/Borders.md 12.5.
- The ship's Deck item ticked (its rope coil, life ring and ventilator were drawn on 2026-12-15).

## The station ticket gates, the wine rack, the back-room cupboard turned to the room (2026-12-16, agent, more100)

- The barrier in the station areas (Platforms 1 to 3, Station Hall) was the road-works barrier
  painted green, a green plank on the board (owner: "why is it green???"). By his choice "Ticket
  barrier", the four `wide/barrier_station_*` are PixelLab drafts of a line of ticket gates: grey
  steel cabinets with turnstiles, pale cabinets with glass flaps; lying and standing. 2 calls at
  128, 20 generations (the first call's lying ones came out slanted and were not used; the second
  took the first's standing ones as style images). Each drawn two squares long and made three by
  repeating one gate module of its own (`output/scratch/more100/extend.py`), then
  fill_footprints.py. The green ones in `sprites/pixellab/replaced/*_2026-12-16g`. docs/Art.md 23.
- The wine rack (owner: the racks "look like walls") redrawn by PixelLab, two looks
  (`objects/wine_rack`, a cabinet of lying bottles with upright bottles on top; `objects/wine_rack_2`,
  an open ladder rack), 1 call at 64, 10 generations; the R26-6 draft in
  `sprites/pixellab/replaced/wine_rack_r26_2026-12-16.png`.
- The back-room cupboard standing in Cats Easy 178's Laundry showed its doors to the right wall
  (owner: "facing the wrong way"): the area drawings `wide/wardrobe_backroom_v1`, `_v2` were
  missing from `drawnBacks`, so they were never mirrored (the wardrobe's own standing drawings
  were listed and turn rightly). Listed, Back.left; the larder shelves standing (drawn from the
  side, open to the right) are backed and listed too. `facing_test`: the case, and every area
  drawing of a backed kind listed as its kind's own are. No other standing kind has a side front
  (looked at over all 180 standing drawings, `output/scratch/more100/candidates/all_standing.png`).
- PixelLab: 30 generations in all. Pictures: output/scratch/more100/ (contact_sheet.png;
  compare_ticket_gate_* of four Christmas cases, compare_wardrobe_wine_cat-easy-178.png). No pack
  changes.

## A table's tops rise over the wall (2026-12-16)

- The owner (output/scratch/more99/compare_reading_lamp_cat-easy-052.png): "the POS payment
  machine is cutoff the top. Did we fix that?" It was not: a Cafe's shallow counter still cut its
  card reader and its till, at the wall and at the counter's own drawing. His choice: "Let it rise
  over the wall". `_topCut` and `paintLayout` (board_objects.dart): no cut at a wall between two
  areas nor at the table's drawing; the board's top frame still cuts (A-18); the choice of top
  measures the real cut. board_audit_test; output/scratch/more101/card_reader_before_after.png.


## The player audit's F1, F2, F6 and F7 (2026-12-16, agent)

The owner's answers to output/audit_2026-12-16/report.md (multiple choice). No pack changes.

- F1 "Only after a move": a case enters Recent, and becomes the case played last (the pulsing
  glass on its row), at its first move, not when opened or a solved one looked at. The engine
  counts the moves (`CaseSession.moves`: a placement, a lift, a cross, a stroke, Undo, Start
  again; a board put back is none); `BoardKeeper` notes the case at the first keep after one and
  ticks it solved; `Recent.noteOpened` is gone. The ruling of 2026-12-13 ("opening a map should
  push it to the last played queue") is superseded (docs/History.md). Tests: started_mark_test
  (opened and left: Recent and the glass unchanged; a move moves them), filters_recent_test,
  saved_board_test (the moves).
- F2: a half-done case's picture shows the pieces placed so far, on Recent and in the lists with
  grids shown (`CasePicture.board`, the kept board put back by the engine, in the picture cache's
  key); `SavedBoards.left` rebuilds the lists once a case is left with its board changed.
  half_done_picture_test.
- F6 "Tag stays in its area": a tab standing on a bottom wall stands on top of it, on its area's
  floor (`tabFeetOf`, area_tabs.dart, from the borders plan); up a column the wall's height comes
  off the run (narrower, a square more, or hanging from the column's top, before a cut). The
  audit's "Cave" (Detective Very easy 3 solved) now on the cave's floor. tab_corner_test: the
  case, and a sweep of every solved pack case in English and Romanian (no tab off its area or on
  a wall); tab_place_test updated; tabs over a head 278 -> 266; Romanian cut names 24 -> 18
  (English 0). APP-UX-008, docs/Borders.md 13.
- F7 "Dash while typing": the Book page's box shows "904-855" as the digits come, pasted with or
  without its hyphen the same; deleting the hyphen alone deletes the digit before it
  (`bookCodeAsTyped`, the engine; `BookCodeFormatter`, book_screen.dart). book_code_test,
  book_screen_test. APP-UX-035, docs/features/BookCodes.md.

## The service desk's standing blanks redrawn whole (2026-12-17, agent, more104)

- Found 2026-12-17 (output/scratch/more102/cut_tops_raw_vs_installed.png): the service desk's
  standing blanks (`wide/service_desk_v1_blank`, `_v2_blank`) were PixelLab drafts that ran off
  the top of their canvas, so a desk standing down a column showed its far end cut flat. The
  owner's choice: "Redraw standing". Both redrawn whole by PixelLab (create_1_direction_object at
  128, the two lying blanks as style images): honey wood with iron brackets (v1), a pale cream
  top over dark red-brown slats (v2), as the lying blanks; laid by
  `output/scratch/more104/install_desks.py` (install_art.lay) and stretched by fill_footprints.py.
  The cut drafts in `sprites/pixellab/replaced/*_2026-12-17cut`. The toy counter's standing
  drawings were checked and are whole (redrawn in the audit of 2026-12-12): not touched.
- `standing_top_art_test`: no standing drawing of `wide/` shows a raw draft that runs off its
  canvas's top; eleven other standing drawings still do (bamboo, beach grass, footbridge v1,
  planter v1, reception desk v1, seesaw v1, shop counter, wagon v1), listed in the test and
  left for the owner (TODO).
- PixelLab: 22 generations (two pro flash tries at 64 x 144 drew a person behind the desk and a
  potted plant, not used; one call of four at 128). Pictures: output/scratch/more104/
  (old_vs_new_service_desk_standing_blanks.png, compare_* of five Cats and Christmas cases). No
  pack changes.

## The other standing drawings cut at the top, judged and redrawn (2026-12-17, agent, more105)

- Owner 2026-12-17: "Redraw the 11 cut ones" (where not cut on purpose). Each of the eleven of
  `standing_top_art_test` judged by eye (output/scratch/more105/work/raw_sheet.png): cut by fault
  and shown in the game: `planter_v1` (the box and plants cut flat), `seesaw_v1` (a log running
  off the top; it also read as a log, not a seesaw), `wagon_v1` (the bed cut), `footbridge_v1`
  (planks off both ends, no end posts). Not a fault: bamboo v1 and v2, beach grass v1 and v2 (leaf
  tips and blades touch the top; nothing cut flat). Cut but never shown: reception desk v1, shop
  counter v1 and v2 (`acrossOnly`): not redrawn.
- The four redrawn whole by PixelLab (create_1_direction_object at 128, the lying v1 drawing as
  style image, two calls of four candidates, 20 generations): a planter with iron brackets, herbs,
  red berries and white flowers; a farm wagon with hay, its pole down; a wooden plank seesaw with
  handles and tyres (as the lying v1); a plank footbridge with posts at both ends, drawn two
  squares long and made three by repeating one span of its own. The seesaw's eight tilt frames made
  by script (output/scratch/more105/work/seesaw_frames.py, seesaw_ends.json's lifts). Laid by
  output/scratch/more105/work/install_cut.py (install_art.lay), stretched by fill_footprints.py
  (planter, footbridge). Cut drafts and the old seesaw frames in
  `sprites/pixellab/replaced/*_2026-12-17cut`.
- `standing_top_art_test`: the four kinds join `fixed`; `stillCut` keeps the seven others, each
  with its reason. Pictures: output/scratch/more105/ (old_vs_new_standing_cut.png, compare_* of
  eight pack cases). Eight good candidates (chosen and not) in output/scratch/more105/to_sapphire/;
  one (a footbridge with gaps between its planks, read as a ladder) deleted. No pack changes.

## The rope coil redrawn (2026-12-17, agent, more106)

- Owner on the phone: "The rope coil looks like shit. Would you please regenerate it?" Redrawn by
  PixelLab (create_1_direction_object at 64, barrel and life ring as style images, 16
  candidates, 10 generations): a flat golden hemp coil with twisted strands, its end trailing to
  the lower right, whole in its square (`objects/rope_coil.png`, raw `raw_r27/rope_coil_v14`).
  Old draft in `sprites/pixellab/replaced/rope_coil_2026-12-17.png`. Pictures and ten unused good
  candidates (to_sapphire) in output/scratch/more106/; five poor ones deleted. No pack changes.

## A head behind a window shows through it; the heads' z-order audit (2026-12-18, agent, more107)

- Owner on easy-068: the head on row 3 column 4 behind the Cabin's window, "the window shows the
  floor, where it should show part of her chin and neck". Cause: the walls redrawn to take a
  head's lowest quarter out (docs/Borders.md 12.3) drew their windows' panes too, a top wall's
  with the floor and the copy of the square behind, which took the head out. Now the pane is a
  hole in that pass (`BorderPainter.cutPanes`) and its glass is laid over the head after
  (`cutHead`, `lib/widgets/head_depth.dart`). `window_head_test` (a top wall's window, a front
  wall's). docs/Borders.md 12.3, 12.4 and its audit; docs/History.md.
- The audit: `test/explore/zorder_audit.dart` sorts every head of every pack case by the wall
  before it (place, face or lip or side, plain or window or door) and draws two of each;
  sheets in output/scratch/more107/audit_sheets/, before/after of easy-068 in more107/. Two
  questions for the owner (the see-through top wall over a chin; the bottom edge's opaque pane
  over a chin). No pack changes.

## The stone floor's second style redrawn (2026-12-18, agent, more109)

- The owner's "z-racing-like effect, lighter yellow patches" on Platform 1: the sandstone of
  `floors/stone_2` had bright bricks repeating once per square and a bond broken at each tile
  edge. Redrawn by PixelLab (one create_tiles_pro sheet, 15 generations): seamless warm
  sandstone slabs in a running bond (docs/Art.md 26; sizes.json; the old one in
  sprites/pixellab/replaced/). Before/after of five cases in output/scratch/more109/. No pack
  changes.

## The chin through a see-through wall; no wall on the board's bottom edge (2026-12-18, agent, more108)

- Owner, on the mockups of output/scratch/more108/: "B, faint chin" (a head just above a top wall
  against the outdoors shows its chin faintly through the face: the floor behind is left out when
  the head is cut, `BorderPainter._face`) and "B, no bottom wall" (no wall along the board's
  bottom edge; `edgePane` gone; tabs stand on the floor there). `chin_face_test`;
  docs/Borders.md 12.4, 13; docs/History.md. No pack changes.

## The z-order as requirements; an object in front of a head whole (2026-12-18, agent, more110)

- The owner's "please audit the z-ordering again ... documented into requirements, that are
  unambiguous": 33 requirements, one per rule, APP-UX-044 to APP-UX-076 (floors to the red X,
  windows, the faint chin, no bottom wall, tops, smoke, cables, dust, the sweep, moving things,
  door scenes and book pictures), each with its tests; docs/Borders.md 12 points to them.
- "Object in front wins" (APP-UX-062): `cutHead` draws the objects in front over the whole head;
  object_front_test (the lamp and the clock of book-detective-07-61); on paper whole (APP-UX-067).
- Tests: the pair test of zorder_test split one per requirement; new ones for the shadows, the
  objects by row, the smoke, the cables, the dust, the sweep's clip; a front wall over a moving
  critter again (test-front-critter); the bottom-row test's tolerance explained (the head's edge
  filter in its layer) and halved.
- The walls' question to the owner, drawn three ways by `wallCover` (the board keeps the quarter):
  output/scratch/more110/walls_question.png. Sweep sheets by object kind in more110. No pack changes.
- The last two z-order rules pinned (zorder_test): APP-UX-071 (a hint's mark, then the glass, then
  the celebration, over the heads and crosses, under the tabs and the red X; a wrong piece under the
  glass keeps its X under the ring, now written in the requirement) and APP-UX-074's flight (the
  street lamp of book-detective-07-61 drawn once, under Carl's head, half way down; twice, over it,
  once landed). The code already did both; no code change, no pack changes.


## Every campfire glows (2026-12-18, agent, more111)

- Owner, by multiple choice: every campfire a light, "Everywhere", before bravo (the ruling of
  2026-12-10 reversed, docs/History.md). `campfire` joins `lightKinds`; it was already a fire
  kind, so its light flickers. In the open (the Camp's Fire Ring) a small halo, under the
  Cave's rock a lamp's disc (APP-UX-037). grid_light_test.
- Packs regenerated: the Forest's Cave (a natural space, GEN-088) now takes its candle or its
  campfire as its light, so 55 Detective cases changed, all Forest (tutorial 5, easy 8, normal
  14, hard 6, expert 13, huge 9), 6 of them book cases (book-detective-03-25 to 03-30, Easy 2,
  Normal 4); none of Camp, Cats or Christmas. A half-done board of a changed case is
  dropped (APP-GAM-012). Before/after of three cases in output/scratch/more111/.


## The other seven area variants (2026-12-18, agent, more112)

- Owner, 2026-12-18 (multiple choice): the other 7 area variants of area_fit.md "Now". Drawn as
  PixelLab DRAFTS (7 calls, 70 generations) and wired by area in `areaDrawings`: a brass globe
  floor lamp in the public rooms, shop shelving for the bookcase in the shops and the Store Room,
  a slatted teak outdoor corner bench, a round metal cafe table outdoors, a plank trestle table at
  the markets and the Tea Garden, a garden stool outdoors and a station stool in the Waiting Room,
  a mahogany corner desk in the Bank and on the Bridge. `Art.longBlank` takes the area's style (a
  long or cornered table's blank). The standing trestle's legs redrawn by script; the corner
  bench's L fitted to its squares; the corners' nw and sw mirrored. art_test covers the corner
  ways and the blanks; docs/Art.md 23, ArtPipeline.md L35. Pictures and 35 candidates for
  sapphire in output/scratch/more112. No pack changes.

## The dark bookcases redrawn light (2026-12-18, agent, more115)

- Owner, 2026-12-18 07:54 (phone, normal-006): the two dark bookcases, small and wide, redone like
  the small lighter one. PixelLab DRAFTS (3 calls, 30 generations) with bookshelf v1 as the style
  image: `objects/bookshelf_2` pale birch, `wide/bookcase_h1` honey, `wide/bookcase_h2` light oak;
  same footprints, lying across only. docs/Art.md 27. Pictures and four candidates for sapphire in
  output/scratch/more115. No pack changes.

## The critters' shadows under their feet (2026-12-18, agent, more117)

- Owner, 2026-12-18 (phone, the mouse in the Hall): "the mouse shadow is too far under the mouse
  so the mouse looks like it's floating"; walkers' shadows right under their feet, touching; no
  shadow for flyers. APP-UX-077: every grounded frame planted on its lowest opaque pixels (a
  table measured on the drawings, `tool/make_critter_feet.py`), its shadow's middle on their
  bottom edge, centred on the body; flyers in the air, swimmers, waders, stayers and the hanging
  spider none; a sitting bird a faint one at its feet (the sparrow's new). Tests
  `test/widgets/critter_feet_test.dart`. Pictures of every kind, before and after, at 4x in
  output/scratch/more117. No pack changes.

## The two small things of the smoke test (2026-12-18, agent)

- Owner, 2026-12-18: fix both before bravo. The doors' grey placeholders on a first start: a door's
  scene is laid out but hidden while the drawings load, its panel showing; it shows once they are
  in or have failed (`DoorScene.artReady`, APP-UX-021). The black clock on the dark rail in
  landscape: a strip of the bar's wood across the page under the phone's bar (`side-top`), and
  light icons over the wood (`BarScaffold`, APP-UX-033); portrait unchanged. Tests in
  door_scene_test and landscape_bar_test. No pack changes.

## The large bookcase; the door and the window of "in front of" tappable (2026-12-18, agent)

- Owner, 2026-12-18 (before bravo): "large" instead of "tall" for the bookcase, in every
  language: en "large bookcase", de "großes Bücherregal", fr "grande bibliothèque", it
  "libreria grande", es "estantería grande", pt "estante grande", ro "bibliotecă mare", pl "duża
  biblioteczka". The packs store kinds only: no pack changes (dry run identical).
- The same day: the noun of "in front of a door / window" is a link in all ten languages, to
  the window's card or a new door card (proposed copy); tapped, every window (every door) of
  the case and the squares in front of each are lit (`openingWordLit`, `TermLit.openings`;
  APP-UX-004). "In front of" unchanged. Tests `test/engine/grid_words_test.dart`,
  `test/lang/front_words_test.dart`, `test/screens/object_lit_test.dart`.
## No critter cut at its frame's edge, no part that comes and goes (2026-12-18, agent, more117)

- Owner, 2026-12-18 (phone): the pigeon's head cut off while pecking; "All cut ones"; then "the
  mouse whiskers also are not present in every frame". APP-UX-080. Every animation in
  assets/art/life checked frame by frame at 8x. Redrawn by PixelLab (animate_image_pixminimax, from
  each motion's first frame on a canvas of 48, first frame unchanged, same scale and feet):
  pigeon_peck (head ran off the right edge), mouse_sniff and rat_sniff (whiskers in two frames of
  four, cut), mouse_scurry and rat_scurry (tail cut; rat's ears cut at the top), gecko_dash (head
  cut, legs coming and going), the sparrow's f3-f5 (wing tip cut), fish_swim f4-f7 (tail fin cut;
  the koi is the same fish recoloured, colour for colour). Finished by hand: bat_stretch f3-f4
  (wing tip), robin_hop f4 (tail tip). Only touching the edge, moved onto 48: hedgehog_sniff,
  snail, the rest of the robin's hop. fox_sniff f4: a lone speck by the nose, in one frame,
  taken off. Rejected tries deleted (bat x2: the wing ran off the 48 edge; gecko x1: legs lost;
  gecko x1: stray scribbles; koi x1: curled into a ball). Feet table written again; test in
  critter_feet_test. Sheets in output/scratch/more117 (critters_before_after.png, ba_*.png,
  pigeon_peck_on_board.png). No pack changes.

## Walls that meet join into one corner (2026-12-18, agent, more118)

- Owner, 2026-12-18, on more116/side_walls_explained.png: "could you please check if the walls
  can be connected?" (cat-easy-112, beside the car's rear). On main that corner already joined
  (the mockup predates the top walls rising); the grey line left of the car is a grid line. An
  audit of the joins of every pack (`test/explore/walls_join_audit.dart`, the walls alone on a
  clear canvas) found open corners where a door or a window down the board ran into a wall
  across at its square's end (a top wall above its line, a lip, a top wall against a car).
  `sideOpening` keeps every such opening 4 art pixels clear of it. APP-UX-081, test in
  border_paint_test. Sheet in output/scratch/more118/walls_join_before_after.png. No pack changes.

## The light of a door or window over the opening as drawn (2026-12-18, agent, more119)

- Owner, 2026-12-18, build 689 (a Forest Cabin, a closed door and a window in its top wall): the
  lit door or window "appears to be slightly offset lower than the door/window". The light was a
  band centred on the line (`openingSpot`) while every top wall stands above it since that day
  (APP-UX-078) and a side opening may move or shorten (APP-UX-081). Now the light is
  `openingLight` (`lib/widgets/opening_light.dart`): `BorderPainter.openingRect` (the opening's
  span by the wall's whole depth, `acrossSpan`, `sideRect`, `sideOpening`) or a car window's pane
  (`StationPlan.windowRect`); the band only where neither draws it. APP-UX-082, test
  `test/widgets/opening_light_test.dart` (every place of every pack: the light equals the rect
  the painter drew; fails on main). Sheet in output/scratch/more119/
  opening_light_before_after.png (book-detective-03-25). No pack changes.
## The books' order, the bottom edge, the code lines and the freeze (2026-12-18, agent)

- Owner, 2026-12-18, by multiple choice before bravo. "Cut the loop": `bookSlotsFor` keeps a
  pack's book slots in the book's own fixed order (`bookCampaign`), no longer in the printed
  numbers, so renumbering a book changes no pack (GEN-085 amended; test in gen_packs_test).
  "No openings there": no window on the board's bottom edge, which has no wall since that day
  (`bottomEdge`, `bottomOpening` in checkShipped; GEN-107, bottom_edge_test; the doors were
  never there); a room whose only outer wall is that edge keeps a lamp (GEN-088). All packs
  made again: 3160 of the 3600 cases changed (330 of the 360 book cases). Tests that read one
  case's board now read it as the owner saw it (`test/support/audited_cases.txt`); the floor
  styles search back instead of first fit (cat-tutorial-178's three stone areas touch each
  other, two stones: counted, not apart); the door clues of GEN-097 held to a fifth a level
  (Cats Expert 45 of 183). "Take all three": `bookCodePrompt`, `bookCodeTypo`, `bookCodeUnknown` in all ten
  languages from ChatGPT's corrected lines (en-US "recognize"). "Codes and cases": the 360
  book cases frozen in `lib/data/books/frozen_cases.dart` (`tool/freeze_books.dart`), carried
  into the packs verbatim by every regeneration (`slotText`; GEN-108, book_freeze_test);
  docs/features/Books.md "The freeze", BookCodes.md, Releases.md "Freezing the books". The
  books were not renumbered (needs the ten-language pictures).

## The practice grid unlit and sharper; the books' drawings are the app's (2026-12-19, agent, more123)

- "Try ideas here" (owner, 2026-12-18/19, style "A: grey, more contrast"): `book_test.dart`
  draws each map a second time unlit (`CaseGrid(lit: false)`, new switch: no shade indoors,
  no lamp or window light) into `maps_plain/` (`plain` in book.json); `Pictures.practice`
  makes the grid from it: grey, autocontrast, unsharp mask (1.0, 120%, 2), lines at full ink
  and floors at 45%. The Etsy grid in six greys, not eight (estimated from the en-GB proof:
  about 20.4 MB a file in eight, 19.3 in six); the maps and solved maps unchanged.
- APP-AST-007, the books show the drawings the app shows: wide_base_test cites it;
  book_drawings_test checks, for every kind of every pack place, that the file a book prints
  is the board's first drawing in the place's period and that the book run draws with the
  app's widgets. It found the Snow Train's list showing the shared train nose where its
  board lays the Storybook one: the books name their objects by `Art.bookArt` since.

## The waterfall on the stream only, one square; eight book cases remade (2026-12-19, agent)

- Owner, 2026-12-19, of a waterfall in the corner of the Forest's Lake in the draft book
  ("doesn't make any sense"), by multiple choice (`output/scratch/more125/waterfall_options.png`):
  "Anywhere on the stream", "No, one square only", "No, stream only". GEN-109 (new): the
  waterfall is listed by the Stream of the Forest (`'z0'`) and of the Park (`'02'`) and by no
  other area, one square (`also: Shape.two` and `acrossOnly` gone), at most one to a stream,
  never on a plank bridge (laid among the stream's things after the first bridge, before
  the second); the Lake and the Pond hold none. GEN-046, GEN-094 and GEN-108 amended; the
  two-square drawings stay in `sprites/pixellab/`, `awaitedLong` empty.
- "Remake, keep their codes": the eight frozen book cases with a waterfall (book-detective
  03-21, 03-22, 03-28, 03-29, 11-102, 11-103, 11-107, 11-109) taken out of
  `frozen_cases.dart`, made again in their slots and frozen again; the other 352 byte for
  byte as before, no code drawn or withdrawn. Packs made again: 274 cases changed (all in
  the Forest or the Park, Detective and Cats); 112 waterfalls now, all on a stream (88 in
  the Park, 24 in the Forest). `test/gen/waterfall_test.dart`.

## Rating and feedback, Share the game, the review card, the Tutorial first (2026-12-19, agent)

From the owner's rulings on the testers' report (`input/ruby_feedback.pdf`); docs/features/Feedback.md.

- APP-UX-083: "Rating and feedback" in the menu under Glossary opens a page on the game's
  paper (`lib/screens/feedback_screen.dart`): the words, hello@jini.solutions (selectable,
  with a copy button), three ticks on at first (app version, phone model via the new
  `device_info_plus`, language in use), "Write an email" (a mailto with the subject and a
  line per ticked detail; a note when no email app opens) and "Rate the game" (the Store
  app, else the web page). The manifest names the `mailto` and `market` intents.
- APP-UX-084: "Share the game" opens the share sheet (new `share_plus`) with the owner's
  sentence, approved that day, and the store's web link.
- APP-UX-085: Google's review card (new `in_app_review`) asked once ever, on leaving a solved
  case once ten cases are solved over all modes (lessons and second solves not counted;
  `Progress.solves` starts from the ticks saved before it), only when the plugin says the
  phone can show it.
- APP-UX-086 (amends APP-UX-017): a door opened by a player new to its mode opens on the
  Tutorial tab, then the tab last shown. The test helper `openDoor` keeps the older tests on
  Easy unless `asNewPlayer`.
- The menu's dense rows 30 high (34 before) so twelve rows end inside 412; the tablet menu
  test reads the game's fonts. Fourteen new strings in all ten languages (agent drafts but
  the share sentence; the English proposed, for the owner).

## Sapphire on the About card; a word's example labelled (2026-12-19)

- About: "All the sprites used by the app are available for sale." and the link "Sapphire
  sprite pack" to its itch.io page, in ten languages (owner's copy; APP-UX-023).
- A glossary word's example reads "Example:", the lightbulb, the sentence in the language's
  quote marks, in the app's glossary and in the books (owner's look A; APP-UX-087;
  `exampleLabel`, `quoteExample`, `ExampleLine`, `Book.example_line`).

## A head behind a wall shows through it; the feature graphic from the game (2026-12-19)

- The walls in front of a head are laid over the whole head at half strength, the person seen
  through them, chin and shoulders included (owner, on the man in front of the Park café's door,
  hard-011; APP-UX-088, `WallCover.through`). Until then they hid its lowest quarter (APP-UX-063).
- The Play feature graphic redrawn from the game's own Park board (hard-011), no crosses or tags.
