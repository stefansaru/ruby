# TODO — Detective Sudoku (ruby)

Only outstanding work lives here. Finished work is in
[docs/process/DoneLog.md](docs/process/DoneLog.md); known faults are in
[OpenIssues.md](OpenIssues.md); why things are the way they are is in the docs
([docs/README.md](docs/README.md)).

Rules of this list:

- **v1 means "must be true before the first Google Play release".** v2 is after.
- Items are numbered once, continuously across sections, and never renumbered. A
  closed item leaves a gap; other docs cite the number.
- When an item is done it moves to the DoneLog with its date.

Legend: `[ ]` open · `[x]` done, waiting to be moved · **(owner)** only the owner can
do or decide it · **(device)** needs a phone or emulator · **(gate)** must be green
before release.

## Resume here (2026-12-01, after the docs audit)

What is built is in CLAUDE.md, "State"; what was done each day is in the DoneLog. On
2026-12-01 six rounds landed: heads or letters, long objects, the wording layer and
eight languages (six unreviewed drafts), fixed fonts, numbered columns, the hint on
the grid, the magnifying glass, the sound plumbing, the screens in pixel art, and every
pack made again (1213 cases). None of it after the hint-on-grid round has been seen on
a phone. Next, in this order:

1. Gates green, a release build, installed on the owner's phone as an update.
2. The owner judges that build on the phone (127, 137, 148; MT-22 to MT-27) and
   generates the sounds (138).
3. The native review of the translations, Romanian first (142), and the cast names
   (143).
4. The copy waiting for approval (see "Waiting on the owner right now").
5. Wide screens and keys (72, 73), then the TV decision (74).
6. The rename (49), then the purchase (section 4).

## 1. Rules and content (engine and generator)

1. [ ] Play twenty generated cases on paper across the tiers (`tool/show_case.dart`)
   and record what felt unfair, dull or mis-graded in `output/`. Tune `Family`
   weights and tier ranges from that. **(owner)** for the verdict on fun.
2. [ ] Grid capacities with empty grids (several small grids, some empty; a grid is
   empty or full). Needs a capacity per grid in the format and the solver's
   full-line rule per grid.
3. [ ] Partly usable large objects (front and back seat of a car, the back half of a
   boat): per-square "can hold a person" inside one object. Objects of two and three
   squares exist since 2026-12-01 (GEN-046), every square of one object alike.
4. [ ] "Someone who..." clues ("she was in a row above someone on a chair").
5. [ ] Use the clue types the engine has but the generator never draws: everyone
   except, two-axis exact offsets, "on exactly 1 or 3 sides", negated front/corner.
7. [x] Two-grid cases: split areas by floor or side sensibly (no Garden upstairs). Done
   2026-12-02 (GEN-057: rooms pinned to grids, a grid named after a room holds it).
8. [ ] Irregular grids: decide whether "corner of the grid" should count the squares
   around a cut corner. Today it does. **(owner)**
9. [ ] Case intro line per case (one sentence of story) and a closing line naming
   the murderer; templates per setting.
10. [ ] Later rules, each needing a design in docs/GameRules.md first: two-time-slot
    timeline, testimony revealed as you place, weapon and motive, locked doors and
    keys, conditional clues, margin counts. v2.
11. [ ] Pin the setting of each slot in `gen_campaign.dart` so that adding a setting
    does not reshuffle the packs.
12. [ ] Difficulty within a tier: use the solver's score to order cases easiest first
    inside each pack.
13. [ ] Coverage floor. Since 2026-12-01 `doctor.ps1` / `doctor.sh` run it as the
    fifth gate (`dart run test/support/coverage_floor.dart`, floor 99% on `lib/engine` +
    `lib/gen`, measured 99.73%; docs/testing/Coverage.md). Left: add the fifth gate to
    CI (`.github/workflows/dart.yml`) and a line in the commit checklist. **(gate)**

## 2. The playable case

14. [ ] Case screen. Draft done (`lib/screens/case_screen.dart`,
    `lib/widgets/case_grid.dart`): numbered columns and rows (since 2026-12-01; they
    were lettered columns), a colour per area, area names along the walls, walls,
    objects in their drawings, doors and windows where a clue uses them, character
    cards, rule sentences. Since 2026-12-01: the three-dots menu in the app bar, people
    as heads or letters, the screen in pixel art. Left: polish, and what the phone
    shows (127, 148).
15. [ ] Place and remove a person. Draft done by tap (select a card, tap a square;
    tap the person to lift them); clashes get a red ring; blocked squares are
    refused; squares in the row and column of a placed person get a cross; a tap
    on a placed person only lifts them; the placed card is greyed and the next
    person selected and scrolled to. Left: drag, undo.
16. [ ] Win check. Draft done: a "Case solved" card naming the murderer and the
    area, with "Next case". Left: a proper solved screen, the wording approved by
    the owner. **(owner)**
17. [ ] Tap a clue to preview the squares it allows (free).
18. [x] Tutorial: built 2026-11-26 as a tab of thirteen hand-written lessons with a
    walkthrough (docs/features/Tutorial.md). The easiest tier is now called "Very easy".
    The "How to play" sheet left the menu and the app on 2026-12-01 (owner); the
    lessons are the one place the game is taught. Copy: item 99.
19. [ ] Case list. Draft done: a tab per tier, green ticks saved on the device, a
    "Generate a random case" button pinned under every level's tab since 2026-12-01
    (Very hard too, with "Cancel" while it works; not under the Tutorial tab since
    2026-12-03, owner). Left: group by setting, order
    rules, the purchase gate (item 57), and what to do with ticks that point at other
    cases after the packs are made again (MT-18.16).
20. [ ] Settings screen (auto-eliminate, colour-blind safe palette, large text). Sound,
    language, heads or letters and grid numbers are switches in the three-dots menu
    since 2026-12-01.
21. [ ] Layout for small phones, large phones and tablets, portrait first. **(device)**
22. [ ] Accessibility pass: contrast, tap targets, screen reader labels for squares
    ("column 2, row 3, Kitchen, chair"). **(device)**

## 3. Notes and hints

23. [ ] Notes: per-suspect candidate marks and crosses, undo, auto-eliminate toggle
    (docs/features/Notes.md).
24. [ ] Hint sentences: turn a `LogicStep` into a sentence per technique
    (docs/Techniques.md has proposals). Draft done: `describeStep` in
    `lib/engine/wording.dart`, one sentence per technique, used by the hint on the
    grid (`lib/engine/hint_story.dart`). Player-facing copy.
    **(owner)** to approve the wording.
25. [ ] Hint ladder on screen: show squares, who is next, explain and place
    (docs/features/Hints.md). **Since the night of 2026-12-01 the hint is told on the
    game's own grid** (`hintWalk`; the hint page of 2026-11-29 is gone, see the
    DoneLog, and a Place button is ruled out: the player taps the green mark). Left of
    the ladder: the technique's name, squares for a person the player chooses, a
    picture of *why* for counting, shared rows and dead ends, and items 108, 129, 130.
26. [ ] "Something is wrong" hint when the player's placements contradict the clues.
    Partly there: a broken statement shows a red cross as soon as it is contradicted,
    and since 2026-12-01 a wrongly placed piece turns red at once with "Incorrectly
    placed." (APP-GAM-015; item 117 asks whether that is too easy). Left: decide with
    item 117 whether anything more is wanted; if the instant red stays, close this.
    **(owner)**
28. [ ] Measure the logic solver on a low-end phone; move it off the UI thread if a
    hint takes longer than a blink. **(device)**

## 4. Purchase (no ads: owner ruling 2026-11-25)

Items 27, 29 to 34 and 36 (coins, consent for ads, banner, rewarded video, ad
health, ad ids, audio check, AdMob account) were dropped with that ruling; see the
DoneLog. docs/strategy/Monetisation.md has the model and the evidence.

35. [ ] One purchase that unlocks everything beyond the free packs (it was "remove
    ads, v2"; it is now the whole model and v1). Billing on Google Play, restore,
    works offline once bought. **(gate)**
56. [ ] Confirm the price ($4.99 / EUR 5.49 / GBP 4.49 recommended) and the regional
    tiers; re-check the rivals' live listings first. **(owner)**
57. [ ] Decide what is free (recommended: tutorial and easy) and build the gate on
    the other tabs: the price is shown before anything is locked. **(owner)** for
    the split.
61. [ ] Decide whether extra statements ("+") or hints are ever sold. Today both are
    free. **(owner)**
80. [ ] Decide whether future packs are included in the one purchase (recommended:
    yes) and whether family sharing is on (docs/strategy/Monetisation.md).
    **(owner)**
62. [ ] Play Pass and Apple Arcade: apply after launch, once there are ratings.

## 5. Art and sound

37. [x] The art question left in docs/Art.md section 10 (suspect colour as a disc
    under a neutral token, or tokens drawn in several colours) was overtaken on
    2026-12-01: the owner chose a head inside a ring of the person's colour, or a
    lettered disc of that colour. Whether the rings read is item 110. (Since every head
    is one person's own, the evening of 2026-12-01, an unplaced head has a thin dark
    ring; a ring of colour is left only for a head cut out of a whole figure, and a
    placed piece's ring is green or red: `lib/widgets/piece.dart`, docs/Art.md 12.1.)
38. [x] The eight sheets owed arrived on 2026-11-26 (people and terrain again, ui,
    cats, four for Christmas) and all but `ui` are in the game. The cutter's
    victim stopgap is off; its floor check lifted nothing on the new sheet.
89. [ ] Judge the art on the phone: can every object be named at a glance, do the
    tokens read on every floor, is anything soft or out of style? Redo single
    sheets as needed. **(owner)** **(device)** First verdict 2026-11-26: five
    points, all taken up (DoneLog); judge the result: MT-17 in the manual plan.
    Since 2026-12-01 a person is a head or a letter, not a whole token: item 110.
90. [x] Done 2026-12-01: the screens are drawn with the `ui` art (APP-UX-012, the
    DoneLog's sixth round; TODO 139 closed) and cat mode shows cats' heads. What is
    left: 149 (art drawn and unused) and 150 (still Material).
40. [ ] App icon and store feature graphic. **(owner)** (The icon: item 225, 2026-12-03; drawn and installed 2026-12-04, DoneLog; seen on the phone: item 220.)
42. [ ] Decide what the store listing says about how the art is made. **(owner)**
78. [ ] Android adaptive icon (foreground and background layers), the iOS icon set
    and a launch screen. The Android launcher icon is the accepted drawing
    (2026-11-25); the launch screen is still Flutter's default.
79. [x] Overtaken 2026-12-01: the owner asked for a font choice. The menu has "Font"
    (the device's own, Jersey 15, VT323) and the area names are in Tiny5; what is left
    is item 126.
110. [ ] Judge heads and letters on the phone (MT-18.6 to 18.9, MT-22.5): which of the
    two is the default (heads today); whether heads and rings read on every floor;
    whether the glossary's pictures may keep lettered discs in the heads view (the hint
    maps of the hint page went with the page).
    (Since the evening of 2026-12-01 nobody shares a head, so the question of two people
    told apart by ring colour alone is gone.) **(owner)** **(device)**
111. [x] The twelve images of the morning of 2026-12-01 arrived that evening, were cut
    and are in the game: heads on one chart, looks laid on, the lost things, the long
    objects, both floors (`docs/Art.md` section 12.4; `pubspec.yaml` lists the four new
    folders; `denseFloors` is empty; `_faceOf` is gone). What is on order now is item 121.

## 6. Languages

43. [x] Move clue wording behind a per-language interface; English stays the
    reference and the test fixture. **Done 2026-12-01:** `lib/engine/lang/`
    (`Wording`, `WordingEnGb`, the marks, the catalogue), every screen and widget
    through it, `test/lang/`. A dump of every English sentence before and after: no
    difference. `docs/features/Translation.md`.
44. [x] The languages beside English (owner, 2026-12-01). Written on 2026-12-01 as
    agent drafts, each in its own folder by `docs/process/AddingALanguage.md`, and
    offered on the menu: English (US) (`lib/engine/lang/en/en_us.dart`, the
    differences are item 119), French, Polish, Portuguese (Brazil and Portugal),
    Romanian, Spanish. What is left is the native review: item 142.
45. [x] Translate setting, area and object names and title words: done in all eight
    languages on 2026-12-01 as agent drafts (the keys are listed by `nameKeys()` in
    `lib/services/translation.dart`). Left: the native review (142). People's names
    are **not** translated (the first letter is the letter on the grid); the cast
    names are item 143. Keep area names short: they are written on a narrow tab.
115. [ ] **The Language menu and the eight languages** (owner, 2026-12-01;
    `docs/features/Translation.md`). **Built 2026-12-01:** the "Language" entry with
    flags in the three-dots menu (list, case, lesson), the switch of the whole app at
    once, the saved choice, the phone's language on a fresh install, Flutter's own
    words in the same language, the review tool
    (`dart run tool/write_review.dart <code> | all`), all eight languages on the list
    and a review prompt for each in `output/translation/`. **Left:** seeing it on a
    phone (MT-20, MT-26; item 120) and the reviews (142; the two English prompts are
    to be sent by the owner too). **(owner)** **(device)**

    The books stay English (docs/features/Books.md); whether they follow the list is
    still to ask (they were asked for in German, item 102).

    Note (docs audit, 2026-12-01): every language sets `ready` to true, so all six
    drafts are on the menu before any review. Settled the same night by the owner
    ("Keep them on the menu"): they stay as drafts while the owner tests; before any
    release only reviewed languages remain (APP-L10N-002, item 142).

## 7. Daily case and sharing

46. [ ] Daily case: one shared case per day from a date-seeded slot
    (docs/features/DailyCase.md). Needs a decision: generated on the device or
    shipped ahead. v1 or v2: **(owner)**
47. [ ] Streak and calendar.
48. [ ] Spoiler-free share card.

## 8. Release

49. [ ] **Rename the game.** "Detective Sudoku" clashes with Cluedoku, whose store
    title is "Cluedoku: Detective Sudoku" (owner ruling 2026-11-24: change it).
    Steps: (a) shortlist names and check each against the Play Store, the App Store
    and trademark registers; (b) owner picks **(owner)**; (c) update the app title
    in `lib/main.dart` and `lib/screens/home_screen.dart`, the Android label and iOS
    display name (both "Ruby" since 2026-12-07, owner, problem 128: the name under the
    icon was cut; APP-AST-005), README, CLAUDE.md, the store listing and campaign drafts and the
    strategy docs; (d) decide whether the package id `com.jinisolutions.ruby` and
    the codename stay (they can: neither is shown to players). Until then the
    working title stays in the code and docs. **(gate)**
50. [ ] Store listing, screenshots, content rating questionnaire (murder theme,
    no gore), data safety form. **(owner)**
51. [ ] Privacy policy and the legal checks that still apply without ads (children, data safety).
52. [ ] `build_internal` / `build_release` script twins, signing, versioning.
53. [ ] Manual test plan run on real devices. **(device)** **(gate)**
54. [ ] **Website page for Detective Sudoku** on jini.solutions: a `SiteApp` entry,
    page and privacy modules in `amethyst/lib/wizard/website/`, an icon, then
    `py -3 lib/wizard/wizard.py --website`. Deliberately not done yet (owner,
    2026-11-24): keep it here until the game has a name check and an icon.
55. [ ] CI on GitHub: confirm the workflow in `.github/workflows/dart.yml` runs green
    on the first push.

## 9. Modes and copy (added 2026-11-25)

58. [ ] Approve or change the new player-facing copy: hint lines (`describeStep`;
    the hint's own sentences are item 128), "How to play" (`howToPlay`; printed in the books only since
    2026-12-01), the solved line, the cat-mode words (docs/features/Modes.md has them
    side by side). **(owner)**
59. [ ] Cat mode beyond words: cat names. (The cats are drawn, as heads, since
    2026-12-01; the statements count cats, males and females since the owner's ruling
    of the evening of 2026-12-01, so "person", "women" and "men" are gone from them.)
    **(owner)** for names.
60. [ ] Play the new build: are the ticks, the "+", the greyed cards and the area
    names right? Is any title or object pairing still odd? **(owner)**
63. [x] "Missing item" is no longer a mode of its own: since 2026-11-26 every mode has
    four finds (detective: victim, wallet, gun, necklace; cats: mouse, kitten, fish, ball
    of wool) and the existing cases take turns through them (GEN-043).
64. [ ] Time a random hard and expert case on the phone (ManualTestPlan MT-16.10),
    and since 2026-12-01 a random Very hard one (MT-18.3: up to two minutes on a
    desktop, never timed on a phone; the button says "a few minutes"). If it is slow,
    pre-generate a spare case per tier in the background. **(device)**
65. [x] Expert pack size: 100 since 2026-12-01 (owner), as Very hard.

67. [x] Closed 2026-12-01 by the owner's ruling "No submit": the check runs by itself
    when the last person is placed, as built; APP-GAM-002's submit step is retired.
68. [ ] The longest functions (`drawScene`, `listCandidates`, `chooseClues`, the
    parser's main loop, the case screen's `build`) are over a hundred lines. Split
    when next changed; splitting the generator must not reorder its random calls.
69. [x] Closed 2026-12-01 by GEN-046: a long object lies whole or is not drawn, and
    `checkShipped` refuses one that has not its shape. (It was: a wide object that the
    generator gave one square only is drawn as the whole object, small.)
81. [ ] Save a half-solved board so a case can be resumed (APP-GAM-012; OpenIssues
    3.4). Today only ticks, the mode and opened extras are saved.
82. [ ] More kinds of expert case: most need "what if", liar cases are the only
    other flavour (OpenIssues 1.4). Depends on 5 and on 83.
83. [ ] Teach the logic solver to count across statements ("exactly N in an area"
    from two clues together). Today such cases are thrown away, which costs
    yield, not correctness (OpenIssues 2.1). v2.
84. [ ] Cat mode in the store: say in the listing and the content rating which
    telling is the default, if cat mode is to widen the audience
    (docs/features/Modes.md). **(owner)**

70. [ ] Run a first hand-exploration session with the charters in
    docs/testing/Exploratory.md section 5 and record findings. **(owner)** or anyone
    who has not written the code.
71. [ ] Deep exploratory run (`RUBY_EXPLORE=20`) and `tool/plant_bugs.py` before each
    release. **(gate)** for release, not for commits.

93. [ ] Approve or change the Christmas copy and the cast names
    (docs/features/Modes.md). **(owner)**
94. [ ] Christmas pack: free or behind the purchase; point to it from the home screen
    in December? **(owner)**
95. [x] "Person" wording in cat and Christmas statements: settled by the owner's
    ruling of the evening of 2026-12-01 (cats: cat, male, female; Christmas: friend,
    boy, girl; in every language). Polish at Christmas is item 145.
96. [x] The `things` sheet (wallet, gun, necklace, kitten, fish, ball of wool): arrived
    and cut on 2026-11-26; `assets/art/things/` is in `pubspec.yaml`.
97. [ ] Approve or change the finds and their copy (docs/features/Modes.md, "What a case
    is about"): which things, "stolen / hidden / lost", "took / hid / found", how often a
    case is still a murder (today one in four, plus the 48 that cannot be a thing), and
    the sentences that name the thing ("Counting the wallet, ..."). **(owner)**
98. [x] (Arrived and cut 2026-11-26; `letterSpot` measured on them. Overtaken on
    2026-12-01: people are heads or lettered discs, and `letterSpot` is removed from
    the code.) Draw `people`, `cats` and `christmas_people` again: face in the upper half, a
    plain body, no disc for the letter, the victim standing like the others (owner,
    2026-11-26: the letter covered the faces, and drawn discs came back in differing
    sizes). Prompts in `output/prompts/` (`all_prompts.txt` holds the three). Until they
    arrive the game draws its spot lower and a little smaller on the present drawings.
    When a sheet is in `sprites/` (a cut-out PNG like the earlier ones): take its name
    out of `REDO` in `tool/write_sprite_prompts.py`, run the cutter (it lays the victim
    down), and set `letterSpot` in `lib/widgets/art.dart`. **(owner, then agent)**
99. [ ] Approve or change the copy of the tutorial: the titles and one-line summaries
    of the thirteen lessons and their 161 steps (`tool/write_lessons.py`), told as
    detective, cats and Christmas. Also to judge on the phone: the size and place of the
    step card, and whether a Back button is wanted. **(owner)**
100. [ ] A new word met for the first time in an ordinary case is introduced there
    (APP-GAM-008). Not built. The looking-up half is done: the glossary (2026-11-27),
    reachable from the menu in a case and by a tap on a word, "in" and the object words
    included (2026-12-01). Also left from APP-UX-004: a guide to the objects of the open
    case or of its place; today the Glossary page lists the objects of all places of the
    story together.
101. [x] Glossary with a small lit grid per word, and the key words of a statement as bold
    links to it (built 2026-11-27, docs/features/Glossary.md). Open: its copy (owner;
    28 explanations since 2026-12-01, the new words in item 112), and whether the links
    get in the way of selecting a card (judge on the phone; more of a statement is a
    link now that "in" and the object words are, MT-17.18 and MT-18.11b).
102. [ ] Books (docs/features/Books.md). Built 2026-11-27 and made again on 2026-12-01:
    the three English books in A4 and Letter for KDP and Etsy, with promo squares, in
    `output/<stamp>/` (current: `output/20261201_192835/`). Not for sale. Open:
    - before any sale: item 151 (credits page, covers, final title; the name is item 49:
      the books must not be sold as "Detective Sudoku", a download of the same kind is
      sold as those two words swapped) **(owner)**
    - a printed proof: item 152; the books' own copy: item 153
    - German: needs a German wording layer, and German is not among the game's eight
      languages (2026-12-01): are the books still wanted in German, or in the eight?
      **(owner)**
    - reading the KDP and Etsy rules on their own pages; the number of cases and the
      levels **(owner)**
    - a worked first case on "How to play", a black and white edition, blank grids
103. [ ] More places, to 32 (owner approved the list 2026-11-27). The sixteen new ones are
    written in `lib/data/more_settings.dart` with a `christmas` flag in place of seasons,
    and are in no pack until they are drawn (docs/Settings.md). Open:
    - (done 2026-12-01: the three images `places_objects_1`, `places_objects_2`,
      `places_wide` are drawn and cut, docs/Art.md 12.4)
    - give the waiting places their long objects and "must" sets (GEN-046, GEN-048),
      move them into `settings` and `christmasSettings`, make every pack again, extend
      the art tests **(agent)**. Owner, 2026-12-01: "prepare them, add later". Prepared:
      output/room_audit_waiting_2026-12-01.md and .json (112 rooms), the plan in
      tool/write_sprite_prompts.py, six prompts in output/prompts/all_prompts.txt, the
      remake steps in docs/Art.md 12.13. The owner answered its ten questions the same
      day, all as recommended: draw a clock, a tram, a ski lift and a waterfall (no
      renames for those rooms); rename Flat 1 / Flat 2 to Living Room / Bedroom, Lamp
      Shop to Pottery Shop, Fir Forest to Pine Forest; redraw the stall as a plain market
      stall; server and washer are no longer landmarks; the blackboard serves as the
      meeting-room and incident boards. Left: the owner generates the six sheets, then
      the agent cuts them and does the remake as listed in Art.md 12.13 **(owner, then
      agent)**
    - do the everyday stories use the four new winter places too? Today a flagged place
      is Christmas only **(owner)**
    - Owner's ruling of 2026-12-01, "Prepare them, add later": another agent prepares
      the sixteen places now; they go into the packs later, when the owner says so.
104. [ ] "Very hard": 60 cases shipped 2026-11-27, 100 since 2026-12-01 (34, 33 and 33
    of 10x10, 11x11, 12x12; tier `huge`; a random case of it on the phone since
    2026-12-01, item 64, each seed given 30 seconds). Still asked for: 20 each of 13x13, 14x14, 15x15.
    The generator does not make those in reasonable time. The study
    (`output/optimize/REPORT.md`, 2026-11-27) found the exact solver to be the cost and
    proposes: (A) a faster exact solver that gives the same answers in the same order, so
    no pack changes; (B) no "more in A than in B" statements from 13 people up; (C) from
    13 up, choosing statements by the logic solver; (D) a faster step of the logic solver.
    With all four a 13x13 took 4 to 38 s, a 14x14 11 to 56 s, a 15x15 10 to 157 s in the
    study. Until 2026-12-03 none was applied; since then A is (`lib/engine/exact_solver.dart`,
    same answers in the same order) with a per-draw search budget (GEN-067), and one step
    of the logic solver (`_supported`) is faster with the same answers (owner, 2026-12-03:
    "decrease level generation time"; docs/Performance.md). Not applied: B, C (a second
    way of choosing statements) and the rest of D; 13x13 to 15x15 not tried again since
    **(owner: go ahead?)**. Also: a
    look at a 12x12 map on a small phone, and whether the name "Very hard" after "Expert"
    reads in the right order **(owner)**.
105. [ ] Translations: the review: see 142. (Since 2026-12-01 a review prompt is made
    by the game from what it really says, `dart run tool/write_review.dart <code> |
    all`, one per language with a file of every grammatical form; all eight are
    written. The brief of 2026-11-27, `translation_review_prompt.md`, is superseded.)
    Left: send each prompt to a native reader and bring the answer back **(owner)**.
106. [ ] English copy found while listing the sentences (2026-11-27), to approve
    **(owner)**. The capital "He" after "Counting the wallet," and "How to play" step 3
    ("beside" a thing) are also in item 144, which has the file and line: see 144 for
    those two.
    - "1 other" has no noun ("He had exactly 1 other in his area.")
    - "He was on the Upstairs grid" reads oddly when the grid is a floor
    Found while moving the English into `lib/engine/lang/en/` (2026-12-01), all left
    as they were (the cats' and Christmas "person" wording of that list was settled by
    the owner's ruling of the evening: cat/male/female, friend/boy/girl; item 95):
    - "Counting the star, exactly **1** was in the **Kitchen**." (no noun after the
      number when the case is about a thing)
    - "He was in the **Path**", "in the **Deck**", "in the **Sea**", "in the **Sand**":
      "in the" before every area (item 66; "on" for the areas of `enOnAreas`
      since 2026-12-03, tutorial audit B8, DoneLog).
    - "**Everyone except** her, and the wallet too, was in the ..."; with a count,
      "Everyone **with** a **hat** was ..." but "Everyone **with** **glasses** was
      ...": fine, noted for translators.
    - The solved line names a cat's find twice in two ways: "Ben was the only cat
      with Vera in the Kitchen. Ben found the mouse." (Vera is the mouse.)
    - The source is not all British: "Elevator", "Eraser", "Report Card", "Rooster",
      "Mail Room", "Front Cars" are American words in the British text.

107. [x] Moot 2026-12-01 (night): the hint page is gone; the hint is told on the grid
    (items 127 and 128 take its place). Was: Judge the hint page on the phone and approve or change its copy: "Hint",
    "Green: still possible. Red cross: ruled out in this step.", "Step 2 · Ben",
    "Where can Cora still be? Not in a row or column that is already taken.", "Show
    the square" (`lib/engine/wording.dart`). Can a normal and a hard hint be followed
    now (ManualTestPlan MT-16.6, MT-16.6b)? **(owner)** **(device)**
108. [ ] Lesson 2, "The Controls", and the menu. (The hint part was done on the night
    of 2026-12-01: lesson 2 walks the hint on the grid in three steps, copy in item 128;
    `describeHint` and "Tap the square the hint named." are gone.) Left: the app bar of
    a lesson has the three-dots menu (greyed while the walkthrough leads, no modes
    after), and lesson 2 says nothing of it nor of heads and letters: should it?
    **(owner)**
109. [ ] Judge the new packs (made again 2026-11-29): are the statements varied enough
    with relative ones capped at a third, and do the doors make sense everywhere?
    Ice is not water: a door may still open onto the Ice Rink or the Frozen Pond.
    **(owner)** The packs were made again on 2026-12-01 (item 113); the questions stand.
112. [ ] Approve or change the copy of 2026-12-01 **(owner)**:
    - menu: "Heads", "Letters", "Glossary" (was "What the words mean")
    - random case: "Making a case… this can take a few minutes", "Cancel"
    - the term "In": "**In** an area means on any square of that area. The thick walls
      show where an area ends, and its name is written on its wall."
    - object cards: "Objects" (the heading), "Someone can be on it.", "It fills its
      square: nobody can be there." (the third sentence of a long object's card
      changed the same day: item 116)
    - the nine object names: long table, counter, bookcase, hedge, long sofa, long
      bench, fence, corner sofa, corner counter
    - "Icy" in place of the Christmas title adjective "Frosty" (the agent's proposal,
      so that no title reads as Frosty the snowman)
113. [ ] Judge the packs of 2026-12-01 (MT-18.12 to 18.15): do landmarks standing once
    make the rooms look right; do long and cornered objects read as one object while
    they are labelled shapes; are there too many or too few of them; does "beside a
    counter" or "on exactly 2 sides" of one corner counter read fairly? **(owner)**
114. [x] The books after 2026-12-01: done the same day. The owner ruled people in print
    (a card: the head with a letter badge; a solved map: lettered discs; a map on
    paper never shows heads), and the three books were made again with the long
    objects, the four fonts and the numbered maps (docs/features/Books.md, "The books
    of 2026-12-01"). What is left of the books is in items 102 and 151 to 153.

116. [ ] Approve or change the copy of the afternoon of 2026-12-01 **(owner)**. Every
    new string a player can read:
    - the misplaced line: "Incorrectly placed." and, when every statement of that
      person is ticked, "Incorrectly placed. Place on a different square that meets
      these criteria." (the owner's words; "tile" made "square" as everywhere else)
    - the glossary's "Beside", last sentence: "Someone **on** a long object is on it,
      not beside it."
    - the card of a long object: "It covers N squares. Someone on one of them is on it,
      not beside it."
    - the look "scarf": "with a **scarf**", "without a **scarf**", "Everyone **with** a
      **scarf** ...", "exactly **2** other people with a **scarf**", the card title
      "Santa (glasses, scarf)"
    - the six new lost things, as a sentence says them and as a title does: mitten,
      candy cane, snow globe, stocking, wreath, toy train ("The lost candy cane.",
      "Santa found the snow globe.", card title "Toy train", "The Golden Snow Globe")
    - the fifty title adjectives. Kept from before: Lost, Missing, Hidden, Vanishing,
      Wandering, Runaway, Little, Golden, Icy (not yet approved, item 112), Midnight,
      Secret, Snowy, Silver, Tiny, Sleepy, Shy, Merry, Wintry, Sparkling, Forgotten,
      Stray, Starlit, Quiet, Twinkling, Borrowed. New: Jolly, Shiny, Glittering, Cosy,
      Magic, Festive, Precious, Favourite, Wonderful, Curious, Mysterious, Surprise,
      Lucky, Brave, Gentle, Bright, Shimmering, Dusty, Old, Smallest, Last, Special,
      Cheerful, Moonlit, Travelling. Every adjective meets every thing: "The Brave
      Mitten", "The Sleepy Wreath", "The Old Present" are all in the pack.
    - proposed and **not** applied: in a no-touch case about a thing, "No two people
      were next to each other, not even diagonally." also counts the thing (a wallet, a
      star) and does not say so.
117. [ ] Judge on the phone what was built on the afternoon of 2026-12-01 (MT-19)
    **(owner)** **(device)**:
    - **"Incorrectly placed"** tells the player at once that a placement is wrong. That
      makes every case much easier: a square can be tried and the card answers. The
      owner asked for exactly this on 2026-12-01; it is noted here so that it is a
      choice and not an accident. (An alternative: say it only when the player asks,
      as a hint does.)
    - **The marks for hat, glasses and scarf on lettered discs**, which are very small
      on a large grid. (The stand-in glasses and scarf of that afternoon are gone: the
      looks are drawings since the evening. "Mrs Claus always has glasses, Frosty and
      Pebble always a scarf" is gone too: item 121 says what replaced it.)
    - **Liar and no-touch cases at Christmas** (22 of each in Expert): kept, as in the
      everyday Expert. Say if Christmas Expert should be sizes only.
    - **The lessons and the books lose only the things that are drawn** (all ten since
      the toy drum was cut on the night of 2026-12-01).
    - **A Very hard random case**: a seed is dropped after 30 seconds. Note how long the
      phone takes.
118. [x] Done 2026-12-01 (evening): `pubspec.yaml` lists `assets/art/people_heads/`,
    `cats_heads/`, `christmas_heads/` and `overlays/`, and a test fails when a folder of
    `assets/art/` is not listed.

119. [ ] Decisions on the languages **(owner)**. Built one way on 2026-12-01 so that
    the work could go on; each is one small change if the answer is the other:
    - **The names in the Language list.** Built: each language under its own name
      ("Français", "Polski", "Português (Brasil)", "Română", "Español"), in the order
      of the English names as the ruling listed them. The ruling wrote the English
      names. *Why own names:* someone looking for their language reads it whatever the
      game speaks at that moment. Both are in `Language` (`ownName`, `englishName`).
    - **A fresh install** starts in the phone's language when the game has it, else in
      English (US). (A phone set to German or Italian gets American English.)
    - **English (US): every difference from English (UK)** is listed in
      `output/translation/review_en-US.md` (60 lines differ): six objects (bin: trash can,
      sledge: sled, postbox: mailbox, phone box: phone booth, sunbed: lounge chair, drum
      kit: drum set), eleven areas (Canteen: Cafeteria, Car Park: Parking Lot, Parlour:
      Parlor, Flat 1 and 2: Apartment 1 and 2, Bookshop: Bookstore, Sweet Shop: Candy
      Store, Toy Shop: Toy Store, Luggage Car: Baggage Car, Loading Bay: Loading Dock,
      Laundry: Laundry Room), the floors (Ground Floor: First Floor, First Floor:
      Second Floor), ball of wool: ball of yarn, three title adjectives (Cozy,
      Favorite, Traveling), nineteen title nouns, "Mrs. Claus", "Start over" for "Start
      again", "check mark" for "tick" and "red X" for "red cross" in lesson 2 and on
      the hint page. Left British on purpose: Pub, Tube Station, High Street (London),
      Tram, Chalet, Garden, Hall, and the title noun "Lift" (the Hotel already has
      "Elevator", and no title word may stand for two).
    - (Settled 2026-12-01, owner: cast names stay English for now, item 143.)
    - (Settled 2026-12-01, owner's ruling "Keep them on the menu": the six translated
      languages stay on the menu as drafts while the owner tests; before any release
      only reviewed languages remain. APP-L10N-002 amended; the release step is in
      item 142.)
    - (Settled by the owner's ruling of the evening of 2026-12-01: the cats are counted
      as cat, male, female, and the Christmas cast as friend, boy, girl, in every
      language.)
    - **"Language" in the menu** is new copy (and the tooltips "Hint", "Start again"
      and the rest were already there): approve.
120. [ ] Seen on no phone: the Language entry, the flags (emoji: drawn by Android and
    iOS; a browser on Windows may show two letters instead), the switch from inside a
    case, and long names on the area tabs once a language is written (MT-20)
    **(owner)** **(device)**.

121. [x] **The thirty-one images on order**: all arrived and were cut on the night of
    2026-12-01 (every `awaited` set in `test/widgets/art_test.dart` is empty, `wears` is
    empty for the whole Christmas cast and the Christmas pack was made again,
    `drawnLostThings` is 10; GEN-042, DoneLog). Kept below as the record of the steps;
    nothing of it is left to do. It was: prompts in `output/prompts/all_prompts.txt`
    (`docs/Art.md` section 12). Generate them and put them in `sprites/` under their
    sheet names **(owner)**. Then **(agent)**, for every kind: run `py -3 tool/cut_sheets.py`, take the names that
    arrived out of the lists in `test/widgets/art_test.dart` (the test fails until
    they are out), run the four gates, look at `RUBY_SHOTS=output/shots flutter test
    test/screens/look_shots_test.dart`. No new folder is needed in `pubspec.yaml`. And
    per kind:
    - `heads_victims` (8) and `heads_mice` (8): nothing in the code; the game finds
      `people_heads/vera.png` and `cats_heads/mouse_vera.png` by name. Empty those
      names out of `awaitedHeads`. Look at a victim beside suspects: only the gold ring
      tells it now.
    - `heads_cats_3`, `heads_cats_4` (the 24 cats without bows): cut over the first
      two; nothing in the code or the tests. Look at a she-cat with a scarf.
    - `heads_christmas_2` (the bare cast and four reindeer): **this one makes the
      Christmas pack again.** Steps: (1) cut; (2) LOOK at each of the twelve heads and
      confirm none has a hat, glasses or a scarf drawn in; (3) in
      `lib/data/christmas.dart` remove every `wears:` (all twelve empty); (4) take the
      four reindeer out of `awaitedHeads` and `reindeer`-as-letters expectations out of
      `test/widgets/art_test.dart`, and change its list of who wears what to empty;
      (5) search the Christmas Very hard seeds again (as it was then; since 2026-12-03
      there is no seed table and no search by hand, GEN-067, docs/History.md); (6) `dart run tool/generate_cases.dart
      --only=christmas`; (7) gates; (8) GEN-042: delete the paragraph "What is seen is
      what the case says (an interim)", and the same in `docs/features/Modes.md`. The
      everyday packs do not change.
    - `christmas_lost_2` (the toy drum): set `drawnLostThings` to 10 in
      `lib/engine/model.dart` and empty `awaitedLost`. The lessons then take the drum in
      their turn and the books can lose it (the books are made again: item 114).
    - `overlays_2` (eight hats) and `overlays_3` (six glasses, six scarves): nothing in
      the code; a series is as long as its files (`hat_01` ... `hat_10` with no gap).
      Look at the sheet of pieces: every hat on a bald head, on big hair, on a cat.
    - `objects_long_2` to `objects_long_8` (standing drawings and second variants of
      the eighteen drawn objects, the other three ways of the two corner pieces):
      nothing in the code. Look at `objects_every_way.png`: nothing is turned any more.
    - `objects_long_9` to `objects_long_24` (the 27 new objects, and the rickshaw's
      other drawings): take each name that arrived out of `awaited`. Their cards in the
      glossary then show a drawing.
122. [ ] **The gold ring of the silent piece** (the agent's choice, 2026-12-01)
    **(owner)** **(device)**. The victim is to look like anybody ("just use a regular
    person"), so its ring is what tells it: gold between two thin dark lines, thicker
    than a suspect's dark ring, the same round the mouse, the wallet, the star, and
    round the black "V" disc in the letters view. Alternatives: another colour (red is
    taken by a clash, white by the selection); a small badge on the ring; no mark on
    things, which are told by being things; or keep one head for all victims.
    `silentGold` and `_silentRing` in `lib/widgets/piece.dart`.
123. [ ] **Approve or change the copy and the names of the evening of 2026-12-01**
    **(owner)**. Everything new a player can read:
    - the menu: "Font", "Device default", "Licences" (American English "Licenses");
      the font names "Jersey 15" and "VT323" are proper names
    - the reindeer: Dasher, Comet, Blitzen ("he") and Vixen ("she"), letters D, C, B, V
    - Christmas statements say "with a hat" as well as glasses and a scarf; the card
      title "Santa (hat)". (The "man"/"woman" of the cast of that evening became
      "friend", "boy", "girl" by the owner's ruling later the same evening: approved.)
    - everyday statements and cards now say "scarf" ("Everyone with a scarf ...",
      "Anna (hat, glasses, scarf)")
    - the lost thing "toy drum" ("The lost toy drum.", "Santa found the toy drum.",
      card "Toy drum", title "The Golden Toy Drum")
    - ten title adjectives: Frozen, Painted, Enchanted, Dazzling, Treasured, Homemade,
      Splendid, Charming, Beloved, Peculiar (with each of the ten things: "The
      Homemade Wreath", "The Peculiar Sleigh Bell")
    - 27 object names, the same in British and American English: wardrobe, long rug,
      picnic blanket, log pile, ladder, clothes rack, piano, pool table, bathtub,
      display case, blackboard, trough, wagon, raft, footbridge, fallen tree,
      volleyball net, surfboard, air mattress, diving board, slide, seesaw, bus, corner
      desk, corner bench, flower bed, reeds. Considered and left alike: "wardrobe" (an
      American closet is built in; a free-standing one is a wardrobe there too),
      "bathtub" (British "bath" is also the room's word in "bath mat"; "bathtub" is
      plain in both), "blackboard" (American "chalkboard" is as common), "seesaw"
      ("teeter-totter" is regional), "log pile" ("woodpile"), "air mattress" (British
      "lilo" is a trade name). Say if any should differ.
    - "reeds" is a plural: "She was beside some reeds.", "He could not see any reeds.",
      "She had no reeds in her row.", "had some reeds on exactly 2 sides". An
      alternative is to call the object "reed bed", which reads like any other noun;
      the drawings on order are named `reeds_*`.
124. [ ] **Judge the packs and the rooms of the evening of 2026-12-01 on the phone**
    (MT-22) **(owner)** **(device)**. Ticks saved on the phone point at other cases
    again. In particular:
    - long objects: one in most cases, even on 4 by 4 (79 of the hundred Very easy
      cases, counted on the evening of 2026-12-01; every one has its drawing since the
      night). Too many, too few?
    - objects that are a stretch where they stand (a log pile in the Garage and on the
      Rocks, a picnic blanket in the Cave, a canoe in the Hold, a corner desk in the
      Engine, a boat on the Sand, a lifeboat at the Bow)
    - (The standing drawings and the bare Christmas cast arrived that night, item 121:
      nothing is turned and nobody always wears a hat.)
    - on the card of a kitten (cat mode, a case about a kitten) the title still carries
      the victim's looks, "Vlad (glasses)", and the kitten's drawing shows none. Older
      than this round; the same would hold for a victim's looks once victims are
      ordinary people. Decide whether the silent one has looks at all. (The same point
      is the last bullet of item 144.)
125. [ ] **Half the heads are never seen** (found 2026-12-01). A case names its suspects
    in the order of the name list and has eleven at most, so only Anna and Adam to Kira
    and Karl appear; the heads of Lena and Leo to Zoe and Zak are drawn and unused. To
    use them the generator would draw a case's names from all twenty-two pairs: the
    letters on a grid would then be any eleven of the alphabet instead of A to K, the
    lessons would need a look, and every pack is made again. **(owner)** decides.
126. [x] Moot 2026-12-01 (night): the owner fixed the fonts (APP-UX-009). Bold is the
    face Jersey 15, not a thickened regular; letters on the grid have their own face;
    there is no choice to follow; "Font" and "Device default" are gone. What is left to
    see on a phone is item 127. Was: **Fonts: known limits** (2026-12-01). (a) Jersey 15 and VT323 have no bold
    weight: the bold key words of a statement are a thickened regular. A second weight
    cannot be made from the files; either accept, mark key words another way in those
    fonts (colour, underline), or choose fonts with a bold. (b) Letters painted on the
    grid (row and column labels, lettered discs, names on placeholder objects) are in
    the face named in `lib/widgets/case_grid.dart` and do not follow the choice. (c)
    Not seen on a phone: sizes, long statements, the licence page (MT-22.1 to 22.4).
    (d) The six languages to come need "Font", "Device default" and "Licences".
127. [ ] **Judge the night's build of 2026-12-01 on the phone** (nothing of it has been
    seen on one; ManualTestPlan MT-23): (a) the fixed fonts and their sizes: VT323 for
    text at 1.3 of its nominal size with its spaces drawn closer, Jersey 15 for bold at
    0.92 of that, on a small phone too; (b) the numbers round the grid, their size and
    distance, on 12 by 12, and the "Grid numbers" switch; (c) green and red pieces with
    their tick and cross badges on every floor, in heads and in letters, and the cards
    that show the same; whether discs that no longer differ by colour on the grid are
    missed; (d) no moving on and no scrolling after a wrong placement; crosses from
    right pieces only; no ring for a clash; (e) the hint on the grid: marks, black then
    green, the pulse, the bar, Next and the lamp, what ends it, a wrong placement of each
    of the three kinds; (f) lesson 2 with the hint. Pictures the agent looked at:
    `output/shots/app_round/`. **(owner)** **(device)**
128. [ ] **Approve the copy of the night of 2026-12-01** (proposed, in use). **(owner)**
    - The menu: "Grid numbers".
    - A square: "column 2, row 3"; with two grids "column 2, row 3 (Upstairs)"; the
      card title "Cora  ·  column 2, row 3"; a statement "She was in **column 2**."
    - The hint's bar: "Step 2 of 5"; buttons "Next" and the close button ("Close").
    - "Not in a row or column that is already taken."
    - "One square is left for **Cora**." (for the **wallet**)
    - "Only this square is left for **Cora**." (never in a shipped case)
    - "**Cora** said: She was beside a **boat**. This square does not fit that
      statement."
    - "**Ben** is already in this row, so **Cora** cannot be." / "... in this column
      ..." / "**Ben** is on a square next to this one, and no two were next to each
      other."
    - "So this square is not one of those left for **Cora**."
    - "Take **Cora** off this square and place her elsewhere." (him; it)
    - Changed sentences of a step: "**Ben** is on **column 2, row 3**, so **row 3** and
      **column 2** are taken."; "**Column 3** must hold someone, and only **Ben** can
      still be there."
    - Glossary, "Row and column": "Columns and rows carry **numbers**, written round
      the grid: columns from the left, rows from the top. A square is named by both:
      **column 3, row 2**. Only one of the {ones} is ever in a row, and only one in a
      column."; "Same position": "The **same position** on another grid: the same
      column number and the same row number, on the other grid."
    - The lesson lines changed in `tool/write_lessons.py` (about 75 lines; `git diff
      tool/write_lessons.py`): columns by number, "the lit square" and "these two
      squares" in place of lists of square names, `{sq:D3}` where a square is named
      ("Tap column 5, row 3."). New or retold in lesson 2: "The tick": "{A} turns
      green: the right square. The green tick says the statement fits. The game then
      selects the next {one}." (US: "check mark"); "A mistake, on purpose": "{B} was
      in the Sea, in row 3. Put {B} in row 1 anyway: tap the lit square."; "The red
      cross": "{B} turns red: the wrong square. It is in the Sea, so that statement
      has a tick. It is not in row 3, so that one has a red cross." (US: "check mark",
      "red X"); "The marks": "Every mark is a square where {C} can still be. The bar
      under the grid gives the reason. Tap the lamp again for the next reason.";
      "Place {C}": "One mark is left, and it is green. Tap it." (both shortened on
      2026-12-02, item 175). In lesson 4: "{B} and
      {A} now share row 3. That cannot be: {B} turns red, the wrong square." In lesson
      1: "Columns and rows have numbers: columns from the left, rows from the top. {A}
      is on **{sq:B2}**."
129. [x] **Long hints on very hard cases**: closed by the owner, 2026-12-02: "Leave them
    long, as long as they explain clearly step by step, what is going on" (GEN-052 keeps
    every step explained). As it was: a walk of up to 32 steps was counted
    (average 4.3; `test/engine/hint_walk_test.dart` prints it). Since 2026-12-02
    (GEN-052) every step of a walk is needed by a later one: 30 at most, 700 of 13,891
    walks over 12 (`docs/features/Hints.md`), so shortening needs a ruling. Decide whether to
    shorten: leave out the steps about other people, fold several statements of one
    person into a step, or stop after some steps with "and so on". **(owner)**, then
    the engine.
130. [ ] **A hint about a wrong placement can give away somebody else's square.** When
    the square fits the person's own statements, the reason is the steps of the solver
    that rule it out, and one of them can be "**Ben** is on **column 2, row 3**, so
    ..." about somebody not yet placed. Alternatives: say only that other statements
    rule the square out; or stop at the first such step. **(owner)**
131. [ ] **Left over from the fixed fonts and the numbered columns** (2026-12-01):
    (a) Geist Pixel was checked for A to Z, digits and "?" only, not for the letters of
    the eight languages (it draws a person's first letter; no language changes a first
    letter today, `Wording.personName`). Done since: (b) the books were made again with
    numbered maps on 2026-12-01 (`output/20261201_192835/`); (c) the zoom's reset
    button is in the bar of the case (item 136).
132. [x] (Done the same night: the six languages were written in full and are offered;
    kept for the record.) **The six stub languages need the members of the night of 2026-12-01**:
    `squareName`, `gridNumbersLabel`, `hintStepOf`, `hintTaken`, `hintOneLeft`,
    `hintOnlyLeft`, `hintWrongStatement`, `hintWrongClash`, `hintNotAmong`,
    `hintTakeOff`, the `{sq:...}` lesson placeholder and about 75 new lesson lines
    (`docs/process/AddingALanguage.md`, "What changed on the night of 2026-12-01").

## 10. Other screens (investigated 2026-11-25, docs/features/Screens.md)

Recommended order: 72, 73, 74, then 75 (docs/features/Screens.md).

72. [ ] Type and spacing scale chosen from the shorter side of the screen (phone,
    tablet, TV), applied through the theme; case list in two or three columns on
    wide screens; cards in two columns beside the grid when there is room.
73. [ ] Keyboard, remote and game pad: a cursor on the grid moved by arrows or the
    D-pad, OK doing what a tap does (`CaseSession.tap`); keys for next and previous
    person, hint, one more statement, close the message, restart and back; a
    visible focus ring on every control, the grid focused first; a widget test
    that plays a case with keys only, and a planted bug in `tool/plant_bugs.py`
    for "a key does something a tap would not".
74. [ ] Decide whether TV is a target. Tried on the BRAVIA 2015 on 2026-11-25: it
    runs, the remote opens cases and hints, no square can be reached and no focus
    is visible (docs/features/Screens.md). **(owner)** to judge it on the sofa.
75. [ ] Google TV: launcher entry, banner, touchscreen not required, TV layout with safe
    margins, Play Console TV form factor. Only after 73 and 74.
76. [ ] Build and run once on iOS and on the web; neither has been built yet. On the
    web also check the load size (the packs are source).
85. [ ] Manual pass on a real tablet, with split-screen and a foldable's inner
    display (ManualTestPlan). Nothing has been run on a tablet. **(device)**
86. [ ] Try the Chromecast HD on the owner's network (a real Google TV, Android 14)
    once 73 exists; the BRAVIA trial was on Android 7. **(device)**
87. [ ] Desktop (Windows, macOS, Linux): not set up. Needs 73, a minimum window
    size, and a meaning for hover and right-click. v2.
88. [ ] Put the build with the area-name tabs on the owner's phone (it was not
    connected on 2026-11-25), and decide whether the app stays on the BRAVIA.
    **(device)** **(owner)**

## 11. Found on 2026-12-01 (night) and after

Items added after the sections above were full; numbered on from 133.

133. [ ] **A hint without reasons in a liar case** (found 2026-12-01 by
    `test/engine/hint_walk_test.dart`): in `christmas-expert-077`, with three people
    placed, the logic solver cannot go on (it solves the case from the empty board,
    GEN-014, not from every board), so `CaseSession.hint` names the next person from
    the stated answer and the walk ends "Only this square is left for **Vixen**."
    One walk in 8540. Either make the liar split use the people placed (a statement
    their square breaks is the lie), or keep such cases out of the packs. Engine.
134. [ ] **Copy of the object card, to approve** (with item 128): "It covers 2 or 3
    squares." for an object of two sizes (a hedge), and for an object that blocks
    only "It covers 3 squares." without "Someone on one of them is on it, not beside
    it." (proposed by the generator agent, built 2026-12-01). **(owner)**
135. [ ] **The lessons against the room rule GEN-048** ("a room named after a thing
    shows that thing"): the thirteen lessons are exempt from the machine check and
    were NOT refurnished, because their steps name objects and squares one by one.
    `output/progress/lesson_rooms_r3_2026-12-01.txt` lists what would not pass: a
    Kitchen without a counter in lessons 1, 3, 5, 7, 10 and 13, a Living Room without
    a sofa (3, 7), a table in the Hall (1), an empty hotel Pool (8), a Park without a
    tree (6, 11, 12), rooms a place does not have (Study, Road, Station, Restaurant,
    Terrace, Shed, Market). Decide: refurnish the lessons (cases and step texts,
    `tool/lessons.txt` and `tool/write_lessons.py`), rename their rooms, or leave
    them. **(owner)**
136. [ ] **Left by the generator's round 3** (2026-12-01): `tool/write_sprite_prompts.py`
    still says "Room 1" and "Room 2" for the hotel's Suite and Attic (docs/Art.md is
    corrected by the docs audit of 2026-12-01). (Done since: `drawnLostThings` is 10
    and the books were made again with it, item 147; the zoom's reset button is in the
    bar of the case.)

137. [ ] **Owner judges the magnifying glass on the phone** (APP-GAM-016, built
    2026-12-01 with a glass drawn by the game): the five seconds, its size, the pop,
    how long it lingers on the found piece (0.45 s), the slow pulse and that it rests
    after about a minute (38 pulses); and that 33 of the 1213 cases never show it
    (their boards leave more than one square for the last piece). **(owner)**
138. [ ] **Sounds**: the owner makes the 27 effects (prompts in
    `output/prompts/sfx_prompts.txt`), saves them in `sounds/`, and
    `py -3 tool/convert_sounds.py` writes `assets/sounds/`. Then, on a phone: are they
    heard at once, not too loud, silent with the phone on silent (Android and iPhone),
    and do `place` and `right` sound well together (two effects per placement)?
    Decide whether sound is on at first start. Nothing has been heard yet. **(owner)**
    Update 2026-12-01 (evening): the files are in `assets/sounds/`, but the owner heard
    nothing "even at full volume" with the phone on vibrate. Cause found: the game
    asked the package to respect silence, which on Android plays on the notification
    ringtone stream, muted on vibrate. Fixed (APP-UX-011): the media stream on
    Android, ambient on iOS; one player per effect in the ordinary mode, the moves'
    effects got ready at start; failures written to the debug log. Judge MT-30 on the
    phone. Update 2026-12-03: all 27 files are in `assets/sounds/` (the last three,
    `random_ready`, `zoom_in`, `zoom_out`, came in `input/new17`); "right" plays at 80%
    (owner). Left: hearing them on the phone.
140. [ ] **Copy to approve, second batch** (2026-12-01): the menu entry "Sound"; the
    button "Last step" in the bar of a long hint (shown while more than three steps
    are still to come; it goes straight to the last). **(owner)**
142. [ ] **Native review of the six translations** (2026-12-01). All eight languages are
    offered, and six of them (fr, es, pt-BR, pt-PT, ro, pl) are agent drafts that no
    native speaker has read. Since 2026-12-07 Italian (`it`) too: an agent draft on the
    menu, read by ChatGPT only (item 265). One review prompt per language, each opening with
    "Forms most worth a native eye": `output/translation/review_fr.md`,
    `review_es.md`, `review_pt-BR.md`, `review_pt-PT.md` (and
    `review_pt-PT_differences.md`, what Portugal says differently from Brazil),
    `review_ro.md`, `review_pl.md`, each with its `_forms.md`, and since 2026-12-07
    German, `review_de.md` (on the menu as a draft, read by ChatGPT only, item 264); the index is
    `review_all.md` (`dart run tool/write_review.dart all` writes them again).
    Romanian first (the owner reads it). **For an AI chatbot first (owner, 2026-12-04):**
    `output/prompts/all_translation_review_prompts/` (`README.md` gives the order: paste
    `00_context.md` with `images/0*.png`, then each `<code>.md` with `images/<code>/`),
    every string with where it is shown, its limit at 360 dp and a real example; written
    by `dart run tool/write_review.dart prompts`, the pictures by
    `RUBY_REVIEW_SHOTS=output/prompts/all_translation_review_prompts/images flutter test
    test/screens/review_shots_test.dart`. A chatbot's answer is advice; a native reader
    reads the same files later. APP-L10N-003 is Partial until this is done.
    By the owner's ruling of 2026-12-01 ("Keep them on the menu") the six stay on the
    menu as drafts while the owner tests. **Before any release:** a language no fluent
    reader has reviewed comes off the menu (`ready` false in its file) or is reviewed
    (APP-L10N-002). After the review, ask again about the cast names (item 143).
    **(owner)** **(gate)**
143. [x] **Cast names in other languages**: ruled 2026-12-01 by the owner, "Keep
    English names (for now)": "Santa", "Mrs Claus" and the rest stay English in every
    language, as built; to be revisited after the native review (item 142). The options
    stay in docs/features/Translation.md, "The names of the Christmas cast".
144. [ ] **English copy to approve, found by the translators** (2026-12-01; nothing
    changed, each needs the owner's word):
    - "Counting the wallet, He had exactly 2 others in his area." The capital after
      the comma (`lib/engine/lang/en/en_statements.dart` line 316: `'Counting $thing,
      $he had exactly ...'`; also "Counting the star, ..." at Christmas).
    - The rule "**1** rows stay empty." / "**1** columns stay empty." for one empty
      line (`en_statements.dart` lines 386 and 388: no singular).
    - The case list "Home · 5x5 · 1 people" (`lib/engine/lang/en/en_ui.dart` line 46:
      no singular; no pack has one person, the catalogue does).
    - "How to play" (books), detective: "the one beside a thing **took** or **hid** it"
      (`lib/engine/lang/en/en_story.dart` line 72: "beside" is a word of the rules with
      another meaning; the one in its AREA took it) and "A dark object blocks its
      square; a light one can be stood on" (line 90: dark and light are not how the
      game tells them apart on screen).
    - "Every man was **not** in the Kitchen." (`en_statements.dart` `everyone` with a
      denied test): can be read as "not every man"; the translators said it as "No
      man was in the Kitchen" (French, Spanish, Polish, Romanian).
    - "exactly 0": the shape "Exactly **0** people were ..." where a count of nought
      would read "Nobody was ..." (`en_statements.dart`, `Count`; the generator draws
      no 0 today, the catalogue does).
    - Lesson 2, step "The marks": "The bar under the grid gives the reason."
      (`tool/lessons.txt`, `lib/lessons/lessons.dart` line 98): the bar is above the
      cards, under the grid only on a tall screen; "The bar below the grid" or "The
      bar of the hint".
    - The card of a named thing shows the victim's looks: a kitten's card reads
      "Vlad (glasses)" (`lib/screens/case_screen.dart` line ~1108: `find.named`
      keeps the traits for the mouse and the kitten).
    - The detective's rule "No two people were next to each other" in a case about a
      wallet: the rule binds the wallet too (`en_statements.dart` `rules`, the
      detective branch). The cats and Christmas say "No two were ...".
    **(owner)**
145. [x] **Polish at Christmas: "pan/pani" and "postać"** instead of boy, girl and
    friend: accepted by the owner's ruling of 2026-12-01 ("Accept"), for the reasons in
    `lib/engine/lang/pl/pl_statements.dart`; noted in docs/features/Modes.md (the
    table of who is counted) and Translation.md. A native reviewer may still say
    otherwise (item 142).
146. [ ] **Romanian and Polish say "Incorrectly placed." without agreement**
    ("Loc greșit.", "To złe pole."; French, Spanish and Portuguese agree with the
    piece since 2026-12-01). Kept: the neutral line reads better than a
    gendered one there. For the native reviewers. **(owner)**
147. [x] **Make the books again** with `drawnLostThings` at 10: done at the final run of
    2026-12-01 (`output/20261201_192835/`, docs/features/Books.md).
148. [ ] **Judge the pixel interface on a phone** (2026-12-01, APP-UX-012): MT-27 in
    `docs/testing/ManualTestPlan.md`; seen only in rendered pictures
    (`output/shots/ui_art/`). In particular the wooden bar under the status icons, the
    pressed button, the speed of the star burst, the panel scale (a third) and the
    paper's grain. **(device)** **(owner)**
149. [ ] **UI art drawn but not used yet** (2026-12-01): `stamp_red` (a stamp for a
    wrong solution or a failed case, if the owner wants one), `mark_lock` (cases behind
    the purchase, when the purchase is built), `mark_star` (no use decided). The
    badges stay on the pieces only.
150. [ ] **Still Material inside the pixel screens** (2026-12-01): the ticks of the
    menu's checked entries and its dividers; the drag handle and body of a term's
    sheet (on the cards' pale colour); the snack bar "no random case"; the spinner
    while a case is made; the number discs of the lists (tan, but Material circles);
    the text buttons "Skip", "Last step", "Back to the list", "Cancel"; the dimming of
    the walkthrough; Flutter's Licences page (only its back arrow is drawn). None
    breaks the look badly; each would need a drawing or a decision.
151. [ ] **The books before any sale** (books agent, 2026-12-01; docs/features/Books.md,
    "What waits"): a copyright or credits page (the font credits line is proposed in
    Books.md, "Fonts in print"; no publisher, year or ISBN place yet), KDP covers
    (front, spine, back, with bleed), and the final title (item 49). **(owner)** for
    the text, the cover and the title.
152. [ ] **One printed proof of each book** (books agent, 2026-12-01): judge VT323 on
    paper (its thin grey strokes first: page numbers, "page 46" in a chapter list),
    the small solved maps of 8x8 and 9x9, and whether the enlarged drawings read as
    pixel art or blur. **(owner)** to order and judge.
153. [ ] **The books' own copy** (`tool/make_book.py`, books agent, 2026-12-01), to
    approve **(owner)**: the Christmas book calls the cast "suspects" in the line under a
    title while the engine says "friends"; "2 squares" under a long object; the
    titles; the tips; the Christmas titles repeat their adjective ten times in a row
    ("The Wandering Present", "The Wandering Star" ...: the adjective changes every
    `drawnLostThings` cases so that no title comes twice).
154. [ ] **Lesson 9 at Christmas** (found by the docs audit, 2026-12-01): lesson 9 (hats,
    glasses, men and women) is left out of the Christmas telling (`atChristmas: false`,
    `lessonsFor` in `lib/lessons/telling.dart`) because "its cast has none in a
    statement"; since the evening ruling of 2026-12-01 the cast has looks and is counted
    as boys and girls (GEN-042), and a Christmas subtitle is already written for it.
    Show it at Christmas? **(owner)**, then the lessons.
155. [x] **Stale code comments** (fixed by the robustness audit, 2026-12-01) (found by the docs audit, 2026-12-01; code was not
    touched by the audit): `lib/lessons/telling.dart` `lessonsFor` ("its cast has none in
    a statement"); `lib/engine/hint_story.dart` `WalkCause.fallback` and the
    `hintOnlyLeft` comments in `lib/engine/lang/` ("never in a shipped case": one walk
    in a shipped case ends there, item 133); `lib/widgets/art.dart` `head()` ("a reindeer
    has no drawing at all yet"); `lib/widgets/zoom_view.dart`, the corner button's
    comment cites TODO 136, which is about something else.
156. [ ] **Two decisions the case screen makes itself** (robustness audit, 2026-12-01;
    behaviour not changed, listed for the owner): (a) the solved card reads the
    certified solution straight from the case (`describeSolved(c, c.solution!, mode)`
    in `_solvedCard`, `lib/screens/case_screen.dart`) instead of asking the session
    for the solved line; (b) a person's card decides by itself whether it shows their
    looks (`_personCard`: no looks for a silent piece unless the find is named, as
    the mouse and the kitten). Both are game decisions in the view, against "the
    engine decides, the view draws": candidates to move into `CaseSession` or the
    wording, with a test each, when the screen is next changed. **(owner)** to agree,
    then **(agent)**.
157. [ ] **Case-wide clues in a group of their own** (left over from APP-UX-007, retired
    2026-12-01 by the owner's ruling "Automatic ticks"): that file also asked for the
    case-wide clues (the rules) to be visibly apart from the people's statements; no
    other requirement carries it. Wanted? **(owner)**
158. [ ] **Ticks among the placed, on a phone** (owner's ruling, late 2026-12-01; GEN-036
    rewritten, built and tested the same night): a statement about everybody else is
    ticked among the people placed and the tick can turn into a cross. Play it (MT-29.1
    to 29.5) and judge whether a tick that later turns into a cross reads as fair.
    **(owner)**
159. [ ] **Second drawings of the one-square objects** (owner's ruling, late 2026-12-01;
    APP-UX-013): the game looks for `assets/art/objects/<name>_2.png` and alternates
    as for the long objects (built and tested with substitute images). Waiting: the
    prompts (art agent, same night), the owner's images, the cut. Then MT-29.6 and 29.7.
    **(art agent, owner)**

161. [ ] Apply the counter and shelf review of 2026-12-01 to the sixteen waiting places
    (shelf out of office Print Room, police Detectives, flats Flat 1/2, paris and london
    Bookshop, india Tailor, ski Rental Hut, frozenlake Boat House) when they join the
    packs (TODO 103). **(agent)**
162. [ ] The pantry shelf was kept in the Home and Cabin Kitchens and the Bakery as well
    as pantries, shops and stores (2026-12-01): confirm. **(owner)**
163. [ ] **A look per mode: Christmas and cats** (owner, 2026-12-01). Built
    2026-12-02 as the owner chose, approach (c) (APP-UX-015,
    `lib/theme/mode_look.dart`, docs/features/Modes.md "The look of each mode"):
    Christmas complete (paper, ink, a band of snow, lights and holly on the top bar,
    holly on the hint note, snow on the solved card); cats with what is drawn (paper,
    ink, ginger accent, the tail on the note, paws on the solved card). Left: the owner
    judges it on a phone (MT-36), and the three peeking cats (`ui_ornaments_cats_2`) are
    cut; they then show by themselves (listed in `ornaments.json`, no code).
    **(owner, then art agent)**
164. [ ] **Dune redrawn with cacti** (problem 28): the prompt `objects_dune` is first in
    `output/prompts/all_prompts.txt`; the old drawing is kept in
    `output/old/dune_before.png`. The snow pile has the same fault (a pale heap on pale
    snow): redraw it too? **(owner, then art agent)**
165. [ ] **Keep a board in progress when a case is left** (2026-12-01, found with
    APP-GAM-017): neither the pieces nor the player's crosses are kept when the player
    goes back to the list; a case opens empty. Wanted? If so, one saved board per case
    (pieces, crosses, extra statements already are). **(owner)**
166. [ ] **Judge the view round of 2026-12-01 (evening) on the phone** (MT-31 to
    MT-33): faces whole with a green or red edge hugging them, the gold edge of the
    silent piece, the cross on a wrong piece and no tick on a right one; black letters
    on the cards; letters centred in their discs and discs in their squares; black
    crosses; the player's own crosses (long press), told apart from the game's by
    weight: enough, or a pencil grey instead? The numbers round the grid at an even
    distance on all four sides; "Next case" across the solved card. **(owner)**
    **(device)**
167. [ ] **A wrong piece: cross badge or dashed outline** (2026-12-01): with the green
    tick gone, a right piece is told by green alone and a wrong one by red and its
    cross. The agent kept the cross (APP-ACC-001). Alternative: no badge at all, the
    red edge dashed. Confirm. **(owner)**
168. [ ] **Hint copy** (hint agent, 2026-12-01; APP-GAM-006): the crossing-step
    sentences and "Previous" **approved as written in English** (owner, 2026-12-02);
    left: native readers of the five drafts (item 142). **(owner)**
169. [ ] **Judge the hint round on a phone** (problems 24 to 29): one step per statement
    with struck letters, highlighted squares and areas, Previous, the bar's layout.
    **(owner)** **(device)**
170. [ ] **Copy to approve, view round** (2026-12-01, evening): the object card's
    sentence for every object of several squares one can be on now follows the
    owner's approved English for the bed ("If someone is standing on one of the
    squares, it is considered "on" the bed, not "beside" the adjacent bed square.")
    with each object's name; the five drafts (es, fr, pl, pt, ro) say the same meaning
    and wait for TODO 142. The silent piece in the letters view is a letter: `V` in
    every everyday case (Viola the kitten, the wallet, the gun), `?` for what is lost
    at Christmas (its id): confirm. The "+" of the cards is the lightbulb, as the
    bar's hint is: two lightbulbs, two meanings (more statements, a hint): confirm.
    **(owner)**

171. [ ] Problem 33 done (GEN-050, 2026-12-01): the diving board's plate stands on the
    pool's edge. See it on the phone: tutorial-010's plate should now be at row 4.
    **(owner)**

## 12. The round of 2026-12-02

172. [ ] **Exploratory campaign over every case** (owner, 2026-12-02: "run exploratory
    testing, playing all the grids ... identify UI issues or findings from player's
    perspective, as well as gameplay issues ... things that appear misplaced, wrong
    hints, or wrong hint order, unclear hints, maps that can't be solved and guessing
    is needed (no guessing must be needed)"). Shape chosen by the owner: a machine
    sweep of all 1213 cases (solved by logic with no guess; hint walk from every step
    of the solver's order: true sentences, sensible order, never repeating, reaching
    one square; every map rendered) with agents looking at every rendered map in
    batches for misplaced or odd things, plus about 60 cases played on the emulator as
    a player (10 per level, every mode, Christmas included); at most 6 agents at once.
    Starts when the 2026-12-02 round (lessons, play screen, room misfits) is in.
    **(agent)**
173. [ ] **Judge the lessons round on a phone** (2026-12-02, APP-GAM-008; MT-34): one
    card at the end with the tips above "Next lesson", the card never over a lit place,
    Back asks, a missed tap glows and shakes. **(owner)** **(device)**
174. [x] **Copy to approve, lessons round** (2026-12-02; the English tip **approved as
    written** by the owner the same day, and the list count of those who make a
    statement, "3 people / 3 cats / 3 friends"; the drafts wait on item 142): lesson 10's last line became
    a tip, retold by the agent: "Another area" / "The Yard has two areas. {D} was in the
    Shed, so only {E} was with {V} in the Garden." (before, a "Solved" step: "{TheV} was
    in the Garden with {E}. {D} was in the Shed, another area. {E} is {culprit}."). The
    six translations of it, of lesson 9's two approved lines and of "Leave the lesson?"
    / Leave / Stay are agent drafts (TODO 142). **(owner)**
175. [ ] **Lesson 2's hint steps on a small phone** (2026-12-02): at 360 x 780, "The
    marks" (three lines) and "Place {C}" (a few pixels) had a card whose text scrolls.
    Owner, the same day: "shorten lesson 2's two steps so nothing scrolls". Done by the
    hint-order agent: "The marks": "A mark is a square left for {C}. The bar says why;
    the lamp goes on." (was "Every mark is a square where {C} can still be. The bar
    under the grid gives the reason. Tap the lamp again for the next reason."); "Place
    {C}": "One green mark is left. Tap it." (was "One mark is left, and it is green. Tap
    it."); the lesson card 4 px tighter at top and bottom (`lib/widgets/walkthrough.dart`).
    `test/lessons/lesson_screen_test.dart` now fails if a lesson-2 card scrolls at
    360 x 780 (0 steps scroll, every story). Left: the owner approves the two shorter
    lines (proposed copy); the five drafts wait on item 142. **(owner)**
176. [x] **Owner to judge the borderline rooms of 2026-12-02**: ruled the same day,
    "Please remove all the misfits"; all removed (GEN-029, `docs/Settings.md`).
177. [x] **Waiting places: the same misfits**: removed on 2026-12-02 (park bench and
    street bin indoors, jar shelf outside food rooms, gym mat outside, leafy tree in the
    snow now the pine tree, workbench in the Boat House, crate in the Server Room).
182. [x] **The service counter lying**: drawn (input/new14) and put in the Bank (its
    must), the Shop, the Gift Shop, the Mail Room, the Post Office and the hotel Lobby;
    packs made again on the evening of 2026-12-02.
183. [ ] **Native review of the names of the new kinds** (bookshelf, kitchen worktop,
    service counter; and since the evening of 2026-12-02 cargo pallet, cargo net,
    haystack, work table, rock pool, beach grass, lane rope, ball basket; agent drafts in
    all seven); goes with item 142. **(owner)**
178. [x] **Copy to approve: the "Wrong square:" sentences** per reason kind (APP-GAM-015;
    play-screen agent, 2026-12-02): English **approved as written** by the owner the
    same day; the seven drafts wait on item 142. The new line for a broken statement
    about others (item 186) is proposed apart.
179. [ ] **Judge on a phone: the tabs** (APP-UX-008; 2026-12-02): 12x12 tab names at the
    numbers' size, every tab see-through (all of them since the owner's problem 35 the
    same day), the white names readable on pale floors. **(owner)** **(device)**
180. [ ] **Judge on a phone: cases made ahead** (APP-GAM-018; 2026-12-02): "Generate"
    instant after a minute of play; the phone not warm. **(owner)** **(device)**

184. [x] **Hint order: a step rests on a fact never shown**: done on 2026-12-02
    (GEN-052, `docs/process/DoneLog.md`); the sweep finds 0. As it was: (campaign sweep 2026-12-02,
    `output/campaign_2026-12-02/sweep_report.md` S1: 1296 walks, 330 cases, 66 on the
    first hint). "Alone", "alone with", "no other", "only one" and counting steps use
    people whose squares were never told (e.g. normal-082, Eva's "alone" step resting on
    her untold "beside a potted plant"); subset steps show a group's marks for the first
    time in the same step. Owner, 2026-12-02: specify in the requirements, fix, test.
    **(agent)**
185. [x] **Hint order: a step rests on another person's marks never explained**: done
    on 2026-12-02 with item 184; the sweep finds 0. As it was: (sweep
    S2: 1569 walks, 455 cases; mostly "Column 3 must hold someone, and only Eli can still
    be there" with no step saying why Dana left column 3; the class of problem 29).
    **(agent)**
186. [ ] **Smaller hint and case findings of the sweep** (2026-12-02; owner: check each,
    specify, fix, test): walks longer than 12 steps (up to 31; 353 cases); a statement
    told twice in one walk, not in a row (293); "Wrong square." with no reason although
    a statement is broken (477); dead-end steps with no contradiction shown (263); "A few
    people ..." never says who (202); "that area" said with no area lit (107); wrong-square
    hints over 12 steps (122); an area named but not lit (75); "Wrong square." because
    only the walk rules the square out (677); extras that add nothing (900); two people
    with the same statement (186); an extra that alone gives the square away (97);
    statements the case does not need (70). **(agent)**
    Checked on 2026-12-02 (hint agent; decisions with reasons in
    `output/progress/hint_order_2026-12-02.md`). Fixed: dead ends name their
    contradiction; groups name people and lines; "its area"; areas of "more" and of the
    lie lit; a statement told again merged where nothing in between needs it; "Wrong
    square: that breaks her statement (about X)"; wrong-square walks only what the
    square rests on (over 12 steps: 137 to 62). Not a fault: a statement that comes back
    because a step in between rests on it; "Wrong square." when only a walk can say why
    (one line cannot hold a chain; the hint does). Owner, the same evening: the dead-end
    sentence and "Wrong square: that breaks her statement about **Bea**." approved; the
    group sentence in his simpler form ("**Ben**, **Cora** and the **wallet** fill **rows
    4, 5 and 6**, so nobody else can be there."), done in all eight languages; "dead
    end" never said to a player; long walks stay (item 129). Final sweep on the remade
    packs (`output/hint_order_2026-12-02/sweep_final/`): no leap, no unnamed group or
    dead end, no "that area", no unlit area, no bare "Wrong square." for a broken
    statement. Left: **(owner)** "its
    area" / "the victim's area"; native readers of the drafts (item 142); the generator's four (extras that add nothing,
    two people with one statement, an extra that alone gives the square away; the
    "statements not needed" are not: 54 are a speaker's only statement, GEN-019's
    exception, 13 are used inside a dead end, 4 are in hand-written lessons) go to the
    generator agent as a proposal.
187. [ ] **Campaign phases 2 and 3**: the three map viewers' findings
    (`output/campaign_2026-12-02/viewer_*.md`) are done for what the owner ruled on the
    evening of 2026-12-02 (GEN-053 to GEN-058, GEN-051 at two squares, second drawings,
    Camp Field grass, hotel desk; `output/progress/gen_mapsense_2026-12-02.md`); left:
    the long bench and the standing fence redrawn (art, `docs/Art.md` 12.22), the area
    tabs (viewer 1 section 8), then about 60 cases played on emulators as a player (10
    per level, every mode, Christmas included). **(agent)**
190. [ ] **The lessons break two map rules** (2026-12-02): hand-written, not held to the
    generator's rules, they have a room with three of one kind (GEN-056) and a room on a
    grid its name contradicts (GEN-057); `dart run output/mapsense_measure.dart` names
    them. Fix in `tool/lessons.txt` if the owner wants the lessons held to them.
    **(owner)**
188. [ ] **Judge the mode looks on a phone** (APP-UX-015, MT-36, 2026-12-02): is the
    Christmas bar (32 px taller) too busy or too tall; the snow corners float a little
    above the solved card; the cats' paw prints are small; the cat bar is empty until the
    peeking cats are drawn. **(owner)** **(device)**
191. [x] **The solver stops on a correct board of hard-006** (hint agent, 2026-12-02, the
    final sweep of the remade packs): with only Finn placed (on his square), `solveLogic`
    does not finish ("The Wrong Chalk", 10 steps, hardest pair; from the empty board it
    does), so the hint for Anna has no steps and ends on "Only this square is left" with
    no reason. GEN-026 says the solver finishes from any correct partial board; until now
    only liar cases fell short (TODO 133). One board in 47,233. Either a check in
    `checkShipped` that every one-person board solves (the generator agent), or a solver
    that is stronger after a placement. **(agent)**
    Fixed 2026-12-02 (B4): a waiting victim with one square left rules out its row and
    column on a board that starts from placements (`_victimKnown`, `logic_solver.dart`);
    never from the empty board, so the packs are unchanged;
    `test/engine/partial_solve_test.dart`.
192. [x] **Draw the undo icon** (APP-GAM-005, APP-UX-012; 2026-12-02; prompt written 2026-12-03 night in sheet `ui_icons_3`, since 2026-12-04 prompt 1 of 11 in output/prompts/all_prompts.txt (item 226), drawing awaited): the case bar's undo
    arrow is drawn in code until then (`lib/widgets/pixel_undo.dart`, a stand-in, not
    final art); a file `assets/art/ui/icon_undo.png` (128 x 128, as the other icons) is
    picked up by its name with no code change. Prompt line, in the form of `UI_ICONS_1`
    in `tool/write_sprite_prompts.py`: `("icon_undo", "UNDO: one thick ARROW that turns
    back on itself, a hook: its head pointing LEFT at the upper left, its shaft running
    right and curling down and round to the left below, like a U on its side; it must
    not look like the circular START AGAIN arrow")`. **(art)**
    Done 2026-12-04 (`input/new20`, sheet `ui_icons_3`): `icon_undo.png` cut; APP-GAM-005
    amended (DoneLog, "input/new20").
193. [x] **Start again still asks first** (APP-GAM-005; 2026-12-02): ruled by the owner the
    same day, "No question, Undo is enough". Start again clears at once; one Undo brings
    the board back; the card and its three words are gone.
194. [ ] **Judge the play screen round on a phone** (2026-12-02; MT-38): press and drag
    for crosses (and erase), the undo arrow, the bar's new order with long titles, every
    tab see-through, the necklace without its halo, no card cut under the solved card.
    **(owner)** **(device)**
195. [x] **Copy to approve: "Undo"** (2026-12-02): the tooltip of the new arrow,
    `Wording.undoButton`: "Undo" (en-GB and en-US), **approved as written** by the owner
    the same day; drafts "Deshacer", "Annuler",
    "Cofnij", "Desfazer", "Anulează" wait on item 142. **(owner)**
196. [ ] **Objects with a back** (APP-UX-016; 2026-12-02, B2): owner to judge on a phone
    and in a printed book (`output/shots/facing/compare_*.png`). Open choices: the sunbed
    is left out; a backed object exactly in the middle stays as drawn. **(owner)**
    **(device)**
197. [ ] **Judge on a phone: "area" and "grid" as links** (APP-UX-004; 2026-12-02, B4):
    they are now bold links everywhere (statements, the find's card, hints). Not too much
    bold? Do the taps get in the way of selecting a card? **(owner)** **(device)**
198. [ ] **Native review: the "Area" and "Grid" cards** (2026-12-02, B4): the six
    language drafts need a native reader; goes with item 142. **(owner)**

199. [x] **Lessons 14 "Two in Two Columns" and 15 "Crossing Squares"** (2026-12-02, owner:
    "teach in the tutorials also the topics depicted in input/problem38 and 39"; boards and
    words of our own): English copy proposed, six languages agent drafts; owner to decide
    whether they move before the case-rule lessons. Ruled 2026-12-02: they stay at the end
    (14, 15); English approved ("Approve, I'll check on the phone"). **(owner)**
200. [x] **Lesson texts carry glossary link marks** for area / grid / same area / same grid
    (26 lines, 2026-12-02): approved 2026-12-02, to be checked on the phone. **(owner)**

201. [ ] **Books, copy to approve** (2026-12-02): "Try ideas here" and the running head
    "RUBY DETECTIVE SUDOKU · <mode> · <place>"; should the title page also say "Ruby Detective
    Sudoku"? Batch `output/20261202_203125/`. **(owner)**
202. [ ] **KDP Expanded Distribution**: A4 is probably not eligible (from summaries; check
    kdp.amazon.com). If it is wanted, make the paperback in Letter too (one entry in TARGETS
    of tool/make_book.py). **(owner)**
203. [ ] **Books: measure the cards' height from a first PDF** instead of the estimate, so 9x9
    pages can use their free 1.5-2 in for larger statements and a larger practice grid; four
    cases get a practice grid under the minimum (cat 11-04, 12-04, 12-05, Christmas 12-04).
    Etsy PDFs are 18.7-19.6 MB, close to 20 MB. **(agent)**
204. [ ] **Horizontal sofas and beds along a bottom wall face the wrong way** (cat book p49,
    "The Second Whistle"): a left-right mirror cannot fix it (APP-UX-016); needs a drawing seen
    from the other side or a generator rule. **(owner)** then **(art)**/**(agent)**
205. [ ] **Judge the three doors on a phone** (APP-UX-017; owner, 2026-12-02: "3 big
    doors"; MT-39): the main page, each door's list in its look, the back arrow to the
    main page, no mode in the menu, ticks per door and lessons shared. Pictures:
    `output/shots/doors/`. **(owner)** **(device)**
206. [ ] **A drawn door per mode, if wanted** (APP-UX-017): today each door is built from
    the kit (card edge, bar wood with the mode's band ornaments, the mode's paper, three
    heads). Prompt line if the owner wants drawings: "Three wide pixel-art door panels,
    192x128, same kit as panel_card: a detective's study door with a brass magnifier
    knocker; a cat-flap door with paw prints; a snowy wooden door with a wreath; no
    words, no finds." **(owner)** then **(art)**
208. [ ] **Retire `christmasTitleBar`**: since the doors (2026-12-02) every list says its
    mode's name (`modeLabel`); the key is used by no screen. **(agent, ENGINE)**

211. [ ] **Ruby Detective Sudoku everywhere** (2026-12-02): the app, books, store listing and reel scripts carry the name; the trademark and store check (TODO 49) still runs before any sale. **(owner)**
214. [ ] **Full honesty run** (`RUBY_HONEST_ALL=1`, `RUBY_FREE_ALL=1`) never finished in the ruby round (stopped after 80 minutes); the samples and the campaign sweep (70,694 walks, 0 leaps) pass. Run it once on a quiet machine. **(agent)**
216. [ ] **Judge the tutorial's strip on a phone** (APP-GAM-008, owner's rulings of 2026-12-03 on input/problem40 to 45): the step in a strip under the top bar, the map at its size and the page scrolling what the step lights into view; Previous / Next / X like the hint's bar; "Your move" greyed on a step that waits (English "Your turn", owner 2026-12-03; the Romanian "Acum tu"); "Resume tutorial" / "Start tutorial" (English proposed; agent decision: resume at the step reached with that step's board). Pictures: `output/shots/tutorial_ui/`. **(owner)** **(device)**
217. [ ] **Judge the placement pulse on a phone** (APP-GAM-015, 2026-12-03): twice on a right square then the list scrolls (0.7 s), once on a wrong one; with reduced motion no pulse and the list jumps; in a lesson the list is left to the step (agent decisions). **(owner)** **(device)**
218. [ ] **Tutorial audit** (owner, 2026-12-03: "begin an audit using exploratory testing during which agents play every game tutorial, in every mode, and every language"; ruled "Render all, agents read; play a sample"): every step of the 15 lessons rendered in 3 modes x 8 languages (`output/tutorial_audit/renders/`), one reading agent per language, then the lessons played on an emulator in English and Romanian in one mode; findings proposed to the owner before any fix. Started 2026-12-03 after the tutorial fixes went green. Reading done the same day (`output/tutorial_audit/findings_*.md`, `proposals.md` with the owner's rulings); fixes made in the afternoon round of 2026-12-03 (item 219, closed: DoneLog); the full re-render after it showed 0 problems in 5728 pictures (`output/tutorial_audit/renders2/`). Left: the lessons played on an emulator in English and Romanian. **(agent)**
220. [ ] **Judge the round of 2026-12-03 on a phone** (owner's rulings in `output/round_1203/decisions.md`; pictures in `output/shots/grid_1203/`, `output/round_1203/screens_shots/`, `output/shots/play_1203/`): the magnifying glass on a solved board (its size; its handle over a neighbour's head on small grids, e.g. lesson 1 over Anna); heads at 90% of the square hiding the object under them (a chair under a head is barely seen); the red corner X on every floor and the dark grey grid lines on dark floors; the lying bunk berth (about a fifth of each end square bare); the luggage rack and the dining table at 40 px; the height of the Christmas snow on the bar; the size of the detective's hat-and-glass mark; the tops repeated along the bars and the doors; the three buzzes (tick, light, strong) and their strength, with the phone's "touch feedback" setting on; "right" at 80%; the French narrow spaces (U+202F, U+2011 are in none of the four fonts: the phone draws its own); and the night's round (APP-UX-015, APP-UX-017; pictures in `output/shots/modecolour_1203/`): the mode colours (carmine; caramel and peach; pine and berry), the bigger detective hat (0.9 of the band), the door gap (28 px) and "Easy, then remember" (the lists open on Easy, then on the tab last used). Note for the owner: the cats' bar is #935A33, darker than your #B8794A, because cream text on #B8794A has a contrast of 3.1, below 4.5; #B8794A is the bar's rim. Then a ManualTestPlan line for APP-UX-018. Since 2026-12-04 the carmine, caramel/peach and pine/berry colours, the 0.9 hat and the three heads are gone; judge instead the round of 2026-12-04 (`output/round_1203/decisions.md`, "Problem 64 and new19" on; pictures `output/shots/design_1204/final/`, `output/pixel_try/crisp_*.png`, `output/pixel_try/shots_cards/`, `output/shots/art_round9/icon_preview.png`): the "C Deep mode colour" colours in every mode (oxblood, caramel-brown, pine bars; brass tabs and buttons; the selected card's muted frame; the detective's quiet stripe instead of the plaid) (APP-UX-015); the hat at 1.5x the band, standing on its foot; the cat on the roof's ridge; five heads per door (APP-UX-017); the new question-mark app icon on the home screen and in the app drawer, round and square masks (APP-AST-005); the bigger area names and margin numbers (0.235 of a square, 8.2 px floor on big grids) and the crisp, nearest-pixel drawing of grid art, pieces and icons (APP-UX-019); the statement cards' heads at 68 px (APP-UX-014). Since the night of 2026-12-04 the hat and glass are gone from Detective everywhere and the doors spread to fill the screen (no 28 px gap); judge also (`output/round_1203/decisions.md`, last sections; pictures `output/shots/anim_1204/`, `output/shots/p67/`, `output/shots/long_press_1204/`): the motions of APP-UX-020 (the three doors landing from left and right with `door_land`, the door opening into its list and closing back, the list rows sliding in, the board drawn on a new case with objects flying from the nearest edge and `board_land`: is 1.8 s too long on a 12x12?, the dust, the placement bounce and the shake of a wrong one (APP-GAM-015), the solved celebration's sparkles, snow or paw prints: the detective's sparkles are small; a tap finishes each, reduced motion shows none); the magnifying glass centred on the find, smaller at an edge (about 0.82 in a corner) and arriving in 1.4 s, with the find at 1.2 under the lens partly cut by the ring in a corner (APP-GAM-016); the hint's Close in the top right corner and the hint explanations of GEN-068 (each of the person's squares named with its reason, "on is not beside"), and a lesson's last hint step without its row of buttons; a long press on an object opening its card with all its squares ringed, the dim of the card's sheet over the rings, and a drag from it painting nothing (APP-UX-004, APP-GAM-017); the vibration now through the game's own Android channel (`com.jinisolutions.ruby/vibration`, amethyst's way: the view's haptic feedback with FLAG_IGNORE_GLOBAL_SETTING, so it buzzes with the phone's "touch feedback" off; owner 2026-12-04: "vibration doesn't work") and the new vibration and undo icons. Then a ManualTestPlan check "long press an object". **(owner)** **(device)**
221. [ ] **More train objects** (DATA, 2026-12-03): with the sofa, beds, rugs and long bench out of the trains (problems 52, 60), each train room has two long kinds, below the three of the rule (Engine: log pile, coal heap; First Class: clothes rack, seat with a table; Second Class: corner bench, seat with a table; Sleeper: bunk bed, wardrobe; Luggage Car: ladder, clothes rack; both trains). Owner, 2026-12-03: "add a few more". Prompts, then the kinds, then the packs made again. Done for the two rooms the owner named (2026-12-04, `input/new19`, docs/Art.md 12.33): the trunk stack and the mail sacks in both Luggage Cars (now four long kinds), the bar counter and the serving trolley in both Dining Cars; packs and books made again. Owner's rulings the same day: shown as "pile of trunks" and "mail bags" (done in every language); the short drawings (pile of trunks all four, mail bags standing, bar counter lying) "Ask again": prompt `objects_long_67` written, cut over exactly those files when it comes (docs/Art.md 12.35). The sheet `objects_long_67` came back and was cut on 2026-12-04 (`input/new20`: the pile of trunks all four, the mail bags standing, the bar counter lying, now 1.5 to 2.1 times as long as thick); the Engine's new objects are in (item 227). Left: First Class, Second Class and Sleeper still have two long kinds each and the Engine has one, the console (GEN-046's exception); the trolley blocks (owner, 2026-12-04: "It blocks"; as drawn and listed).
222. [x] **Draw `icon_vibration`** (APP-UX-018, 2026-12-03): Material's vibration icon stands in on the menu until then. The prompt is written (2026-12-03 night): sheet `ui_icons_3`, since 2026-12-04 prompt 1 of 11 in output/prompts/all_prompts.txt (item 226), with `icon_vibration`, `icon_vibration_off` and `icon_undo` (TODO 192); the drawing is awaited. When it arrives: a `UiArt.vibrationOff` name and the menu swapping it in when the switch is off, as the Sound entry does. **(art, then agent)** Done 2026-12-04 (`input/new20`): `icon_vibration` and `icon_vibration_off` cut, `UiArt.vibrationOff`, the menu swaps them (APP-UX-018 amended; `haptics_test`).
223. [ ] **Spanish lesson 8's subtitle still says "pieza"** ("cómo cuenta la pieza que no habla", `lib/engine/lang/es/es_lessons.dart`), a word the lessons avoid (APP-GAM-008); needs another word (WORDS, 2026-12-03). **(agent)**
224. [ ] **The store's "Many places" line** (`docs/marketing/StoreListing_Draft.md`) still names the everyday places of draft 2; since 2026-12-02 each mode has its own twelve places, and the packs of all three modes are in the app. Rewrite it (left over from item 212). **(owner)**
226. [ ] **The two object drawings still owed in `output/prompts/all_art_prompts.txt` and three sounds** (2026-12-04, rewritten after `input/new23`; one image each, in order). Of the five object sheets of 12.40 and the deck sheet, `input/new23` brought all six (DoneLog "input/new23, the object sheets", `docs/Art.md` 12.43): `things_2_fine_2` (third try, 98 to 129 art pixels a square), `objects_long_simple_3_2` (corner counter variant 2), `objects_long_fine_5` (seats and berths standing) and `objects_deck` cut; refused and held in `output/new23_objects/held/`: `objects_variants_7_fine_2` (a third time no finer) and `objects_long_simple_4` (the corner desk drawn in a diagonal view, arms too thin). Now: 1 `objects_long_simple_4` (second try, the accepted corner counter attached as the model) and 2 `objects_variants_7_fine_2` (fourth try, `things_2_fine_2` attached first as the pixel to copy), each with its "Second try" line (section 12 of `tool/sprite_prompts_round9.py`); the third prompt of the list, `place_tops_christmas_3`, is item 237. Sounds: `door_land`, `board_land` and `sparkle`, the three prompts of `output/prompts/all_sfx_prompts.txt` (APP-UX-020, APP-UX-011; played by the motions, silent until the files exist). The owner generates them and drops them in `input/` **(owner)**; then each is cut and looked at in renders **(agent)**. If the fourth try of `objects_variants_7_fine_2` comes back no finer: ask the owner whether to stop attaching the coarse `objects_variants_7` (the image tool copied its pixel three times). Ask the owner about the second tier of coarse drawings (hedges, corner bench, cat things, cat tunnel, `objects_long_61`, standing sofas, tram, fence; `docs/Art.md` 12.37) and, optionally, the train at one detail (the lying berths of `objects_long_65` and the trunks, bar and mail sacks of `objects_long_66` are 124 to 203 art pixels a square, twice the target). **(owner)** then **(agent)** Update 2026-12-05 (`input/new24`, docs/Art.md 12.45): the oak corner desk is cut (variant 1); still owed, the three prompts of all_art_prompts.txt: `objects_variants_7_fine_2` (fifth try: a sheet of other objects came back), `place_tops_christmas_3` (third try, item 237: generic garlands came back) and `objects_long_simple_4_2` (the cream corner desk alone, the oak row as model).
227. [x] **The Engine, modern, in both trains** (owner, 2026-12-04, problem 66: "the stove doesn't make sense to be inside the locomotive"; rulings "Control desk + driver seat", "Modern in both trains", "Long control console"; `docs/Settings.md` Train, "The Engine, modern"; `docs/Art.md` 12.34, 12.35; GEN-064): when `objects_train_3` and `objects_long_68` arrive (item 226), the control desk (blocks, the Engine's must; three variants), the driver's seat (can be stood on) and the long control console (two squares, blocks, lying and standing, two variants) go into both Engines; the stove, coal heap and log pile come out of both; names in every language (copy to approve, drafts for item 142); packs and books made again. The Engine then has one long kind, the console (GEN-046's exception). `lib/data` is unchanged until the drawings come. **(owner)** then **(agent)** Done 2026-12-04 (`input/new20`): `objects_train_3` and `objects_long_68` cut; codes i, p, q are the control desk (the Engine's must), the driver's seat (can be stood on) and the control console (two squares, backed); the stove, log pile and coal heap out of both trains; names in every language (English approved: "control desk", "driver's seat", "control console"; drafts for item 142); every pack and the books made again; gates green (1036 tests, core coverage 99.13 %), campaign sweep with no guess or leap.
228. [x] **A third variant for one-square objects** (2026-12-04, pixel round): the control desk has three drawings (`control_desk`, `_2`, `_3`), but `variantsOf` in `lib/widgets/art.dart` knows two (0/1: alternating in a room, a chessboard in clusters, `onlyFirstDrawing`), and `objectName` can only map variant 1 to `_2`. The rule needs rewriting for three, with its tests, before item 227 can show `control_desk_3`. **(agent)** Done 2026-12-04: `oneSquareDrawings`; `variantsOf` and `objectName` know three drawings (APP-UX-013).
229. [ ] **Delete the unused plaid** `assets/art/ui/top_detective.png` (2026-12-04): no screen draws it since "C Deep mode colour" (APP-UX-015); left in place by the design agent because the art folder is the art agent's. **(art)**
230. [x] **The glossary's pictures are crisp too** (owner, 2026-12-04: "Crisp too"): `lib/widgets/term_picture.dart` uses `artFilter` since that evening (APP-UX-019).
231. [x] **The normalise run** (owner, 2026-12-04: "Yes, at the end, as tried"; 2026-12-05: "yes, run the normalise now", before the last sheets of item 226). Done 2026-12-05: `assets/art` 31.0 MB to 7.2 MB at each drawing's own resolution, the cutters' hook in (a later cut comes out at its own size), gates green (docs/process/DoneLog.md, "The normalise run"; `docs/Art.md` 12.44; backup `output/art_backup_2026-12-05/`). Left for the owner: the pictures `output/normalise_run_2026-12-05/compare_*.png` and the phone (item 220). **(agent)**
232. [ ] **The detective's mark, laid by no mode** (2026-12-04 night, owner: "ditch the hat+magnifying glass completely for the Detective mode", ruled "Everywhere in Detective"; APP-UX-015): `assets/art/ui/top_detective_mark.png` and its code (`markRect`, `BarOrnaments.mark`, the stripe) are drawn by no screen now. Remove, or keep for later (with item 229, the plaid). **(owner)**
233. [ ] **Crowded drawings, the second tier** (2026-12-04, `output/crowded_1204/list.md`): after the simpler sheets of item 226 (all but the corner desk in since `input/new21`), ask the owner whether the long desks, `service_counter_v2`, `display_case_h2` and the train's dining tables are drawn again simpler too. **(owner)**
234. [x] **Make the cat pack again for the Romanian bird** (done 2026-12-04 with the cat rules, GEN-070) (2026-12-04, problem 74): the title word "Pasăre de jucărie" (no diminutive) is longer, and 15 toy-bird titles of `cases_cat.dart` change under the 42-character limit (GEN-033); until then `generate_cases.dart --dry-run` says the cat pack differs. Names and puzzles do not change. **(owner says when; agent)**
235. [ ] **Alike object names that wait for the owner** (2026-12-04, GEN-069): the pairs `test/lang/object_names_test.dart` found and lists in `waitingForTheOwner` (docs/features/Translation.md, "Rulings of 2026-12-04"): mostly one thing in two sizes ("table" / "long table"); worth a look first: Romanian shelf "raft" inside the new "raft mic de cărți", pt-PT "caixote" / "caixote do lixo", Spanish "caja" / "caja de cartón", the sledges of Spanish, French and Romanian, Polish "kosz" / "kosz na piłki". Rename, or rule them no confusion. **(owner)**
236. [x] **The X button's icon** (done 2026-12-04 from `input/new23`, `docs/Art.md` 12.43b: cut to `ui/icon_x_mode.png` and `ui/icon_x_mode_on.png`, drawn by the X button, the stand-in kept for when they are not loaded; to judge on the phone) (owner, 2026-12-04: "I think we need graphics for the new X button active or inactive. Maybe the icon should be a pencil drawing an X"; `docs/Art.md` 12.41): prompt 6 of `output/prompts/all_art_prompts.txt`, sheet `ui_icons_4` (2 x 1, 16:9): `icon_x_mode` (off, cream) and `icon_x_mode_on` (on, lit). The owner generates it and drops it in `input/` **(owner)**; then it is cut to `ui/icon_x_mode.png` and `ui/icon_x_mode_on.png` (128 x 128, as `ui_icons_3`), and the X button swaps the two with its state **(agent)**. The X button itself is built (2026-12-04, APP-GAM-017: `XModeButton` in `lib/screens/case_bar.dart` already asks for `icon_x_mode` / `icon_x_mode_on` through `UiIcon` and draws a Material stand-in until they are cut), so the cut files slot in with no code.
237. [ ] **A top strip for every place, on the case screen** (2026-12-04, `input/new23`, `docs/Art.md` 12.43b: 27 of the 31 cut and laid on the case bar, the cutter `tool/cut_sheets_round10.py`, the wiring `PlaceTopStrip` / `caseBarLook`, `test/screens/place_tops_test.dart`, pictures `output/shots/place_tops/`. **Left:** `place_tops_christmas_3` (grandma, snowtrain, winterpark, school_xmas) was refused (a green band painted behind its motifs, glows round its lamps) and is prompt 14 again with a "Second try" line **(owner)**, then cut with the same code **(agent)**; the owner judges the strips on the phone and says whether the Paris strip wants its Eiffel Tower and the five shared places a cat version of their own **(owner)**.) (owner, 2026-12-04: "a separate decoration at the top of the screen depending on which setting we are in ... to improve visual variety"; ruled "Case screen only, per place"; the title shows when the strip is tapped; `docs/Art.md` 12.41): prompts 7 to 14 of `output/prompts/all_art_prompts.txt`, sheets `place_tops_detective_1` to `_3`, `place_tops_cats_1` and `_2`, `place_tops_christmas_1` to `_3` (1 x 4, 16:9): 31 strips, every place of the three packs once (the five shared with Cats on the Detective sheets). The owner generates them **(owner)**; then the agent writes the cutter (12.41: rows near an even split, cropped, 768 wide, `ui/place_tops/<setting id>.png`, `place_tops.json`), cuts, and wires the strip into the case screen's bar with the tap that shows the title **(agent)**. The tap that shows the title is built (2026-12-04, APP-UX-022: on the mode's top and the bar's gaps today, `CaseBar` in `lib/screens/case_bar.dart`); what is left is laying the strip there. Ask the owner whether the five shared places want a cat version of their own.

238. [ ] **Cat rules: copy for the owner, and the cat book** (2026-12-04, GEN-070; built: the cat table, closed water, "in" for six kinds, the cat pack and the lessons made again). (a) Done 2026-12-04: the owner approved the Cats wording ("Approve all"): the object card ("A cat can be on it.", "in it" for the six, "no cat can be there", the long-object sentence), the glossary's **On** for Cats, the "How to play" line of the books and a case rule "No cat goes in the water." on a Cats case with water; every language (agent drafts, item 142). (b) Done 2026-12-04: "No canoe" (the canoe blocks for cats; cat pack made again: 47 puzzles changed). Left: (c) the cat book laid out again (its 60 cases made again on 2026-12-04, `output/book/cases/cat.txt`; `py -3 tool/make_book.py --books cat` not run: Word makes the PDFs); (d) Detective people still stand in the water (Q6, not ruled). **(owner; agent)**

239. [x] **No boat on the Ship's decks: a coil of rope and an anchor winch** (owner, 2026-12-04, problem 79; done 2026-12-04 from `input/new23`, `docs/Art.md` 12.42, 12.43): `objects_deck` cut to `objects/rope_coil.png`, `_2` and `objects/anchor_winch.png`, `_2`; the `ship` SettingDef has `rope coil` (one can be on it) and `anchor winch` (blocks) on the Deck and the Bow, the lifeboat gone from the ship; names "rope" / "anchor" (Romanian "frânghie" / "ancoră"; French, Spanish, Polish and Portuguese drafted, item 142); the cat table (rope yes, anchor no); `docs/Settings.md` Ship; the Ship cases of Detective (48) and Cats (47) and the Detective and Cats books made again. Open: the Deck and the Bow now have two long kinds, not three (`fewLong`): a third long deck thing (a cargo net or a ladder, both drawn) is the owner's to ask for.

240. [x] **Problem 80: rename the areas that share a word with an object of their place** (owner, 2026-12-04: "sometimes there is an ambiguity between the area name and the main object in that area e.g. Chiosc/Chioscuri, Trandafiri"; ruling "Rename areas + a test"). The test is `test/lang/area_names_test.dart` (every language, every place of the packs, content words and their stems); its `waitingForTheOwner` holds the 256 pairs found (220 areas over the eight languages). The list with a proposed name for each area is `output/translation/area_object_pairs_2026-12-04.md`. The owner rules on the names **(owner)**; then the agent renames (English is copy: every language follows), takes the pairs off the list and makes every pack again (titles move under GEN-033) **(agent)**. The Romanian bushes keep "tufă de trandafiri" / "tufiș cu boabe". 2026-12-04, after the review and the owner's rulings ("Three kinds", "Rename the object", "Agent applies, checks art, I see list"): the test sorts every pair into `waitingForTheOwner` (217 to rename), `approvedOverlaps` (37) and `differentWords` (13, of which 11 were the old global look-alikes); the final before/after list (English and Romanian first, art checked) is `output/translation/area_renames_final_2026-12-04.md`, approved by the owner on 2026-12-04 ("Approve all") and applied the same day in every language, with the test widened to stems of three letters (docs/process/DoneLog.md).

241. [ ] **Spanish review of 2026-12-04: what was not applied** (`output/translation/review_answer_es_2026-12-04.md`; docs/features/Translation.md, "The Spanish review"): the title word "desaparecido" left (it would read as "perdido", the Lost title word: two titles alike, GEN-033); "Pista:" for a statement about everyone left as "Sobre todos:" ("Pista" is the hint's own word); "macizo de flores" left as "parterre" (it would share "flores" with the Flower Rows' "Flores"); "mesa de control" left as "pupitre de mando" (it would hold the table's "mesa", GEN-069); "Quiosco" for the Kiosk Corner left long (it is the kiosk's own name, problem 80); the Fire Ring "Fogata" left (owner). The tick is "marca verde", and lesson 2 still says "Queda una marca verde" of a hint's mark: the owner to say whether the hint's line changes. Tags still cut at 360 dp on a one-square wall (Garaje, Muelle, Escalera, Comedor, Estación, Cafetería, Ayuntamiento, Rosaleda, 1.ª clase, Monturas, Envoltorios, Rincón del quiosco, 1 to 12 cases each): the grid's narrowest tab, not a long name. Since 2026-12-07 (problem 123) many tabs are the room's whole name and longer than 12 letters in five languages (Romanian "Magazin de suveniruri" 21, "Cameră de împachetat" 20; Spanish "Sala de dinosaurios" 19...; the table in docs/features/Translation.md): to be looked at on a phone with these. **(owner)**
242. [ ] **Fifteen more languages, on the owner's word only** (owner, 2026-12-05: "please add to the TODO list to translate the game into the following languages, but don't do this right now, wait for my go later"): Polish, Russian, Ukrainian, Turkish, Hungarian, Swedish, Czech, Irish, Serbian, Bulgarian, Croatian, Danish, Finnish, Greek, Norwegian. Polish is already in the game as an agent draft (TODO 142): here it means a full pass. Each new language is a folder of `lib/engine/lang/` (docs/features/Translation.md), its fonts checked for the script (Cyrillic, Greek: APP-UX-009's four fonts may lack them), and the review prompts of `tool/write_review.dart`. Do not start before the owner says go. **(owner, then agent)**
243. [ ] **Christmas rules: the area mark and card, the copy, lesson 10** (2026-12-05, GEN-071; built: the rules in engine, solvers, hints, case text, generator, the Christmas pack and book made again). (a) Done 2026-12-05: the owner ruled "Tap a room's name": nothing new drawn on the grid; a tap on a barred room's name shows its lines ("No reindeer can be here." / "Frosty cannot be here.", `barredHereLines`) in the notice card; other rooms keep the tap of their square (APP-UX-026, `test/screens/room_rules_test.dart`, pictures `output/round_1205/rules/`); to judge on the phone. (b) The seven other languages' lines are agent drafts (item 142). (c) Done 2026-12-05: "Swap Frosty out": the Christmas telling of a lesson passes over Frosty and the reindeer, so lesson 10 has Ginger in the Hall; no other lesson cast either (docs/features/Tutorial.md). **(owner: judge (a) on the phone; (b) with item 142)**
244. [ ] **Rooms waiting for a drawing or a name after the room audit of 2026-12-05** (docs/Settings.md, "The round of 2026-12-05"): the Bathrooms, Cafes, Canteens, Tents, Field, Bridge, Bank's safe, Flower Rows, the Bakeries, Pantry, Store Room, Toy Shop, Wrapping Room, Tack Room, Spice Lane and Tea Stall wait for the seventeen new drawings; the IT Office's Reception and Open Office, the Police Front Desk and Detectives and three Arena rooms wait for the long desk (drawn, `wide/long_desk`) to be named in all eight languages. When each comes, its room changes and the packs are made again. 2026-12-05, problem 85 ("Out now + toy counter"): the museum display case left every room but the Museum's at once (City Shop, Paris and Rooftops Bakeries, Toy Shop, Department Store; docs/Settings.md, "The display case leaves the shops"); the Toy Shop also waits for the **toy counter** (prompted: `objects_long_toys_1`, docs/Art.md 12.47), which then becomes its must in place of the service counter; the two Bakeries' long table gives way to the pastry case. **Drawn 2026-12-05** (`input/new26`, docs/Art.md 12.49): all seventeen of the audit, the eight shop objects and the toy counter are cut into `assets/art/` (the corner cafe counter without its variant 2 sw, held back: drawn as a U); kinds, files, rooms and footprints for the data in `output/new26_check/placement.md`. Placed 2026-12-05 (docs/Settings.md, the room table of that day) and every pack made again. Left: the four open points of item 246; the long desk's name. The held sw2: cut 2026-12-05 from `input/new27` (an L, the quarter empty; docs/Art.md 12.49). Before that: owner, 2026-12-05, "Ask again" (variant 2 has no south-west drawing until it comes): prompt 1 of `output/prompts/all_art_prompts.txt`, `objects_long_rooms_3_sw2`, cut over `wide/corner_cafe_counter_sw2.png` by `cut_cafe_sw2` (docs/Art.md 12.49). **(owner: item 246; generate the one drawing)**

245. [ ] **The release key: back it up, take it to the Mac, keep it for the store** (owner, 2026-12-05: "New release key", so that builds from the Windows PC and the Mac mini both install on the phone as updates; docs/process/Building.md). Made 2026-12-05: `C:\Users\stefa\.android-keys\ruby-release.jks` (alias `ruby`, outside the repository), its passwords in `android/key.properties` (ignored by git), read by `android/app/build.gradle.kts`; the phone's app was uninstalled once and runs the build signed with it. Left: (a) **back up** the .jks file and `key.properties` together somewhere safe and private (a password manager or an encrypted USB stick; not GitHub, not a shared cloud folder): an app published with a lost key can no longer be updated; (b) only if the Mac mini should also build for Android (it is meant for the iPhone, item 247): copy both to it by hand (USB stick or AirDrop), the key to e.g. `~/.android-keys/ruby-release.jks`, `key.properties` into the clone's `android/` folder with its `storeFile=` line changed to the Mac path; (c) **for the Play Store** (with the purchase, not built yet): enrol in Play App Signing and use this key as the upload key, so that a lost upload key can be reset by Google; (d) optional: move the keystore from JKS to PKCS12 (keytool's advice). Never commit the key or its passwords; without `key.properties` a release build falls back to the debug key and the phone refuses it as an update. **(owner: a, b, c)**
246. [ ] **Open points from placing the new26 objects** (2026-12-05, docs/Settings.md). (a) Done 2026-12-05, "Swap out small props": the bin and the paint pot left the Home and Grandma's House, the ladder the cats' Home; the washstand is in the Bathrooms of the Home and Grandma's House (block for people; a table top cats may sit on, GEN-073). (b) Done the same day: the vanity unit is in the Bathrooms of Grandma's House and the cats' Home too, in place of the wardrobe. (c) Done, "Remove the desk": the reception desk left the City Bank. (d) Done, the bread rack: cats stay off it (no change). The Garages kept their minimums: the Home's a cardboard box, Grandma's a sledge, the cats' a cat tree. Left: the cats' Home has no washstand, one code short (the ladder freed one, the vanity unit took it): one more of its kinds would have to go. Packs made again. **(owner: which kind of the cats' Home makes room for the washstand, or none)**
247. [ ] **The first iPhone build, on the Mac mini** (owner, 2026-12-05: "the mac mini would be used to make an iphone build"; docs/process/Building.md, "On the Mac: the iPhone build"). The iPhone app is signed by Xcode with the owner's Apple account, not with the Android key of item 245. Steps: Xcode, Flutter and CocoaPods on the Mac; clone; `pod install`; in Xcode choose the Team of the owner's Apple ID (a free one installs on the owner's own iPhone for 7 days at a time; the paid Apple Developer Program is needed for TestFlight and the App Store); Developer Mode on the iPhone; `flutter run --release`. Then look at it on the iPhone: sound with the ring/silent switch (APP-UX-011, "ambient"), haptics, fonts, the safe areas of the notch, the About card's link. Never built for iOS so far. **(owner: Apple ID, the Mac; agent: fixes for what the iPhone shows)**
248. [ ] **Leftover white inside drawings, fixed by hand** (owner, 2026-12-05, problem 96: "Wheels contain white ... fix them myself, manually"; docs/Art.md 12.50). The scan lists the patches (`output/white_check/white_patches.md`, `contact_*.png`, made by `output/white_check/scan_white.py`); the owner erases the white to transparent in `assets/art/` (same size, PNG) and adds each fixed file with `py -3 tool/hand_fixed.py add <path>` to `assets/art/hand_fixed.txt`, which no cutter, `normalise_art.py` or `pixel_pass.py` writes over (built 2026-12-05). Then the agent runs the scan again and looks at the fixed files at game size. **(owner: the fixes; agent: check after)**
249. [x] **The slim benches** (owner, 2026-12-05, problems 98 and 99; docs/Art.md 12.51, 12.54, 12.55). Done 2026-12-06: the third try (`input/new30`) is cut; the corner benches are right; the long bench is drawn squeezed to 0.45 of a square ("Keep, draw it thinner", APP-UX-013). Open only: is `FirstOnly.indoor` for the long bench still needed (its second drawing is a walnut bench, fit for indoors)? **(owner)**
250. [x] **Reindeer, the case's own rule lines, the open points of 2026-12-05 night** (problems 102, 105, 106; GEN-071, GEN-073). (a) Reindeer are now also off the haystack, mat, sledge, swing, slide, seesaw and mail sacks, since only rugs, hay bales, logs, fallen trees and footbridges count as ground: should the mat and haystack count as ground too? (b) Each area keeps its own preposition in the line ("on the Frozen Pond and in the Paddock"). (c) The cats' list can name up to seven objects (cat-huge-081). (d) A hint that cites the rule names the rooms but lights none (built 2026-12-06, ruled "Hint lights the rooms": it lights the rooms its line names, GEN-071, docs/features/Hints.md rule 8). (e) The frozen lake's 'Open Ice' reads "Lake" in EN/ES/PT but "ice" in RO/FR/PL. Built that night: the case's own rule lines in every language (GEN-071, GEN-073, `test/lang/case_rule_lines_test.dart`); no reindeer in the Snow Train, a Christmas slot too large for a place's cast passed to the next (`christmasPlaceFor`); reindeer only on ground-like things (`reindeerGround`); every pack made again. Ruled by the owner on 2026-12-06, by multiple choice: (a) "No, keep them off" (the mat and the haystack stay off-limits to reindeer); (b) "Each its own"; (c) the full list stays (only "Hint lights the rooms" was chosen of the two); (d) built; (e) "Ice everywhere" (EN "Open Ice", RO "Gheață", FR "Glace", ES "Hielo", PL "Lód", PT "Gelo"; docs/features/Translation.md, rulings of 2026-12-06). The Christmas menu line stays as it is ("Keep it as it is"). Closed.
251. [ ] **The owner's open decisions of the round of 2026-12-05 night** (problems 98 to 108; docs audit of 2026-12-06). (a) **The doubtful names**: section 2 of `output/translation/name_audit_2026-12-05.md`, 31 rows (Romanian 6: candy cane "acadea", steps "scăriță", Rocks "Stânci", the Back Yard's bold word, Pond "Iaz"/"Lac", mitten; French 7, Spanish 5, Polish 6, Portuguese 7, and a list of the places in no pack yet), each with now / proposed / why; the clear errors were fixed that day (docs/features/Translation.md, "A name means the same thing in every language"). (b) **Item 250 (a to e)**, still open. (c) **Windows in the walls** (agent's note, GEN-080): `_drawOpenings` in `lib/gen/gen_scene.dart` draws at most one window per room indoors, at random, and only on the grid's outline, never on a wall beside a room outdoors; so a window seat on an outer wall seldom has a drawn window beside it, and one against a room outdoors never has one on that wall. Should a window seat bring its window into the wall it faces (a change in the generator and so in the packs), or is the seat's own drawn window enough? (d) The English titles say "in the Balcony" (13 Cats cases), as every title says "in the" (`titleWithArea`); titles are not shown since APP-UX-025, but the books and the packs keep them. **(owner: a, b, c; d only if titles come back)**
252. [ ] **Judge the round of 2026-12-05 night on a phone** (not seen on a phone): the peeking cats over the cards and the snow on the Christmas solved card raised (APP-UX-015, problems 97 and 100); no cross on the Cats water and the notices "No cat can go there." / the water rule (APP-UX-032, GEN-070); the corner benches with a back on a wall (GEN-079); the window seats on an outer wall, mirrored to a wall at the right and flush with it (GEN-080, APP-UX-016, docs/Art.md 12.53); the spotlight of an object's card when zoomed (APP-UX-004, problem 107); the hint's lightbulb recut (docs/Art.md 12.52); the case's own rule lines (GEN-071, GEN-073); the Balcony and the renamed names. Pictures: `output/round_1205c/`, `output/round_1205e/`. **(owner)**

253. [ ] **Translation reviews by ChatGPT and Gemini through their APIs** (owner, 2026-12-06: "help me create an interface e.g. some kind of MCP to ChatGPT and Gemini so that you can review the translations with ChatGPT together"; ruled "API keys + local MCP", disagreements "Two of three, you see a list", order "The 7 we have, then new"; docs/features/Translation.md, "Reviews by ChatGPT and Gemini"). Built: `tool/review_mcp.py` (standard library only; tools `ask_chatgpt`, `ask_gemini`, `list_models`; a command line too) and `.mcp.json`. Set up 2026-12-06: both keys in the owner's user environment (Gemini on paid billing, OpenAI with prepaid credit); defaults `gpt-6.2-sol` and `gemini-4-neon`; the script hardened after both AIs reviewed it. Ruled the same day by multiple choice for every language: the owner's earlier rulings are kept and a contrary AI wish is listed ("Keep yours, list in TODO"); problems in the English are listed with a proposal, never changed ("List only, with a proposal"); all six other languages reviewed now ("All six remaining"); the files and pictures are made again right before each run. All seven done 2026-12-06: Romanian 254, Spanish 255, French 256, US English 257, Brazilian Portuguese 258, European Portuguese 259, Polish 260; every pack and the book cases made again after the changes (titles are unique in every language), five gates green. About $10 of the two APIs' credit for the seven. Left for the owner: restart Claude Code once at the PC and approve `llm-review` (not needed for the reviews, which run from the command line). Then, on the owner's word, the new languages of TODO 242. **(owner: restart once; agent: the reviews)**

254. [x] **Ruled and applied 2026-12-06 in the walkthrough (`output/translation/ai/owner_decisions_2026-12-06.md`; what was applied, per language, in `output/translation/ai/<code>_applied_2026-12-06.md`; what is still open is item 261).** The Romanian review by ChatGPT and Gemini, 2026-12-06: the owner's decisions** (answers `output/translation/ai/ro_chatgpt.md`, `ro_gemini.md`; merged list `ro_merged_2026-12-06.md`). Applied (two of three): the 24 rows of section A of the merged list (rules lines, "sunt pe căsuțe vecine", lesson 3's "las-l" bug, "printre movile", "vitrină cu prăjituri", "morman de zăpadă", six over-long titles and subtitles, the long-object card, the stolen thing's card "cu rubinul" and more); five gates green. **Bank → "Bancă"** by the owner's word ("Please use Bancă for Bank, this i know for sure even though it is the same as Bench in Romanian"), the one exception to problem 80's rule (`test/lang/area_names_test.dart`). Decisions left:
   - (a) **Boat House "Hambar"** (your word, problem 101): both AIs say a hambar is a grain barn and the English tab is "Shed"; ChatGPT "Magazie", Gemini "Șopron". Keep Hambar, or which?
   - (b) **Mrs Claus "Mama Crăciun"** (your list of 2026-12-03): both AIs want "Doamna Crăciun". Keep, or change?
   - (c) **The rule line's area names in capitals** ("Renii nu intră în Bucătărie", your form of 2026-12-05, GEN-071): both AIs want lower case, as in every other sentence ("în bucătărie"). Kept in capitals; keep, or lower case?
   - (d) **English: the Cats glossary "on"** uses a table as the thing no cat can sit on, but the Cats rule says cats sit on tables (both AIs). Proposal: "Others, like a stove, fill their square and no cat can be there." (any object cats keep off).
   - (e) **English: "one person in each row and each column"** (rules card, glossary, books): a grid with more columns than people has an empty column (lesson 4). Proposal: "Never two in one row or one column." or keep (ChatGPT).
   - (f) Answered, nothing to decide: ChatGPT asked whether "Nobody except him was in the Kitchen" needs the speaker in the Kitchen. Yes: the engine tests the speaker with the opposite test (`AllOthers` in `lib/engine/atoms.dart`: `p == subject ? Not(test) : test`), as the glossary says ("**not** of the speaker"); the Romanian "Nimeni în afară de el ... nu era în bucătărie" says the same.
   - (g) **English: lesson 8's subtitle "how the silent one counts"**: "the silent one" is the code's word, not the player's (Gemini). Proposal: "...and how {V} is counted".
   - (h) **One AI only, not applied**: about 100 rows, listed in section D of the merged list (e.g. female cats "pisici femele", "tufiș cu bobițe", "are vedere spre" → "se vede", Popas → Camping, many lesson rewordings). Name any you want. **(owner)**

255. [x] **Ruled and applied 2026-12-06 in the walkthrough (`output/translation/ai/owner_decisions_2026-12-06.md`; what was applied, per language, in `output/translation/ai/<code>_applied_2026-12-06.md`; what is still open is item 261).** The Spanish review by ChatGPT and Gemini, 2026-12-06: the owner's decisions** (answers `output/translation/ai/es_chatgpt.md`, `es_gemini.md`; merged list `es_merged_2026-12-06.md`). Applied (two of three): the 13 rows of section A (the three rules cards, the hint's "Declaración general:" for a statement nobody says, the cats' "on" card, lessons 5, 6, 9, 12 and 15, "repisa de caramelos", the parcel bench "banco de paquetes" in place of "tablero de envolver" (the grid's word), the grid "Planta de embalaje"). Decisions left:
   - (a) **Area tabs over 12 letters** (both AIs): "Jardín de tulipanes", "Pista de patinaje", "Estanque helado", "Terraza al sol", "Jardín nevado" → the short word. Your ruling of 2026-12-04 was "Only where it overflows" (and GEN-076 for the Tulip Garden). Keep until the phone shows one cut (recommended), or shorten now?
   - (b) **Loading Bay "Zona de carga"** (your word of 2026-12-04): both AIs want it shorter, and "zona" is the game's one word for "area". Keep, "Carga" (recommended), or "Muelle"?
   - (c) **Saddle rack "soporte de sillas de montar"** (27 letters, limit about 22): both AIs want "soporte de monturas", which shares "Monturas" with the Tack Room (problem 80). Keep, or "soporte de monturas" as an approved overlap (recommended: the rack belongs in that room, as Gym / gym mat)?
   - (d) **Larder shelves "estantería de conservas"** (23 letters): both AIs want "estante de conservas", which holds the shelf "estante" of the same house (GEN-069). Keep (recommended), or "estantería de tarros"?
   - (e) **"Declaración general:"** now opens a hint step on a statement nobody says (was "Sobre todos:", left on 2026-12-04 only because the proposed "Pista:" is the hint's own word). Keep (recommended), or back?
   - (f) **Shop counter "caja registradora"** names the machine, not the counter (ChatGPT), but "mostrador de caja" holds the museum counter's "mostrador" (GEN-069). Keep (recommended for now), or a word of yours?
   - (g) **English** (section C of the merged list): "the reeds's" → "the reeds'"; the books' "Every suspect" → "Every person" (a crime word); the Cats generic cards "hidden" → "hidden or lost"; lesson 6's subtitle at 68 letters → "Above, below, left, right, exact distances, diagonals"; the solved line "took the ruby in the Kitchen, on the chair" → "from the chair in the Kitchen", or keep. (The Cats "on" table and "one in each row" are item 254 (d), (e).)
   - (h) **One AI only, not applied**: about 80 rows, section D of the merged list (e.g. "Casa de la abuela", "Villancicos" → "Sala coral", "chimenea de tejado", "Coche-cama", "silla plegable", «» quotes, many glossary and lesson rewordings). Name any you want. **(owner)**

256. [x] **Ruled and applied 2026-12-06 in the walkthrough (`output/translation/ai/owner_decisions_2026-12-06.md`; what was applied, per language, in `output/translation/ai/<code>_applied_2026-12-06.md`; what is still open is item 261).** The French review by ChatGPT and Gemini, 2026-12-06: the owner's decisions** (answers `output/translation/ai/fr_chatgpt.md`, `fr_gemini.md`; merged list `fr_merged_2026-12-06.md`). Applied (two of three): the 46 rows of section A (the long-object card names the object and no longer says "case voisine", "cette case contient", "il y en avait exactement N", "sont sur des cases voisines", lesson 12 without "côte à côte", the Snowy areas as their English tabs, Dino Room "Salle dinos", Nap Room "Coin sieste", Toy Shop "Boutique", Carol Hall "Salle de chant", Paris "Rues de Paris", crate "caisse en bois", saddle rack "porte-selles", pastry case "vitrine à pâtisseries", beach grass "touffe d’herbe", nine lesson subtitles and two titles within their limits). Decisions left:
   - (a) **Santa and Mrs Claus with an article in sentences** (your names of 2026-12-03): both AIs want "le Père Noël a trouvé le cadeau", "la Mère Noël" in every sentence, the card keeping "Père Noël"; today "Père Noël a trouvé le cadeau". Add the article (recommended), or keep?
   - (b) **Tulip Beds "Jardin de tulipes"** (17 letters, your GEN-076): both AIs want "Tulipes". Keep (recommended), "Jardin tulipes", or "Tulipes"?
   - (c) **Gym mat "matelas de gym"** (audit of 2026-12-05): both AIs want "tapis de gym", which holds the rug's "tapis" (GEN-069). Keep (recommended), or "tapis de gym"?
   - (d) **Larder shelves "rayonnage à conserves"**: both AIs find "rayonnage" an adult word; "étagère(s) à conserves" holds the shelf's "étagère" (GEN-069). Keep (recommended), "placard à conserves", or "étagères à conserves"?
   - (e) **Toy Shop "Boutique"** (applied: "Jouets" read as an aisle; "Magasin de jouets" is 17 on a tab of 12): it no longer says "toys". Keep, or "Magasin de jouets" and look at the tab?
   - (f) **The Tack Room "Sellerie" and the saddle rack "porte-selles"** share the root "selle"; the agent entered the pair as an allowed overlap in `test/lang/area_names_test.dart` (not ruled by you). Allow (recommended: the rack belongs in that room, as Gym / gym mat), or another word for the rack?
   - (g) **English: "the reeds's other square"** (both AIs): proposal "the reeds' other square". Fix, or keep?
   - (h) **English: lesson 3 "Diagonals never count."** (ChatGPT; untrue of the no-touching rule): proposal "For beside, diagonals never count." Change, or keep?
   - (i) **English: lesson 4's tip "One with a single free square must hold someone"** (ChatGPT; untrue of the empty column in that lesson): proposal "When stuck, look along the rows that must hold someone. One with a single free square has someone, or {V}, there, even before you know who." Change, or keep?
   - (j) **English: lesson 13 "a rose bush blocks column 4"** (ChatGPT): proposal "a rose bush blocks the square in column 4". Change, or keep?
   - (k) **English: the cats' glossary says "what was hidden"** (your word of 2026-12-02) though the kitten, the wool, the bell and the sock are lost: proposal "what was hidden or lost" (also 255 (g)). Change, or keep?
   - (l) **English: "It counts what was stolen like anyone else"** (glossary, statements about everyone; ChatGPT): wider than the "Others" card. Proposal "When it counts everyone, what was stolen counts too." Change, or keep?
   - (m) **One AI only, not applied**: about 110 rows, section D of the merged list (e.g. "Très dur", "Wagon-lit", "Coin du feu" (ruled), "banc de neige", many glossary and lesson rewordings). Name any you want. **(owner)**

257. [x] **Ruled and applied 2026-12-06 in the walkthrough (`output/translation/ai/owner_decisions_2026-12-06.md`; what was applied, per language, in `output/translation/ai/<code>_applied_2026-12-06.md`; what is still open is item 261).** The US English review by ChatGPT and Gemini, 2026-12-06** (answers `output/translation/ai/en-US_chatgpt.md`, `en-US_gemini.md`). Applied (both): the glossary's "written round the grid" reads "around" in US English (`termText` in `lib/engine/lang/en/en_us.dart`). Decisions left (ChatGPT only, not applied):
   - (a) **Shop counter "cash register"** names the machine, not the counter: "checkout counter"? (recommended: yes, the grid shows a counter).
   - (b) **Mail Room "Sorting Room"** (your ruling of 2026-12-04, problem 80, beside a mailbox): ChatGPT wants "Mailroom". Keep (recommended), or change?
   - (c) **"candy jar rack"** → "rack of candy jars"? (either; recommended keep).
   - (d) **Lesson 11 step 2**: "two of the four squares around" → "two of the four squares that share an edge with that square"? (also in en-GB; English copy, so yours).
   - Done, no decision: the review prompt said "each person makes one statement" though a person can have two; it now says "one or more" (`lib/services/review_prompts.dart`, the prompt's text, not the game's). **(owner: a to d)**

258. [x] **Ruled and applied 2026-12-06 in the walkthrough (`output/translation/ai/owner_decisions_2026-12-06.md`; what was applied, per language, in `output/translation/ai/<code>_applied_2026-12-06.md`; what is still open is item 261).** The Portuguese (Brazil) review by ChatGPT and Gemini, 2026-12-06: the owner's decisions** (answers `output/translation/ai/pt-BR_chatgpt.md`, `pt-BR_gemini.md`; merged list `pt-BR_merged_2026-12-06.md`). Applied (two of three): the 45 rows of section A (the three rules cards "foi quem o achou", "estão em quadrados vizinhos" for the no-touching clash, "deixa **ver**", "estar **nela**", the long-object card with the object named and “ ” quotes, the subset and whatIf hints, the Cats "on" card's tree, two glossary titles and six lesson subtitles and titles over their limits, fourteen area names over the tab, "estante de doces"). Decisions left:
   - (a) **Fire Ring "Zona do fogo"** (applied from the name review, 2026-12-06): both AIs want it changed, but "Área do Fogo" holds the term "área" and "Fogueira" is the campfire of the same camp. Keep (recommended), or "Zona do Fogo" with a capital?
   - (b) **Berry bush "arbusto de bagas"** (your table, 2026-12-04): Gemini says "bagas" is European. Keep, or Brazil "arbusto de frutinhas" with Portugal keeping "bagas" (recommended)?
   - (c) **Stairwell "Patamar"** (a landing): both AIs want "Escadaria", which shares "escada" with the ladder of the flats (problem 80). Keep (recommended), or "Escadaria" as an approved overlap?
   - (d) **Bank teller counter "posto do caixa"** and **wrapping table "estação de pacotes"**: both AIs want "balcão do caixa" and "mesa de embrulho", which hold the counter's "balcão", the table's "mesa" and the room "Embrulhos" (GEN-069, problem 80). Keep (recommended), or a word of yours?
   - (e) **Carol Hall "Sala do Coral"** (13 letters; applied; "Cantoria" failed the area test) and **Reading Nook "Sala de Leitura"** (15): fine, or shorter after a look on the phone?
   - (f) **The long-object card** now says "não “ao lado” do outro quadrado do sofá", as your English of 2026-12-01. Keep (recommended), or back?
   - (g) **English** (section C of the merged list): "Every suspect" → "Every person"; Cats cards "hidden or lost"; the glossary title "Exactly N rows or columns" (25 letters) → "Exact distance"; lesson 2's "The bar says why" → "The hint says why"; the solved line's chair; lesson 15 step 3's corners (the rest as items 254 to 256). Which?
   - (h) **One AI only, not applied**: about 130 rows, section D of the merged list (e.g. "Muito difícil" → "Bem difícil", "Confere" for the tick, "Cidade Baixa" → "Centro", "Terreiro", "Saleta", "Solário", tab-only short names, many rewordings). Name any you want. **(owner)**

259. [x] **Ruled and applied 2026-12-06 in the walkthrough (`output/translation/ai/owner_decisions_2026-12-06.md`; what was applied, per language, in `output/translation/ai/<code>_applied_2026-12-06.md`; what is still open is item 261).** The Portuguese (Portugal) review by ChatGPT and Gemini, 2026-12-06: the owner's decisions** (answers `pt-PT_chatgpt.md`, `pt-PT_gemini.md`; merged list `pt-PT_merged_2026-12-06.md`; Portugal also takes the Brazilian merge without its Brazilian words, through new hooks in `lib/engine/lang/pt/`). Applied (two of three): the 31 rows of section A (the rules cards' "foi quem o encontrou", "O Frosty", "A Mãe Natal" in the barred lines, "por isso" in a hint, "usa" for glasses, "estão em quadrados vizinhos", the long-object card, eleven lesson lines, "Rinque" for both rinks, "balcão de expresso", "lata de sardinhas", "poltrona dobrável", "Rés do chão", four area names over the tab). Decisions left:
   - (a) **Frozen Pond "Lagoa"**: both AIs want "Lagoa Gelada" (keeps "frozen"), which shares "gel-" with the ice hole "buraco no gelo" (problem 80). Keep, or "Lagoa Gelada" as an approved overlap (recommended: the hole is in that ice, as Open Ice / ice hole)?
   - (b) **Camp chair**: both AIs want "cadeira dobrável", which holds the chair's "cadeira" (GEN-069); "poltrona dobrável" applied instead. Keep (recommended), or "cadeira dobrável"?
   - (c) **The Frosty line** now "O Frosty nunca entra em espaços fechados nem em veículos." Your "Keep it as it is" (item 250) was about the English line, so the Portuguese was polished. Keep (recommended), or back to "lugares fechados"?
   - (d) **"Rés do chão"** without hyphens (the 1990 agreement). Keep (recommended), or "Rés-do-chão"?
   - (e) **The painting and the blackboard are both "quadro"** (Gemini): never in one statement, but a child may mix them. Keep, or the blackboard "quadro de ardósia" / "quadro preto"?
   - (f) **One AI only, not applied**: about 80 rows, section D of the merged list (e.g. "borda" → "margem" for the edge, "cama de gato", "cadeirão", "Boxes", "bengala de açúcar", tab-only short names, many rewordings). Name any you want. **(owner)**

260. [x] **Ruled and applied 2026-12-06 in the walkthrough (`output/translation/ai/owner_decisions_2026-12-06.md`; what was applied, per language, in `output/translation/ai/<code>_applied_2026-12-06.md`; what is still open is item 261).** The Polish review by ChatGPT and Gemini, 2026-12-06: the owner's decisions** (answers `output/translation/ai/pl_chatgpt.md`, `pl_part1_gemini.md`, `pl_part2_gemini.md`: Gemini timed out twice on the whole file, so it read it in two halves; merged list `pl_merged_2026-12-06.md`). Applied (two of three): the 46 rows of section A (the Christmas "postać" in the rules card, the vehicle card and the books; "znalazł ją"; the hint lines of a square taken by a statement got their glossary and object links back, as English; "sąsiadują ze sobą" on a wrong square; the lessons' "postacie" of every story now `{one:Dwa} {ones}`, "samego/samej"; nine area tabs shortened as the English tabs (Restauracja, Czytelnia, Podwórko, Boisko, Ciepły domek, Ogród, Trawnik, Ścieżka, Górka); "kula śnieżna", "półka z cukierkami"; hedge and reeds "on" forms; seven lesson lines and one glossary title within their limits). Decisions left:
   - (a) **Mitten "rękawiczka z jednym palcem"** (your ruling of 2026-12-06): 26 letters on a card of about 22; Gemini "Rękawiczka", ChatGPT "Rękawiczka z kciukiem". Keep (recommended, check on a phone), or "Rękawiczka z kciukiem"?
   - (b) **The toboggan "w drewnianych sankach"**: GEN-078 puts people "in" a vehicle, but Polish sits "na sankach", the form your name review wrote. Both AIs: "na". Let Polish keep "na" for the toboggan (recommended), or keep "w"?
   - (c) **Tabs over 12 letters** that ChatGPT would abbreviate ("Sala gimn.", "Sypialny", "Zamarz. staw" and more) and ruled names ("Sala dinozaurów", "Ogród tulipanów"): look on a phone first (recommended), or shorten now?
   - (d) **English: Steps**: "the rows plus the columns between two squares" can read as the lines strictly between. Proposal: "**Steps** are how many rows up or down plus how many columns left or right it takes to go from one square to the other." Change, or keep?
   - (e) **English: How to play (books)**: "Nothing is said about what was stolen" is too broad (statements about everyone count it). Proposal: "What was stolen has no statement of its own: look for it on the square left over." Change, or keep?
   - (f) The rest of the English (lesson 8's "the silent one", "hidden or lost", "the reeds's") as items 254 to 256.
   - (g) **One AI only, not applied**: about 90 rows in section D (e.g. "Sprawa rozwiązana" → "Rozwiązana", "Podest" → "Klatka", "Dworzec", "materac" → "dmuchany materac", many lesson rewordings). Name any you want. **(owner)**

261. [ ] **Left open after the review walkthrough of 2026-12-06** (all seven languages reviewed by ChatGPT and Gemini, ruled by the owner and applied; every pack and the book cases made again; five gates green). For the owner:
   - (a) **Five Romanian object names you chose that the name tests refuse** (each would share a word with another name of its place; GEN-069, problem 80): bank teller counter "ghișeu de bancă" (the Bank "Bancă", the bench "bancă", the counter "ghișeu"), bookcase "bibliotecă lată" (the schools' Library "Bibliotecă"), "saci de cafea" (Winter City's "Cafenea"), camp chair "scaun pliant" (the chair "scaun"), drying rack "raft de uscare" (the shelf "raft"). **Ruled 2026-12-06:** the owner kept "ghișeu de bancă", "bibliotecă lată", "saci de cafea" and "scaun pliant", with their overlaps allowed (test exceptions in `area_names_test.dart` and `object_names_test.dart`). The drying rack is now the **toy rack** in every language (owner: "Toy rack"; the id and drawing keep "drying rack"): "raft de jucării", "étagère à jouets", "estante de juguetes", "regał na zabawki", "estante de brinquedos". Its overlap with the shelf is allowed in ro, fr, es and pl ("Allow, as in Romanian"). The Workshop's area "Toy Bench" now reads "Toy Workshop" / "Atelier de jucării" (owner; "Toy Room" / "Montaj" until then), its overlap with the toy rack allowed.
   - (b) **Romanian lesson 15's title**: your "Rânduri și coloane" is already lesson 4's title (titles are unique, GEN-033). **Ruled 2026-12-06:** "Căsuțe excluse" stays.
   - (c) **Polish: the vehicle card said people can be "w środku" (inside)** any vehicle, which is odd for the sledge. **Ruled 2026-12-06:** one card for every vehicle, "w środku lub na nim" (inside or on it).
   - (d) **The rows the second opinion rejected** (French, Spanish, Polish, Portuguese; the `<code>_second_*.md` files): kept, for the native reviews of TODO 142.
   - (e) **Look on a phone** at the tabs left long (Spanish, Polish, Portuguese "Sala do Coral", "Sala de Leitura") and the Polish mitten card. **(owner)**

262. [x] **Done 2026-12-06: all 47 in the game (the second try, `objects_light_4`, from input/new31/lastone.png; the standing bank teller counter is still a little slanted, the owner to judge on the phone).** **The dark drawings, drawn anew and lighter** (owner, 2026-12-06, by multiple choice: "As light as the rest", "Only the dark drawings", "Fresh drawings"; docs/Art.md 12.56). Asked: three sheets, `objects_light_1` (1:1, 4 x 4), `objects_light_2` and `objects_light_3` (4:3, 4 x 3), the three prompts of `output/prompts/all_art_prompts.txt` (`tool/sprite_prompts_round14.py`). The "blocks = darker" rule is gone from every generator and from docs/Art.md section 1. When the sheets come: copy them to `sprites/`, run `py -3 tool/cut_sheets.py` (it warns on a drawing still dark, below 95), look at them beside the old ones (`output/old/<name>_before_light.png`). **Came 2026-12-06 (input/new31):** 34 accepted and in the game (all of sheet 3, sheet 2 but the standing bank teller counter, sheet 1's standing drawings); refused: sheet 1's eight lying drawings (seen from a corner, too short) and the standing bank one (owner: "Keep old, ask again", "Accept, redo the bank one"). Asked again: `objects_light_4`, the one prompt of `output/prompts/all_art_prompts.txt`. Note: a full run of `tool/cut_sheets.py` rewrites some 128 unrelated drawings; after a cut, restore every file outside the round with git (docs/Art.md 12.56). **(owner: generate objects_light_4)**
263. [ ] **Lost and found (owner, 2026-12-07, problems 109, 110 and 112): built in the game, two parts left.** Detective says "lost" and "found" instead of "stolen", "took" and "thief" in every language (GEN-059, GEN-060; `test/lang/no_theft_words_test.dart`); "Stolen" left the title words and sixteen Normal and Very hard titles changed; the bookcase is "tall" in every language. Left: (a) the store listing and the reel scripts keep their approved theft lines until the owner approves the proposed ones (`docs/marketing/StoreListing_Draft.md`, top table; `docs/marketing/ReelScripts.md`); (b) the books carry the new words only when they are made again (`tool/make_book.py`, docs/features/Books.md). The other six languages' new lines are agent drafts (TODO 142).
264. [ ] **German: the owner's decisions after the ChatGPT review** (owner, 2026-12-07: "please translate to German and Italian. Use only Chatgpt for review, do not use Gemini for review (because it is too expensive)"). German is written (`lib/engine/lang/de/`, an agent draft on the menu, TODO 142) and was read by ChatGPT (`output/translation/ai/de_chatgpt.md`, 108 rows); what the agent and ChatGPT agreed on is applied. For the owner, `output/translation/ai/de_owner_list.md`: (A) eleven proposals not applied, among them Mrs Claus "Frau Weihnachtsmann" or "Weihnachtsfrau"; (B) the names and words to confirm ("du", Kater / Katzendame, the three sledges, titles without an article for the 42 characters); (C) five notes on the English source; (E) the test exceptions German needed (six size pairs of GEN-069, two false matches of the area test). **(owner)**
265. [ ] **Italian: the owner's decisions after the ChatGPT review** (owner, 2026-12-07: "please translate to German and Italian. Use only Chatgpt for review, do not use Gemini for review (because it is too expensive)"). Italian is written (`lib/engine/lang/it/`, an agent draft on the menu, TODO 142) and was read by ChatGPT in three parts (the whole file timed out; `output/translation/ai/it_part1_chatgpt.md` to `it_part3_chatgpt.md`, about 200 rows); about 148 applied. For the owner, `output/translation/ai/it_owner_list.md`: (A) 52 proposals not applied, each with its reason (among them shortened case titles, tab names that would need a second sentence form, names a test rule forbids); (B) choices to confirm ("tu", Babbo Natale / Mamma Natale, gatto maschio / gatta, "su" for objects, the short title words and area names that keep every shipped title within 42 characters so that Italian changes no pack); (C) the test exceptions (14 size pairs of GEN-069, one approved overlap and eight false matches of the area test); (D) twelve notes on the English source. **(owner)**
266. [ ] **A paid app, bought once (owner, 2026-12-07: "the game is paid once at the beginning. This is not a free game").** Done the same day: docs/strategy/Monetisation.md (the model, rules; the old free-to-try model in History.md), CLAUDE.md, the store listing draft's "Pay once, play everything" block (proposed copy), and the website (https://jini.solutions/ruby/ and its privacy policy, published). Left: (a) the Play Console app is created as **Paid**, with a payments profile (a free app can never become paid); (b) the price, and the "Price" and "Revenue sketch" sections of Monetisation.md redone for a paid app; (c) APP-PAY-001 to APP-PAY-003 (the planned in-app unlock) retired, and any "free to try" wording left in docs or the game removed. **(owner: a, b)**
267. [ ] **Left after the owner's walkthrough of 2026-12-08** (every open translation row and tester question ruled and applied; docs/features/Translation.md, "The owner's walkthrough of 2026-12-08"; DoneLog). (a) **On a phone**: the tabs made longer that day, Romanian "Sală de sport", "Târg de Crăciun", "Alei cu flori"; Polish "Klatka schodowa"; Brazil "Loja de Departamentos", "Cabana de Pesca"; the grids "Centro Histórico", "Casco antiguo"; the Christmas rules card with its fifth line in Romanian and Polish (the longest). **(owner)** **(device)** (b) **Done 2026-12-08:** the French lesson-08 step title is "Plus nombreux dans une zone" (owner: fits people and cats). (c) **Done 2026-12-08:** the Romanian title word of the mitten stays "Mănușă" (owner: keep; no pack remade).

## Parked (do not start without an owner ruling)

- Ranked duels, co-op, level editor, community cases: competitors have them; they
  are a different product size.
- A second mode in the "clues reveal clues" style.
- Approaching the book's author about a licence.

## Waiting on the owner right now

Rewritten by the docs audit of 2026-12-01: first what blocks the next round, then the
rest. Every item named here says what is left.

**Now:**

- Plug in the phone for the next build; then judge it (items 127, 137, 148; also 110,
  113, 117, 120, 122, 124: heads and rings, the packs and rooms, the gold ring, the
  Language entry); and the lessons round, 173.
- Items 174 and 175 (2026-12-02): lesson 10's tip, lesson 2's hint steps on a small
  phone.
- Item 194 (2026-12-02, the play screen round): judge it on the phone.
- Items 248 to 252 (2026-12-05): the white inside drawings, the two slim bench sheets, the
  reindeer's open points, the doubtful names and the windows in the walls; then judge the
  night's round on the phone (252).
- Item 220 (2026-12-03 and 2026-12-04: "C Deep mode colour", the hat at 1.5x the band,
  the cat on the ridge, five heads per door, the new app icon, bigger area names and
  numbers, crisp drawing, 68 px card heads; and the night's motions, the centred glass,
  the hint explanations, long press opening an object's card, the vibration through the
  game's own channel): judge it on the phone.
- Item 226 (2026-12-04 night, after `input/new21`): generate the five drawings of
  `output/prompts/all_art_prompts.txt` (the corner desk simpler, two third tries at finer
  pixels, the corner counter variant 2, the standing seats and berths) and the three
  sounds, the three prompts of `all_sfx_prompts.txt`; item 232, the detective's unused
  mark; item 233, the crowded drawings' second tier. Then prompts 6 to 14 of the same
  file (items 236 and 237): the X button's icon and the 31 place tops (2026-12-04: the
  icon and 27 strips are in; prompt 14, `place_tops_christmas_3`, is asked again).
- Item 138: the 27 sounds are in (2026-12-03); hear them on the phone (and check the
  ElevenLabs licence for a paid app).
- Item 241 (2026-12-04): the Spanish review's left-overs. (Item 240, the area names of
  problem 80, was ruled and applied on 2026-12-04.)
- Item 142: the native review, Romanian first; item 146 goes with it, and the cast
  names are asked again after it. (Ruled 2026-12-01: drafts stay on the menu until the
  release; cast names English for now, 143; Polish "pan/pani", 145.)
- Items 156 and 157 (2026-12-01): two decisions the screen makes itself; a group for
  the case-wide clues.
- Item 158: judge the ticks among the placed on the phone; item 159: the second
  drawings of the one-square objects.
- Copy, one sitting (the list grew by rounds; oldest first): 58, 99, 106, 112, 116,
  123, 128, 134, 140, 144, and the books' copy 153.
- Decisions on hints: 129 (long hints), 130 (what a wrong-placement hint gives away),
  133 (a liar case without reasons: engine or packs).

**Later:**

- Item 49: pick the new name; items 151 and 152 wait on it (the books).
- Items 56, 57, 61, 80, 94: the price, what is free, whether "+" or hints are sold,
  future packs and family sharing, the Christmas pack.
- Items 1, 8, 16, 24, 93, 97, 109, 125, 135: fun on paper, the cut corner, the
  solved card, hint sentences, Christmas copy, the finds, the variety of the
  packs, all 44 heads, the lessons and GEN-048. ("Submit", item 67: ruled 2026-12-01,
  no submit.)
- Items 42, 46, 59, 84, 102, 104, 108: the store and the art, the daily case, cat
  names, the telling the store leads with, the books' languages, larger Very hard
  grids, lesson 2 and the menu.
- Items 74, 88: is TV a target; the app on the BRAVIA.
