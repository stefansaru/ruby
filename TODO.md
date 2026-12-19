# TODO â€” Ruby Detective Sudoku (ruby)

Only outstanding work lives here. Finished items are in [DONE.md](DONE.md), with their
numbers (owner, 2026-12-08); what each day changed is in
[docs/process/DoneLog.md](docs/process/DoneLog.md); known faults are in
[OpenIssues.md](OpenIssues.md); why things are the way they are is in the docs
([docs/README.md](docs/README.md)).

Rules of this list:

- **v1 means "must be true before the first Google Play release".** v2 is after.
- Items are numbered once, continuously across sections, and never renumbered. A
  closed item leaves a gap; other docs cite the number.
- When an item is done it is marked `[x]` with its date and moved to [DONE.md](DONE.md),
  under the same section heading, keeping its number (owner, 2026-12-08: "Please move
  from the TODO.md all the things that are done, and put them into DONE.md"). A number
  cited elsewhere and missing here is in DONE.md.
- **Every request of the owner goes in here as soon as it is clear, before the work
  starts**, with the owner's words and where the details are (a rulings file, a report).
  An item in progress says so and names its branch or worktree. *Why (owner, 2026-12-09):*
  a Windows update restarted the computer at 02:37 that night, in the middle of six
  agents' work; the rulings of that night were in no list, only in a progress note, and
  "if this happens again we won't be impacted".

Legend: `[ ]` open Â· **(owner)** only the owner can
do or decide it Â· **(device)** needs a phone or emulator Â· **(gate)** must be green
before release.

## Resume here (the morning of 2026-12-11, after the night run)

What is built is in CLAUDE.md, "State"; what was done each day is in the DoneLog; what
the night of 2026-12-10 did, commit by commit, with the pictures to judge and every
decision that waits, is in `output/progress/morning_20261211.md` (read it first). The
owner's phone holds the build of d81dbe6 (the night installed nothing: the phone was not
plugged in; `tool/build_release.ps1` builds and installs in one go). The game is paid once
at the store (USD 3.49; item 266, closed). Next, in this order:

1. The morning sheet: the pictures of `output/scratch/more5` to `more7` (the house, the
   train and the waterside plans), the AI-drawn drafts (the lamps, the floors), the
   decisions with their defaults.
2. The owner's two lists: what is still to judge on the phone (268) and the copy still
   to approve (269).
3. The native review before any release (142): a language nobody fluent has read comes
   off the menu; the night's new area names are agent drafts.
4. The release: the name (49), the store listing and forms (50), the release key's
   backup (245), the manual test plan on a phone (53), CI (55: every run has failed at
   `flutter analyze` since 2026-12-02 and the log needs the owner's eyes).
5. The rest of 331 and 332 (the other places' arrangement concepts from the audit, the
   objects), then the open work by section below.

## 1. Rules and content (engine and generator)

1. [ ] Play twenty generated cases on paper across the tiers (`tool/show_case.dart`)
   and record what felt unfair, dull or mis-graded in `output/`. Tune `Family`
   weights and tier ranges from that. **(owner)** for the verdict on fun.
2. [ ] Grid capacities with empty grids (several small grids, some empty; a grid is
   empty or full). Needs a capacity per grid in the format and the solver's
   full-line rule per grid.
4. [ ] "Someone who..." clues ("she was in a row above someone on a chair").
8. [ ] Irregular grids: decide whether "corner of the grid" should count the squares
   around a cut corner. Today it does. **(owner)**
9. [ ] Case intro line per case (one sentence of story); templates per setting. (The
   closing line exists: the solved line names who found the thing, GEN-059; it named
   "the murderer" until 2026-12-02. Case titles are not shown since APP-UX-025.)
10. [ ] Later rules, each needing a design in docs/GameRules.md first: two-time-slot
    timeline, testimony revealed as you place, weapon and motive, locked doors and
    keys, conditional clues, margin counts. v2.
11. [ ] Pin the setting of each slot in `gen_campaign.dart` so that adding a setting
    does not reshuffle the packs.
12. [ ] Difficulty within a tier: use the solver's score to order cases easiest first
    inside each pack.

## 2. The playable case

14. [ ] Case screen. Draft done (`lib/screens/case_screen.dart`,
    `lib/widgets/case_grid.dart`): numbered columns and rows (since 2026-12-01; they
    were lettered columns), a colour per area, area names along the walls, walls,
    objects in their drawings, doors and windows where a clue uses them, character
    cards, rule sentences. Since 2026-12-01: the three-dots menu in the app bar, people
    as heads or letters, the screen in pixel art. Left: polish, and what the phone
    shows (item 268).
15. [ ] Place and remove a person. Draft done by tap (select a card, tap a square;
    tap the person to lift them); clashes get a red ring; blocked squares are
    refused; squares in the row and column of a placed person get a cross; a tap
    on a placed person only lifts them; the placed card is greyed and the next
    person selected and scrolled to. Left: drag a person onto a square. (Undo is built
    since 2026-12-02, APP-GAM-005.)
17. [ ] Tap a clue to preview the squares it allows (free).
19. [ ] Case list. Draft done: a tab per tier, green ticks saved on the device, a
    "Generate a random case" button pinned under every level's tab since 2026-12-01
    (Very hard too, with "Cancel" while it works; not under the Tutorial tab since
    2026-12-03, owner). Left: group by setting, order
    rules, and what to do with ticks that point at other
    cases after the packs are made again (MT-18.16). (No purchase gate: the app is paid
    at the store since 2026-12-07.)
20. [ ] Settings screen (auto-eliminate, colour-blind safe palette, large text). Sound,
    language, heads or letters and grid numbers are switches in the three-dots menu
    since 2026-12-01.
21. [ ] Layout for small phones, large phones and tablets, portrait first. **(device)**
22. [ ] Accessibility pass: contrast, tap targets, screen reader labels for squares
    ("column 2, row 3, Kitchen, chair"). **(device)**

## 3. Notes and hints

23. [ ] Notes: per-suspect candidate marks and crosses, undo, auto-eliminate toggle
    (docs/features/Notes.md).
28. [ ] Measure the logic solver on a low-end phone; move it off the UI thread if a
    hint takes longer than a blink. **(device)**

## 4. Money (no ads: owner ruling 2026-11-25; paid once: owner ruling 2026-12-07)

Items 27, 29 to 34 and 36 (coins, consent for ads, banner, rewarded video, ad
health, ad ids, audio check, AdMob account) were dropped with the first ruling; see the
DoneLog. Since the second the game is paid once at the store (USD 3.49) and nothing is
sold inside it, so items 35, 56, 57, 61, 80 and 94 (the in-app unlock, its price, the
free part) were closed on 2026-12-08 and item 266 records what was done.
docs/strategy/Monetisation.md has the model and the evidence.

62. [ ] Play Pass and Apple Arcade: apply after launch, once there are ratings.

## 5. Art and sound

40. [ ] App icon and store feature graphic. **(owner)** (The icon: item 225, 2026-12-03; drawn and installed 2026-12-04, DoneLog; seen on the phone: item 220.)
42. [ ] Decide what the store listing says about how the art is made. **(owner)**

## 6. Languages


## 7. Daily case and sharing

48. [ ] Spoiler-free share card. (46, the daily case, and 47, its streak and calendar,
    were dropped on 2026-12-11: DONE.md.)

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
50. [ ] Store listing, screenshots, content rating questionnaire (a lost thing and the
    one who found it: no murder since 2026-12-02 and no theft since 2026-12-07, GEN-059;
    "murder theme" until then), data safety form, and the ElevenLabs licence of the
    sounds for a paid app (from item 138). Screenshots for the internal test exist
    (`output/play/screenshots/`, docs/process/Releases.md). **(owner)**
53. [ ] Manual test plan run on real devices. **(device)** **(gate)**

## 9. Modes and copy (added 2026-11-25)

59. [ ] Cat mode beyond words: cat names. (The cats are drawn, as heads, since
    2026-12-01; the statements count cats, males and females since the owner's ruling
    of the evening of 2026-12-01, so "person", "women" and "men" are gone from them.)
    **(owner)** for names.

68. [ ] The longest functions (`drawScene`, `listCandidates`, `chooseClues`, the
    parser's main loop, the case screen's `build`) are over a hundred lines. Split
    when next changed; splitting the generator must not reorder its random calls.
81. [x] Save a half-solved board so a case can be resumed (APP-GAM-012; OpenIssues
    3.4; audit A-05; in bravo by the owner, 2026-12-12).
    - **Done 2026-12-13, night (worktree agent):** the pieces, the player's crosses, the
      selection and the last 50 boards of the undo history are kept per case on every change
      and come back on opening it; Start again and a solve forget them; lessons are never kept;
      at most 200 boards; a board of a case made again, or unreadable, is dropped silently
      (`CaseSession.toSaved`/`resume`, `lib/services/saved_boards.dart`,
      `lib/screens/board_keeper.dart`; tests `test/engine/saved_board_test.dart`,
      `test/screens/resume_test.dart`). **For the owner (multiple choice):** (a) no word on
      opening a saved case, the board simply comes back (chosen; or a short notice?); (b) no mark
      in the case list for a case in progress, since none exists (or add one: a half tick, a
      dot?); (c) the hint open on the grid is not kept (the lamp asks again, free). Waits for
      the phone (MT-10.8).
82. [ ] More kinds of expert case: most need "what if", liar cases are the only
    other flavour (OpenIssues 1.4). Depends on 5 and on 83.
83. [ ] Teach the logic solver to count across statements ("exactly N in an area"
    from two clues together). Today such cases are thrown away, which costs
    yield, not correctness (OpenIssues 2.1). v2.

70. [ ] Run a first hand-exploration session with the charters in
    docs/testing/Exploratory.md section 5 and record findings. **(owner)** or anyone
    who has not written the code.
71. [ ] Deep exploratory run (`RUBY_EXPLORE=20`) and `tool/plant_bugs.py` before each
    release. **(gate)** for release, not for commits.

100. [ ] A new word met for the first time in an ordinary case is introduced there
    (APP-GAM-008). Not built. The looking-up half is done: the glossary (2026-11-27),
    reachable from the menu in a case and by a tap on a word, "in" and the object words
    included (2026-12-01). Also left from APP-UX-004: a guide to the objects of the open
    case or of its place; today the Glossary page lists the objects of all places of the
    story together.
102. [ ] Books (docs/features/Books.md). **In all ten languages since 2026-12-08** (APP-L10N-004; `py -3 tool/make_books.py --jobs 4`; the owner's rulings on the en-US review and on `output/translation/ai/book_words_owner_list.md` applied). Laid out in HTML and printed by headless Chrome since 2026-12-08 (APP-UX-034; no Word): one page a case up to 6x6, a spread from 7x7 with the practice grid as large as the grid. Open: a native read of the book words (with 142). Built 2026-11-27 and made again on 2026-12-01:
    the three English books in A4 and Letter for KDP and Etsy, with promo squares, in
    `output/<stamp>/` (current: `output/20261208_195157/`, 2026-12-08, laid out in HTML). Not for sale. Open:
    - before any sale: item 151 (credits page, covers, final title; the name is item 49:
      the books must not be sold as "Detective Sudoku", a download of the same kind is
      sold as those two words swapped) **(owner)**
    - a printed proof: item 152; the books' own copy: item 153
    - German: the game has German since 2026-12-07 (an agent draft, item 264), but the
      books stay English (docs/features/Books.md): are the books still wanted in German,
      or in the game's languages? **(owner)**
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


125. [ ] **Half the heads are never seen** (found 2026-12-01). A case names its suspects
    in the order of the name list and has eleven at most, so only Anna and Adam to Kira
    and Karl appear; the heads of Lena and Leo to Zoe and Zak are drawn and unused. To
    use them the generator would draw a case's names from all twenty-two pairs: the
    letters on a grid would then be any eleven of the alphabet instead of A to K, the
    lessons would need a look, and every pack is made again. **(owner)** decides.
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

## 11. Found on 2026-12-01 (night) and after

Items added after the sections above were full; numbered on from 133.

133. [ ] **A hint without reasons in a liar case** (found 2026-12-01 by
    `test/engine/hint_walk_test.dart`): in `christmas-expert-077`, with three people
    placed, the logic solver cannot go on (it solves the case from the empty board,
    GEN-014, not from every board), so `CaseSession.hint` names the next person from
    the stated answer and the walk ends "Only this square is left for **Vixen**."
    One walk in 8540. Either make the liar split use the people placed (a statement
    their square breaks is the lie), or keep such cases out of the packs. Engine.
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
149. [x] **UI art drawn but not used yet** (2026-12-01): `stamp_red` (a stamp for a
    wrong solution or a failed case, if the owner wants one), `mark_lock` (no use since
    2026-12-07: the app is paid at the store and nothing is locked), `mark_star` (no use decided). The
    badges stay on the pieces only. **Done 2026-12-11, night** (owner, batch 7: delete them):
    `stamp_red` and `mark_star` deleted, `mark_lock` gone already (docs/Art.md 12.72).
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
154. [ ] **Lesson 9 at Christmas** (found by the docs audit, 2026-12-01): lesson 9 (hats,
    glasses, men and women) is left out of the Christmas telling (`atChristmas: false`,
    `lessonsFor` in `lib/lessons/telling.dart`) because "its cast has none in a
    statement"; since the evening ruling of 2026-12-01 the cast has looks and is counted
    as boys and girls (GEN-042), and a Christmas subtitle is already written for it.
    Show it at Christmas? **(owner)**, then the lessons.
161. [ ] Apply the counter and shelf review of 2026-12-01 to the sixteen waiting places
    (shelf out of office Print Room, police Detectives, flats Flat 1/2, paris and london
    Bookshop, india Tailor, ski Rental Hut, frozenlake Boat House) when they join the
    packs (TODO 103). **(agent)**
162. [ ] The pantry shelf was kept in the Home and Cabin Kitchens and the Bakery as well
    as pantries, shops and stores (2026-12-01): confirm. **(owner)**


## 12. The round of 2026-12-02


187. [ ] **Campaign phases 2 and 3**: the three map viewers' findings
    (`output/campaign_2026-12-02/viewer_*.md`) are done for what the owner ruled on the
    evening of 2026-12-02 (GEN-053 to GEN-058, GEN-051 at two squares, second drawings,
    Camp Field grass, hotel desk; `output/progress/gen_mapsense_2026-12-02.md`); left
    (2026-12-08: the long bench is redrawn, item 249; the standing fence gave way to the
    hedge, GEN-046; the area tabs were redone whole and flat, APP-UX-008): about 60 cases
    played on emulators as a player (10 per level, every mode, Christmas included). So
    far 30 Very hard cases in ten languages were played on 2026-12-07 (0d59fa6,
    `test/exploratory/`). **(agent)**
190. [ ] **The lessons break two map rules** (2026-12-02): hand-written, not held to the
    generator's rules, they have a room with three of one kind (GEN-056) and a room on a
    grid its name contradicts (GEN-057); `dart run output/mapsense_measure.dart` names
    them. Fix in `tool/lessons.txt` if the owner wants the lessons held to them.
    **(owner)**


202. [ ] **KDP Expanded Distribution, what is left (owner):** whether it is wanted; the
    tool makes KDP Letter since 2026-12-10 when asked (DONE 202). If yes: the KDP Letter
    editions of all ten languages in a batch with `--sizes a4,letter`, the sheet's
    "Expanded distribution" answer, and the 60 KDP Letter books' checks read (a 6x6 case
    that does not fit the Letter page at the floor is reported as "not in the page
    order", since the frozen order is the A4 and Etsy editions'). **(owner)**
206. [ ] **A drawn door per mode, if wanted** (APP-UX-017): today each door is built from
    the kit (card edge, bar wood with the mode's band ornaments, the mode's paper, three
    heads). Prompt line if the owner wants drawings: "Three wide pixel-art door panels,
    192x128, same kit as panel_card: a detective's study door with a brass magnifier
    knocker; a cat-flap door with paw prints; a snowy wooden door with a wreath; no
    words, no finds." **(owner)** then **(art)** **Drawn 2026-12-11, night** (owner, batch 7;
    docs/Art.md 12.72): `ui/door_detective.png`, `ui/door_cats.png`, `ui/door_christmas.png`,
    192 x 128. **Left:** wiring them into the home screen **(agent, screens)**.
208. [ ] **Retire `christmasTitleBar`**: since the doors (2026-12-02) every list says its
    mode's name (`modeLabel`); the key is used by no screen. **(agent, ENGINE)**

214. [ ] **Full honesty run** (`RUBY_HONEST_ALL=1`, `RUBY_FREE_ALL=1`) never finished in the ruby round (stopped after 80 minutes); the samples and the campaign sweep (70,694 walks, 0 leaps) pass. Run it once on a quiet machine. **(agent)**
218. [ ] **Tutorial audit** (owner, 2026-12-03: "begin an audit using exploratory testing during which agents play every game tutorial, in every mode, and every language"; ruled "Render all, agents read; play a sample"): every step of the 15 lessons rendered in 3 modes x 8 languages (`output/tutorial_audit/renders/`), one reading agent per language, then the lessons played on an emulator in English and Romanian in one mode; findings proposed to the owner before any fix. Started 2026-12-03 after the tutorial fixes went green. Reading done the same day (`output/tutorial_audit/findings_*.md`, `proposals.md` with the owner's rulings); fixes made in the afternoon round of 2026-12-03 (item 219, closed: DoneLog); the full re-render after it showed 0 problems in 5728 pictures (`output/tutorial_audit/renders2/`). Left: the lessons played on an emulator in English and Romanian. **(agent)**
221. [ ] **More train objects** (DATA, 2026-12-03): with the sofa, beds, rugs and long bench out of the trains (problems 52, 60), each train room has two long kinds, below the three of the rule (Engine: log pile, coal heap; First Class: clothes rack, seat with a table; Second Class: corner bench, seat with a table; Sleeper: bunk bed, wardrobe; Luggage Car: ladder, clothes rack; both trains). Owner, 2026-12-03: "add a few more". Prompts, then the kinds, then the packs made again. Done for the two rooms the owner named (2026-12-04, `input/new19`, docs/Art.md 12.33): the trunk stack and the mail sacks in both Luggage Cars (now four long kinds), the bar counter and the serving trolley in both Dining Cars; packs and books made again. Owner's rulings the same day: shown as "pile of trunks" and "mail bags" (done in every language); the short drawings (pile of trunks all four, mail bags standing, bar counter lying) "Ask again": prompt `objects_long_67` written, cut over exactly those files when it comes (docs/Art.md 12.35). The sheet `objects_long_67` came back and was cut on 2026-12-04 (`input/new20`: the pile of trunks all four, the mail bags standing, the bar counter lying, now 1.5 to 2.1 times as long as thick); the Engine's new objects are in (item 227). Left: First Class, Second Class and Sleeper still have two long kinds each and the Engine has one, the console (GEN-046's exception); the trolley blocks (owner, 2026-12-04: "It blocks"; as drawn and listed).
224. [ ] **The store's "Many places" line** (`docs/marketing/StoreListing_Draft.md`) still names the everyday places of draft 2; since 2026-12-02 each mode has its own twelve places, and the packs of all three modes are in the app. Rewrite it (left over from item 212). **(owner)**
233. [ ] **Crowded drawings, the second tier** (2026-12-04, `output/crowded_1204/list.md`): after the simpler sheets of item 226 (all but the corner desk in since `input/new21`), ask the owner whether the long desks, `service_counter_v2`, `display_case_h2` and the train's dining tables are drawn again simpler too. **(owner)**
235. [ ] **Alike object names that wait for the owner** (2026-12-04, GEN-069): the pairs `test/lang/object_names_test.dart` found and lists in `waitingForTheOwner` (docs/features/Translation.md, "Rulings of 2026-12-04"): mostly one thing in two sizes ("table" / "long table"); worth a look first: Romanian shelf "raft" inside the new "raft mic de cÄƒrÈ›i", pt-PT "caixote" / "caixote do lixo", Spanish "caja" / "caja de cartÃ³n", the sledges of Spanish, French and Romanian, Polish "kosz" / "kosz na piÅ‚ki". Rename, or rule them no confusion. **(owner)**

238. [ ] **Cat rules: copy for the owner, and the cat book** (2026-12-04, GEN-070; built: the cat table, closed water, "in" for six kinds, the cat pack and the lessons made again). (a) Done 2026-12-04: the owner approved the Cats wording ("Approve all"): the object card ("A cat can be on it.", "in it" for the six, "no cat can be there", the long-object sentence), the glossary's **On** for Cats, the "How to play" line of the books and a case rule "No cat goes in the water." on a Cats case with water; every language (agent drafts, item 142). (b) Done 2026-12-04: "No canoe" (the canoe blocks for cats; cat pack made again: 47 puzzles changed). Left (2026-12-08): (c) is done, the three books were made again on 2026-12-08 (`output/20261208_085232/`); (d) Detective people still stand in the water (Q6, not ruled). **(owner)**


242. [ ] **Fifteen more languages, on the owner's word only, for charlie** (owner, 2026-12-08: not in bravo, "These could go in charlie"; docs/process/Releases.md) (owner, 2026-12-05: "please add to the TODO list to translate the game into the following languages, but don't do this right now, wait for my go later"): Polish, Russian, Ukrainian, Turkish, Hungarian, Swedish, Czech, Irish, Serbian, Bulgarian, Croatian, Danish, Finnish, Greek, Norwegian. Polish is already in the game as an agent draft (TODO 142): here it means a full pass. Each new language is a folder of `lib/engine/lang/` (docs/features/Translation.md), its fonts checked for the script (Cyrillic, Greek: APP-UX-009's four fonts may lack them), and the review prompts of `tool/write_review.dart`. Do not start before the owner says go. **(owner, then agent)**
244. [ ] **Rooms waiting for a drawing or a name after the room audit of 2026-12-05** (docs/Settings.md, "The round of 2026-12-05"): the Bathrooms, Cafes, Canteens, Tents, Field, Bridge, Bank's safe, Flower Rows, the Bakeries, Pantry, Store Room, Toy Shop, Wrapping Room, Tack Room, Spice Lane and Tea Stall wait for the seventeen new drawings; the IT Office's Reception and Open Office, the Police Front Desk and Detectives and three Arena rooms wait for the long desk (drawn, `wide/long_desk`) to be named in all eight languages. When each comes, its room changes and the packs are made again. 2026-12-05, problem 85 ("Out now + toy counter"): the museum display case left every room but the Museum's at once (City Shop, Paris and Rooftops Bakeries, Toy Shop, Department Store; docs/Settings.md, "The display case leaves the shops"); the Toy Shop also waits for the **toy counter** (prompted: `objects_long_toys_1`, docs/Art.md 12.47), which then becomes its must in place of the service counter; the two Bakeries' long table gives way to the pastry case. **Drawn 2026-12-05** (`input/new26`, docs/Art.md 12.49): all seventeen of the audit, the eight shop objects and the toy counter are cut into `assets/art/` (the corner cafe counter without its variant 2 sw, held back: drawn as a U); kinds, files, rooms and footprints for the data in `output/new26_check/placement.md`. Placed 2026-12-05 (docs/Settings.md, the room table of that day) and every pack made again. Left (2026-12-08): the open point of item 246; the long desk's name (drawn, `wide/long_desk.png`, in no place's data yet). The held sw2: cut 2026-12-05 from `input/new27` (an L, the quarter empty; docs/Art.md 12.49). Before that: owner, 2026-12-05, "Ask again" (variant 2 has no south-west drawing until it comes): prompt 1 of `output/prompts/all_art_prompts.txt`, `objects_long_rooms_3_sw2`, cut over `wide/corner_cafe_counter_sw2.png` by `cut_cafe_sw2` (docs/Art.md 12.49). **(owner: item 246; generate the one drawing)**

245. [x] **The release key: back it up, take it to the Mac, keep it for the store** (owner, 2026-12-05: "New release key", so that builds from the Windows PC and the Mac mini both install on the phone as updates; docs/process/Building.md). Made 2026-12-05: `C:\Users\stefa\.android-keys\ruby-release.jks` (alias `ruby`, outside the repository), its passwords in `android/key.properties` (ignored by git), read by `android/app/build.gradle.kts`; the phone's app was uninstalled once and runs the build signed with it. Left: (a) **back up** (owner, 2026-12-08: to do; the two files are `C:\Users\stefa\.android-keys\ruby-release.jks` and `C:\Users\stefa\github\ruby\android\key.properties`) **done 2026-12-13 (owner: "These have been backed up")**: the .jks file and `key.properties` together somewhere safe and private (a password manager or an encrypted USB stick; not GitHub, not a shared cloud folder): an app published with a lost key can no longer be updated; (b) only if the Mac mini should also build for Android (it is meant for the iPhone, item 247): copy both to it by hand (USB stick or AirDrop), the key to e.g. `~/.android-keys/ruby-release.jks`, `key.properties` into the clone's `android/` folder with its `storeFile=` line changed to the Mac path; (c) done 2026-12-07: the alpha bundle was uploaded to the Play Console (docs/process/Releases.md); a new app there is under Play App Signing with this key as the upload key, so a lost upload key can be reset by Google (to confirm in the Console, Setup, App signing); (d) optional: move the keystore from JKS to PKCS12 (keytool's advice). Never commit the key or its passwords; without `key.properties` a release build falls back to the debug key and the phone refuses it as an update. **(owner: a, b)**
246. [ ] **Open points from placing the new26 objects** (2026-12-05, docs/Settings.md). (a) Done 2026-12-05, "Swap out small props": the bin and the paint pot left the Home and Grandma's House, the ladder the cats' Home; the washstand is in the Bathrooms of the Home and Grandma's House (block for people; a table top cats may sit on, GEN-073). (b) Done the same day: the vanity unit is in the Bathrooms of Grandma's House and the cats' Home too, in place of the wardrobe. (c) Done, "Remove the desk": the reception desk left the City Bank. (d) Done, the bread rack: cats stay off it (no change). The Garages kept their minimums: the Home's a cardboard box, Grandma's a sledge, the cats' a cat tree. Left: the cats' Home has no washstand, one code short (the ladder freed one, the vanity unit took it): one more of its kinds would have to go. Packs made again. **(owner: which kind of the cats' Home makes room for the washstand, or none)**
247. [ ] **The first iPhone build, on the Mac mini** (owner, 2026-12-05: "the mac mini would be used to make an iphone build"; docs/process/Building.md, "On the Mac: the iPhone build"). The iPhone app is signed by Xcode with the owner's Apple account, not with the Android key of item 245. Steps: Xcode, Flutter and CocoaPods on the Mac; clone; `pod install`; in Xcode choose the Team of the owner's Apple ID (a free one installs on the owner's own iPhone for 7 days at a time; the paid Apple Developer Program is needed for TestFlight and the App Store); Developer Mode on the iPhone; `flutter run --release`. Then look at it on the iPhone: sound with the ring/silent switch (APP-UX-011, "ambient"), haptics, fonts, the safe areas of the notch, the About card's link. Never built for iOS so far. **(owner: Apple ID, the Mac; agent: fixes for what the iPhone shows)**
248. [ ] **Leftover white inside drawings, fixed by hand** (owner, 2026-12-05, problem 96: "Wheels contain white ... fix them myself, manually"; docs/Art.md 12.50). The scan lists the patches (`output/white_check/white_patches.md`, `contact_*.png`, made by `output/white_check/scan_white.py`); the owner erases the white to transparent in `assets/art/` (same size, PNG) and adds each fixed file with `py -3 tool/hand_fixed.py add <path>` to `assets/art/hand_fixed.txt`, which no cutter, `normalise_art.py` or `pixel_pass.py` writes over (built 2026-12-05). Then the agent runs the scan again and looks at the fixed files at game size. **(owner: the fixes; agent: check after)**


268. [ ] **Things still to judge on a phone** (cleanup pass of 2026-12-08: the "judge on a phone" items of 2026-11-26 to 2026-12-08 merged here; the owner has played many builds since, the latest dc001b2, installed 2026-12-08, so only what is still a choice or still unseen is listed. Say "fine" to close a line, or what to change). **(owner)** **(device)**
    - **Heads or letters by default** (heads today), and the marks for hat, glasses and scarf on small lettered discs on a 12 x 12 (110, 117).
    - **A wrong piece: the cross badge, or a dashed red edge** (the agent kept the cross for colour-blind players, APP-ACC-001); the player's own crosses told from the game's by weight, or a pencil grey (167, 166).
    - **The packs**: one long object in most cases, even on 4 x 4: too many, too few; objects that are a stretch where they stand (a log pile on the Rocks, a picnic blanket in the Cave, a boat on the Sand); doors onto the Ice Rink and the Frozen Pond; landmarks once a room (109, 113, 124).
    - **Ticks among the placed** (GEN-036): a tick on a statement about everybody can turn into a cross as more are placed. Fair? (158)
    - **Bold links**: "area", "grid", "in" and the object words are bold links in every statement. Too much bold; do the taps get in the way of choosing a card? (197, 101)
    - **Speed**: a random Very hard case made on the phone (up to two minutes on a desktop) and "Generate" after a minute of play, instant, the phone not warm; the board drawn in 1.8 s on a 12 x 12, too long? (64, 180, 220)
    - **The magnifying glass**: five idle seconds, its size, 0.45 s on the found piece, the slow pulse, rest after about a minute; its handle over a neighbour's head on small grids (137, 220).
    - **The mode looks**: the Christmas bar (32 px taller), the snow corners over the solved card, the cats' paw prints and the peeking cats (163, 188, 252).
    - **The place strips on the case bar**: all 31; does the Paris strip want its Eiffel Tower; do the five places shared with Cats want a cat version of their own? (237)
    - **Long names on the area tabs**, at 360 dp: Spanish, Polish and Portuguese tabs left long ("Sala do Coral", "Sala de Leitura", "Klatka schodowa", "Loja de Departamentos", "Cabana de Pesca", "SalÄƒ de sport", "TÃ¢rg de CrÄƒciun", "Alei cu flori", the grids "Centro HistÃ³rico", "Casco antiguo"), the Polish mitten card, the Christmas rules card's fifth line in Romanian and Polish; 12 x 12 tab names at the numbers' size (179, 241, 261 (e), 267 (a)).
    - **Objects with a back** facing their wall (the sunbed left out; a backed object in the middle stays as drawn); the window seats on an outer wall; the corner benches (196, 252).
    - **The heads at 90% of the square** hiding the object under them (a chair under a head is barely seen); the red corner X and the grid lines on dark floors (220).
    - **The tutorial strip**: "Resume tutorial" at the step reached, Previous / Next / X, the end card with its tips, a missed tap that glows and shakes; the placement pulse (two on a right square, one on a wrong one) (173, 216, 217).
    - **Christmas**: a tap on a barred room's name shows who cannot be there (243 (a)).
    - **The three buzzes** and their strength, with the phone's touch feedback on and off (220).
    - **The landscape bar on the left** (APP-UX-033, 2026-12-07): the doors side by side, a list's tabs across the top.
    - **The compact solved card** in landscape and on a small phone, its button always seen (APP-UX-033, 2026-12-08; `output/landscape_solved/`): the stamp at 0.6 on a narrow column ("Sprawa rozwiÄ…zana" very small), the sentence often scrolling at 640 x 360.
    - **Small ones**: the standing bank teller counter a little slanted (262); tutorial-010's diving board plate at row 4 (171).
269. [ ] **Copy still to approve** (cleanup pass of 2026-12-08: the "approve or change the copy" items of 2026-11-25 to 2026-12-05 merged here). All of it is in the game and was read by ChatGPT (and Gemini) in the reviews of 2026-12-06 to 2026-12-08; what is listed has no word of the owner yet. One sitting: "Approve all", or name the lines to change. A change to an English line is a change in every language (CLAUDE.md). **(owner)**
    - **Store, the lines left** (short description A, reel hooks 1 and 2 and ending E3 approved by the owner 2026-12-08): the "Pay once, play everything" block and the "Calm" block of the full description; the "Many places" line, which names the everyday places of draft 2 (224). `docs/marketing/StoreListing_Draft.md`.
    - **The solved card**: is a solved screen of its own wanted, beyond the card with "Next case"? (The solved line is the owner's of 2026-12-07.) (16)
    - **The hint's sentences** (`describeStep` and the walk on the grid: "One square is left for **Cora**.", "**Ben** is already in this row, so **Cora** cannot be.", "Take **Cora** off this square and place her elsewhere.", the hint's bar "Step 2 of 5", "Next", "Last step"); the crossing steps and "Previous" are approved (2026-12-02) (24, 58, 128, 140).
    - **The lessons**: titles, subtitles and steps of the fifteen lessons in the three tellings (`tool/lessons.txt`); lesson 2's two short lines "A mark is a square left for {C}. The bar says why; the lamp goes on." and "One green mark is left. Tap it."; whether lesson 2 should mention the menu and heads or letters; Spanish lesson 2 "Queda una marca verde" for a hint's mark (99, 108, 175, 241).
    - **The menu and small words**: "Heads", "Letters", "Glossary", "Grid numbers", "Sound", "Vibration", "Language", "Licences" (US "Licenses"); "Making a caseâ€¦ this can take a few minutes", "Cancel"; the Language list in each language's own name; a fresh install in a language the game lacks starts in English (US) (112, 119, 123, 128, 140).
    - **Object cards and names**: "It covers 2 or 3 squares." (a hedge); the long object's sentence with each object's name; the thirty-six object names of 2026-12-01 (long table ... reeds; "reeds" a plural, or "reed bed"); the silent piece's letter (`V`, `?` at Christmas); the "+" and the hint both a lightbulb (112, 123, 134, 170).
    - **Christmas**: the cast names, the reindeer Dasher, Comet, Blitzen ("he") and Vixen ("she") (93, 123).
    - **English found by the translators and while moving the text** (106, 144): "He had exactly 1 other in his area." (no noun); "He was on the Upstairs grid"; "Counting the star, exactly **1** was in the **Kitchen**." (no noun); "Every man was **not** in the Kitchen." (reads as "not every man"; the translations say "No man"); "Exactly **0** people were ..." (never drawn today); the books' How to play "A dark object blocks its square; a light one can be stood on" (untrue since the drawings were made lighter on 2026-12-06, item 262); a kitten's card showing looks ("Vlad (glasses)"); "No two people were next to each other" binding the wallet too, in a case about a thing.
    - **The books' own copy** (`tool/make_book.py`): "Try ideas here", the running head "RUBY DETECTIVE SUDOKU Â· <mode> Â· <place>", the title page, "2 squares" under a long object, the tips, the Christmas titles that repeat their adjective (153, 201).

270. [ ] **Book codes: what is left** (built 2026-12-09, docs/features/BookCodes.md; GEN-082, GEN-083, APP-UX-035, APP-L10N-005). The Book door, its page, the menu's "Book code", the database of codes and the frozen books are in the game; the 180 codes of volumes 1 to 3, edition 1, are DRAFTS. Left: (a) the freeze at the release, to be designed when the owner announces it (TODO 343 (c); since 2026-12-11 nothing is frozen: the books' cases are made with the packs and a code names its slot, GEN-085; `tool/freeze_book.dart --final` is gone with the frozen files); (b) DONE 2026-12-11 (below): the code printed by `tool/make_book.py` (right-aligned on the heading line, and with the solution) and checked by `tool/book_html_check.py` against `book_codes.json`; (c) the "meaning print" of the frozen sweep (dropped with the sweep on 2026-12-11; back with the freeze, if it holds texts); (d) the owner's art for the Book door and the menu entry (a bookshelf and three finds stand in); (e) the English points ChatGPT raised (`output/translation/ai/book_codes_copy_chatgpt.md`): the code is printed on the heading line, not "under a case"; "might be a typo"; "the game doesn't recognise"; "placements won't be saved"; and "The people you placed" in a Cats case; (f) seen on a phone, and ten codes typed from a printed proof. **(owner: (a) the approval, (d), (e); agent: the rest)**
  - [x] **(b) Done 2026-12-11, night (worktree branch `worktree-agent-a37ce739c96567d8e`):**
    the code was already printed right-aligned on each heading line and over each
    solution; `tool/book_html_check.py` (`check_codes`) now reads every printed code back
    from the PDF and holds it to `lib/data/books/book_codes.json` (appearances by case
    number, the slot each code names), failing on a missing or other code. Owner (Batch 5,
    2026-12-11): "yes, print the App code on each book case's heading line (right-aligned,
    and with the solution) and check it against the code list." Pages in
    `output/scratch/more39/`; the published books were not rebuilt. **Found by the
    check:** the code list's case numbers (numbered 2026-12-10) no longer follow the page
    order of the current packs and words, so the next print fails until the books are
    numbered again (`tool/number_book.dart --book=all`, which changes
    `lib/data/books/`); tried in the worktree and all three English books passed, not
    committed (book work waits for the app's design). **(owner: when to renumber)**

## 13. The rulings of 2026-12-09 (the campaign report, input 7 and 8, the books)

The owner's rulings of that morning are in `output/progress/rulings_20261209.md` (N1-N6 from
input/7, 8a, 8b; R01-R49 on `output/explore_campaign/REPORT.md`; B1-B8 on the books; the
book codes). Six agents built them on branches; a Windows update restarted the computer at
02:37 with one of them unfinished. Every id is in the merged work (`rulings-20261209`);
what is left:

274. [ ] **On a phone, the rulings of the morning** **(device)**: N1 the landscape
    previous/next no longer covered, at 915x412; N2 no stamp in landscape; N3 the
    lightbulb under the head; N5 and N6 the tags and the vertical names; R05, R09 the
    landscape hint and grid; R20 the pressed X; R22 the dense menu; R04, R23 on a tablet.
    Add to 268 when the build is on the phone.
275. [ ] **R43**: Romanian "banchetÄƒ" goes to the native reader (item 142). **(owner)**
277. [ ] **The worktrees**: on the morning of 2026-12-11 the twenty-two merged and clean
    agent worktrees under `.claude/worktrees/` and their branches were removed. Left:
    `agent-a2fcaa18` (29 uncommitted files of 2026-12-08, work already in main at
    a285d75: look once, then `git worktree remove --force`) and `C:/tmp/ruby_head`
    (detached at dc001b2, the phone's old build: remove when not needed); the folder of
    `agent-a56885fc` stayed busy (a process held it) after its branch was merged and
    removed: delete the folder by hand.
## 14. The owner's requests of 2026-12-09 (afternoon, on the rebuilt books and the game)

Asked in the owner's words after the books of `output/20261209_085026/` (item 273). "Level"
is the owner's word for a case. Done (DONE.md, 2026-12-09): 278-286 and 288-290, the book
layout, the icon, the progression, the game's 200 a level with the books' cases among
them, the shared page order (the Notes pages the layout could not avoid went with the
progression: none left in the build of the evening); 287 (the books made again and sent),
291 (the Etsy file size), 292 (the disk) and 293 (the temp folders) too. Nothing of section 14
is left.

## 15. The owner's requests of 2026-12-10 (on the books of `output/20261209_194922/`)

Asked in the owner's words on the morning of 2026-12-10, after the phone install (294), and
ruled by multiple choice the same morning. Done (DONE.md, 2026-12-10): 295 to 299 (the
rules page's examples, the stuck tip, the solutions, the copyright page, the KDP sizes) and
226 (the washing line), and 300 (the batch `output/20261210_015848/`, sent to the owner).
Then 301, the owner on the PDFs of 300: three lines struck from the copyright page (done
the same day). Nothing of section 15 is left; what the owner still approves: the English
of the new lines and the copyright page (`output/progress/books_20261210.md`).

## 16. The owner's requests of 2026-12-10, mid-morning (input/1 to 3)

Asked in the owner's words ("please help me specify, clarify, implement and test"), with
three screenshots in `input/`, and the KDP cover the same hour; then, late in the
morning, the Cats book's tags, the float words and the room sizes. Done (DONE.md,
2026-12-10): 302 (the books' rule lines), 303 (case 12 is unique), 304 (the bath chip),
305 (the hint walks), 306 to 309 (the KDP cover, the settings sheet, the reviews), 312
(the tags at full width, the bottom wall, printed half opaque), 313 (the float chips),
314 (GEN-086, the rooms' sizes; every pack and book made again), 315 (the Cats
book's subtitle), 316 (the QR code on the cover), 319 (the Cats book sent; committed and
pushed, d910731), 320 and 321 (the build installed on the phone, twice asked). Left:


310. [ ] **Proposed copy, waiting on the owner (from 303):** the game never says outright
    that the find takes a row and a column of its own; How to play says "look for it on
    the square left over" and the glossary "No two cats share a row or a column". Proposed
    for the glossary's "Grid" card, every story: "No two cats share a row or a column,
    and the hidden thing has a row and a column of its own." (and "people", "characters").
    A change in every language once approved.
318. [ ] **Tall objects reaching into the square above, to investigate (owner, 2026-12-10,
    noon):** "pillar, pine tree, lamp, lantern, kiosk, flower stall, apple tree, tree, ski
    lift, statue, clock, chocolate fountain -> that are tall and could protrude vertically
    few pixels more or less (not the same for each object) vertically in the square
    directly above, or overflow over the map a little bit, to give it a nicer effect. What
    do you think. The ski lift could potentially overflow to 20% of the square above it."
    Investigated the same hour (`output/concepts/lighting_tall_2026-12-10.md`): worth it,
    needs taller drawings from the owner (80 x 80 + N, anchored at the bottom), a "tall"
    class in the normaliser, the painter clipping at the frame; the overhang per kind
    proposed. Waiting on the owner's rulings and art.
311. [ ] **The cover, waiting on the owner:** the design (proposed; no final title, TODO
    49), the author's name on KDP, the cover finish, the list price, the reading age, the
    AI-content declaration, and the spine's direction for the continental languages (KDP
    takes either; English runs top to bottom). All marked OWNER DECIDES in the sheet
    `kdp_cover/<book>_kdp_settings.txt` of a batch.
331. [ ] **Area placement that makes sense, labels over the windows (owner, 2026-12-10,
    evening):** "please analyze grid diagrams in order to improve area placement. The
    rooms should 'make more sense' unlike for example cat-normal-020-360.png from more3
    makes very little sense. We could try to give specific rules to specific areas like
    the flower paths and greenhouses to contain plants and flowers; the canal could be
    linear from top to bottom or from left to right, or L-shaped, tool shed should be
    rectangular. ~~Also please note that the windows appear in front of the room labels,~~
    and the Greenhouse, for instance, has two windows. Perhaps it could use more. ~~The
    area label should appear on top of the windows.~~ The tool shed should contain some
    kind of tools, maybe we could generate more if needed. Please ask me clarifications.
    Please ensure everything is specified clearly, implemented and tested. but please
    tackle this after we resolve the lighting issue." After 328 and 329: an analysis of
    the Flower Market (and every place) with rules per area (shape, contents), ~~the board
    order changed so the tabs lie over the windows (APP-UX-008)~~ (done 2026-12-10, night,
    with 335: the tabs are the last layer of the board), the Greenhouse's windows,
    the tool shed's tools (drawings if needed); clarifications first. Added the same
    evening, on `more4/home-11-rect`: "the door to the kitchen is facing the garden,
    directly in the plants. we can remove the door in that situation completely. ~~Also
    area tags should appear on top of windows.~~ If doors are used inside a building, then
    the rooms in that building should be connected through doors. In home-11-rect we
    can't go from the living room into the hall for instance, we should have doors. We
    should have a door also towards the outside. The room shape is pretty good though."
    So: doors as a connected plan (every room of a building reached through doors, one
    door to the outside, none onto a planted square), no longer a 45% draw per wall.
    And, on the rest of `more4/`: "hotel-7-sheet looks pretty good"; "school-3-sheet looks
    pretty good, a good improvement"; "train-4-sheet i don't like. The train arrangement
    should be representative of the train, e.g. we can have long rectangular 'train
    cars' that start with the engine, and outside we can have trainstation, or forest or
    something on the exterior, like sea, beach, etc.. Please analyze the train concept of
    areas. Actually each area should have its own arrangement concept that we could
    enforce through specification, implementation and test. The goal is to improve the
    gameplay experience of the users." So the round is one arrangement concept per
    place (a plan: the train's cars in a row from the engine with the outdoors beside
    them, the flower market's canal and paths, a home's hall), each written as a
    requirement, built in the generator and held by a test.
    Built the same night for the homes (commit 9923718): GEN-089 (a plan per place), GEN-090
    (the house round its hall, the garden a band, rooms rectangles or an L by weight) and
    GEN-091 (doors as a tree from the hall, one to the garden, none onto an object, every one
    kept); the Home, the cats' Home and Grandma's switched to it, a Landing upstairs, every
    pack made again; pictures in `output/scratch/more5/`. Left of 331: the train (GEN-092,
    next), the waterside (the Flower Market), the other places one concept each from the
    audit (`output/concepts/arrangement_audit_2026-12-10.md`), the Greenhouse's extra
    windows, the tool shed's tools.
    The train followed the same night (GEN-092, commit pending its gates): cars in a row
    from the Engine across the longer side, the Platform on one side and the Pine Wood,
    Shore, Meadow (Snow Train: Field) on the other, doors between cars and one onto the
    Platform; pictures `output/scratch/more6/`.
    The waterside followed (GEN-093): the Flower Market's Canal a band one wide, straight
    or an L, the Canal Side along it, the Greenhouse and the Potting Shed rectangles, the
    rest grown round them; pictures `output/scratch/more7/`. Left of 331: the other
    places' concepts (the audit's towns, farmstead, mountain, lake, ship), the Greenhouse's
    extra windows, the tool shed's tools (a drawing to ask), weights for the waterside's
    rooms (the Tool Shed comes out large).
    Night of 2026-12-11: the Greenhouse has twice the windows (GEN-087 amended, `glassRooms`;
    `output/scratch/more9/`). The School, Hotel, Museum, Apartment Building, Cat Cafe, Cabin,
    Workshop and Christmas School took a House plan the same night (`more10/`); the City,
    Paris, the Village and Winter City the town variant (`more11/`), then the Park, Winter
    Park, the Forest, the Farm, the cats' Farm, the Ship and the Stable (`more12/`; finished
    the morning after a Windows restart cut the run: the Stable's doors, GEN-091 amended).
    **Owner, 2026-12-11 morning, by multiple choice: "Keep all"** (every plan of the night,
    `more5` to `more12`; go on with the places left). Left of
    331: the beach, the ski slope, the frozen lake and the camp (bands, a new layout kind),
    Winter Town and the Rooftops (no spine-like area), the waiting places, the shed's tools (a drawing),
    the waterside weights.
332. [ ] **Objects against the wall, and the wide standing objects (owner, 2026-12-10,
    evening, on `more4/home-23-rect`):** "The placement of rooms in home-23-rect is pretty
    good, however, the sofa is facing the wall, it should ideally be placed on the upper
    wall of the living room. The vertical kitchen object is too wide and gives the
    impression that no-one can sit beside it, perhaps it should be slightly smaller,
    narrower. Maybe there are other objects in this situation. Please analyze." To
    analyse with 330 and 331: a sofa (and every backed object, APP-UX-016) laid with its
    back on a wall, the long sofa on the room's top wall; the standing kitchen worktop
    and every other drawing that fills its squares' width measured, and the wide ones
    listed for a narrower drawing or a cut.
    The backs to the wall were built the same night (GEN-079 as amended, `wallBackedKinds`;
    204 closed with it); pictures `output/scratch/more8/`. The rest of 332 (the widths, the
    blank tables and tops, the bar) a subagent of the night drew; see the morning sheet.
    Merged on 2026-12-11 (2598a7c): left of 332 is the VIEW WIRING of the table tops
    (`lib/data/table_tops.dart` names a top per room; `case_grid.dart` must draw
    `assets/art/tops/<name>.png` over a blank table or counter, after the object and before
    the shade), the lying bar at full length, and your judgement of the drafts.
    The blank drawings cover one way only (lying `_h1`, the corner `ne1`, the one-square
    table, desk and dining table): before the view can switch, a second sheet must draw
    the `_h2`, `_v1`, `_v2` and the other corners blank, else a board would mix blank tables
    with drawn ones. **Owner, 2026-12-11 morning, by multiple choice: "Draw the other
    blanks first"**: the second sheet of blanks, then the wiring, then judged on the phone.
    Added on `more4/hotel-7` and `train-4`: "the
    bar object with two stools could be drawn bigger. Objects such as the tables, kitchen
    counters, or similar, should be drawn blank, so that we can add different objects on
    top of them depending on which room we're in. I know this means generating more
    objects." and "the clothing rack makes less sense for a train" (the Train's kinds to
    be read again, room by room, with 331). The owner: subagents may take these in
    parallel.
    **Done in the night of 2026-12-10 (a worktree, docs/Art.md 12.61 and 12.62):** the
    analysis, `tool/measure_widths.py` (`output/widths_measure_2026-12-10.md`): of the
    long furniture people sit or stand at, sixteen kinds stood 0.78 to 0.95 of a square
    wide, the kitchen worktop among them; their 32 standing drawings were asked again
    through the local MCP (round 18, three sheets, Gemini) and cut over the old files at
    0.40 to 0.48 of a square (the old in `output/old/<name>_before_narrow.png`); six wide
    kinds left for the owner with reasons in the table. The bar counter drawn again in
    four tries (standing right, lying still two thirds of its length; an OpenAI try with
    the right proportions but a dirty background in `output/generated/narrow/`). Blank
    tables and tops (round 19): nine blank drawings as NEW files beside the old
    (`objects/*_blank.png`, `wide/*_h1_blank.png`, `corner_counter_ne1_blank.png`),
    twelve tops in a new folder `assets/art/tops/`, and the data draft
    `lib/data/table_tops.dart` (room -> tops; nothing reads it). All AI-drawn drafts.
    **Left:** the sofa and every backed object with its back on a wall (the main session,
    in the generator); the view switched to the blank drawings and the tops, with
    `- assets/art/tops/` added to `pubspec.yaml` (until then one check of
    `test/widgets/art_test.dart` fails on the new folder); the Train's kinds read again
    with 331; the owner's rulings on the "left" kinds and on the lying bar.

## 17. The night of 2026-12-10 (the owner: "plan all the things in the TODOs. I'd like to leave you running overnight")

The plan: `C:\Users\stefa\.claude\plans\hazy-fluttering-fox-of-71e17b41-316a-4ce4-8ce6-a63a83d69bb0.md`
(approved). Rulings for the night, by multiple choice and in words: commit and push each
piece as its gates go green, a phone install only if the phone is plugged in; the
arrangement of rooms first, then the objects, then the small fixes; each concept built,
drawn into a new folder (`more5`...), applied to the packs, judged in the morning (one
revert per concept); every door of a plan stays on the map; the spine (Hall, Lobby,
Stairwell, Station Hall, Entrance) a narrow I or L or C touching every room, else rooms
side by side with doors in a chain; GEN-086 compares rooms indoors only (the Garden may be
bigger than the Living Room); a Hall downstairs and a new "Landing" upstairs; a door's two
squares bare floor; table tops drawn by the view on blank tables; every floor's tile pitch
measured and the coarse ones redrawn; the trains get Platform, Forest / Pine Wood, Shore /
Sea, Fields / Meadow; also overnight: release plumbing, hints and engine leftovers, books,
housekeeping of TODO.md; an arrangement audit of the 26 places in packs with whole-grid
rules; images generated through the local MCP (Gemini first, ChatGPT after two failures,
five tries a sheet, bundled, about $20 for the night), cut in and committed as AI-drawn
drafts, the background left for the owner; older `output/` removed if space runs out;
subagents in parallel.

336. [ ] **Split `tool/make_book.py` (agent, night of 2026-12-10):** the book tool reached 2020
    lines when Letter joined the KDP target (202); the architecture test holds it under
    2100 meanwhile (`test/architecture_test.dart`, the `known` bound). Split it into the
    pictures (`class Pictures`), the pages and the command line, each under 2000, with the
    output byte for byte the same (compare one book's PDF before and after).
341. [ ] **The stream, what is left (agent, 2026-12-11, from 338; GEN-094):** (a) crooked
    or L-shaped streams, which the owner allowed ("The stream can be crooked a little, or
    even L shaped"): inside a `House` plan the rooms would have to wrap round the bend,
    so only the straight stream is built; (b) the Stable on one grid has none (its
    buildings stand in both strips, and a stream between them would part their doors):
    say whether it should get one some other way; (c) the plank bridges are AI-drawn
    drafts (docs/Art.md 12.63), judged on the phone.
343. [ ] **(owner) The books after the unfreezing (agent, 2026-12-11, from 342):** (a) a
    book code now names a book slot and keeps it through every regeneration (the agent's
    reading of "no need to freeze anything": drawing 360 new codes a regeneration would
    spend the ~3 400 that fit in about ten); confirm, or say how codes should follow the
    cases until the release. (b) The PDFs already in `output/` were printed from the frozen
    cases: their codes still open their slots, but on the new grids; make the books again
    (`make_book_cases.dart`, the pictures, `--order-only`, `number_book.dart`, the PDFs)
    before showing them to anyone. (c) What the freeze at the release holds (the texts, the
    codes, or both) and its tool: to rule on when the owner announces the release.
344. [ ] **The case titles nobody sees (agent, 2026-12-11, from the phone review's
    "Titles", APP-UX-039):** since 2026-12-11 no screen shows a case's title (the books
    never did since 2026-12-05), yet the generator still makes one for every case
    (`titleOf`, `titleWithArea`, `lib/data/title_words.dart`, every language's
    `*_titles.dart`, GEN-033's "no title twice") and the case format requires the
    `title` line. Retiring them would remake every pack: to do in a round that
    regenerates anyway, with the owner's word. (b) **(owner)** `caseLeaveAsk` ("Leave
    this case? The people you placed will be lost.", approved 2026-12-08) is now used by
    no screen: the "Play a grid from a book" button asks the new "Quit the current
    case?" (No / Yes). Keep it for later, or drop it from every language? (c) **(owner)**
    The new English to approve: "This case is not in a printed book.", "Quit the current
    case?", "Yes", "No".

## 18. The architecture pass (stage 5, 2026-12-13; docs/process/ArchitectureReview_2026-12-13.md)

The proposals of the review not done that night, ranked there (P1 to P11; P12 is item 68).

345. [ ] **(owner, with the agent)** Time the start on the phone (store, art, first frame)
    after the art's batched loading of 2026-12-13; tune `Art.loadBatch`, `firstFrameWait`
    and `HomeScreen.artWait` from it (P1).
346. [ ] Split `_paintAll` (`lib/widgets/case_grid.dart`, 469 lines) into its layers, each a
    function of `GridGeometry` (P2). **(agent)**
347. [ ] Split the case screen's state (77 fields, 46 `setState`): the hint walk and the extras
    into controllers like `BoardKeeper`; `_page` (412 lines) into parts. The file is at the
    2000-line cap (P3). **(agent)**
348. [ ] The glossary's pictures (`_PicturePainter`, `term_picture.dart`) ask `GridGeometry`
    instead of their own `_edge`/`_bare`/`_gap`; the pictures move by a pixel or two (P4).
    **(agent)**, then the owner's eye.
349. [ ] **(owner)** Install by ABI: `flutter build apk --split-per-abi` (or
    `--target-platform android-arm64`) is about 31 MB against the universal 96 MB; the Play
    bundle already delivers one ABI (P5).
350. [ ] **(owner)** The packs as a compressed asset instead of Dart strings (3 to 4 MB per
    ABI), with a test parsing every case; changes the rule of Architecture.md section 4 (P6).
351. [ ] Decode a place's drawings when a case of it opens instead of all 2,231 at start
    (about 74 MB resident) (P7). **(agent)**, large.
352. [ ] `tool/pixellab/install_art.py` reads the flat and floating kinds from
    `lib/widgets/board_life.dart` instead of its own `FLAT` (P8). **(agent)**
353. [ ] One helper for the four static stores' "write, and drop a failure" (`Progress`,
    `ListFilters`, `Recent`, `SavedBoards`) (P9). **(agent)**
354. [ ] Rewrite the fourteen test files whose cases say `victim`, then drop the old keyword
    from `case_text.dart` (P10). **(agent)**
355. [ ] A whole-run limit for a case made on request below Very hard, measured on a phone
    first (P11). **(agent)**

## Parked (do not start without an owner ruling)

- Ranked duels, co-op, level editor, community cases: competitors have them; they
  are a different product size.
- A second mode in the "clues reveal clues" style.
- Approaching the book's author about a licence.

## Waiting on the owner right now

Rewritten by the cleanup pass of 2026-12-08 (the list of the docs audit of 2026-12-01 is
in docs/History.md). Every item named here says what is left.

**Now:**

- **The tram and the coal heap, still placed nowhere** (what is left of "Place the drawn but
  unused objects", owner, 2026-12-11, by multiple choice; the rest is done, DONE.md section
  18): the tram on the City's streets waits on the period below (an old-fashioned tram
  drawing, its lying drawing never cut, docs/Art.md 12.64); the coal heap: "Not sure"; it
  stands in the Steam Train's Engine since 2026-12-11 (the Vintage places, below), in no
  place of today.
- **Modern objects, a period for the game (owner, 2026-12-11, in words):** "Let's think of
  modernizing the interiors. Let's use contemporary objects, not old cars, old trains etc..
  It looks weird. Let's refactor the whole game to look contemporary. ... the wooden crates
  can be cardboard boxes for instance. ... Aim for contemporary or define classical levels
  from history. Please let's clarify what would work best, and define a temporal range for
  the levels". To clarify first (questions to the owner), then an audit of every kind and
  room against the period, then redraws. **Ruled by multiple choice the same day:
  "Today, cosy"** (the everyday places look 2010s to 2020s: electric trains, cardboard
  boxes, modern sofas, laptops; Christmas stays a timeless storybook of sleighs, lanterns
  and candles; a Museum may show old things as exhibits) and **"Audit first, then ask"**
  (every kind and room against the period with a proposed modern replacement, on a page
  for the owner to approve before any drawing). **The audit**
  (`output/concepts/period_audit_2026-12-11.md`, drawings `output/scratch/more14/`),
  **approved by multiple choice the same day:** the car a modern hatchback; crates
  cardboard boxes (the Christmas workshop keeps crates); the suitcase, trunks and trunk
  stack wheeled hard-shell cases, the mail sacks a roll cage of parcels; modern tills and
  screens on the counters, the bank's, the shop's, the service counter and the reception
  desk; a built-in bath and a wall basin; a whiteboard and modern school desks (the
  Christmas School keeps chalk); a pedal boat for the log raft; a modern trolley, train
  table and safe; the heritage street lamp kept; a modern newsstand for the green kiosk
  (Paris may keep its own); a modern tram; the coal heap retired.
- **The art sorted by period, to reuse it (owner, 2026-12-11, in words):** "Put the artwork
  into categories based on temporal range. Please investigate ways to organize this
  artwork, so that we can reuse generated artwork in its specific temporal range. Ask me
  any clarifications". To investigate and propose, with questions to the owner.
  **Ruled by multiple choice the same day:** three periods, **Today** (2010s to 2020s, the
  everyday places), **Storybook** (Christmas, timeless) and **Vintage** (about 1900 to
  1970: the old drawings, archived for future historic levels, not deleted); **a folder
  per period** (`assets/art/<period>/objects/car.png` overrides the shared
  `assets/art/objects/car.png`; what no period changes, a tree or a rock, lives once in
  the shared folders); **a period fixed per place** (`SettingDef.period`; the sentences
  keep the kind's one name, only its picture follows the period). Each drawing round
  names its period in the prompt and lands in that folder.
- **Modes, periods, places, areas and objects as one model (owner, 2026-12-11, in
  words):** "can we corelate game modes with time periods with areas with objects with
  other details perhaps? Is there a way or means to define this? If so than we can define
  each location in corelation to its timeperiod and provide an unqiue experience to the
  users. We could potentially have different grids from different time periods somehow in
  the same difficulty tabs. Please let's clarify this concept. Please open subagents to
  clarify and analyze this, then to carry out remaining subtasks." The concept:
  `output/concepts/period_model_2026-12-11.md` (subagent). **Ruled by multiple choice the
  same day:** a place in a second period is **a copy with a base** (as the winter places);
  Vintage grids join the tabs by **plain rotation**; **Detective and Cats** get Vintage
  places (Christmas stays Storybook); the first ones are **the Steam Train, the Ocean
  Liner and the Grand Hotel**, whose old drawings exist. **And:** a Vintage place may
  change **its floors, table tops, light and place strip** besides its pictures (people's
  heads, finds and titles stay); it has **a name of its own** ("Steam Train"); **the
  books take Vintage chapters**; the case list does **not** mark the period (the place
  says it). **Built 2026-12-11** (GEN-095; `lib/data/vintage.dart`, docs/Settings.md "The
  Vintage places"): the three as copies of their bases (`periodCopy`, `SettingDef.base`),
  named in every language (agent drafts), Vintage in `periods.dart`, after the twelve of
  today in Detective mode (fifteen; in Cats for a few hours only), the old drawings they
  use copied into `assets/art/vintage/`; every pack made again. **Parked 2026-12-12**
  (owner): out of every pack before bravo, back in the History mode after it (the ruling
  at the end). **What is left, for History:** their own place strips (they show their
  bases'), and Vintage floors, table tops and light (none chosen yet).
- **Book codes and the books (owner, 2026-12-11, by multiple choice):** a code names its
  **book slot** (kept, as built in 342; the book and the app built from the same packs);
  the book PDFs are rebuilt **later**, when the grids settle.
- **The modern drafts (owner, 2026-12-11):** "I'll look first": the 106 tiles of
  `output/generated/modern/tiles/` (review sheets `output/scratch/more15/*_review.png`)
  wait for the owner's word; nothing goes into assets/ before it. Then: "had a look on
  the modern one, I like it."
- **A style guide for the drawings, then the art re-assessed against it (owner,
  2026-12-11):** "Please define graphical rules that we should adhere to. My concern is
  that the drawing that we have are inconsistent. We should think what are the correct
  sprite drawing guidelines, e.g. resolution, size, level of detail, which objects can
  overflow into neighboring squares, the fact that none have shadows, so based on these
  guidelines, we can re-assess the artwork to make sure it follows a consistent style.
  Some items are too pixelated (big pixels) while others have higher resolution. ... The
  level of detail, I initially wanted something like input\farm_example less detailed, or
  maybe more detailed like in input\heroes3_example. But it seems that we are somewhere in
  between. Please help me to keep the level of detail more minimalistic like in the
  farm_example, when in doubt. What would it take to regenerate everything in lower pixels
  like in the farm_example? Do you think this would make sense? Maybe to include some small
  animations too?" Measured the same day: today's drawings sit on grids of about 30 to
  over 96 art pixels a square (`assets/art/sizes.json`); shrunk to 16 they turn to mush,
  at 32 they stay readable (`output/scratch/more16/pixel_grids.png`; the farm pack at
  four times, `farm_example_x4.png`). **Ruled by multiple choice:** one grid of **32 art
  pixels a square** for every drawing; **farm-minimal** detail (flat fills, 3 to 4 shades a
  material, a 1-pixel dark outline, no texture noise, one shared palette of about 48
  colours, light from the top left); **tall things may rise a little** (a fixed list:
  trees, lamps, wardrobes, bookcases, the fir tree, up to a third of a square into the
  square above, never sideways); **no shadow in any drawing, the game draws one small soft
  contact shadow** under every object; animations: **code-made ambience** (water and ice
  shimmer, fire and candle flicker, lamp glow, chimney smoke), **a few frame animations**
  (2 to 4 drawn frames: a fountain, a duck, a cat's tail, a flag) and **the pieces come
  alive** (a blink or a gentle bob when idle); **heads and floors follow the same rules**;
  the rollout **a written guide, then one pilot place (Home) redrawn** as AI drafts for the
  owner's look on the phone, then place by place; **the modern drafts redrawn in the new
  style** (their designs kept as the brief). The Vintage and historical places' art is
  drawn straight to the guide. **The guide** `docs/ArtStyle.md`, **the audit**
  `output/concepts/art_audit_2026-12-11.md` (888 drawings, every one breaks three rules
  or more; about 780 to redraw, about 21 to 27 USD) and **the Home pilot**
  (`output/scratch/more17/home_pilot.png`, 2.07 USD), by a subagent. **Ruled by multiple
  choice on the pilot:** "**A bit richer**" than the pilot; the AI cap **raised to 35 USD**;
  the geometric **floors made by code** (the AI for organic ones only); **one view**,
  front-and-above, for every drawing; the palette and a magenta sheet background: "**Look
  first**"; the blink: **a drawn frame per head** (note: input\heroes3_example); the
  period folders for Medieval, Ancient Egypt and Ancient Rome **created now**; the long
  bench **redrawn as one bench**. **Then:** the palette widened, "**More colours, e.g.
  128**"; richer: **objects one more shade** (4 to 5 a material, a little more inner
  detail, still no texture noise), **heads portrait-like** (towards Heroes 3) **on a
  bigger canvas** (48 or 64 px, shown at the same size), **floors with a light texture**
  (planks, grout lines); "Since the objects are smaller, is it possible for you to
  manually check the images and draw individual pixels to make the shape more correct?
  Please ask me for clarifications"; **the overflow list approved as listed**. Settled
  by multiple choice: the pixels touched up by hand on **every drawing** (looked at
  enlarged, read as a grid, fixed pixel by pixel: outlines, legs, stray pixels, shapes
  that read as something else); the heads on **a 48-pixel canvas shown at 32**. Then, in
  words: "**use magenta backgrounds.** ... in palette_test, please use the proper color
  for people's skin faces, e.g. the dark colored skin people and cat. **If there is no
  need for 128, if we are able to capture that exact colors missing**": the palette keeps
  its size where it can and gains the exact missing colours (skin tones, dark fur, hair)
  rather than growing to 128 for its own sake. **The full redraw, after the round-2 pilot
  is approved (by multiple choice):** **mode by mode** (Detective, then Cats, then
  Christmas), place by place, with **a review picture per place** (an old/new board like
  home_pilot; the owner answers "ok" or points at drawings to redo; the place goes into
  the game as drafts meanwhile).
- **Pilot round 2's verdict (owner, 2026-12-11, on `output/scratch/more18/home_pilot_r2.png`):**
  "Please update the chair (wrong perspective, loks off), the bathroom sink (no towel on its
  right), rose bush should have bigger roses, easier to understand what species of lower is
  there, the piano chair is almost invisible, let's remove it altogehther. I wonder if it's
  possible to use the shadow in the same shape as the object and to take into consideration
  the lightsources too. The long wooden bench in the hall looked better before". By multiple
  choice: **heads drawn last** (a rise never hides a person); the standing wardrobe and
  bookcase **redrawn turned**; the floors' texture **just right**. To do in round 3 on the
  Home: the chair's view, the basin without a towel, bigger roses, the piano without its
  stool, the long bench back to its old form (one bench as before, in the new style),
  shadows shaped like their objects and lit by the light sources. **The shadow, by
  multiple choice: "Shaped, lit by sources"**: the game makes each shadow from the
  drawing's own outline, flattened and offset away from the nearest light source (lamp,
  window, fireplace), soft and faint; computed, no extra drawings.
- **Pilot round 3's verdict (owner, 2026-12-11, on `output/scratch/more19/home_pilot_r3.png`):**
  "The bee should have a dark stripe in the middle, the rest looks fine. The round 3
  vertical bookcase is hard to understand what it is. Let's think of something else
  instead, maybe a different long object veritcally"; "shadows look fine. The chair looks
  horrible, perhaps we can think of something else? the rain and snow are fine"; by
  multiple choice: the amounts of small life and weather **both OK** (one creature an
  outdoor area, three a board; Christmas snow in about two cases of three, Detective and
  Cats one in five, spells of 6 to 12 s); **heads reflect too** on ice. Then by multiple
  choice: the chair becomes **"A stool instead"** (the kind "chair" gives way to a round
  stool, simple and readable from above; where a place lists both, they merge into the
  stool); the bookcase is **never stood up** ("Never stand it": laid lying along a wall
  only; where a room needs a vertical long object it takes another kind). **Done
  2026-12-11** (docs/process/DoneLog.md): the stool in place of the chair, and the
  bookcase lying only across. Left for the redraw: the bee's dark middle stripe.
- **The phone review of the Detective redraw and the new board (owner, 2026-12-11, in
  words; preview build on 39148a8 with the redrawn art):**
  - Water: "Detective case 26 Easy, seems to blink the water. There is no need to blink
    the water, we should show some kind of calm waves motion."
  - "The boat looks weird and can be improved." "The paddles in the boat look barely
    visible, perhaps we should regenerate the boats without the paddles."
  - "Adam looks like a stereotypical girl, which makes no sense."
  - "The animals look ok. The berry bush has no visible berries. I can't tell what the
    plants bushes are."
  - Floors: "Perhaps we could use a single image for flooring, that spans across the
    relevant tiles. If we put one tile per square it would look kind of weird I guess. We
    should have like this sandy backgorund (as in playground for instance) but a bigger
    picture that can be put behind the objects on the flooring tiles."
  - "I like the weather effects."
  - [x] **Done 2026-12-11 (worktree branch `worktree-agent-a85c6a58ede169c60`,
    APP-UX-039):** a case is "Case 26 · Easy" and, in a book, "App code 482-913" under
    the bar, on a list row and on the Book door's card; no title anywhere (what is left:
    344). Titles: "In the Detective case 'The lost pocket watch in the cafe' please remove these
    titles, and just use the Case number and the difficulty level and the App Code."
  - [x] **Done 2026-12-11 (same branch, APP-UX-039):** "Book code" in a case's menu
    opens the book icon's card, with the app code and "Play a grid from a book", which
    asks "Quit the current case?" and on Yes goes to the page with the box. Book code:
    "When clicking book code from the menu, during a game, we should show the
    same window as when you click the book icon. In that window we should show the App
    code too. We should have a button 'Play a grid from a book' which would ask you if you
    want to quit the current game. If so, then navigate to the page where you input the
    book code."
  - "the chairs on the deck look weird. they should have a horizontal line between the
    back area and the seat area." (the deckchairs)
  - "The counter has too many details. The counter should be generic as we discussed
    earlier in order to be able to place any objects on it. In this case a cashier device,
    or a PoS device for payment."
  - "The farm looks pretty good, except for the blinking water effect. Notice how the
    windows and doors have not been pixleated. We should probably address those too."
  - "Detective Case 70 Easy has linear rooms which look a bit off, perhaps we should have
    a vertical room too, for variety."
  - "Ocean liner looks ok. The vintage train seems ok, perhaps the train area that is
    linear could bob, similar to how a boat bobs, perhaps gentler."
  - "In Case 86 Easy we should have an animation for the waterfall."
  - "In case 108 Easy the cave should have no door and no window. The rest looks good."
  - "The stream should not be adjacent to lake, in general water masses should not be
    adjacent to each other."
  - "Camp looks good, the museum table on Case 132, has illegible plates, perhaps we can
    leave the table empty and generate the plates to be placed on top of the generic
    table."
  - "Please help me clarify implement and test these things so far, before moving on to
    the next topics".
  - **Settled by multiple choice the same day:** the titles go **everywhere** (app list,
    case screen, solved card, books): "Case 26 · Easy", plus the App code where the case
    is in a book; the title words retired. The floors are **painted by code per area**:
    one continuous, non-repeating texture across the area's squares, seeded by the case,
    in the palette. The train: **the whole train cars sway at once**, gently, slower than
    a boat. **Every natural space** (caves, grottos, tents) has no door and no window,
    lit by a candle or a lantern.
  - **Done 2026-12-11** (docs/process/DoneLog.md, "more22"; every pack made again): the
    water apart ("The stream should not be adjacent to lake", GEN-096: the stream on a dry
    line or the pond moved, a redraw otherwise, `waterBesideWater` in the check); every
    natural space with no door and no window, lit by its candle (`naturalRooms`: the
    Cave; GEN-044, GEN-087, GEN-088, GEN-091 amended, `naturalOpening` in the check); a
    vertical room for variety in the houses ("Case 70 Easy has linear rooms", GEN-090
    amended: the spine along a wall, or a room across the house at one end). Pictures in
    `output/scratch/more22/`. The other points of this review are still open.
  - **The art points done 2026-12-11** (docs/Art.md 12.67, docs/process/DoneLog.md; the
    Detective redraw is in `assets/art` as drafts): Adam a man (and Carl without drawn-in
    glasses), the berry bush's berries and the plants told apart, the boats without
    paddles, the deckchair's line, blank counters and tables with the normal ones simpler
    and the tops drawn again (new: cash register, card terminal, plates, bell, screen), the
    door and window on the board's pixel, the waterfall's three frames, the bee's stripe.
    Review sheets `output/scratch/more24/pr_*.png`, for the owner's look. Also done the
    same day and merged: the water's calm waves, the floors painted by code per area, the
    train's sway, the waterfall's motion and the view laying a room's top on a blank table
    (`output/scratch/more23/`); the titles out and the book code's card (APP-UX-039).
    **Left:** `table_tops.dart` to list the new tops (a counter's own tops: the card
    terminal and the cash register; plates in cafes and dining rooms), and the blink frames
    swapped in by the view.
- **The second phone review (owner, 2026-12-11, evening, in words; build f14b534):**
  "please help me specify, clarify, implement and test the following:"
  - Detective Easy 26: "water looks not good, perhaps the wave should move slightly left
    and right, please research better water effects"; "objects (boat) should have a
    reflection in the water"; "bird should not fly backwards"; "snail could appear
    anywhere on the grass outdoors"; "snail could appear on rock / concrete / pavement
    outdoors too after it rains"; "The path tiles look a bit odd"; "the fountain on 4,4
    should have a small animation too"; "the rose bushes look odd, let's call them flower
    bushes, or make the roses more obvious".
  - Detective Easy 70: "the teacup"; "same remark on the water, the wave effects could
    look better"; "the jumping ramp makes no sense because it has no ground underneath,
    perhaps let's draw some pavement on the jumping ramp on the rows 3-5, column5 of the
    swimming pool"; "the objects on the countertop and long desk look too small and
    cannot understand what they are".
  - Detective Case 108: "the floor on the Evergreens looks weird, it can be improved";
    "the candle should have a small animation, and flicker effect on the light e.g. the
    flame should have 2-3 frames that change randomly and look like fire"; "longpressing
    on the doors and windows should explain what they are"; "the doors and windows
    should be explained in the books as objects too".
  - "i cannot find any cafe".
  - Detective 98 Steam Train: "in the meadow, the shadow of the hedge looks off. The
    hedge looks weird, like two hedges combined"; "the chairs in the engine room look
    too dark".
  - Detective 94 Steam Train: "i don't understand what is under the table on R4C5 in the
    restaurant"; "trains should have less bobbing".
  - Case 138 Normal: "The lake contains reeds but these have weird background, I don't
    understand"; "snails should appear also on the grass outdoors"; "the plank brdiges
    are off-center".
  - Detective Case 143 Normal: "the deck chairs i don't understand that they are chairs";
    "the objects on the countertop in the galley are too small"; "the rope looks weird,
    we could improve it".
  - Detective Easy 80 (farm), added the same evening: "the shadow under the apple tree
    looks off. It should start from the tree trunk, it currently has the tree trunk
    offset".
  - Detective Easy 81 (school), the same evening: "the serving countertop seen from behind
    makes little sense, perhaps on the bottom of the room we can find something else to
    put, like a table for the cafeteria" (the serving counter against the Canteen's bottom
    wall, R2C2-3).
  - **How to check (owner, the same evening):** "also the things you'd normally ask me to
    check, please use a subagent to audit how it looks like using an emulator". Before
    asking the owner to look at a case, a subagent installs the build on an Android
    emulator (`emulator -list-avds`: `Medium_Phone_API_36.1`, `shot_phone`), opens each
    case and point, takes screenshots and reports what is right and what is still off;
    the owner gets the audit with its pictures, and only what the audit cannot settle.
  - Found on the renders (`output/scratch/more25/before/`): the Steam Train cases are
    Normal 94 and 98; "under the table" is the plates drawn under the tabletop between
    the legs (a bug of the tops' place); Easy 94 has a Cafe (and Hard, Expert and Very
    hard 26 and 94).
  - **Ruled by multiple choice the same evening:** the rose bush becomes the **flower
    bush** (renamed in every language, big simple blooms, packs remade); the tops "should
    have the same pixel size as the rest of the drawing, not just smaller, but less pixels
    too, it is also drawn too small, and in a weird position at the bottom of the
    countertop. I cannot tell what's on the long desk, whether it's a monitor or not. The
    stool looks too big"; the diving board's foot square paved, the board over the water;
    long-pressing a door or a window opens a card, the books list them beside the objects
    ("Sounds good. but you can see through it if it's open only. We should make a second
    batch of doors that are open, at an angle e.g. 45 degrees."), and then **open and
    closed doors** as a rule: a closed door stops the view like a wall, an open one (drawn
    open at about 45 degrees) lets it through; windows always let it through. Engine,
    solver, wording, glossary, books and every pack.
  - **Done 2026-12-11 (the board's part):** the water (swaying arcs, still streaks, a lit
    shore, soft glints; prototypes in `output/scratch/more26/water_prototypes/`), the floats'
    reflections, the bird's way, the snails on grass and after rain, drawn frames for any
    object (a flame's at random) and a flame's flickering light, the tops at one square on
    their table's measured top face, the diving board's paved foot, the plank bridge centred,
    the gravel path and the forest floor, the train's smaller sway, the shadows from the foot
    (the apple tree) and each arm of an L from its own (the hedge). Waiting: the art agent's
    `candle_f1..f3`, `fountain_f1..f3`, the tops redrawn at their real size, the hedge's corner
    pieces; the owner's look on the phone. docs/features/BoardLife.md 10.
  - **Done 2026-12-11 (the rulings on those pictures):** waves born small that travel one
    way and fade, no glints; the forest floor two steps lighter; paving for path floors in
    built places, gravel in nature; the tops one a square, kept. BoardLife.md 11, pictures
    `output/scratch/more33/`.
  - **Done 2026-12-11** (worktree branch `worktree-agent-a9853c7f2e0383950`,
    docs/process/DoneLog.md; every pack made again): **open and closed doors** (GEN-097: a
    closed door stops the view like its wall, an open one and a window let it through, "in
    front of" every door; the text's `closed` word, the generator about two doors in five
    closed, the glossary's "see" and lesson 11's line in ten languages); **long-pressing a
    door or a window** opens its card (terms `opendoor`, `closeddoor`, `window`), and the
    books list the three beside the objects; the board shows `objects/door_open` for an
    open door once that drawing is there; the **rose bush is the flower bush** everywhere
    (drawings renamed; the area key "Rose Garden" kept); a **counter never against its
    room's bottom wall** (GEN-098, Easy 81). Left: the open door's drawing (art agent);
    until then open and closed doors look the same on the board.
  - **Ruled on the art branch's sheets (`output/scratch/more27/`) the same evening:** the
    open door at 40 degrees: "It looks like shit. Please draw wider, 60 degrees"; the
    flower bush pink and white as drawn; the tops' place on the table right as drawn; the
    berry bush's berries drawn round (they read as flowers); frames for `candle_2` and
    `fountain_2` too; "The rope still looks like shit. Maybe we can draw something else
    instead?", then by multiple choice the **deck hatch** in place of the rope coil on
    both ships (a kind one can be on: "Bea is on the hatch"; renamed in every language,
    packs remade).
  - **Ruled on the art branch's second sheets (`output/scratch/more32/`) the same night:**
    the open door at 60 degrees, swinging as drawn; the deck hatch "metal grey with a
    clearly visible handle"; the berry bush drawn again: smaller and many berries, in
    hanging bunches, with different (pointed, jagged) leaves so its outline differs from
    the flower bush; the candelabra in lighter brass.
  - **Ruled on the board branch's pictures (`output/scratch/more26/`) the same evening:**
    the forest floor lighter (the dark pine disappeared on it); gravel for paths in nature,
    **stone paving in towns** and stations; one table top per square as made; the water:
    "short waves are okay perhaps but make them appear and dissapear. so they go left and
    right. when these reach their rightmost point they should dissappear rather than
    starting to go the other way around left. similar when they go left. they should
    appear gradually small move and then dissappear. Let's see how this looks".
  - **Done 2026-12-11** (rules branch `worktree-agent-aea319d12df4c2804`,
    docs/process/DoneLog.md; every pack made again): **more door clues** (GEN-097 as
    amended: from Expert on, two "see" statements turning on a door, open or closed, go in
    first and are the last judged for dropping; 387 of 1139 Expert and Very hard cases with
    a door keep one, 34%, against 4% before);
    **people behind the counters where staff stand** (GEN-099: `behind` in the case text,
    "She was behind the sales counter." in ten languages, the glossary's "Behind", the
    counter drawn low with the head over it when it lies across); the **deck hatch** in
    place of the rope coil on both ships (drawings renamed, to be drawn by the art agent).
  - **Ruled on the rules branch's questions the same evening:** "More door clues" (the
    generator favours "see" statements whose truth turns on a door, open or closed: only
    82 did, mostly on an open one); lesson 11's new line approved ("A wall stops the
    view, unless it has a window or an open door there."); corner counters stay out of
    GEN-098; the flower bush's names in the other languages kept as drafts (TODO 142).
- **The audit of every drawing (owner, 2026-12-11, evening, in words):** "while this is
  going on, please use a subagent to audit the objects, how they look like, whether they
  have easy recognizable shapes, colors and pixels. The subagent findings can be looped
  together with another subagent that validates manual pixel changes performed by the
  first subagent. Please ensure visual quality, easy recognizable shapes and homogenous
  style across all objects, Some hedges for instance i noticed that they fill only half
  of the square, leaving room (theoretically) for people to be there. This is one kind of
  finding that could come out of the first agent and would need to be fixed by the second
  agent. Please have one more look on the objects and people faces etc.. The artwork at
  the top looks fine for the moment". The loop: an auditor finds and fixes by hand pixel
  work, a second subagent validates each change, back and forth until it passes. Scope:
  the objects, wide pieces, heads, finds, tops and life frames of the board; not the
  screens' top artwork. The drawings the second review's art agent is redrawing are left
  to it. Refined the same evening: contours first; fill not edge to edge; leave out what
  is under work; the fill rule by multiple choice (docs/Art.md 12.70: walls edge to edge,
  rugs and mats most of the square, counters open).
  - **Done (agent, 2026-12-11, first pass of the auditor; awaiting the validator):** 974
    files measured, 623 on silhouette contact sheets; 23 drawings fixed by hand (the
    standing hedge full width, the fence taller, the round rug a circle, the mat taller
    with its fringe, the air mattress lying seen from above, the second vase, the second
    pine's trunk, two cutter's lines, specks, the Christmas star's rim). docs/Art.md 12.68.
    The heads (owner, the same evening): style C and one head template chosen on the
    options sheet (docs/ArtStyle.md 13.1); `people_heads/victim` deleted. A first redraw
    by rule was rejected by the validator; every head, the Christmas cast and the looks
    then drawn again from AI sheets (ChatGPT and Gemini) at 29 x 29 (owner: "I think 29
    pix, but might need to regenerate all of them using chatgpt and gemini"), touched up
    to the template, the skins put back on their own tones (v3); the cats keep their
    80-pixel looks. **Left:** the validator's check of the 22 heads of v3, the owner on the
    phone.
    **Left:** the redraws it lists (edge-on whiteboard and volleyball net, control
    console, clothes rack standing, safe, second washstand, sunbed, park bench, the Vintage
    corner views, the roll cage, the other modes' 80-pixel drawings and old heads); rule
    (c) for counters and desks, the owner's.
  - The owner's refinements the same evening: "It's ok for some shapes like counter tops
    for instance to fill only 80-90% ... to have some place for the person to actually be
    there"; "The image audit could leave out for now the images under work or subject to
    change"; "ensure that the contour of the objects are recognizable". **Ruled by
    multiple choice:** hedges and other wall-like things fill their squares edge to edge;
    the things one can be on, "Depends on object" (rugs and mats most of the square,
    stools and chairs smaller, sofas and beds as now); counters 90% wide (chosen on
    `output/scratch/more30/counter_options.png`); "Counters should have space for people to
    be behind them or in front too if it's a bank counter", then **only some counters**:
    the counters where staff stand (shop, sales, bar, bank teller, reception, café
    counters) become things a person can be at, behind them (drawn lower in the square,
    the head over them); worktops and serving counters stay blocked. A new clue wording
    ("behind the counter") in every language and the packs remade: a rules task after the
    doors' branch is merged. The wording, ruled the same evening: "behind the counter"
    ("Bea is behind the sales counter").
  - The heads, on `output/scratch/more30/people_heads.png` the same evening: "Lena has red
    eye on the left. Victim we don't use any more. Eli looks off, Zak has a goatee but I
    don't quite understand. The eyes look odd for almost all of them. Please give them a
    uniform style of the eyes, and clearly recognizable shapes for nose and mouth areas";
    Eli: "A teenager is fine" (restyled to match). The auditor draws face-style options
    (eyes, nose, mouth) on a few heads for the owner to choose before redrawing all 53;
    `people_heads/victim*.png` deleted (unused: the silent piece shows its find).
    Then: "Please ensure uniform head styles and eye position so they fit the
    glasses/eyewear/hats/scarf as well as think of the people / character heads from other
    storylines like historical, or storyline (christmas) to have some kind of consistent
    style for these with clearly recognizable face shapes": one head template (head
    size, eye line, nose and mouth places, neck) that the overlays (`overlays/glasses_*`,
    `hat_*`, `scarf_*`) fit on every head; the Christmas cast (`christmas_heads`, twelve,
    people and reindeer) and the heads of the historical places to come follow the same
    template where they have a human face; each face shape clearly recognisable.
    **Ruled on `output/scratch/more29/face_styles.png`:** style C (lid, white, an iris
    with its catchlight, brows, an L-shaped nose, lips), "but please check that frosty's
    eyes are off-centered. We might need to regenerate frosty"; the scarves moved two
    rows down, below the mouth; the template for every head: "Looks good, but please check
    every character. Please note that some of the characters shown in face_styles have
    weird ears, e.g. zak, adam". And: "please check the characters yourself, the hat looks
    a bit small for adam's head" (the main session's own look: the hat narrower than the
    hair, sitting low, with no outline; the ears flat blocks at uneven heights; a pink
    pixel under the lips; the eyes on uneven rows; skin in the hairline: all sent to the
    auditor for every head, every hat wider than the widest head).
  - The validator's verdict (`output/scratch/more29/validation.md`): the 23 objects and
    wide pieces pass; 51 of the 52 heads, 7 of the Christmas cast and 22 of the 26 looks
    rejected, mostly for features lost on the 29 px canvas (Anna's afro, Otto's
    moustache, Mia's beads, the collars, the elves' ears). Asked on
    `output/scratch/more29/head_size_48_vs_29.png`, the owner: "I think 29 pix, but might
    need to regenerate all of them using chatgpt and gemini". So heads stay on the board's
    own pixel (29 px), and every head, the Christmas cast's faces and the looks are drawn
    again from AI sheets (ChatGPT and Gemini, the better of the two per head), reduced to
    29 px and touched up by hand to the template and style C, each person keeping their
    identity (hair, beard, collar colour); validated again before merging.
  - [x] **Done 2026-12-11 (the art; worktree branch, docs/Art.md 12.68):** drawn by hand on the
    guide's grid as drafts: the open door (`objects/door_open.png`, the leaf swung about 40
    degrees on the closed door's canvas); the flower bush (`objects/flower_bush.png`, `_2`:
    big pink or white blooms with yellow hearts; `rose_bush*.png` deleted); the 17 tops to the
    new contract (one board square at the game's pixel, the thing at its real size, foot on
    row 24; docs/ArtStyle.md 1.1); the stool smaller; the deckchair (frame, crossbar, sagging
    canvas, legs); the rope coil; the driver seat lighter; the reeds without their water box;
    the L hedge as one hedge; the candle's three flames (`candle_f1`..`f3`, and `candle.png`
    given its flame back) and the fountain's three jets (`fountain_f1`..`f3`). Review sheets
    `output/scratch/more27/`. Left to the code: the view lays the tops by the new contract,
    draws `door_open` for an open door, and the rename to "flower bush".
  - [x] **Done 2026-12-11, night (the owner's rulings on the sheets, docs/Art.md 12.69):** the
    open door redrawn at 60 degrees on a 32 x 32 canvas laid in one square (the view's box for
    it to change from 0.66 to 1); the berry bush's berries round; `candle_2_f1`..`f3` and
    `fountain_2_f1`..`f3`; the deck hatch (`deck_hatch.png`, `_2`) in place of the rope coil.
    Sheets `output/scratch/more32/`. The art test awaits "rope coil" and "rose bush" until the
    renames land.
  - [x] **Done 2026-12-11, night (the rulings on more32, docs/Art.md 12.71):** the open door at
    60 degrees approved; the deck hatch in metal grey with a big bar handle; the berry bush with
    pointed leaves, many small berries and hanging bunches; the candelabra in light brass. Sheets
    `output/scratch/more34/`.
- **The sounds reworked (owner, 2026-12-11, evening, in words):** "also i think the sounds need
  some improvement ... sounds are not realtime. They sound a bit off after the objects appear
  when the grid is started. Please try to sync the beep in the audio with what is seen on the
  screen. Perhaps some trimming needs to happen at the beginning of each audio clip. Also when
  the detective starts, it shounds like a hollow thud. Perhaps we could use something like a
  trumpet. Anyway I'd like to regenerate all sounds with vintage soft beep sounds. We could have
  like a rework of these sounds? I would aim for retro, vintage, low bit, simple, soothing
  beeping sounds, for clicking, taps, character placement, every interaction with the UI should
  have a soft retro beep that is satisfactory, and pleasant". To do: (a) measure the silence at
  the head of every clip in `assets/sounds/` and trim it, so each sound starts on the frame its
  picture appears (the grid's start, the objects landing); (b) the Detective's start a short
  trumpet-like call instead of the hollow thud; (c) every one of the 27 sounds made again as one
  family: retro, low-bit, soft, soothing beeps (taps, clicks, placing a person, every UI
  interaction), docs/Sound.md to say how they are made; heard on the phone by the owner.
  Sent to the Mac as **WP-001** in `TODO2.md` (2026-12-11, night), then taken back the same
  night (owner: "for now, the mac is busy backing up the iphone which ran out of space. We can
  leave only the task to build on ios for now"): the sounds are the PC's again.
  - [x] **Done 2026-12-11, night, on the PC (WP-001):** all 30 clips made again by code as one
    family (`tool/make_sounds.py`, standard library only: stepped triangle and rounded pulse,
    soft envelopes, C major, no noise), one loudness (-15 dBFS RMS over the loudest 50 ms);
    the Detective's door a soft four-note bugle call (a second call, "ta-ta-taa", beside it
    for the owner to choose). Every clip heard within 3 ms; the old ones had almost no head
    silence (`board_land` 0.5 ms), so a board click still late on the phone is in the
    playing, not the file (a question for the owner). docs/Sound.md section 9; old and new
    side by side in `output/scratch/sounds/`. Not heard on the phone yet.
  - [x] **Done 2026-12-12 (owner, on hearing them: keep the four-note Detective call; "Make
    them more soft digital vintage"):** every clip made again softer and more chip-like by
    `tool/make_sounds.py`: triangle and square only, 11 025 Hz 6-bit grain held into the
    22 050 Hz files, stepped envelopes, arpeggio steps for glides, little treble, -18 dBFS RMS
    and peaks under -6, no long bells; `detective_sting_b` dropped. APP-UX-011 and
    docs/Licences.md say the sounds are the project's own since 2026-12-12 (ElevenLabs' terms
    no longer apply). Round 3 in `output/scratch/sounds/new2/`. Not heard on the phone yet.
- **The owner's answers to the open questions, batch 1 (2026-12-11, night, multiple
  choice):** item 8: "corner of the grid" keeps counting the squares round a cut corner, as
  today (closed); item 104: Very hard **stops at 12 x 12** (no 13 to 15; B, C, D not
  applied); item 130: a hint about a wrong placement says only that other statements rule
  the square out, never another person's square; item 133: fix the engine (the liar split
  uses the people placed), the packs unchanged. The split of the work (2026-12-11, night):
  the Mac takes only WP-003 (the iPhone and web builds); art stays on the PC.
- **Batch 2 (2026-12-11, night, multiple choice):** item 125: keep A to K (names from the first
  eleven pairs only; the other heads stay unused; closed); items 135 and 190: **refurnish the
  lessons** to the room and map rules (boards and step texts, `tool/lessons.txt`, every
  language); item 154: lesson 9 shown at Christmas too; art round 3 (`more34`): the berry
  bush fine, "but perhaps we can improve the flowers on the flower bushes".
- **Batch 3 (2026-12-11, night, multiple choice):** behind the counter only for the shop,
  sales, bar, bank teller, reception, coffee bar and corner café counters (the service,
  praline and toy counters back to blocked; packs remade); standing counters drawn with the
  head over them, accepted; the door share of 34% accepted; the flower bush: fewer, bigger
  blooms (4-5 large five-petal flowers) with green leaves showing between them.
  - [x] **Done 2026-12-11, night (the flower bush; art round 4, docs/Art.md 12.72):** five blooms
    of 9 x 9 with leaf sprigs between, pink and white, by hand. Sheet
    `output/scratch/more38/01_flower_bush.png`.
  - Done 2026-12-12 (branch `worktree-agent-aece123847fac2e85`): `behindKinds` is the
    shop, sales, bar and bank teller counters, the reception desk, the coffee bar and the
    corner café counter; the service, praline and toy counters blocked again (GEN-099,
    docs/GameRules.md, docs/History.md); packs remade. The flower bush is the art agents'.
- **Batch 4 (2026-12-11, night, multiple choice):** item 49, the name shortlist: later; item
  142: **an AI cross-review** (ChatGPT and Gemini review every language against each other,
  what both agree on applied) and all ten languages ship; item 242, fifteen more languages:
  after the first release; item 62: apply to Play Pass and Apple Arcade after launch.
  - Done 2026-12-12 (item 142's AI cross-review, branch `worktree-agent-af0c492e15dd3754e`):
    ChatGPT and Gemini each reviewed every language's export independently; what both
    proposed for the same string in the same direction applied (de 12, es 7, fr 7, it 10,
    pl 10, pt-BR 9, pt-PT 9, ro 7, en-US 0), the rest listed per language as disagreed in
    `output/translation/ai/r1212_<lang>_merged.md`, and the rows that would undo an
    owner's ruling held back (`r1212_applied.md`). docs/features/Translation.md, "AI
    cross-review 2026-12-12". Left for a human: the disagreed rows; the native read of
    item 142 itself stays open.
- **Batch 5, the books (2026-12-11, night):** "Let's finalize the app design before moving on
  to the books again" (books in other languages and the rest of the books wait until the
  app's design is final); item 343(a) confirmed: a book code names its slot through every
  regeneration, the books and codes freezing together at the release; item 202: no KDP
  Expanded Distribution; item 270(b): yes, print the App code on each book case's heading
  line (right-aligned, and with the solution) and check it against the code list.
- **Batch 6 (2026-12-11, night, multiple choice):** item 344(a): **retire the case titles**
  at the next remake (the generator, the case format's `title` line, `title_words.dart`,
  every language's titles, GEN-033); (b) and (c): the new English approved ("This case is
  not in a printed book.", "Quit the current case?", "Yes", "No") and `caseLeaveAsk`
  dropped from every language; item 238(d): Detective people may stand in water, as today
  (closed); item 246: the cats' Home stays without a washstand (closed).
  - Done 2026-12-12 (branch `worktree-agent-aece123847fac2e85`): the generator makes no
    title (`titleOf`, `titleWithArea`, `distinctTitles`, `titleTurn`, `titleIndex` gone;
    `lib/data/title_words.dart`, the five `*_titles.dart`, the title tables of en-US, French
    and Portuguese, `NameKind.titleNoun`/`titleAdjective`, `SettingDef.titles` removed);
    `writeCase` writes a `title` line only for a lesson, an old text with one still reads
    and `checkShipped` refuses it (GEN-033 amended, docs/History.md, docs/Levels.md);
    `caseLeaveAsk` dropped from every language. Packs remade without titles.
- **Batch 7, drawings (2026-12-11, night, multiple choice):** redraw now, from AI sheets with
  a validator pass, what the audit found pixel work cannot fix (the whiteboard and the
  volleyball net, the control console, the standing clothes rack, the safe, the second
  washstand, the sunbed, the park bench, the Vintage crate, trunk, suitcase and serving
  trolley, the parcels' roll cage, the larder shelves); the whiteboard and volleyball net
  **face the camera** when standing; item 206: **draw the three mode doors** (a detective's
  study door with a brass knocker, a cat-flap door with paw prints, a snowy door with a
  wreath); item 149: delete the unused stamp, lock and star.
  - [x] **Done 2026-12-11, night (art round 4, docs/Art.md 12.72; drafts until the owner's
    verdict):** the whiteboard and volleyball net standing drawn facing the camera, the park
    bench and the second washstand by hand; the control console, the standing clothes rack, the
    roll cage (one cage), the larder shelves (on the 32 grid), the safe, the sunbed and the
    Vintage crate, trunk, suitcase and serving trolley from ChatGPT sheets, reduced and checked
    by hand; the three doors `ui/door_detective.png`, `door_cats.png`, `door_christmas.png`
    (192 x 128, not wired into the home screen: a screens task); `ui/stamp_red.png` and
    `ui/mark_star.png` deleted (the lock was gone already). Also, from the coordinator's emulator
    audit (`output/scratch/more36/`): every hedge piece's top teal with leaf clumps, told from
    the grass; the corner bench's standing arm (ne, nw) drawn as a bench seen from above. 0.80 USD
    of pictures. Before | after sheets `output/scratch/more38/`.
  - **Art round 4 ruled (owner, 2026-12-12, on `more38`):** kept: the hedges' teal top; rule:
    every standing shelf, rack and board faces the camera. In his words: "1: flower petals need
    to be better defined, 2: no vertical nets please, just use something else instead, 3: all
    buttons should have contours clearly defined, 4: ok clearly better, but the clothes rack has
    some black at the top of the clothes. Please use generic clothes, can be identical t shirts,
    easily recognizable, 5: please use clear contrasting colors, and contours to illustrate the
    shape ... the horizontal benches are seen from below, should be seen from top ... 7: the tea
    pots look weird, the trolley table should have clearly defined details and less details, 8
    please use basic jar lids, and use contour also for cheese ... 9: the monitor should be
    slightly up, the bell on the hotel counter should be a bell not a triangle, in the glass
    display it's ok to have two objects, but defined better with contour, the coffe cups should
    be clearly defined with contour ... Look again at tiny farm, how minimalistic it is".
  - [x] **Done 2026-12-12 (art round 5, docs/Art.md 12.73; drafts):** all by hand, a dark
    contour round every part: the flower bush's petals each outlined (four big blooms, leaves
    between); the console's buttons each in an ink frame; the clothes rack with four identical
    T-shirts on grey hangers; the safe, the sink (`washstand_2`) and the sunbed in dimmer colours
    with contours; the park bench lying seen from the top; the Vintage trolley with a round
    teapot (lid, knob, spout, handle loop) and fewer parts; the larder shelves redone (plain jars
    with plain lids, cheese wedges with contour); the desk's monitor higher; a dome bell with a
    knob; a bowl and a vase in the display case; the train's cups with a handle loop. The
    standing volleyball net is left to the rules' agent (the net laid only across a row, its
    standing drawings deleted there). Also (the coordinator's
    emulator audit): the snail's body in a warm rose so it reads on gravel, its shell's contour
    closed; eight narrow tops for counters that run down the board (owner, by multiple choice:
    "Small items for them"): `tops/narrow_cup`, `_vase`, `_phone`, `_salt_pepper`, `_plant`,
    `_candle`, `_mug`, `_books`, at most 10 pixels wide; **left to the view:** pick from them
    for a narrow counter. No pictures bought. Sheets
    `output/scratch/more41/`.
- **Batch 8 (2026-12-11, night, multiple choice):** item 103, the sixteen waiting places:
  **after the release**; item 341(b): the Stable has no stream (closed); item 221: more train
  objects decided by the Train Station rework; Romanian "behind": "în spatele tejghelei"
  everywhere (statements and card).
  - Done 2026-12-12 (Romanian "behind"): "în spatele" with the genitive in statements,
    "but was not behind it" ("în spatele ei"), the solved line, the hint, the glossary
    term and its card ("În spatele"); `roBehindGenitives` (agent draft, TODO 142).
- **Batch 9, hints (2026-12-11, night, multiple choice):** item 25 ruled on the proposals of
  docs/features/Hints.md (2026-12-10, night), all as proposed: **a label per hint step** with
  a glossary card per technique (ten new cards, every language); **the three pictures of
  why** (the "2 of 2" count on the area's tab, the shared rows' people in their own colour,
  the dead end's chain up to six squares); **a long press on a person's card** shows every
  square they can still be on; item 310: the Grid card's line approved ("No two people share
  a row or a column, and the lost thing has a row and a column of its own.", per mode).
  - Done 2026-12-12 (item 310 only): the Grid card says it per mode ("people"/"the lost
    thing", "cats"/"the hidden thing", "characters"/"the lost thing"; `{thing}` in every
    language, agent drafts). The labels, pictures and long press of item 25 are not done.
  - **Done 2026-12-12** (item 25, worktree branch `worktree-agent-adea37cb0979a73d9`,
    docs/features/Hints.md "Proposed (2026-12-10, night); ruled and built"; APP-GAM-006,
    GEN-052): the technique's label right of "Step n of m" on every step of the solver but
    the person's own statements, a tap opening its new glossary card (ten cards `tech_*`,
    English from Techniques.md, the nine other languages agent drafts); the count "2 of 2"
    on the counted area's tab; a group's people's marks in their own colour; a dead end's
    chain of up to six struck squares with the letter ("…" beyond); a long press on a
    person's card shows their open squares ("**Cora** can still be on these squares.", with
    Close; `openSquares`, the board's first reading, not the solver's full set, which is the
    answer). Pictures in `output/scratch/more42/`. Item 25 moved to DONE.md. Left: the owner
    judges them on a phone, and the copy (proposed).
- **Batch 10 (2026-12-11, night, multiple choice):** item 156: move both decisions into the
  engine, a test each; item 157, asked again on `output/scratch/more37/rules_group.png`:
  **the case rules as their own group** under a "Case rules" heading above the people's
  "Statements" (new headings in every language); item 318 closed (ArtStyle 9 does it); item
  233: the crowded drawings (the long desks, `service_counter_v2`, `display_case_h2`, the
  train's dining tables) redrawn simpler with tonight's redraws.
  - [x] **Done 2026-12-11, night (item 233; art round 4, docs/Art.md 12.72):** by hand: the
    long desks lying with their monitor only, a small service bell on `service_counter_v2`, the
    vase alone in `display_case_h2` with plain drawers, the train's dining tables (today and
    Vintage) with one small cup. Sheet `output/scratch/more38/09_simpler.png`.
  - Done 2026-12-12 (item 156 only): `CaseSession.solvedLine(mode)` gives the solved card's
    line, `showsLooks(c, p, mode)` (lib/engine/story.dart) decides a card's looks; no
    visible change; `test/engine/view_decisions_test.dart`. Item 157 and 233 not done.
  - **Done 2026-12-12** (item 157, same branch; APP-UX-027): "CASE RULES" above the rule
    lines and the statements about everyone, "STATEMENTS" above the cards (`StatementList`,
    `lib/screens/statement_list.dart`; `Wording.rulesHeading`, `statementsHeading`, every
    language, the nine others agent drafts); no heading in a case with nothing to set apart.
    Item 157 moved to DONE.md.
- **Batch 11 (2026-12-11, night, multiple choice):** item 162 confirmed (the pantry shelf
  stays in the kitchens and the Bakery too; closed); item 235: the alike names folded into
  the AI cross-review of the languages (batch 4); item 245(a): **the release key backed up**
  by the owner ("Ok. please mark it done. I've backed them up"; done); item 1: the owner
  plays about 20 cases after tonight's build is on the phone.
  - Done 2026-12-12 (item 235 in the AI cross-review, branch
    `worktree-agent-af0c492e15dd3754e`): renamed where both models found the pair alike and
    chose one name: Spanish cat bed "camita de gato" and sleigh "trineo grande", French cat
    bed "couffin pour chat", Polish bin "śmietnik", swing "huśtawka wisząca", sledge "sanki
    z płozami", feed bin "pojemnik na paszę", Brazilian hedge "sebe" and sleigh "carruagem
    de neve" (Portugal keeps "trenó"), Romanian bin "pubelă" and small bookshelf "etajeră
    mică de cărți". The pairs left in `waitingForTheOwner`
    (test/lang/object_names_test.dart) are those the two did not agree on, with the
    one-thing-in-two-sizes pairs of every language.
- **The emulator audit of build 309ad73 (2026-12-12, night; `output/scratch/more36/`),
  installed on the owner's phone the same night:** no crash, no error; passed: waves,
  reflections, fountain, rain, flower bush, gravel, stool, diving board, forest floor,
  door and window cards, plates on Normal 98, engine chairs, the sway, reeds, plank
  bridges, deckchairs, deck hatch, galley tops, the apple tree's shadow, Easy 81's
  counter, open and closed doors, behind the counter, the heads, the case name and the
  book code card. **To fix:** (1) an open door's plank drawn over a head (Christmas Easy 5
  R3C5); (2) the wrong-piece X hidden behind a counter's front (Normal 10); (3) hedge tops
  the grass's green, so a hedge reads as an outline (art); (4) a top hidden under an area
  label (Normal 94); (5) tops crossing the wall into the room above and wider than their
  counter (Christmas Easy 5, Easy 1, the bar teapot); (6) snails on gravel in dry weather,
  on top of a bush, with see-through bodies; (7) area labels and window frames over heads;
  the L corner bench's tall arm reads as a standing plank (art); (8) the candle's flicker
  subtle; no flying bird seen.
  - **Done (2026-12-12, the board view; docs/features/BoardLife.md 12, pictures
    `output/scratch/more40/`):** (1) and the window of (7): doors and windows drawn before
    every head; (2) the X of a wrong piece drawn last, over everything; (7) a name over a head
    it cannot leave drawn at 45% (the agent's choice: moving it would set it mid-area or beside
    another name); (4) and (5): a top cut at its table's own squares, stepped down out of a
    name's box and under its squares' top, the room's next top taken when one is too wide or
    too tall, else the least hidden drawn smaller on whole device pixels; (6) snails only on
    free squares (beside a plant, never on it), on a hard floor only in a shower and up to
    3 s after; (8) the flame's light 0.84 to 1.10, its frames 80 to 240 ms and always another
    frame; the sparrow flies in and off over 1.2 s from either side, facing its way. **Left:**
    the snail's see-through body is the drawing's (its body in the gravel's taupes, art); (3)
    and the corner bench are art; **to rule (owner):** on a counter lying down the board (Easy
    70) every top is wider than its narrow face and is drawn at about half its pixel: a top
    drawn for narrow faces, or a little overhang allowed?
- **The new sounds (merged 2026-12-12 as 3425200; `output/scratch/sounds/`), ruled by
  multiple choice:** the Detective call `detective_sting` (four notes) kept; if the board's
  clicks still feel late on the phone, the code may ask for each a frame or two early; the
  family overall: "Make them more soft digital vintage" (retuned by the sound agent).
- **Art round 4 (merged 2026-12-12 as c37f0a4; sheets `output/scratch/more38/`), ruled:** the
  hedges' teal top kept; the three mode doors wired into the main page; every standing
  shelf, rack and board faces the camera (the rule); and in the owner's words, to redo:
  "1: flower petals need to be better defined, 2: no vertical nets please, just use something
  else instead, 3: all buttons should have contours clearly defined, 4: ok clearly better, but
  the clothes rack has some black at the top of the clothes. Please use generic clothes, can be
  identical t shirts, easily recognizable, 5: please use clear contrasting colors, and contours
  to illustrate the shape. use contour when not contrasting enough like the safe. the
  green-white dashes are too high in contrast and you cannot tell apart the shape, should be
  dimmer color with contour. same for the sink. use simple shapes easily recognizable and
  contours the horizontal benches are seen from below, should be seen from top. the vertical
  benches i think look almost ok, 7: the tea pots look weird, the trolley table should have
  clearly defined details and less details, 8 please use basic jar lids, and use contour also
  for cheese, i cannot understand what is going on. needs to be re-done; 9: the monitor should
  be slightly up, the bell on the hotel counter should be a bell not a triangle, in the glass
  display it's ok to have two objects, but defined better with contour, the coffe cups should
  be clearly defined with contour especially the holder where you put the finger in. Look again
  at tiny farm, how minimalistic it is and aim for something like that".
  - **Done 2026-12-12 (the mode doors; APP-UX-017):** each mode's door shows its drawing
    (`ui/door_detective`, `door_cats`, `door_christmas`) on its paper where the five heads
    stood, 192 x 128 one to one, centred (`ModeDoor.picture`, `HomeScreen.doorPictures`);
    bar, name, band, card, rule line, tap target and colours unchanged; the Book door keeps
    its row of drawings, so no kit code became unused. Each door is 64 pixels taller; the
    page scrolls at 360x780 too. Pictures before and after in `output/scratch/more43/`.
  - **Done 2026-12-12 (item 2, the nets; GEN-046 as amended):** the volleyball net lies only
    across (`acrossOnly`); the generator offers it only the ways across and a room with no
    row for it takes another of its objects; `checkShipped` refuses a standing one
    (`uprightFence`); `wide/volleyball_net_v1.png`, `_v2.png` and their rows in `sizes.json`
    and `hand_fixed.txt` deleted. Every pack made again: 382 of 3600 cases changed (Detective
    148, Cats 142, Christmas 92); 117 cases hold a net (129 before), all lying across; the
    book cases written again.
- **Rules round 3 merged (2026-12-12, 50928ba with the hint fixes 3eb857e), ruled:** the
  refurnished lessons OK as done (lesson 2 on the farm, the new rooms, the Christmas cast by
  gender); the wrong-placement hint reads "This square does not fit: other statements rule it
  out." (not "doesn't"); the Romanian genitives for "behind" correct.
- **Two computers (owner, 2026-12-11, night, in words):** "I think we could use a protocol to
  combine both computers. You coud provide workpackages in TODO2.md, basically taking from
  todo and putting in todo2, then the remote agent puts from todo2 into done2. They could be
  instructed to only take instructions after performing a git pull at exactly even minutes.
  Therefore if you post tasks in todo2 at odd minutes, i think this could work." Written as
  `README2.md` (the protocol: posting at odd minutes, pulling at even ones, git's push as the
  lock, one branch per package, only TODO2.md and DONE2.md on main from the Mac), `TODO2.md`
  and `DONE2.md`. Left to the owner: setting up the Mac (README2.md, "Setting up the Mac").
  Then: "please review the parallel working concept with both chatgpt and gemini before i
  start to implement it. Please instruct the other agent in README2 how to set up their
  mcps." Both reviewed it (`output/translation/ai/parallel_review_chatgpt.md`, `_gemini.md`):
  drop the clock rule, one writer on main. **Ruled by multiple choice:** GitHub pull
  requests (the coordinator the only writer of main; packages as `work/WP-NNN.md`; the Mac
  claims by a draft PR, asks in PR comments, marks it ready; labels as states); the Mac uses
  the PC's API keys, kept in its local MCP config only. README2.md rewritten with the MCP
  setup (a local-scope `llm-review` with every value given, the Mac's image cap 0 unless a
  package grants a share), `.gitattributes` added, `doctor.sh` executable. The image budget
  raised to 30 USD (owner: "Ok i will increase the budget"; `.mcp.json`'s default cap 30.00,
  read when the server starts).
- **The Train as a Train Station (owner, 2026-12-11, night, in words):** "I don't like how
  "Train" looks. It's kinda shitty. Perhaps we should go for "Train station" in which to have
  trains like vertical sauseges 1 square wide and long with cars separate and with railroad
  tracks design and platforms and station buildings and such. I think it would make the train
  setup less shitty this way. The engine themselves can be represented visually so the player
  undersstands what is actually going on. Please explore this concept". To explore and propose
  (questions to the owner): the concept `output/concepts/train_station_2026-12-11.md` (agent
  draft); nothing built.
  - **Ruled on the mock boards (`output/scratch/more35/`, A to D) the same night:** all
    four layouts, the generator varying between them (A one train down a column; B two
    tracks, one empty; C the train across a row; D cars of 1 x 3 on 9 x 9 grids); **all
    three trains** become stations (the Train, the Snow Train with snowy platforms, the
    Steam Train with a steam engine's nose); the engine's front square its drawn nose (an
    object, nobody on it) and its back square the cab with the driver seat, where a person
    may stand; an empty track is not an area (rails as scenery, nobody stands there). To
    build after the second rules branch is merged: the generator's station layouts, the
    rails floor, the car shells and couplers drawn by the view, the engine noses drawn.
  - **Done 2026-12-12 (agent, the station built; awaiting the owner's look):** GEN-100
    (GEN-092 retired): `StationLayout` for all three trains, `layoutStation` and
    `stationDoors` (`lib/gen/gen_station.dart`) vary between A (down), B (two tracks, one
    empty), C (across) and D (cars of 1 x 3 on grids of 9 and more); an empty track is
    squares the grid lacks (`---`), not an area; the Engine its `train nose` and its
    `driver seat`; new names in every language (agent drafts): 1st Class, 2nd Class,
    Buffet, Baggage Van, Ticket Hall, Waiting Room, Station Cafe, Parcels, Cloakroom,
    Platform 1 to 3, Forecourt; the view (`lib/widgets/station_paint.dart`): rails, car
    shells with windows, couplers, the yellow line, buffer stops, people smaller inside a
    car, no sway; the noses drawn by hand as drafts (docs/Art.md 12.74). 251 station cases
    made again, every other case byte for byte the same. Pictures in
    `output/scratch/more45/`. **Left:** the owner's look; the noses' verdict; native
    readers for the new names (TODO 142).
- **The night of 2026-12-12 (owner, going to sleep):** "Please try not to get stuck i am going
  to sleep. When you think you're done do a short analysis using a subagent to see and check".
  The queue for the night: merge art round 5 and the book code print; then, one at a time on
  the PC: the hint ladder (batch 9), the case rules group (batch 10), the mode doors wired
  into the main page, the volleyball net never standing, the narrow tops picked by the view,
  the AI cross-review of the languages (batch 4, with the alike names of batch 11), then the
  Train Station; gates, push and a phone install after each; at the end a subagent's short
  analysis of the night's work for the owner.
- **The board fixes of the emulator audit (2026-12-12, 299b470), ruled:** standing (narrow)
  counters get their own small tops at full pixel size ("Small items for them"; drawn by the
  art agent, picked by the view); the snail's body recoloured (art).
  - **Done 2026-12-12 (the view's part; DoneLog, "The narrow tops picked by the view"):** a
    table standing down the board whose face no top of its list fits takes a narrow top of
    its kind or room (`narrowKindTops`, `narrowTops`, `defaultNarrowTops` in
    `lib/data/table_tops.dart`), one square at the board's full pixel; a lying table and a
    one-square one keep their own tops. Pictures in `output/scratch/more44/`. For the owner
    to judge: the lists per room, and whether one-square tables (a cafe's plates, drawn a
    little smaller today) should take them too.
- **More small animations (owner, 2026-12-11, in words):** "I think that things like boats,
  canoes, ducks, as well as other floating things could have a small animation like in
  input\farm_example. For the plants outdoors we could use like birds, insects, snails,
  stuff like that small animations". To add to the guide's animation list: a gentle bob
  for every floating thing (boat, canoe, raft or pedal boat, duck, swim ring, air
  mattress, lifeboat), and small life round the outdoor plants (a bird, a butterfly or
  bee, a snail), drawn as few-frame sprites, cosy, obeying the Motion switch.
- **Reflections on ice, weather outdoors (owner, 2026-12-11, in words):** "maybe on the
  ice we can get a reflection of the object placed on top of it? maybe ocasional rain
  effects or snow effects for outdoor areas?" To investigate and propose (questions to the
  owner): a faint mirrored copy of each object below it on an ice floor (code-made, no
  drawings); now and then light rain or snow falling over the areas outdoors only, by
  mode and period (snow at Christmas), obeying the Motion switch. **Ruled by multiple
  choice the same day:** reflections on **ice and water** (a faint flipped copy under
  objects on ice, a wavier one under boats, ducks and floats on water); weather **by mode,
  now and then** (Christmas: gentle snow often; Detective and Cats: a light shower or snow
  now and then, about one case in five, a few seconds at a time); outdoor floors **change
  a little** (rain darkens them slightly with small puddle glints, snow leaves a light
  dusting while it falls); weather is turned off **by the Motion switch**, no new entry.
- **The Vintage places, after they were built (owner, 2026-12-11):** "Maybe i was wrong. We
  shouldn't have cats neither in the Ocean Liner, nor the train, nor the hotel": **no
  Vintage place in Cats mode** (the Cats pack and the Cats book keep their own places; the
  Ocean Liner does not take the Cats book's Ship chapter); the Steam Train's Engine shows
  "a coal heap or a driver's seat" (**OK as built**); their own strip, floors and table
  tops **drawn in the redraw**, in the new style.
- **The drawing order on the board (owner, 2026-12-11, on home_pilot):** "please draw
  objects in order - first floor, then grid lines, then objects from top to bottom, so
  objects below appear on top of objects above". For the pilot's mock board and for the
  game's board (`lib/widgets/case_grid.dart`), with the rising tall objects of the guide.
- **Historical places (owner, 2026-12-11, in words):** "we should have also historical
  places, such as Middle ages (Castle), Pyramid (pharohs, mummies, etc..), Roman empire
  (e.g. Ancient Rome), stuff like that." **Ruled by multiple choice the same day:** one
  period per era (Medieval, Ancient Egypt, Ancient Rome, each its own art folder); the
  first places the Castle, the Pyramid and Ancient Rome, and "Please investigate any other
  fun concepts to explore from history"; Detective and Cats (Christmas stays Storybook);
  started after the name clean-up and the Vintage places, one historical place as a
  pilot first. The concept: `output/concepts/historical_places_2026-12-11.md`
  (subagent). **Ruled by multiple choice:** every head redrawn for every era, with era
  hats, and "we need something else for glasses, in e.g. ancient rome or ancient egypt.
  what should we use? or omit completely things related to glasses", settled by
  multiple choice: **an era look instead of glasses**, named in the sentences (Rome a
  laurel wreath, Egypt a broad collar necklace, the Middle Ages a flower crown); objects
  shared across eras get **a name per era** ("Roman chariot", "Egyptian chariot"); **no
  title words** of their own (as Vintage); **the Castle is the pilot**; two-grid cases
  take **period words** for their grids (Keep / Bailey, Domus / Forum); the waiting Cairo
  Bazaar **stays a modern place** of its own; later eras of other cultures (Japan, China,
  the Maya) get **an agent pass, then a reader from the culture** before release; lost
  things: swap only the misfits per era; the mummy a painted, closed mummy case; the
  Pyramid's chambers without windows, lit by oil lamps (an amendment to GEN-087).
- **No freezing: one set of grids for the books and the app (owner, 2026-12-11):** "We
  should have an homogenous set of grids for both the books and the app,so it's ok to keep
  working on them, no need to freeze anything. I will tell you when the release happens,
  so that we can consider that thing too". This replaces the ruling "Re-freeze them now"
  of the same morning: the book cases are made with the packs, as every other case, until
  the owner announces a release.
- **The lighting on every level (owner, 2026-12-11):** "I think that some existing levels
  were not updated with the new lighting effects. Please refactor all levels." Most
  likely the 360 frozen book cases (GEN-085), whose text predates the windows and the
  shade. **Ruled by multiple choice: "Re-freeze them now"** (the books are drafts, not for
  sale: the book cases made again with today's rules, new book codes, the books rebuilt).
  Overtaken the same day by "no need to freeze anything" (342): the book cases are made
  with every rule on each regeneration; the codes kept per slot rather than drawn new
  (343 (a)); the books themselves not yet rebuilt (343 (b)).
- **The narrowed objects redrawn (owner, 2026-12-11, input/5):** "Objects that have been
  narrowed down look weird. They will have to get regenerated." (The sixteen kinds drawn
  narrower on the night of 2026-12-10, TODO 332, docs/Art.md 12.61.) **Ruled by multiple
  choice: "Redraw, in the new period"**, in one round with the other modern redraws.
- Done 2026-12-11: crop the glow left round six lamp drawings (2026-12-11; the owner asked which): in
  `assets/art/objects/`, `floor_lamp.png`, `floor_lamp_2.png`, `reading_lamp.png`,
  `reading_lamp_2.png`, `candle.png`, `candle_2.png` (on a dark ground:
  `output/scratch/more13/backgrounds_check.png`, `backgrounds_check2.png`). Every other
  AI drawing of the night and the morning is clean.
- The morning sheet of the night of 2026-12-10 (`output/progress/morning_20261211.md`):
  the pictures of the three plans, the AI-drawn drafts, the code alphabet for the lamps,
  Letter for KDP (202), each with a default.
- Item 268: what is still to judge on the phone (one line each).
- Item 269: the copy still to approve, in one sitting.
- Item 245: back up the release key and its passwords.
- Item 142: the native review, Romanian first; the cast names are asked again after it;
  the night's new area names (Landing, Platform, Meadow, Field) are agent drafts.
- Item 55: CI's `flutter analyze` log (the agent cannot read it without a token).
- (Items 264 and 265, German and Italian, were closed on 2026-12-08.)

**Decisions, when there is time:**

- Hints: 130 (what a wrong-placement hint gives away), 133 (a liar case without reasons:
  engine or packs).
- The screen and the lessons: 156 (two decisions the screen makes itself; 157, a group
  for the case-wide rules, done 2026-12-12), 154 (lesson 9 at Christmas), 135 and 190 (the lessons and
  the map rules).
- Content: 104 (larger Very hard grids: go ahead?), 125 (all 44 heads), 103 (when the
  waiting places join), 221 (more train objects), 235 (alike object names), 238 (d)
  (Detective people in the water), 246 (the cats' Home washstand), 162 (the pantry
  shelf).
- Art: 233 (crowded drawings, second tier), 206 (drawn doors), 318 (tall objects),
  248 (white inside drawings, by hand); 229 and 232 were closed on 2026-12-08, 204 by
  the back-on-wall rule of the night of 2026-12-10 (GEN-079).
- The books: 102, 151, 152, 202.
- Later: 49 (the name), 1 (fun on paper), 8 (the cut corner), 59
  (cat names), 42 (what the listing says about the art), 74 (TV), 242 (fifteen more
  languages, on the owner's word only).

## The night check of 2026-12-12 (a subagent's read of 5339613..dc41bfa)

- About 33 old agent worktrees in .claude/worktrees (C: is nearly full): delete with the
  owner's word.
- Owner 2026-12-12 morning: "yes, fix the board problems and delete the old worktrees.
  Please think of ways to make the trains two columns wide, because only one makes it
  hard to distinguish the objects within each car." Board fixes: the list above. Trains
  two squares wide: options with mockups first, then the owner picks.
  - Owner: in a 2-wide car, two of a kind may face each other across the aisle (never
    two in a row along one side). The choice of option A-D (output/scratch/more48) is
    pending: sent as pictures to the phone.
  - Owner, 2026-12-12: "Let's go with A and bob the cars slightly up and down, less
    intense as the boat/duck water bobbing." Every car 2 wide (engine 2x2, cars 2x3, an
    aisle down the middle) on every grid; the cars bob gently, softer than the boats.
  - **Done 2026-12-12 (agent; DoneLog, "The trains two squares wide"; awaiting the owner's
    look):** every car two squares wide (engine 2 x 2 with its nose across both lanes, cars
    2 x 3, a short 2 x 2 where the track has only that), a runner down the aisle, two of a kind
    face to face across it only, half a car's squares bare at least; an empty track one square
    deep; a grid of four has no building, so its engine has a car; the cars bob a device pixel,
    slower than the boats, each a little out of step (GEN-100 amended, 251 station cases made
    again). The noses redrawn two wide, drafts (docs/Art.md 12.76). Pictures in
    `output/scratch/more49/`. **Left:** the owner's look; the noses' verdict.
- **The owner, the morning of 2026-12-12:** "fix the board problems" (the four items above
  but the worktrees; also the Baggage Van's roll cage, cluttered under the crosses).
  - **Done 2026-12-12 (agent; DoneLog, "The station boards fixed"; awaiting the owner's
    look):** a tall thing rises no more past the top edge, over the rails, over an object or
    into a car: drawn smaller there (the view, docs/ArtStyle.md 9); the train as at a
    terminus, its last car at the buffer stops by the building and the engine at the far
    end facing out (GEN-100 amended, 251 station cases made again, every other case the
    same); the Engine's name off the nose; rails and sleepers under the cars; the train seat
    from the side and the roll cage without its mesh, drafts by hand (docs/Art.md 12.75); the
    stale docs into docs/History.md; this file's duplicate block removed and the audit
    item's lost lines restored; tests for gen_render.dart. Pictures in
    `output/scratch/more47/`. **Left:** the owner's look; the noses', the seat's and the
    cage's verdict; the old worktrees, on the owner's word.
- Owner 2026-12-12: the grid's art is hard to read at its low resolution ("the AI generated
  images are not that descriptive as in the tiny farm ones"); asked whether to raise the
  resolution and upscale. Proposed a pilot, the owner: "yes, start the pilot". The 10
  hardest-to-read objects three ways: (a) today's 32, (b) redrawn at 32 with a bold
  silhouette and the telling part exaggerated, (c) at 48; shown at true phone size with a
  blind "what is it?" score from ChatGPT and Gemini; the owner picks by multiple choice.
  Images at most about 3 USD.
- Owner 2026-12-12, on the art pilot (output/scratch/more50: A 0/3, B 6/8, C 4/9 blind):
  "Let's try using this pixelart MCP variants (2 variants) and create a proof of concept.
  Please take inspiration from the look and feel and style of tiny farm, but adapt it to
  our current situation." With a prompt: install `simplepixelart-mcp` (npx) and
  `light-vp/pixelart-mcp` (uv), audit 2-3 existing pictures, and in `poc_pixelart/`
  (ignored by git; no original asset overwritten): Test A palette extraction, conversion
  at 32 and 64 with our palette and a retro one, 8x previews; Test B a new 32x32 prop
  drawn in our palette, lint/cleanup on it and on one existing sprite, a 4-6 frame idle
  animation (sheet + gif); a summary table of inputs, outputs and the tools' quirks.
- Owner 2026-12-12, on the pixel-art MCP proof of concept (poc_pixelart/overview.png):
  "yes, redraw the 10 objects with pixelart." The pilot's ten (crate, ball basket, anchor
  winch, mat, plank bridge, raft, trough, lane rope, bank teller counter, service counter)
  drawn through the pixelart MCP at 32 a square by the pilot's rules; a sheet for the owner,
  blind-tested; drafts, not into assets/ until the owner says.
- Owner 2026-12-12, on the redraw of the ten (poc_pixelart/redraw10): the pixelart MCP
  look is chosen, and "Every detective object. Please provide a html report in output/...
  somewhere, that shows before, after and a tick "OK" and a comment area. There should be a
  button at the bottom that generates a prompt with the review." Fixes to the ten: no paddle
  on the raft; nothing under the trough and no vertical metal legs on it; the lane rope's
  floats rounder; the glass display (bank teller) counter with no other objects; the
  checkout (service) counter with nothing on it but the cash register.
  - Owner, same day: "The paddle boat and the wooden raft can both be kept. Just they need
    some redrawing." (Today's raft drawing is a paddle boat; the pilot drew a log raft.)
  - Done 2026-12-12 (drafts, awaiting the owner's review): all 116 Detective kinds plus
    the paddle boat drawn through the pixelart MCP in poc_pixelart/redraw_all/ (git-ignored),
    first orientation only, at today's canvas sizes; blind-tested (blind_A..E.json); the
    review page output/review/art_redraw/index.html and the one-file
    review_detective_objects.html, made by poc_pixelart/make_review.py. Open: the chair is
    drawn as a stool (today's file); the shop counter reads only as "counter"; the other
    orientations after approval; nothing in assets/ yet.
- Owner 2026-12-12: "for your toughest challenges, let's try pixel lab, the free variant,
  give me a list of 2-3 object prompt files, that i can use to test pixellab". Prompt
  files in output/pixellab/ (anchor winch, trough, checkout counter); the owner runs them.
- Owner 2026-12-12: "These designs are terrible, I don't like neither chatgpt, nor gemini nor
  manually edited designs ... I would try to use pixellabs. Please try to integrate with it,
  and regenerate the whole graphics all over again. Tell me what i need to do, and estimate a
  cost, how much should i budget this. The anchors generated with pixellabs seemed to be okay
  from the start. It generated 10 images in a batch. Please try to refine the prompts and
  design text for each artwork, and please initialize an mcp with pixellabs. Ask me any
  clarifications. Please ramp up on pixellabs." (The pixelart-MCP redraw of the morning,
  poc_pixelart/redraw_all, is set aside.)
  - Owner's answers: scope "Everything incl. heads"; plan: the free 40 generations first, on
    the hardest objects; size: try 32 and 64 on 5 objects; style anchor: the owner's
    PixelLab anchor (input/anchor). The PixelLab MCP server is registered in local scope
    (the key outside git); the test plan is poc_pixelart/pixellab/test5.md.
  - Test run 2026-12-12 (20 of the 30 free generations left; 10 remain): one
    create_1_direction_object call at 64 px with 16 item_descriptions gave 16 different,
    readable objects (troughs, checkout, bakery, sweet and bank counters, pallets, winch,
    crate) for 10 generations; create_image_pro_from_style with the owner's anchor at 128 gave
    4 checkout counters at 64 a square for 10. Pictures: poc_pixelart/pixellab/r32_on_board.png,
    counter_32_vs_64.png. Open for the owner: PixelLab draws a corner 3/4 view (ours is
    face-on), and its objects stand about two squares deep.
- Owner 2026-12-12, after the PixelLab test: "go with the 64px and apply the same angle to the
  whole board, so rather than showing the board face on, we show the board at an angle, to give
  a bit more depth perception. I like very much how these are drawn by pixellabs. I would go
  for pixellabs subscription. How much do you think it would cost us? Please draft exactly the
  specifications for the whole artwork, how should it look like and everything in order to
  obtain a consistent style." Size: 64 a square. Taller objects allowed (up to about a square
  above their own). To do: the cost estimate; the art specification (draft doc); a mockup of
  the board at PixelLab's angle (isometric) for the owner before any view code changes.
- Owner 2026-12-12: "let's do a pilot map using isometric perspective, something medium
  level, with enough details to draw a conclusion. The walls should be drafted somehow a bit
  tall and transparent. Since perspective is at an angle perhaps we need only to display rows
  and columns on a single side rather than both. Please compare the 32 pixel cost with 64pixel
  cost in terms of time and also money."
  - Mockups of the board at an angle: output/scratch/more51 (A isometric, B lit, C tilted).
    Owner's ruling: "Let's use the Front-On (3/4 Top-Down Orthographic) I think this would
    work best for the game. Just use it consistently." (64 a square and taller objects stand;
    the numbers once per row and once per column.) The pilot map: case normal-001 (Home 6x6).
  - Owner on the front-on test sheet (poc_pixelart/pixellab/front_sheet.png): "It's beautiful
    like this!! ... the front sheet looks awesome." And for the next generation: the round rug
    in blue and green, not red and cream rings ("it looks like a target").
  - Owner: "please use the front_sheet as a style example, it's absolutely wonderful." It is
    now the first style reference (docs/ArtSpecPixelLab.md 5). The owner takes Tier 3.
  - Pilot map drawn (output/scratch/more52/pilot_front.png, _lit.png; normal-001, front-on,
    64 a square, the test's PixelLab objects, today's floors and heads doubled, see-through
    walls). The full run must ask for: a standing drawing of every long object (64 x up to
    192); wall pieces front-on (see-through face, top edge, lip, corner, door open at 45
    degrees, window); seamless 64 floors; doors on a top wall shown in front of it.
  - Owner: "ok subscribed to tier 3, start the keystones" (balance 10,000, renews
    2027-01-12). Keystones started: two glass counters, the anchor winch, the car lying and
    standing, 16 heads (60 generations).
  - Owner on the keystones (poc_pixelart/pixellab/keystones/): "Please keep all, all are
    beautiful, the duplicates can be kept as separate variants." The bank counters' glass
    see-through (drafts bank_N_clear.png made; the owner may touch them up); "make sure that
    the objects are not too tall, if most objects turn out to be too tall perhaps we can
    enlarge a bit the squares themselves" (measured: none rises more than half a square).
    Heads: "Yes, as they are" (the style for the whole cast).
- Owner 2026-12-12: "go ahead with the full run, looking good". The whole game's art through
  PixelLab to docs/ArtSpecPixelLab.md: first the prompt file for every drawing (all modes,
  lying and standing, variants, walls, floors, heads, looks, finds, tops), then the run place
  by place into a tracked drafts folder, each place on the review page; nothing into assets/
  before the owner's OK.
- Owner 2026-12-12: the sound effects come a fraction of a second after what is seen; in
  amethyst "the solution I think was to keep an audio thread live at all time, and to simply
  notify that thread that a sound was to be played ... check how the audio effects are
  handled / documented in github/amethyst". Found (amethyst docs/features/AudioDesign.md,
  "Tech stack" and "Output routes and audio focus"): flutter_soloud, one native mixer on its
  own audio thread, every effect decoded into memory at start (LoadMode.memory), the output
  device kept running while the game is on screen (idle timeout off), fire-and-forget plays.
  Ruby today: audioplayers, a MediaPlayer per voice (SoundPool only for board_land and
  door_land). Proposal to the owner: move ruby to the same design.
  - Owner: "yes, switch the sounds to flutter_soloud now". In progress (a worktree agent).
- Owner 2026-12-12, on the PixelLab run: "please check corner_cafe_counter_ne_v1,
  corner_sofa_se_v1, corner_cafe_counter_se_v1, please identify the objects that have
  animations associated, e.g. chocolate fountain, fountain, waterfall, etc... and make
  animations for those".
  - Found: the cafe corner counters crowded with props, ne_v1 running into its empty
    quarter, the corner sofa drawn in a diagonal view. Animated kinds: fireplace, campfire,
    candle, lantern, stove, bread oven (flames), fountain, chocolate fountain, waterfall
    (water), the duck (dip), the board-life creatures. A subagent makes the animations
    (animate_image_pixminimax, 4-8 frames) and redraws every faulty corner from an L-shaped
    front-on guide (create_image_pixflux, init image).
  - Run done 2026-12-12: 186 calls, no failures, 958 drafts plus the keystones and 40 mirrors
    in sprites/pixellab/raw/ (1,930 of 10,000 generations used). Review page:
    output/review/pixellab/index.html and the one-file review_pixellab.html (made by
    tool/pixellab/make_review.py). Known faults for the redraw round: standing versions drawn
    upright (barrier, cat tunnel, fallen tree), some too small (bus, coffee bar), props on the
    bar counter and corner desks/cafe counters, the corner sofa in a diagonal view.
  - Owner on the corners and the props (2026-12-12): the originals look good; only
    corner_cafe_counter_ne, _se and corner_sofa_se were off: "redraw only those ... from the
    originals". On the 17 surface kinds that the game lays tops on (lib/data/table_tops.dart):
    "Do blank tops AND keep the baked in props": both kept as variants.
  - Done 2026-12-12 (worktree agent): `flutter_soloud` 5.1.1 in place of `audioplayers`
    (removed). `SoundEngine` in `lib/services/sounds.dart`: one mixer started at the app's
    start, all 27 effects decoded into memory at start (bundle bytes + `loadMem`), each play
    a new voice, the output kept running on screen and let go when hidden (`Sounds.hide` /
    `show` in `lib/main.dart`). Android: low latency, 48 kHz, 1024 frames; iOS: 48 kHz, 4096
    frames, low latency off, "ambient" set in `AppDelegate.swift`. The cap of three, the
    jingle always, one click per object, the 150 ms drop and the buzzes unchanged.
    docs/Sound.md 7 and 8, APP-UX-011, APP-UX-030, Licences.md, History.md. To hear on the
    phone (TODO 138): the clicks in step with the objects, no crackle, music of another app
    going on.
- Owner 2026-12-12, on the waterfall animation: "Make the waterfall fit on one square, but add also its surrounding rocks visible fully. Make a wider waterfall too if possible". Art: a one-square waterfall with its rocks whole, and a two-square one lying across, both animated (a subagent). The two-square one needs a data change (waterfall with a second shape, across only, like the volleyball net, GEN-046) and remakes the cases that hold a waterfall: after the art, checked against the frozen book cases first.
- Owner 2026-12-12: "show me the waterfall options when ready. Also please do the backgrounds and tilework, wave effects, and the snail animations with pixellabs too"; backgrounds = place banners at the top, screen backgrounds (paper, panels, doors, mode tops) and area surroundings (new: the scene outside the board's edge), all three chosen. Waterfall options shown (sprites/pixellab/preview/waterfall_options.png: one-square v3/v4 with whole rocks, two-square lying v1/v2, all animated). Two subagents: tilework (seamless 64 floors with variants), water waves, the snail's crawl; and the backgrounds.
- Owner on the waterfall: keep new v3, v4 (one square) and new lying v1, v2 (two squares); old v1 (the cliff at the side) only where the waterfall's square touches an area's separator line or wall. So the waterfall gets a second, two-square shape lying across.
- Owner: the two-square waterfall: let the books change (the two book cases holding a waterfall, book-cat-03-23 and book-detective-11-106, are remade with the others).
  - Done 2026-12-12 (worktree agent): the waterfall `also: Shape.two` in the Forest's Lake and the Park's Pond, in `acrossOnly` (GEN-046 amended; `KindSpec.stretches`, `_lies[Shape.one]`); until its two-square drawings land the grid lays the one-square drawing over both squares (`Art.long`, `awaitedLong` in art_test). The owner's rule for the old v1 in docs/ArtSpecPixelLab.md 4 and docs/features/BoardLife.md. Packs and book case lists made again (docs/process/DoneLog.md).
- Owner 2026-12-12 (a standing rule): "the books must match the app. When the app is released, the books get released afterwards, and should reference the compatible app version at the time of their release." To write into docs/features/Books.md (with the date) and to check in make_book (each book names the app version it matches).
- Owner 2026-12-12, on preview/blank_tops.png: the serving counter standing "might need its own
  set of objects, so i don't think we should add objects to that"; the sales counter standing
  blanks (2nd, 3rd) look weird and the sales counter standing "looks at an angle"; the long
  desk standing blanks look trapezoid; reception_desk_lying_vintage blanks trapezoid and
  crooked; the work table standing blank trapezoid "but acceptable". Asked: can people stand
  behind counters (yes, GEN-099: seven staff counters in Detective and Christmas).
  - Owner's answers: the serving counter standing: no game tops on it. Redraw the sales counter
    standing (all variants, at an angle), the long desk standing blanks and the reception desk
    lying vintage blanks (trapezoid). On standing staff counters: "please show me some examples
    for these options" (mockups).
  - Owner, on the mockup sprites/pixellab/preview/counter_behind_options.png: "Across only, like
    A": the staff counters (shop, sales, bar, bank teller, reception desk, coffee bar) only ever
    lie across a row, so whoever stands behind shows over the top; their standing drawings are
    dropped; cases with one standing are made again. (The corner cafe counter keeps its L.)
- Owner 2026-12-12: "let's think of ways to draw borders without using the black lines. E.g.
  for buildings we can use brick, for cabin we can use wood, at the intersection between woods
  and lake we can have a shoreline border, we could create a table of connections between area
  types or room types, and ensure at each combination we have compatible type of wall." With
  references (inspiration only, not to ship): the vectoraith farming-sim tilesets in
  Downloads (terrain winter / A5 spring / A5 winter for nature transitions; details winter /
  spring for fences). "Please ask me any clarifications".
  - Owner's answers: inner walls in the building's own material, or something specific in trains
    and boats; the board's outer edge: each area's own edge; on soft natural edges: "Show me
    first" (mockup with natural only / a thin seam / a row of pebbles).
  - Owner on the border mockups (output/scratch/more53): soft edges "a Natural only"; walls
    "Like B. I like it": open doors only as openings in the wall, only closed doors drawn (closed,
    in the wall); walls a little taller (good); walls drawn on top of the objects behind them
    (e.g. over the red armchair in B's living room); behind the see-through wall between the
    living room and the kitchen, the kitchen's own floor shows; no big square floor tiles (they
    confuse the player with the grid): square tiles small; grid lines still shown when switched
    on in the menu ("How would the grid lines look?"); windows drawn differently, more fitting;
    no walls, fences or hedges on the board's outer edge (in A the hedge only separates the pines
    from the garden and beach; no west/south garden wall, no east beach, no east/south lake
    edge): this replaces "each area's own edge". Further clarifications invited.
  - Owner's answers on the round-2 border options (output/scratch/more54): grid lines on the
    floor only, "perhaps a thin light line between two thin dark lines"; windows "b Opening
    with a sill" (sunlight on the floor inside); two areas on the same ground: "b Slightly
    different shade"; a one-square-tall room: "keep as is, draw object over the wall. The wall
    is behind the object" (refines R3: a wall above an object is behind it; the object is
    drawn over that wall).
  - Owner: a wall at the top of a room (behind its objects) is covered by the objects; only
    the low lip at a room's bottom, in front of them, covers objects.
- Owner 2026-12-12: "We should deal with the books after the app is stable. Please mark this a
  todo." The books (their cases, the copyright line "The cases match version {version} of the
  app." proposed on branch worktree-agent-afd63e5ca703d806d) wait until the app is stable.
- Owner 2026-12-12, review of review_pixellab.html: not OK: two-seat_sofa_lying v1;
  long_sofa_lying v1, v2; long_sofa_standing v2; long_rug_lying v1; long_rug_standing v2;
  kitchen_worktop_lying blank v2; kitchen_worktop_standing v1; volleyball_net_lying v2;
  bus_standing v2; bush v2; pastry_case_lying, pastry_case_standing; plank_bridge_h,
  footbridge_lying, footbridge_standing: no land drawn underneath, they stand on the land they
  are placed on and span the river with their ends on the banks at the edges (as
  plank_bridge_snow_h); dune: should have cacti; sales_counter_standing: "behind the counter
  means on the right?" (moot: staff counters lie across only). The review page to become one
  line per image set, a "not OK" tick per version (separate columns), only problems marked.
  - Done 2026-12-12: the rule in docs/features/Books.md ("The books match the app") and docs/process/Releases.md ("Books after the app"); the copyright page prints "The cases match version {version} of the app." (`BookLine.appVersion`, PROPOSED COPY, nine agent drafts) with pubspec.yaml's version (`app_version` in tool/make_book.py).
- Release workflow, books after the app (owner's rule of 2026-12-12): make each release's books from its tagged commit after the bundle, so their cases and printed version are the release's; to be a step of tool/make_books.py or a release script (it reads pubspec.yaml's version today, whatever the tree).
- Owner 2026-12-12, on a mockup: the straight staff counters (shop, sales, bar, bank teller counters, reception desk, coffee bar) lie only across, never standing; the corner café counter keeps its L. Reason: the head of whoever stands behind shows over the top only across.
  - Done 2026-12-12 (worktree agent): the six in `acrossOnly`; GEN-046 and GEN-099 amended, docs/Settings.md, docs/ArtSpecPixelLab.md 4 (no standing drawings needed); packs made again with the waterfall's change.
- Owner 2026-12-12, second review of review_pixellab.html (76 sets not OK; the full prompt is
  kept in sprites/pixellab/review_2.txt). Rules: no drawing may contain another clue kind as a
  part of it (no crates, stools, cats inside other objects); no light sources (candles, lamps) on
  objects but the agreed light kinds; wrong alpha/transparency in many drawings ("probably a
  problem with the cutter") to fix; some objects drawn at an angle where they must be straight;
  open doors: clarify (they were to be plain gaps, but ajar doors were drawn); re-introduce
  "chair" as an object whose drawing depends on the room; seesaws (and the ski lift) perhaps
  animated, people on a seesaw bobbing with it; fountains, campfire, chocolate fountain
  animated; the lantern top and narrow candle top with light and a small animation; the narrow
  salt-and-pepper top is now coffees, with a small animation (steam); the water waves should be
  waves, not droplets; scarves drawn as overlays ready to lay on a head, not on a neck.
  - Owner's answers: open doors are a plain gap (the ajar door drawings dropped); one "chair",
    drawn per room (statements say "chair"; the board draws a kitchen, office, dining, garden,
    cafe... chair by the room; the stool stays its own kind); the seesaw tilts only when someone
    stands on it, the person rising and falling with its end; scarves (and looks) drawn alone on
    the head chart; and "try to identify the recurrent issues reported ... add them in the
    docs/ prompts as instructions in order to prevent reoccurring".
  - The chair (owner, 2026-12-12): "Add the chair to a todo list for now. Leave it for next
    release, not bravo." After bravo: bring back a "chair" kind drawn per room (kitchen, dining,
    office, school, cafe, garden chair) as the partner of tables and desks (a data change; cases
    remade; the stool stays its own kind).
- Owner 2026-12-12: every generated image gets a .md beside it describing in detail what it
  contains, to keep the set consistent ("i found the salt and pepper title on a completely
  different object. Also the raft and the pedal boat issue. These are different things."); while
  describing, check no image contains another of our objects; more subagents allowed. Show only
  the fixes of the second review when ready.
  - The pedal boat (owner): its own kind, after bravo, with the chair. Its drawings are filed as
    pedal_boat, not raft; the raft is only the log raft.
- Owner 2026-12-12: "the Steam Train and Grand Hotel do NOT belong in Cats" (answers the open
  question of DONE.md section 18): the Cats copies of the two leave the Cats pack (a data
  change; Cats cases remade; the books wait). And each image's description .md carries metadata:
  compatible places, periods, issues, the objects it contains, animated or not, light or not,
  casts a shadow or not, and the like.
  - Second-review looks/tops/animations done (sprites/pixellab/preview/review2_looks_anims.png):
    scarves alone on the head chart; chess set replaced (cards, a board game box); lantern and
    candle tops flicker; the salt-and-pepper top drawn as coffees with steam; water waves v2;
    seesaw tilt frames (anim/seesaw_ends.json); the ski lift sways (no cable in the drawing).
    Found: none of the 38 hats and glasses fits the head chart (they fill the canvas): all to
    refit like the scarves. For the code later: top_lantern and top_narrow_candle into the light
    kinds; rename top_narrow_salt_pepper to top_narrow_coffees; lift a person on a seesaw end.
  - Owner: "please refit the hats and glasses now too, make sure they fit properly on the
    characters, then show me how they look".
- Owner 2026-12-12, on the historical places: "I think we have enough budget to tackle the
  remaining planned historical places ... Maybe we could have a separate category, History or
  similar, like a separate door ... loop me clarifications until we got everything figured
  out". Ruled by multiple choice: **a fourth door, History** (its own mode, case list, level
  tabs and pack, like the other three; replaces the 2026-12-11 ruling that mixed historical
  places into Detective and Cats); its story **a lost artefact** found by the one person alone
  in an area with it; places: the Castle, the Pyramid, Ancient Rome and the low-risk extras
  (Pirate Cove, Ancient Greece, Victorian Street, Stone Age, Viking farm, Monastery), "Please
  find other low risk locations. Should have as many as cats, detective and christmas";
  **ships after bravo**. Clarifications continue.
  - Owner's answers, round 2: 12 places, the Vintage ones not added on top; **a new cast per era**
    (new characters with era names); **each era its own lost artefacts**; **people only** (no
    cat or Christmas versions). Then: "we should have the same amount of places in every door":
    **all 12**: the three Vintage places (Steam Train, Ocean Liner, Grand Hotel) move from
    Detective to History, whose twelve are the Castle, the Pyramid, Ancient Rome, Pirate Cove,
    Ancient Greece, Victorian Street, Stone Age Village, Viking Farm, Monastery, the Steam
    Train, the Ocean Liner and the Grand Hotel. Detective keeps its 12 places of today.
  - Round 3: the Vintage places leave Detective **now, before bravo** (Detective back to its 12
    of today; they wait for History); **12 characters per era with era names** (12 eras x 12 =
    144 heads; names the same in every language); the History door in **old map / parchment
    and bronze**; History gets **six levels of 200 cases**, **its own lessons** and **a printed
    book** (later, with the others).
  - Round 4: **a cast per place** (12 places x 12 characters = 144 heads); **three artefacts per
    era**; before building, "please analyze rooms, areas and layout concepts for each" place;
    content: gentle mummies (a closed, painted mummy case), no dinosaurs with people, no dark
    places (no dungeons, prisons, slavery; the Pyramid lit by oil lamps), "We can show weapons
    but not violence".
  - Hats and glasses refitted (sprites/pixellab/preview/looks_on_heads_people.png, _cats.png,
    looks_before_after.png): each alone on the head chart, checked over four heads or more.
  - Owner on looks_on_heads_people_1.png: "hats that are incorrectly placed and incorrectly cut.
    We should deal at least with the incorrect cutting aspect of it." Cause: the cut from a
    drawing on a head leaves ragged edges, loses the outline and parts (the cap's lower half, a
    band line across the face); the cat hats came out tiny and float. Fix: each look drawn ALONE
    by PixelLab at the size it is worn (about 48 px for people's hats and glasses), with its own
    outline, then placed on the head chart.
  - Owner: the glasses need a two-tone frame and lenses with a glass-like shade (a pale tint and a glint), to stand out on the face.
  - History questions, round 5 (docs/drafts/History.md section 14): Q1 grid names as proposed;
    Q3 no windows in the Pyramid's chambers, the Stone Age hut and the Viking longhouse; Q2 (one
    grid mixing both grids' areas): "If the pirate ship is a place, then Jungle has no place to be
    there. Desert could be logically further away from the chambers" (areas that cannot be
    neighbours never touch; to settle); Q5 and the rest: "Please investigate historically
    accurate details in the designs and concepts, then ask again the questions. Try to base
    solely on reputable sources, and research papers for each area and time."
  - Looks redrawn alone (third round): clean outlines, glasses with two-tone frames and tinted
    lenses with a glint; sheets sprites/pixellab/preview/looks_on_heads_people_1/_2, _cats_1/_2.
  - Owner: the cat hats are far too small: "Please make these larger, even if it looks a bit off."
  - Owner: "same goes for people too": the people's hats larger as well.
- Owner 2026-12-12: "please make small animation for the clothes on the wire. Please
  investigate what other small animations we could add for each specific location, or era ...
  these visual effects add a lot of flavour ... small animals going around, such as the bird,
  bee and the snail. Maybe a cockroach in the kitchens, a snake in the jungle, a scarab in the
  pyramid, a rat in the granary ... Every place should have its own small critters, if possible
  / preferably."
  - Owner: the wrapping table keeps its presents, "but redraw to illustrate the wrapping
    process"; the cargo pallet carries sacks and barrels (not crates).
- Critters (docs/drafts/Critters.md), owner's answers: the kitchen cockroach as a cartoon
  beetle; critters now and then (one every 20-40 s, gone in a few seconds); a placed piece makes
  a critter scurry away (no game effect); critters 1.5 x life size.
  - More answers: a tapped critter reacts a little (a hop or flap, a tiny sound; the switches
    respected); the spider and the snake both OK; where a critter clashes with an artefact
    (scarab, owl) the artefact changes; **everything at once** (all critters and scene
    animations). The rest as the draft recommends (no mouse, rat, fish or cat critters in Cats;
    critters hide in the rain).
- Owner 2026-12-12: "when there are more than one type of countertop, we should specify e.g. bar
  countertop, kitchen countertop." Every counter already has its qualifier; two weak spots
  ruled (Set A): corner counter -> kitchen corner counter; sales counter -> till counter;
  service counter -> service desk; serving counter -> canteen counter; shop counter stays. In
  every language (agent drafts), the art and prompts renamed with them.
  - **Done 2026-12-12 (the Cats half, widened by the owner the same day: all three Vintage
    places out of every pack before bravo, to return in the History mode after it):** the
    Cats half was already in force since the amendment of 2026-12-11 (commit 75908b1);
    now `settings` is the twelve places of today and the Detective book has the Train, Ship
    and Hotel chapters back (`bookSettings`); the copies stay in `allSettings`,
    `lib/data/vintage.dart` and `assets/art/vintage/`, in no pack. Detective packs made again
    (850 of 1200 cases: tutorial 147, easy 126, normal 132, hard 141, expert 152, huge 152;
    30 Detective book cases among them, chapters 7, 8 and 10); Cats and Christmas unchanged.
    The books wait. GEN-095 amended, docs/Settings.md, docs/features/Books.md, DONE.md
    section 18, DoneLog, History. The image metadata stays open.
- Owner 2026-12-12: "He was in the Platform 2" is wrong: ruled "at Platform 2" (no 'the', 'at'), Platform 1-3, in every language (agent drafts).
  - Owner: "we can explain in or at the same way": tapping the highlighted "at" opens the same glossary card as "in", titled "in / at".
  - History answers, round 6: Q2 both forms (apart pairs for the Pyramid; one-grid groups for
    Pirate Cove, a Quarterdeck added); Q2a/b pairs for Rome, Victorian Street and Greece; Q16 the
    Pyramid in the Old Kingdom c. 2400 BC (a granite box coffin, a Storeroom, no chariot); Q20 the
    Stone Age: "Can we go a bit older than 13.000 bc? maybe 50.000 bc?" (options to put).
  - Stone Age: "aurignacian, but please do some research for historical accuracy" (c. 36,000 BC; a sourced research pass first).
  - Round 7: the periods all as revised (England c. 1300 for the Castle and the Monastery;
    Rome c. AD 70; Pirate Cove c. 1720; Greece c. 430 BC; Victorian c. 1885; Vikings c. 900-950
    Norway; Vintage c. 1930); the Monastery of monks, its women lay workers and visitors, a
    choir with stalls; a chieftain's Viking farm with its longship; Pirate Cove: "can we please
    find a set of historically accurate pirate stories that actually happened on which to
    actually base the thing?" (research). The Aurignacian note:
    docs/drafts/history_research/stone_age_aurignacian.md (questions Q-A1..A6).
  - Stone Age: the Swabian Jura c. 40,000 years ago; a hide tent and a torch; a mammoth on the board; the Venus figurine left out; artefacts the bone flute, an ivory bead necklace, the ivory horse. (The cave lion and bear 'carvings only' was not ticked: to confirm.)
  - Round 8: no windows on the whole Viking farm; Rome's Atrium as the house grid's spine; the
    Greek theatre a low wooden stage; the Vintage places get the period fixes and additions (tea
    urn, luggage shelves, bookstall, hamper, billiard table, no computers; gramophone, porter's
    barrow, deck quoits; GEN-095 to allow a kind replaced); the cave lion and bear only as
    carvings; casts adults only (20s-70s); every head bare, headwear as looks. The pirate
    stories note: docs/drafts/history_research/pirate_stories.md.
  - Pirate Cove: "can we use all these settings? these seem to be close in time": yes, one place
    c. 1704-1722: the Ship grid (deck, quarterdeck, galley, cabin, hold) and the Island grid with
    a careening beach (sails as tents), a castaway's camp (tamed goats), and a harbour tavern
    in the manner of Nassau at the Pardon. Artefacts: the ship's bell, brass dividers, a book of
    voyages; turtle and iguana critters, no parrot; casts with ordinary attested first names
    for every era (the Stone Age invented and marked).
  - Round 9: castle walls a class of their own (rough blocks, shuttered openings); the attested
    names as revised; era looks: Greece a flower wreath, Vikings a silk cap, Victorian pince-nez,
    Vintage round glasses (pirates: no earring ticked, so the slot stays empty); the artefacts as
    revised (Egypt's mirror swapped for a headrest); the Castle as the pilot, then in batches.
    (Q5, plain names for shared kinds, not ticked: open.)
- Owner 2026-12-12, counter names ("Set A"): corner counter -> kitchen corner counter, sales
  counter -> till counter, service counter -> service desk, serving counter -> canteen
  counter, shop counter stays. Train station: "He was in the Platform 2" is wrong, ruled "at
  Platform 2". And "then I think we can explain in or at the same way, e.g. when you tap the
  highlighted 'at' should appear 'in / at'".
  - [x] **Done 2026-12-12:** the four kinds renamed in the data, the wording of all ten
    languages (keys; each language's names kept, already distinct; en-US "checkout
    counter"), the art files and the tests; "at Platform 1/2/3" with no "the"
    (`enAtAreas`, `enBareAreas`), Italian "al Binario", Romanian "la peronul"; the card of
    `in` titled "In / at" (each language its pair); packs and book lists made again
    (docs/process/DoneLog.md). Open: whether the area "on" joins the title ("In / on / at").
- **Owner 2026-12-12, the plan from here (in order, each stage waits for the owner where said):**
  1. Plan a gameplay audit of what exists now; **wait for the owner's go** (the owner tests first).
  2. Run a few agents testing the new UI (gameplay audit); **wait for the owner's go again**.
  3. After the go: resolve all the findings.
  4. Then bring every doc and requirement in sync with what is implemented, covered with tests,
     code coverage maximized.
  5. When all is clear: an architecture analysis and a code robustness / defensive programming
     pass.
  - Owner's answers: washing line standing v1 one more try; redo the umbrella (rim flutters), the
    robin's flight (side view), the ibis (a black head); OK: en-US "checkout counter", the
    glossary card "In / on / at", Kitchen / kitchen corner counter and Canteen / canteen counter
    kept as rooms named after their object. Borders: "Why do you need so many?" (explained).
  - Borders (owner): soft ground edges drawn by the game's code from the seamless floors (free);
    walls (10 materials x 8 pieces) and strips (24 kinds x 4) drawn by PixelLab (~200-350
    generations). History Q5: plain names, drawn per era; Greece reuses Rome's jar, vine and olive
    tree. The books' copyright line: decide later.
- Owner 2026-12-12: put the new PixelLab art into the game, so the owner can see it on the
  phone (walls, doors, windows, banners, screens, surroundings, critters and scene
  animations not yet: their code is not ready).
  - [x] **Done 2026-12-12 (worktree agent):** 983 files laid at 64 art pixels a square by
    `tool/pixellab/install_art.py` (objects, long and cornered ones, heads, looks, finds,
    tops, 13 floors, the drawn frames of the flames, fountain and waterfall), recorded in
    `assets/art/sizes.json` (`"how": "pixellab64"`); the view lays each at its own grid
    (`artGridOf`, `artPixelOf` in board_objects.dart) and lays the light PixelLab floors in
    place of the painted ones (`pixelLabFloors`). Kept as before: 45 standing drawings wider
    than their column, five kinds with another kind inside, the till counter (no picture),
    ten floors too dark for a pawn (APP-AST-004), the window seat (laid by its window band).
    docs/Art.md 13, docs/process/DoneLog.md.
    Board pictures in output/scratch/more56/. To see on the phone.
- Owner 2026-12-12 (input/6.jpeg, 7.jpeg): "6: not a raft": the board and the card show the old
  pedal boat as the "raft" (Plută): every raft drawing must be a raft (logs), never the pedal boat
  (its own kind after bravo). "7: draw couch on top of wall": the sofa at the top of the Living
  Room is drawn under the wall behind it; per the ruling, an object at the top of its room is drawn
  OVER the wall behind it (only a room's bottom lip covers objects). Specify, implement, test.
  Then: "go ahead with the gameplay audit. Look for the kind of things we found and fixed today".
  - Borders code (owner): after the audit and its fixes. The pieces in sprites/pixellab/borders/ need fixing first (strips too tall, castle openings too wide, railings without posts).
- Owner 2026-12-12: "not all the animations and graphics seems to be in." Ruled for the next
  build, now: the drop-ins (the 59 scene animations as drawn frames, place banners, screen panels
  and doors); lighten the 10 dark floors; redraw the 45 standing objects narrow enough for one
  column; the code for the new critters per place, the new water waves, riders on seesaws, light
  and flicker on the lantern and candle tops (and the coffees' steam).
  - [x] **Done 2026-12-12 (worktree agent), "6: not a raft":** the raft draws four PixelLab log
    rafts only (`wide/raft`, `raft_h1`, `raft_h2`, `raft_v1`; `raft_v2` gone, one standing
    drawing); the pedal boats set aside in `sprites/pixellab/unused/pedal_boat_as_raft_*.png`;
    `test/widgets/raft_art_test.dart` keeps them out. docs/Art.md 13.
  - [x] **Done 2026-12-12 (worktree agent), "7: draw couch on top of wall":** each wall across
    the board is drawn with the objects (after the rows above it, before the rows below it); a
    long object that may not rise covers the wall at its back up to its far edge.
    `test/widgets/wall_order_test.dart`; docs/ArtStyle.md 9; output/scratch/more57/.
- Owner 2026-12-12: "go ahead with the findings please provide multiple choice questions":
  fix the 41 "to fix" findings of output/audit_2026-12-12/audit_report.md; the 40 "needs the
  owner" ones asked as multiple choice, the answers recorded here.
  - Done (2026-12-12, worktree agent, merged into main the night of 2026-12-12): 35 of the 41 "to fix" fixed, 3
    disputed (A-10 two variants is the owner's rule; B-12 the window seat's pane past the wall
    is the ruling of 2026-12-06; B-19 both train seats are one side-on drawing), 3 left: B-14
    seesaw and B-22 lantern flicker (the other agent's), A-11 only eased (the corner bench's
    arm still meets a neighbour; needs a corner drawing that keeps to its squares). Each id in output/audit_2026-12-12/fixed.md of the
    worktree; docs/process/DoneLog.md; pictures output/scratch/more59/.
  - Owner's answers (2026-12-12, multiple choice): English "at the Bus Stop", "on the Roofs", "on
    the Landing" (fr "sur le Palier", it "sul Pianerottolo"), "on the Canal Side", "on the
    Boulevard / Avenue", "at the Base Station", "at the Fire Circle" (forecourt, sand and market
    keep "in"); the card line "People can be on it." (every language); the steps object renamed
    "stairs" (steps stays the distance word); "Parcels" renamed "Parcels Office"; en-US
    "cafeteria counter"; hints say "Statement:" not "Clue:"; "Column 4 downstairs"; joined
    rules "X never goes in A or on B"; the case list drops the "N characters" count everywhere.
    Translations: apply every proposed fix of the audit (es, ro, de, it, fr, pt-PT); the unclear
    ones (pl "pan / pani" for elves and reindeer, de "auf dem Teich / See", pt-PT "na Plataforma
    2") go to ChatGPT and Gemini and change only where both agree.
  - [x] **Done 2026-12-12 (worktree agent):** the drop-ins (scene frames per variant, the
    water's frames, the critters, the 2x banners, the screens, doors and mode tops;
    `tool/pixellab/install_dropins.py`, docs/Art.md 14) and their code: the critters of every
    place (`critters.dart`: now and then, scurry off, a hop and a chirp when tapped, 1.5 x,
    none of Cats' finds in Cats, hiding in the rain, reduce motion), the drawn water, the
    seesaw tilting only when ridden with its riders lifted, the lantern and candle tops'
    light and flicker, the coffees (renamed from salt and pepper) steaming, the ski lift's
    sway, every scene at its pace (docs/features/BoardLife.md 14). Not done: the 10 floors
    and the 45 standing objects (another agent), the ants, the History critters, the waterfall
    lying across, the spinning top. Pictures in output/scratch/more58/. To see on the phone.
  - [x] **Done 2026-12-13, night (worktree agent), the 10 floors and the standing redraws:**
    `install_art.py` then `install_dropins.py` (so the animated drawings keep their frames on
    one canvas): the 41 standing redraws, the east and west train noses, log pile v2, the 10
    lighter floors (all over APP-AST-004's 115; carpet, deck, festive carpet, forest, meadow,
    roof tiles, soil and wood now laid from their tiles, `pixelLabFloors`; cobble and rock
    stitched as before) and the round 7 minor fixes. Kept on purpose (not overwritten): the
    raft, the boat, the coffee bars and shop counters (Behind), the audit's bank teller
    counters, long benches, snow piles, lying snow banks and toy counter, the desks'
    front-view screen. docs/Art.md 16; pictures in output/scratch/more67/. To see on the phone.
  - [x] **Done 2026-12-12 (worktree agent), the owner's answers on the wording:** the English
    prepositions, "Parcels Office", the object "stairs" (the id stays "steps"), en-US
    "cafeteria counter", "People can be on it." in every language, "Statement:", "Column 4
    downstairs" (and the Romanian grids with no "grila"), the joined Christmas rule (and the
    German lists), no "N characters" in the case list (APP-UX-017), "In / on / at" in every
    language, and the proposed fixes of es, ro, de, it, fr and pt-PT. ChatGPT and Gemini
    agreed on de "am Teich / am See" and pt-PT "no Cais 2" (applied), not on pl "pan / pani"
    (kept). Not applied: es "1 persona más" and ro "nicio altă pisică" (each would change what
    the statement says). `test/lang/audit_answers_test.dart`; docs/features/Translation.md,
    "The owner's answers on the gameplay audit".
- Owner 2026-12-12 (input/8-11.jpeg), with the answers to the multiple choice:
  - 8: "Cats don't go in the water" covers the water floors AND every object that holds water
    (trough, bathtub, tide pool, fountain, aquarium if any): a "holds water" flag on the kind, a card
    line ("Cats don't get in: it holds water."), and a long press on "water" lights every square of
    them, the ducks' squares included. Packs made again.
  - 9: Hills: decor hills drawn on the floor (not clue objects) in three sizes, 1 square, 2 across,
    2 down, spread over the area by code, a few variants per place; no cactus on a beach.
  - 10: Cats: one case rule names every object on the board cats cannot sit on: "Cats can sit on
    every object except the planter and the bicycle." (owner's wording); nothing when all are
    allowed. The bicycle drawn about 10% of a square up from the square's bottom edge.
  - 11: redraw the rowboat: it reads as 2x2; the oars close to its sides, within its two squares.
  - After a placement, when another person has only one square left, counted only from what the
    board shows (rows and columns taken, the player's own crosses; never the statements), the game
    moves to that person next.
  - "install it on my phone when ready".
  - [x] **Done 2026-12-12 (worktree agent), 9, 10, 11:** decor hills (sand with beach grass on
    the beach's Hills and the desert's High Dunes, snow on the Sledge Hill; 1 x 1, 2 across, 2
    down, a few variants each) spread over a hills area's free squares from the case id, drawn
    on the floor before objects and heads (`board_decor.dart`); the dune object redrawn
    without its cactus (kept as the clue object, taller and golden); the bicycle a tenth of a
    square up (`kindLift`); the rowing boat redrawn with its oars inside, one row of two
    squares. `test/widgets/decor_hills_test.dart`; docs/ArtStyle.md 22, docs/Art.md 13,
    DoneLog; pictures in output/scratch/more61/. To see on the phone.
  - [x] **Done 2026-12-12 (worktree agent), 8, 10 and the next person:** the water rule covers
    every object that holds water (`KindSpec.holdsWater`, `waterObjectKinds`; GEN-101): the card
    line "Cats don't get in: it holds water." in every language, the word "water" lights the
    water, the ducks in it and the objects that hold water, the bath lines gone; one sitting line
    "Cats can sit on every object except the planter and the bicycle." (GEN-102; the raft clause
    of the water line kept); after a placement the person with one square left on the board is
    selected (APP-GAM-019; from the board alone that is when one square is left, the first
    waiting). Packs made again: no case changed. docs/process/DoneLog.md; pictures
    output/scratch/more60/. Not done here: 9 (hills), 11 (rowboat), the bicycle's lift, the
    phone install.
- Owner 2026-12-12, on the surroundings mockup (output/scratch/more62/surroundings_city.png): "push
  the surroundings to next version charlie, they are too wide, should be like half a square or
  something". Surroundings: release charlie (not bravo); the band about half a square wide.
  - Owner, same evening: the surroundings of output/scratch/more54/B_town_r2.png are "exactly what
    i meant": a narrow band (about 0.4 of a square) continuing each edge square's own ground,
    lightly dimmed, no fences or hedges on it, no black frame, the numbers on the paper outside.
    Still release charlie.
- **Bravo plan (owner, the night of 2026-12-12, going to sleep; multiple choice):** in bravo,
  besides everything since alpha and tonight's branches: a second UI audit on the emulator
  (exploratory: modes, levels, features, the kind of faults found today), its safe findings fixed
  overnight (copy and choices wait for the owner as multiple choice); the walls and borders code,
  started overnight on its own branch after the audit fixes merge (judged on the phone before it
  goes in); resume a half-solved case (TODO 81); the 162 minor art faults and the 4 standing
  drawings that failed; docs, requirements, tests and coverage in sync (stage 4); the architecture
  and robustness pass (stage 5). Cut: after the owner's phone check, on his word: tag bravo
  (1.1.0+2), the Play bundle; the books later. Surroundings, History mode, the chair and the pedal
  boat, the fifteen languages: after bravo.
  - [x] **Done 2026-12-13, night (worktree agent), the second UI audit and its safe fixes:**
    about an hour on the emulator (release APK of f11bf34d), no crash; fixed: the east train
    noses (the PixelLab ones headed down the board; the hand-drawn ones back), the kitchen
    corner counter's navy se/sw turns recoloured to the ne browns, no kind top twice on one
    counter (two tills, two bells), a long thing at a room's top stops under the wall on every
    square once one is kept clear. Eight questions for the owner (multiple choice) in
    `output/audit_2026-12-13/report.md`; docs/Art.md 17, DoneLog. To see on the phone.
  - [x] **Done 2026-12-13 (worktree agent), on branch `bravo-borders`; to judge on the phone, then merge or not.** The walls and borders code (owner, bravo plan; worktree agent, 2026-12-13, branch
    `bravo-borders`, not merged until the owner judges it on his phone):** the pieces of
    `sprites/pixellab/borders/` fixed (low edges at most 16 px, wall faces 34 px, posts on the
    railings, the castle openings); a pure borders planner (every edge between two areas
    decided by the two areas' classes: walls, low edges, soft blends, the same-ground shade;
    nothing on the outer edge; doors and windows from the case) and a painter at 64 art px a
    square in the board's order, behind a switch that keeps the old look; tests; pictures of
    every place in the three modes in output/scratch/more68/; docs (Borders.md out of drafts,
    requirements, Art.md, DoneLog); a release APK of the branch.
    Built as asked (docs/Borders.md 0, APP-UX-043, docs/Art.md 20); questions Q5 to Q8 in
    docs/Borders.md 8 (side walls thin, faces pale, doors on the outline, the extras not drawn).
- **Filters and Recent (owner, same night):** "Add a filter in each window of the mode (detective
  mode, cat mode, christmas mode) that shows a filter icon in the same style as the rest of our UI.
  Please allow filtering by location, difficulty and size. Add a button "Hide grids" that hides
  (default, currently) the maps. The interface of the modes should be similar to the one with the
  book. The book page should also have a filter, and allow you to filter by book, edition,
  difficulty, location similar to how you filter in the modes. ... Perform exploratory testing on
  this bit too. Ensure it's specified implemented and tested. Also add a history / last played
  mode at the beginning before the detective mode, that shows you a list of the last played 200
  games." Answers: the door is named "Recent" (History is the historical mode), first on the main
  page, the last 200 cases played in any mode, newest first; a pixel filter icon on the bar opens a
  bottom sheet with chips per field (multi-select) and Clear, a dot on the icon while a filter is
  on; the level tabs stay in the modes, the filter inside each tab offers location and size (the
  book page: book, edition, difficulty, location); "Hide grids" on by default; grids shown = a
  small board picture beside each case's name, as on the book page (solved ones solved).
- **"Behind" (owner, 2026-12-12 22:18, input/behind_1-3.png):** "it's unclear what "behind the
  counter" means because the objects on the counter are facing the opposite way. When placing the
  character behind the counter ... the image of the counter object seems to change in brightness.
  When pushing on the "behind" keyword, the explanation lacks a proper image." Ruled: keep
  "behind" (GEN-099 unchanged) and fix all three: the staff counters redrawn with their props
  facing away from the camera (the till's back; the card reader on the near edge) or a clear
  staff side; the brightness change of a counter under a placed person (a bug); the glossary card
  "Behind" gets a drawn picture (a counter with a head behind it, ticks on its squares) instead of
  text labels.
- Owner 2026-12-12 (input/8-11.jpeg), the art and board parts (the full entry, with 8 and the
  others, is on main):
  - 9: Hills: decor hills drawn on the floor (not clue objects) in three sizes, 1 square, 2
    across, 2 down, spread over the area by code, a few variants per place; no cactus on a beach.
  - 10: the bicycle drawn about 10% of a square up from the square's bottom edge.
  - 11: redraw the rowboat: it reads as 2x2; the oars close to its sides, within its two squares.

  - [x] **Done 2026-12-12 (worktree agent), 9, 10, 11:** decor hills (sand with beach grass on
    the beach's Hills and the desert's High Dunes, snow on the Sledge Hill; 1 x 1, 2 across, 2
    down, a few variants each) spread over a hills area's free squares from the case id, drawn
    on the floor before objects and heads (`board_decor.dart`); the dune object redrawn
    without its cactus (kept as the clue object, taller and golden); the bicycle a tenth of a
    square up (`kindLift`); the rowing boat redrawn with its oars inside, one row of two
    squares. `test/widgets/decor_hills_test.dart`; docs/ArtStyle.md 22, docs/Art.md 13,
    DoneLog; pictures in output/scratch/more61/. To see on the phone.
  - [x] **Done 2026-12-12 (worktree agent), the owner's answers on the wording:** the English
    prepositions, "Parcels Office", the object "stairs" (the id stays "steps"), en-US
    "cafeteria counter", "People can be on it." in every language, "Statement:", "Column 4
    downstairs" (and the Romanian grids with no "grila"), the joined Christmas rule (and the
    German lists), no "N characters" in the case list (APP-UX-017), "In / on / at" in every
    language, and the proposed fixes of es, ro, de, it, fr and pt-PT. ChatGPT and Gemini
    agreed on de "am Teich / am See" and pt-PT "no Cais 2" (applied), not on pl "pan / pani"
    (kept). Not applied: es "1 persona más" and ro "nicio altă pisică" (each would change what
    the statement says). `test/lang/audit_answers_test.dart`; docs/features/Translation.md,
    "The owner's answers on the gameplay audit".
  - [x] **Done 2026-12-12, night (worktree agent):** the till and the screen seen from their
    backs on the staff counters (`tops/cash_register_back`, `tops/screen_back`), the shop
    counters' registers and the coffee bars' machines turned (PixelLab), the till counters'
    drawings laid from their blanks (docs/Art.md 15); the brightness bug (the counter's front
    redrawn over the head missed the room's shade; fixed, `behind_shade_test.dart`); the card
    "Behind" draws the counter with Anna's head behind it (`behind_card_test.dart`). Pictures in
    output/scratch/more65/. To see on the phone.
  - [x] **Done 2026-12-12 (worktree agent), 8, 10 and the next person:** the water rule covers
    every object that holds water (`KindSpec.holdsWater`, `waterObjectKinds`; GEN-101): the card
    line "Cats don't get in: it holds water." in every language, the word "water" lights the
    water, the ducks in it and the objects that hold water, the bath lines gone; one sitting line
    "Cats can sit on every object except the planter and the bicycle." (GEN-102; the raft clause
    of the water line kept); after a placement the person with one square left on the board is
    selected (APP-GAM-019; from the board alone that is when one square is left, the first
    waiting). Packs made again: no case changed. docs/process/DoneLog.md; pictures
    output/scratch/more60/. Not done here: 9 (hills), 11 (rowboat), the bicycle's lift, the
    phone install.
  - [x] **Done 2026-12-12 (worktree agent):** the filter icon (an agent-drawn funnel) and sheet
    on each mode's list (Location, Size, "Hide grids", Clear, the dot, remembered per mode),
    the board pictures with "Hide grids" off, the Book page's filter (Book, Edition,
    Difficulty, Location, listing the printed cases), the Recent door first (last 200 played,
    a piece placed, lessons left out); APP-UX-040 to APP-UX-042; exploratory pass on the
    emulator in English, Romanian and Polish, upright and on its side
    (`output/scratch/more64/`). Waiting: the owner's word on the twelve new English strings
    and the icon; native readers (TODO 142); the phone.
  - [x] **Done 2026-12-13, night (worktree agent, branch
    `worktree-agent-abfe8194c1b4d376d`, not merged), stage 4:** docs, requirements, tests and
    coverage in sync with the code; TODO.md's duplicate block of input/8-11 folded into its
    entry, the finished entries of 2026-12-12 moved to DONE.md section 19; all five gates
    green. docs/process/DoneLog.md; coverage in docs/testing/Coverage.md 3a. Dead code found
    for stage 5 is listed there.
  - [x] **Done 2026-12-13, night (worktree agent, branch
    `worktree-agent-ae7cef9f22a45cc30`, not merged), stage 5:** the architecture review
    (docs/process/ArchitectureReview_2026-12-13.md), the dead code removed, the saved data and
    assets made defensive with tests, the art loaded sixteen at a time, six unreachable
    drawings and `cupertino_icons` dropped; the proposals not done are items 345 to 355.
- Owner 2026-12-13 morning: "opening a map should push it to the last played queue": a case enters Recent when it is opened (not only after a piece is placed; APP-UX-042 changes).
- Owner 2026-12-13 morning, findings on the phone build (main 2973a4a1):
  - "Square tiles in the square are hard to tell apart from the grid lines. Should regenerate that
    into something that can be told apart easier. Basic asphalt should be ok": the Square's paving
    (and any floor of big square tiles, R5) redrawn as plain asphalt-like ground.
  - "Bird lands on top of square not on top of object itself. Should define bird landing point
    coordinates on objects. An object can have several bird landing points, for example a tree can
    allow bird to land in it in several places": per-kind perch points (art pixel coordinates,
    several per kind) where perching critters land.
  - "The tall objects on the top row shouldn't be cut at the top of the border": a tall object in
    row 1 rises above the board's top edge, uncut.
  - Assumed (questions unanswered): auto-advance kept as built, no more work; resume stays silent,
    no marker; hills: the line across the decor mounds removed and the clue dune redrawn low and
    rounded with beach grass. Walls: still on their branch, to ask again.
- Owner 2026-12-13 morning, answers to the night audit's questions: tall drawings (a bed at a
  room's top, drawings rising a full square) are drawn as they are, overlapping upward, in row 1
  over the column numbers (no shrinking, no cap); the book page lists all the book's cases until
  filtered; matching PixelLab side-on train noses for east/west; the lessons' back arrow enabled
  with a "Leave the lesson?" prompt (new copy, to propose in every language). Still to ask: Q4 two
  teapots on one counter, Q6 counter second style, Q7 area tab faint over a head; the walls.
- Owner 2026-12-13 09:04 (input/morning_corner_beachtop.png, a beach case): "The corner object
  should be drawn on top of the square from row 2 col 5": the corner sofa/bench (an L over rows 1-2,
  columns 5-6) is cut where its drawing reaches the empty inner square (row 2, column 5): an L
  object's drawing is drawn whole, over the floor of that square. "The design at the top with a
  beach, above the menu icons, is hardly legible. Please regenerate it": the beach's place banner
  redrawn, legible at the bar's size.
- Owner 2026-12-13 09:11 (input/morning_surfboard.png): "The surfboard and other floating objects
  should bob like the boat when on the water. People standing on them should bob too together with
  the object": every object lying on water (surfboard, raft, canoe, rowboat, pedalo, lilo, buoy,
  duck house...) bobs as the boats do (BoardLife's bob), and a head on such an object bobs with it,
  in step; reduce-motion off stops both.
  - Owner, same morning: "Objects in the water should not bob synchronous": each floating object bobs on its own phase and pace (seeded per object), a person on it in step with that object only.
  - [x] **Done 2026-12-13 (agent):** each float on its own pace and phase (`bobPeriodOf`,
    `floatBob`, board_life.dart); the surfboard and the beach ball float too; a head on a float
    and its reflection ride with it; tests in board_life_test.dart; pictures output/scratch/more70/.
- Owner 2026-12-13 09:14 (input/morning_surfboard_nobody.png): "Why people can't be on the
  surfboard? This doesn't make sense." Ruled (multiple choice): people may be on the surfboard,
  the air mattress and the swim ring (KindSpec sit: true; Settings.md's "surfboard: no" was the
  first draft of 2026-11); the beach cases are made again (the books follow the app); on the Sea
  they bob with the person on them (the bob ruling above). Cats keep their own table (GEN-070).
  - [x] **Done 2026-12-13 (agent):** the surfboard `sit: true` (the air mattress and the swim
    ring already were); docs/Settings.md; packs made again: 77 Detective beach cases changed (8
    book cases), Cats and Christmas none; book cases rebuilt (GEN-085 already unfrozen).
- Owner 2026-12-13 09:30 (input/morning_sand.png): "Can we say she was "at the sand", instead of
  "in the sand"?" Ruled (multiple choice): English "on the Sand", "on the Forecourt", "at the
  Market" (en-GB and en-US; other languages keep their own preposition unless theirs reads as
  buried/inside).
  - [x] **Done 2026-12-13 (agent):** `enOnAreas` Sand, Forecourt; `enAtAreas` Market; German
    "auf dem Sand" (was "im Sand"); fr, it, pl, ro, es, pt already read as on it.
- Owner 2026-12-13 morning: write the art pipeline (docs/ArtPipeline.md: one process with a gate
  per stage, all lessons learned folded in, a period-accuracy step for History), the checker
  (tool/pixellab/check_art.py: size, standing width, transparency, leftover background, ground
  under objects, stray pixels), and prepare it to generate images (History's Castle pilot first,
  after bravo). The walls build installed on the phone to judge.
  - [x] **Done 2026-12-13 (agent, Python only):** docs/ArtPipeline.md (eleven stages, a gate
    each, lessons L1 to L33 with their dates and the owner's words, History's period step);
    tool/pixellab/check_art.py with test_check_art.py (18 tests), calibrated on sprites/pixellab/raw
    (1,047 PNGs: 7 hard failures, all known faults) and replaced/; the Castle pilot prepared in
    docs/drafts/History.md "Art run" (22 kinds, 66 drawings, ~360 generations, ~500 with redraws)
    and tool/pixellab/prompts_history.json; nothing generated. Open: may the cooking pot stand over
    embers (only light kinds carry fire)?
  - Owner 2026-12-13 morning (screenshot input/morning_corner_beachtop.png): "The corner object
    should be drawn on top of the square from row 2 col 5": an L-shaped object drawn whole over
    the floor of its inner square. "The design at the top with a beach, above the menu icons, is
    hardly legible. Please regenerate it": the beach's place top redrawn. On the tall objects:
    "draw them as they are overlapping the top part on top of the column numbers". The book page
    lists all the book's cases until a filter is set.
  - [x] **Done 2026-12-13 (worktree agent), all of the morning findings:** Recent on opening
    (APP-UX-042); tall drawings whole, in row 1 over the column numbers with room left above the
    grid, never shrunk or cut inside the board (docs/ArtStyle.md 9); corner objects over their
    inner square; stone and tile floors plain (asphalt, cream), no big square tiles; perches
    (`assets/art/perches.json`, docs/features/BoardLife.md 15) with no landing off the board;
    the dark line off the decor mounds and the dune low and rounded with beach grass; the beach
    top redrawn; the book page's full list. docs/process/DoneLog.md; pictures in
    output/scratch/more69/. To see on the phone. Not done: the indoor shade does not reach the
    part of a drawing that rises above the board (its top reads a little lighter indoors).
- **Owner 2026-12-13 ~10:20, on the walls build (input/12-17.jpeg), "please help me specify,
  clarify, implement and test":**
  - 12: a long press on a window or a door highlights it (as objects and areas are).
  - 13: horizontal interior walls sit on the edge between rooms, slightly more transparent, only
    30-40% of a square tall; windows show only their bottom part and a bit of their sides ("I like
    how windows are represented in 13"); doors as wide as their openings (row 4 col 1's opening is
    wide); several kinds of doors by room, area, period and mode; "I like how the yard wall is
    created"; the field's ground spilling onto the pond's tiles must not be darker; the wardrobe
    at the bottom right faces the wrong way: flip it to stand with its back against the wall.
  - 14 (train): 2-wide engines ("Please use 2-wide engines"; today 1-wide with the driver's chair
    behind it); the separator walls between Baggage Room and Platform 1, and Parcels Office and
    Platform 2 are not visible; the in-train floor not see-through (no tracks under it); the
    engine room lit as if by two front and two side windows (not drawn); the window at row 1
    col 4 has no purpose; platforms on asphalt, not cobbles (they read like the grid lines).
  - The grid separator (a light line between two dark lines): more contrast, the light line a
    little lighter, the dark lines a little darker.
  - 15: the path's ground spilling into the lake must be the same shade, not darker; "I like the
    separator height between evergreens and path, between evergreens and cave, and between cave
    and lake": that height for interior walls between rooms; walls between inside and outside a
    bit taller.
  - 16: "I like this arrangement"; the edges meeting at inner and outer corners (row 3 col 2
    bottom right, row 4 col 4 bottom left, row 4 col 2 top left, row 5 col 4 top right) should be
    rounded; the field's grass and the grass at the lake's edge the same shade; small calm waves
    animated along water edges.
  - 17: a book icon (the same as the menu's "Book code" icon) at the top left in place of the
    bookcase at the top right, doing the same thing.
  - "for the design choices above please draft mockups and show me options to choose from".
  - Owner's answers on the mockups (output/scratch/more71/): wall heights A: interior walls 30%
    of a square, centred on the line, 50% opaque; outer walls 45%. Doors B: open = a plain gap,
    closed = a full-width door, a door kind per place (house panel, shop glass, barn plank, castle
    arched oak, train sliding, ship hatch...). Corners C: larger rounding (about 20 px) where edges
    meet, one corner drawing per edge kind rotated/mirrored. Windows A (sill and lower sides, as in
    13) "but the vertical wall should end where the lateral sides end". Water edges A: a thin foam
    line that breathes. Book icon: "a new icon, in the exact same place, no circle around it"; the
    sheet after pressing it revised (it repeats itself): a table "Book": Title (Ruby Detective
    Sudoku), volume, edition, case, page, app code; a table "App": mode (e.g. Detective),
    difficulty, case; then "Find out more on our website" and the button.
  - [x] **Done 2026-12-13 (worktree agent), 12 to 16 on branch `bravo-borders` (not merged; to
    judge on the phone, output/apk/walls_branch_r2.apk):** inner walls 30% centred at 50%, outer
    45%; open doors plain gaps as wide as the opening, closed doors one kind per place (Pillow);
    windows cut to their sill, the sides to the wall's top; rounded corners (20 px) on the solid
    low edges; the spilled ground in its own shade and a breathing foam line; a long press lights
    a door or window; the wardrobe turns its back to the wall (it was missing from the backed
    tables); the train's 2-wide noses (PixelLab, 30 generations), the separators (a room beside a
    car keeps its wall, the stone warm), the car floor opaque, no engine window (GEN-103, packs
    made again) and the engine lit as by four; grid lines with more contrast. docs/Borders.md 9,
    DoneLog; pictures output/scratch/more72/. Choices to confirm: fences and railings keep square
    corners; the storybook nose heading up is today's red one.
- Owner 2026-12-13 late morning: the new words for filters, Recent and "Leave the lesson?"
  approved as written; Q4 one of each item per counter (no two teapots); started cases (a saved
  board, APP-GAM-012) show in the lists "a pulsating hourglass over a question mark" in the place
  of the found icon (solved cases keep the found icon); History: the Castle kitchen's cooking pot
  over a hearth is a light kind that glows. Auto-advance: the owner thought it dropped; explained,
  to rule. Q6 and Q7 left as they are (not chosen).
  - Auto-advance: dropped (owner, after the explanation): remove APP-GAM-019's code, test and requirement (moved to History.md with the reason: counted from the board alone it almost never changed the selection).
- Owner 2026-12-13 11:08 (input/decor_beachgrass.png): "Beach grass is also found in other grassy
  patches. We should redraw other grassy patches to include beach stuff like seashells, sand
  castles, sand toys, slippers etc. careful with these objects as sandy areas non-beach related
  might not get these kind of objects. For the lake we might have no sand typically. Please check
  for consistency and accuracy." So: the decor mounds must never look like a clue kind (the beach
  grass is a kind); beach decor gets small beach things (shells, a sand castle, a bucket and spade,
  flip-flops), never a clue kind of that place (the beach ball is one: check the list per place);
  desert dunes get desert decor; lake shores no sand decor; a check that no decor drawing
  matches a kind of its place.
  - [x] **Done 2026-12-13 (worktree agent):** the beach's Dunes get `decor/hills_beach_*` (shells,
    a starfish, a sand castle, a toy bucket and spade, flip-flops on low mounds of the floor's own
    sand), the desert's High Dunes `decor/hills_desert_*` (ripples, a tumbleweed, a dry twig, lizard
    tracks); no decor on any shore; `decorShows` lists what each drawing shows and
    `decor_hills_test` checks it against every place's kinds. The Sledge Hill's smooth snow mounds
    are kept: **owner to rule** whether they read as the `snow pile` kind (a redraw with sledge
    tracks is the alternative). ArtStyle 22, Art.md 19; pictures output/scratch/more74/.
- Owner 2026-12-13: "When objects are placed when the grid is initialized, we should show them coming with their shadow too": the opening animation (objects arriving on the board, APP-UX-020 motion) carries each object's shadow with it, in step, never appearing before or after the object.
  - [x] **Done 2026-12-13 (worktree agent):** each object's own shadow (`BoardCast.each`) flies
    with it by the same `flownTo`, from the moment it comes in; one layer at the still board's
    strength. APP-UX-020; `board_life_test`.
- Owner 2026-12-13 11:13 (input/dune.png): "This dune looks shitty. Dunes should have the same
  shade of sand. If they're inaccessible then they should show obstacles like tree trunks rocks
  shipwreck etc." Ruled (multiple choice): the dune kind redrawn as a low dune in the sand floor's
  own colours with a weathered driftwood trunk and a brushwood sand fence across it (blocked; no
  clue kind inside it: rocks are beach kinds); still "Nobody can be here."; its variants too.
  - [x] **Done 2026-12-13 (worktree agent):** `objects/dune`, `dune_2` a low dune in the floor's
    sand with a driftwood trunk and a brushwood sand fence (PixelLab; `sand_tones.py`), still
    "Nobody can be here.". ArtStyle 22, Art.md 19.
- Owner 2026-12-13 11:18 (input/solved_a_hatch.png): "... found the ring on [a] hatch..." because
  there are more than one hatches": the solved line (and the hint and story sentences) uses the
  indefinite article when the board holds more than one of that kind, as the statements do
  ("beside a hatch"); every language's equivalent; a test over cases with two of a kind.
  - [x] **Done 2026-12-13 (worktree agent):** the solved line and the hint "on is not beside" say
    "a" for one of two in every language (Polish has no article); GEN-074, History.md;
    `test/lang/indefinite_solved_test.dart`.
- Owner 2026-12-13: "The ladybug animation is inaccurate. She is flapping her red wing covers rather than her wings": redraw the ladybird's flight frames: the red wing covers (elytra) lift and stay open and still, the thin clear hind wings beat under them; at rest the covers closed, no wings showing. Check every winged critter for the same fault (beetles, the scarab, bees, flies).
  - [x] **Done 2026-12-13 (worktree agent):** eight `fly` frames (`tool/draw_ladybird_flight.py`):
    covers lift once and stay still, the clear hind wings beat; at rest covers closed. The other
    winged critters checked: no other fault. Art.md 19.
  - [x] **Done 2026-12-13 (worktree agent), the book icon and its card:** a closed book drawn in
    the bar icons' style (`ui/icon_book`, `tool/draw_book_icon.py`) on no disc, in the same
    place, also the menu's "Book code" icon; the card as two tables, Book (Title, Volume,
    Edition, Case, App code) and App (Mode, Difficulty, Case), then "Find out more on our
    website." and the button; the repeated title line and sentence gone. No Page row: the app
    records no page and each language's book has its own pages (asks the owner whether the
    book build should record them). New labels PROPOSED English, other languages agent drafts.
    APP-UX-036, docs/features/BookCodes.md; pictures in output/scratch/more73/.
- Owner's rulings of 2026-12-13, relayed by the coordinator (also listed on main):
  - [x] **Done 2026-12-13 (worktree agent):** (a) auto-advance dropped: APP-GAM-019's code
    (`boardOpenSquares`, `oneSquareLeft`) and its two tests removed, the requirement retired
    and moved to docs/History.md (counted from the board alone it almost never changed the
    selection). (b) A started case shows in its list a pulsing hourglass over a question mark
    in the place of the find (`ui/mark_started`, `tool/draw_started_icon.py`; still under
    reduced motion; APP-GAM-012; `test/screens/started_mark_test.dart`); solved cases keep
    the find. (c) One of each item per counter: no top laid twice on one table (APP-UX-038,
    `test/widgets/kind_tops_once_test.dart`). The words for the filters, Recent and "Leave the
    lesson?" approved by the owner as written (noted).
- Owner 2026-12-13 (History mode, after bravo): "we could write "Most viking homes had no windows
  and no chimneys" as a small hint as the others (cat, christmas frosty etc..)": each History place
  shows a short period note in the case's rules area, with the bulb, like the Cats and Christmas
  rule lines; it explains what the board lacks or has (no windows, a smoke hole...), drawn from
  docs/drafts/history_research (one or two notes per place, accurate, dated, proposed copy for the
  owner before it is written into every language). Into docs/drafts/History.md.
- Owner 2026-12-13 midday: the book card labels approved; bravo is 1.1.0 build 2; the books'
  copyright page says "The cases match version {version} of the app. Find more about the app on
  our website." printed right above the URL to ruby; the three waiting translations (es
  "exactamente 1 más", ro "nicio pisică femelă", pl "pan / pani") go to ChatGPT and Gemini again
  for a rewording both agree on, then applied.
- Owner 2026-12-13: no decor on the Sledge Hill (the snow mounds could read as the "snow pile"
  kind); fences and railings keep square corners; the three disputed audit findings (A-10 two rug
  drawings on one board, B-12 a window pane past the wall, B-19 the train seats): pictures of the
  options, then ask again; the 44 disputed minor faults: a review page with a tick per item.
  - [x] **Done 2026-12-13 (worktree agent):** no decor on the Sledge Hill: `decorHillAreas`
    and the snow drawings out of `board_decor.dart` and assets (drafts kept in
    `sprites/pixellab/decor/`, `install_hills.py` skips them); `rulings_1213_test`. Pictures in
    output/scratch/more78.
- Owner 2026-12-13, on the disputed three (output/scratch/more75): A-10 keep two rug drawings on one board; B-12 the window seat's pane kept inside the wall, drawn like the other windows; B-19 the train seats facing each other in turn (the seat and its mirror).
  - [x] **Done 2026-12-13 (worktree agent):** B-12 option B: the window seat's own pane cut at
    the wall line's inner edge, the wall's window drawn as every other window (`BoardObjects`,
    `CaseGrid._openings`). B-19 option B: the train seats face each other in turn along a row of
    their carriage, one drawing and its mirror (`facingPairKinds`, `pairFacing`, `variantsOf`;
    `train_seat_2`'s back corrected to the left). `test/widgets/rulings_1213_test.dart`;
    output/scratch/more78.
- Owner 2026-12-13, the 44 disputed minor faults (review page disputed_44.html): 34 leave, 3 no
  choice (rock_pool_lying_v2, door_side_log_v1, train_nose_n_vintage_v2: left), 7 redraw:
  - ski_lift_v1/v2: "make this object bigger, like two squares tall, show the cable. In the ski
    resort concept we should define ski routes, and poles separate from ski chairs, drawn with
    connecting cables, minimalistic ... like connecting parking lot with summit or similar.
    Please let's explore this concept a bit further" (options with mockups first).
  - bar_counter_standing_v2: "fewer taps, otherwise it's hard to read. Maybe 3 taps".
  - train_nose_n_vintage_v1: "keep this one for future use, but for now we should have the wide
    locomotive".
  - vanity_unit_standing_v1: redraw.
  - tiles/stone_v2, stone_v3: "avoid these kind of square tiles, perhaps make the square as big
    as the tile itself. ask me clarifications, give me visual options".
  - Notes: sales_counter_standing_vintage_blank_v2: "depending on the objects placed on the
    counter, the counter should carry that name, e.g. kitchen counter if kitchen counter stuff are
    on it"; toy_counter: "should define placement points for additional objects on these
    counters" (tops placement points per counter drawing, like the perch points);
    door_side_log_v1: "i don't understand the problem, please show me a visual on the problem".
  - [x] **Done 2026-12-13 (worktree agent):** bar_counter_standing_v2 redrawn with three taps
    (edit_image_pro_flash) and installed as `wide/bar_counter_v2`; vanity_unit_standing_v1
    redrawn with its mirror along the left edge (pro flash 64 x 128) as `wide/vanity_unit_v1`, the
    vanity unit backed (the mirror to the nearer wall); the old drafts in `replaced/` (`_r9`).
    train_nose_n_vintage_v1 kept in `sprites/pixellab/raw` for later use; the 2-wide noses (128 x
    64) are only on the walls branch `bravo-borders`, so main keeps its noses until it is merged
    (skipped). The toy counter's placement points: `assets/art/top_spots.json`
    (`tool/make_top_spots.py`), points where tops stand on all 86 blank counter and table
    drawings, used by the tops placement (`lib/widgets/top_spots.dart`); the toy counter drawn
    blank (its bears taken off by PixelLab) with its teddies as its own tops
    (`tops/teddy_bear`, `_2`). `test/widgets/top_spots_test.dart`. PixelLab 48 generations.
- Owner 2026-12-13, on the options (output/scratch/more76): the stone floor stays plain stone with
  no joints (D; the square-tile drafts v2/v3 dropped); the log door draft stays unused; counter
  names keep coming from the kind (its tops match it). The ski resort, concept C: pylons as
  one-square objects in a line from a Car Park (the Base Station renamed) to the Summit, the cable
  drawn by code between them; the chairs hang still at their places, slightly bobbing up and down
  like the trains, a little bigger, and people can be on them ("ski chair", a seat); a new area
  "Piste" (groomed stripes, orange edge poles) from the Summit down, "on the Piste"; the cases are
  made again. Ski lift redraw (two squares tall, the cable shown) folded into this.
  - The ski resort concept C goes into bravo (owner).
  - Done 2026-12-13 (worktree agent): the copyright page's line is the owner's two sentences
    in all nine book languages (`BookLine.appVersion`; English the owner's, the rest agent
    drafts), printed right above the website (`page_copyright`, `book_style.css`;
    docs/features/Books.md). Books not built.
  - Done 2026-12-13 (worktree agent): the translations asked of ChatGPT and Gemini (two rounds,
    docs/features/Translation.md): ro "Nu își împărțea zona cu nicio pisică femelă" / "Își
    împărțea zona cu exact N ..." and pl "postać męska / postać żeńska" applied (both agreed);
    es "exactamente 1 más" left (ChatGPT rejects "ocupante" for an object, Gemini wants "1
    ocupante más"). `test/lang/midday_rewordings_test.dart`.
- Owner 2026-12-13 (a Romanian speaker), the Romanian count-in-area sentence (Cats): "Era în
  aceeași zonă cu încă …": one "Era în aceeași zonă cu încă o pisică." / "… cu încă un motan.";
  several "… cu încă 2 pisici." / "… cu încă 2 motani."; none "Nu mai era nicio altă pisică în
  zona ei." / "Nu mai era niciun alt motan în zona sa."; "motan/motani" only when every cat
  counted is a male, otherwise "pisică/pisici" (owner: "please state accurately if all are males,
  use motani/motan, otherwise pisici/pisica"). Replaces "Își împărțea zona cu exact N" and
  "pisică femelă".
- Owner 2026-12-13, on the walls build r2: "The light parallelograms look weird, I think we should
  take them out. There should be walls on the edges of the grid." Ruled: the window sunlight
  patches removed; a room at the board's edge gets its outer wall there (with its windows and
  doors), outdoor areas stay open to the edge (multiple choice: rooms only); replaces R6 for rooms.
  - [x] **Done 2026-12-13 (worktree agent), on branch `bravo-borders` (not merged; to judge on the
    phone, output/apk/walls_branch_r3.apk):** no sunlight patches anywhere; a room at the board's
    edge has its outer wall there (cap, 45% face, side caps, the bottom lip; its windows and doors in
    it, a window there opening on daylight), the outdoors open (R6 amended); heads over the walls,
    the lip on the bottom edge under its row's objects (in front it cut a quarter off them; a
    choice to confirm). docs/Borders.md 10, APP-UX-043; planner and painter tests; pictures
    output/scratch/more79/. Main merged into the branch first.
- Owner 2026-12-13 13:39 (input/station_chair.png): "The Chair in the station room should look like a station area specific chair": the seat kind in the station's Waiting Room (today the train carriage seat drawing) gets a station drawing (a wooden station bench or linked waiting-room seats), by room: the drawing chosen by the area it stands in, the kind and its rules unchanged.
  - [x] **Done 2026-12-14 (worktree agent):** linked wooden waiting-room seats and a wooden
    station bench (`objects/train_seat_station`, `_2`), chosen by `areaDrawings` (now for one-square
    kinds and table blanks too). Before/after in output/scratch/more89/ (easy-031). DoneLog.
- Owner 2026-12-13 (a standing rule): "In principle, the objects design must be representative of the design specific in their compatible destined areas": every kind's drawing is chosen by the area (and place, period, mode) it stands in; a kind shared by several areas has a drawing per area style where they differ (a station bench in a waiting room, a carriage seat in a train car...). Audit every kind that appears in more than one kind of area, list where its drawing does not fit, and draw the missing area variants through docs/ArtPipeline.md; add this rule to ArtPipeline.md (a lesson) and the art spec.
  - [x] **Done 2026-12-14 (worktree agent):** audit of the 147 kinds in two areas or more;
    drawn and wired by area: stadium seats (Arena Stands), a summer market stall (Spice Lane, Tea
    Stall, Food Court), an office desk (office, police, post rooms, arena). Fourteen possible
    misfits for the owner to rule on: output/scratch/more89/area_fit.md, area_fit.png. Lesson L35
    in docs/ArtPipeline.md; docs/ArtSpecPixelLab.md 4.
  - [x] Owner: keep or draw an area variant, per row of area_fit.md (clock, barrier, floor lamp,
    reading lamp, bookcase, wardrobe, clothes rack, fence, corner bench, volleyball net, small
    table, long table, stool, corner desk). Owner 2026-12-16 (multiple choice): before bravo,
    draw area variants (PixelLab drafts) for the 7 clearest: reading lamp, wardrobe, clothes
    rack, fence, barrier, volleyball net, clock. The other 7 (floor lamp, bookcase, corner
    bench, small table, long table, stool, corner desk) after bravo.
    - Done 2026-12-16 (worktree agent): the 7 drawn as DRAFTS and wired in `areaDrawings`
      (clock: Ticket Hall, Waiting Room; barrier: the Christmas station's Platforms, Station
      Hall; reading lamp: Cafes, Bistro, Bookshop, Rental Hut, Chocolate Shop; wardrobe:
      Laundry, Basement, Store Room, Tack Room; clothes rack: Halls and Landings, lying across
      only; fence: Stalls, Pier, Jetty; volleyball net: Gym); docs/Art.md 23, pictures in
      output/scratch/more99. Open: the owner's look on the phone, and the other 7 (floor lamp,
      bookcase, corner bench, small table, long table, stool, corner desk) after bravo.
    - Done 2026-12-18 (worktree agent; owner 2026-12-18: the other 7 "Now"): drawn as DRAFTS
      and wired in `areaDrawings`: floor lamp `public` (Station Hall, Bakery, Post Office, Shop,
      Gift Shop, Toy Shop, Bank, Lobby: brass globe lamps); bookcase `shop` (Shop, Gift Shop, Toy
      Shop, Store Room: shop shelving, across only); corner bench `outdoor` (Pier, Deck, Tea
      Garden, Terrace, Roof Terrace, Porch, Rooftop Garden, Sun Terrace, Jetty: slatted teak);
      small table `outdoor` (Garden, Tea Garden, Terrace, Sun Terrace, Food Court: round metal
      cafe tables); long table `trestle` (Market, Christmas Market, Tea Garden); stool `garden`
      (outdoor areas, Tea Stall) and `station` (Waiting Room); corner desk `office` (Bank,
      Bridge). All 14 rows of area_fit.md drawn. PixelLab 70 generations; docs/Art.md 23;
      pictures output/scratch/more112 (to_sapphire 35). Open: the owner's look on the phone.
- Owner 2026-12-13 13:43 (input/solved_on_counter.png): "The painting is not behind the counter, it is on the counter": the solved line (and story/hint sentences about the found object) says the object is ON a staff counter ("found the painting on the checkout counter"); "behind" is only for a person standing on a staff counter's square (GEN-099); every language.
  - Superseded 2026-12-13 (worktree agent): since GEN-099 was retired nothing, the find
    included, stands on a staff counter's square, so no sentence says "behind" or "on" one.
- Owner 2026-12-13 13:44 (input/reflection_grass.png): "Floating object reflection should not appear on the grass, or non water area underneath": reflections (of floating objects, boats, people on them) are clipped to water squares, never drawn over a land square or the shore's spill.
- Owner 2026-12-13: "Let's drop the "behind counter" and replace it with "beside counter" because
  it is too confusing." Ruled: GEN-099 reversed: staff counters become ordinary objects nobody
  stands on (sit: false); clues about them say "beside"; the "Behind" glossary card and wording
  retired (to History.md with the reasons and dates); the counters keep their drawings (props
  facing away are harmless); the generator and solvers follow; every pack and the book cases are
  made again (say how many changed); the lessons checked.
  - Done 2026-12-13 (worktree agent): GEN-099 retired (History.md); `ObjectKind.behind` and the
    case text's `behind` gone; the seven staff counters (`staffCounterKinds`) block in Detective
    and Christmas, Cats keeps them as furniture tops; `staffCounterFault` in every case check;
    the behind wording, the card "Behind" and the board's low counter removed in all ten
    languages; lessons 8 and 9 write their bar counter `block` (nobody stood on it, no text
    changed); `test/gen/staff_counter_test.dart` checks no shipped case puts anyone on one.
    Packs made again: 739 of 3600 cases changed (Very easy 57, Easy 73, Normal 88, Hard 73, Expert 78, Very hard 81, Christmas 289, Cats 0); book cases rewritten.
- Owner 2026-12-13 13:51 (input/shore_sawtooth.png): the water's edge (the shore against land) is a sawtooth: make it rounded and slightly moving (the breathing foam), and the corners of water areas (e.g. the pond's corner at row 2, col 2) properly rounded, as the low edges' rounded corners.
  - [x] **Done 2026-12-13 (worktree agent), on branch `bravo-borders` (walls_branch_r3.apk):** the
    bank in soft scallops that drift (about 9 s a scallop), the foam on the water only, outer
    corners of the water rounded 20 px, inner corners a quarter disc of bank. docs/Borders.md 10;
    `border_paint_test`; pictures output/scratch/more79/r2/18_pond_before_vs_after.png.
- Owner 2026-12-13 13:56 (input/bamboo_raft.png): "Bamboo looks like a raft. Please remake this to show the bamboo bush": the standing bamboo (two squares down a column, drawn as lying canes like a raft) redrawn as an upright clump of bamboo canes with leaves, front-on 3/4, narrow (one column), its lying and other variants checked too; through docs/ArtPipeline.md and check_art.py.
- Owner 2026-12-13 14:12 (input/train_inside.png): "The objects inside of the train should be
  drawn on top of the train. Currently chairs appear behind the train outer shell." (the car
  shell's top rim covers the seats: objects inside a car draw over its shell). "Street lamps should
  be placed closer to the center of the square and should protrude on the square above or over the
  top edge of the grid on top of the numbers" (the street lamp's base near the square's centre,
  its post rising into the square above, in row 1 over the column numbers, as tall drawings do).
  - [x] **Done 2026-12-13 (worktree agent), on branch `bravo-borders` (walls_branch_r3.apk):** the
    shells drawn before the objects (seats and tables over the rim, heads over both); the street
    lamp, street clock and lantern 0.4 of a square up, rising into the square above and over the
    numbers in row 1 (the floor lamp left: a question). docs/Borders.md 10,
    `test/widgets/train_inside_test.dart`; output/scratch/more79/r2/19_train_inside_before_vs_after.png.
  - **Done 2026-12-13 (worktree agent, branch not merged):** the `Resort` plan (GEN-103):
    pylons in one line from the Summit to the Car Park, a pylon every second square, ski chairs
    between; the Piste in the Slope's place along the lift; the Car Park (snowy asphalt); the
    one-square ski lift retired; cables, hanging bobbing chairs and the Piste's poles drawn by
    code; ten languages (agent drafts: TODO 142); art drafts through the pipeline (35
    generations) awaiting the owner's review; 98 Ski Slope cases made again. Pictures
    output/scratch/more77/. DoneLog.
- Owner 2026-12-13 (a Romanian speaker, relayed by the coordinator): the Romanian count of the
  others in Cats becomes "Era în aceeași zonă cu încă o pisică." / "... cu încă un motan.";
  several "Era în aceeași zonă cu încă 2 pisici." / "... cu încă 2 motani."; none "Nu mai era
  nicio altă pisică în zona ei." / "Nu mai era niciun alt motan în zona sa."; motan/motani only
  when every cat counted is male, else pisică/pisici; no "pisică femelă" there.
  - [x] **Done 2026-12-13 (worktree agent):** in every count of the others by sex or look
    (`ro_statements.dart`, `Others`), the other stories with their own nouns; "zona ei" for a
    female speaker, "zona sa" otherwise; Translation.md; `test/lang/midday_rewordings_test.dart`.
- Owner 2026-12-13 (input/solved_on_counter.png): the solved line said "Dan found the painting
  behind the checkout counter"; the find lies ON a staff counter. (Later the same day the owner
  dropped "behind the counter" altogether; another agent does that rule change.)
  - [x] **Done 2026-12-13 (worktree agent), harmless with the later ruling:** the solved line
    says "on" (auf, sur, sobre, su, na, no/em, pe) for a find on a staff counter in every
    language (`*_story.dart`, `solvedLine`); `test/lang/find_on_counter_test.dart`.
- Owner 2026-12-13 (input/reflection_grass.png, a campsite lake): "Floating object reflection
  should not appear on the grass, or non water area underneath".
  - [x] **Done 2026-12-13 (worktree agent), main's part:** in main every reflection is already
    clipped to the water squares (`paintReflection` with the water path); a painter test, a float
    on the water square above a land square (`test/widgets/reflection_clip_test.dart`). The
    screenshot's shore fringe (land spilled over the water) is the walls branch `bravo-borders`
    (`border_paint.dart`, R1 soft edges): there the reflection clip must also leave out the
    fringe's path. Not on main; to do on that branch.
- Owner 2026-12-13 (input/bamboo_raft.png, a park): "Bamboo looks like a raft. Please remake this
  to show the bamboo bush".
  - [x] **Done 2026-12-13 (worktree agent):** the standing bamboo (`wide/bamboo_v1`, `_v2`)
    redrawn as an upright clump of canes with leaves, one column wide, two squares tall with a
    rise of 2 (PixelLab pro flash 64 x 176, the lying bamboo as style; v2 its mirror in a lighter
    green); the lying ones were already upright clumps and stay. Old drafts in `replaced/*_r9`.
    Pictures in output/scratch/more78.
- Owner 2026-12-13, on walls round 3 (output/scratch/more79/r2): (1) walls sit exactly on the
  boundary line: the farm wall at row 4 belongs on the line between rows 3 and 4, overlapping row 3
  a little (centred on the line, rising into the square above), not hanging inside the lower room;
  (2) the ladybird walks backwards: its walk faces its direction of travel; (3) the engine room's
  floor opaque, never see-through; (4) the train's walls still look off: "I wanted to see a wall
  like the one on the bottom of row 5, between rows 4 and 5" (the platform/room separators drawn
  as that wall); (5) the Lawn/Path and Path/Playground edges look weird: use the old sawtooth edge
  (as the pond had) for the connection lines between land areas such as lawn/path and
  path/playground. "please install the latest on my phone".
- Owner 2026-12-13: "we can hide the grid numbers on the top and on the right, because the top row objects can protrude vertically. The grid can be left where it is today": the column numbers only at the bottom, the row numbers only on the left; the board stays where it is (no layout shift); the 'Grid numbers' menu switch still hides all; APP-UX-010/APP-GAM-014 updated.
- Owner 2026-12-13: with "Hide grids" off the case list scrolls very laggy ("Do we present a single image, or basically build a bunch of grids when scrolling? Is there any way to optimize this?"). Today each row builds a whole live board (CaseGrid with its painters). Fix: each row's picture drawn once into a small cached image (per case, solved state, heads/letters; no life, no critters, no animation), made lazily off the scroll, a plain placeholder until ready; a memory cap on the cache; measure scrolling before/after (a frame-time test or the profile).
- Owner 2026-12-13: "the filter should be able to filter based on 'From book' check, similar to hide grids": a 'From book' switch in each mode's filter sheet (beside Hide grids) that shows only the cases printed in the books (the ones with the book icon); remembered per mode; the dot on the filter icon while it is on; new English label 'From book' (proposed), every language.
  - Owner, refined: the book filter has three options: "From the book", "Not from the book", "Any" (the default); a three-way choice in the sheet (chips), the dot on the icon when not Any; labels proposed English, every language.
- Owner 2026-12-13 15:34 (input/zorder_bottom.png): "On the bottom row, the car and bed appear in
  front of the wall. These kind of problems keep showing. Please audit the whole z ordering and
  make sure it is accurate." Ruled (multiple choice): a room's bottom wall (incl. along the
  board's bottom edge) is in front of the objects standing against it; the one z-order from back to
  front: floors, soft edges, rooms' back walls (see-through, top of each room), objects row by row
  from the top (each over the walls behind it), front walls (bottom of each room and the board's
  bottom edge), critters, crosses and highlights, heads and their looks always on top. Side walls
  vs an object reaching over the line: pictures first, then ask. Audit every board for it, a test
  per layer pair.
- Owner 2026-12-13: "critters should not appear in squares which have characters placed in them. At most one critter at a time per grid": a critter never lands on, walks onto or appears in a square with a placed person (it leaves if one is placed), and at most one critter is on a board at any time (each grid of a two-grid case counts as its own board).
- Owner 2026-12-13 15:57 (input/hills_mounds.png): the Hills look off (the beach things sit on pale round mounds): ruled the Hills get a rippled dune floor (soft wind ripples and ridges) with the small beach things lying straight on it, no round mounds; "The seagull animation turns its head left and right too fast. It should turn its head slower."
  - Owner: "if the objects are like flip-flops or sand toys, then characters can be on them. If the objects are like driftwood then characters can't be on them": decor on free squares must never look like an obstacle: only small flat things a person could stand on (shells, flip-flops, sand toys, a starfish, footprints); nothing blocking-looking (driftwood, logs, rocks, fences, tumbleweed bushes) as decor anywhere; a check in the decor list (each decor drawing marked flat/standable).
- Owner 2026-12-13: side walls A (an object reaching over a side wall covers the wall's thin cap); an area tab that would cover a head moves to a free corner of its area; the walls (round 4) merged into bravo.
  - [x] **Done 2026-12-13 (worktree agent, final walls round):** side walls A verified and tested (`zorder_test`, fails with option B); a tab that would cover a head moves to a free corner of its area (rule 6 of APP-UX-008, never beside another name; 2104 over a head of the solved packs before, 265 after, none with a free corner; the four audit boards clear, `tab_corner_test`); main's merge through the gates. docs/Borders.md 13.
  - [x] **Done 2026-12-13 (worktree agent):** each picture drawn once into a ui.Image (the still
    board at the row's size times the device pixel ratio, room above for tall first-row
    drawings; `paintStillBoard`, `CasePicture.draw`) and kept in `CasePictureCache` (LRU, 150,
    one picture per slot so a solve or heads/letters change replaces it); one drawn after each
    frame, none during a fling (deferred loading), a faint placeholder and a short fade; the
    Book page and Recent share it. Test-measured (JIT, UI thread only, the Very hard level
    scrolled 40 px a frame): scrolling back over seen rows 5.9 to 2.6 ms a frame (p90 10.5 to
    3.7); first sight about the same (13 to 15 ms; on a phone the image's rasterising leaves the
    UI thread). Not measured on a device (no adb here). `test/widgets/case_picture_cache_test.dart`,
    `test/support/picture_scroll_bench.dart` (by hand).
- Owner 2026-12-13: "the filter should be able to filter based on 'From book' check, similar to
  hide grids", then three options: "From the book", "Not from the book", "Any" (default).
  - [x] **Done 2026-12-13 (worktree agent):** a Book field under "Hide grids", three chips, one
    chosen; kept per mode (`BookOrigin`, `book=yes/no`); the dot while not Any; Clear back to
    Any; English proposed, the other languages agent drafts; APP-UX-040;
    `test/screens/book_origin_filter_test.dart`.
- Owner 2026-12-13: "critters should not appear in squares which have characters placed in them.
  At most one critter at a time per grid".
  - [x] **Done 2026-12-13 (worktree agent):** the resting foot's square is checked too (a perch in
    the square above); `critterFrames` draws one at most; `LifePlan.oneAtATime` leaves out the
    critters' visits that would meet a shower's snail. BoardLife.md; `critters_test.dart`.
- Owner 2026-12-13 (input/hills_mounds.png): remove the pale mounds under the Hills decor; a
  rippled dune floor for the Hills and the desert's dunes with the small beach things lying on
  it; and the rule: decor lies where people may stand, so only small flat things (no driftwood,
  logs, rocks, fences, tumbleweed, twigs). The seagull turns its head too fast.
  - [x] **Done 2026-12-13 (worktree agent):** `floors/dunes` (Pillow, seamless, mean brightness
    213) for Dunes and High Dunes (`decorFloorDrawing`, their floor still sand); the beach decor
    cut out of the mound drawings with no mound, the castle drafts out; the desert's lizard tracks
    and footprints; `decorFlatThings` checked by the test (`tool/pixellab/flat_decor.py`, no
    PixelLab). The seagull's look 560 ms a frame (`Critter.stopMs`, 170 for the rest). Pictures
    in output/scratch/more81.
  - [x] **Done 2026-12-13 (worktree agent), on branch `bravo-borders` (not merged;
    output/apk/walls_branch_r4.apk):** (1) every tall wall across centred on its line (an outer
    face 15 of its 29 art px above it, a lip 9 of 18), except on the board's edge and against a
    car's shell (kept as it is); low edges (fences, bush lines, yard walls) left on their owner's
    side, a choice; (2) the ladybird and the rat (both drawn facing left) mirrored by heading, every
    walker checked (the scarab left: it pushes its ball ahead, walking backwards as dung beetles
    do); (3) no rails between a car's two squares (the engine has no runner to hide them); (4) the
    stations' stone walls across drawn solid as the lip, centred, with a foot shadow; (5) land/land
    edges the toothed band of 3 to 8 px again, the water's curves kept. Main merged first (the
    engine's window renumbered GEN-104; the window seat's window drawn in its wall, B-12 B).
    docs/Borders.md 11; pictures output/scratch/more80/r2/.
- Owner 2026-12-13 (input/zorder_bottom.png): a room's bottom wall, the board's bottom edge too, in
  front of the objects against it; THE z-order written down (floors; soft edges; back walls;
  objects row by row; front walls; critters; crosses and highlights; heads on top), a test per
  pair, an audit of every place; side walls vs an object over the column line not decided: a
  mockup of A (object over the cap) and B (the wall cutting it).
  - [x] **Done 2026-12-13 (worktree agent), on `bravo-borders`:** the edge's lip in front
    (`byLine`), its windows open on the room (no daylight pane); docs/Borders.md 12, ArtStyle 9;
    `border_paint_test` (the sofa's foot behind the lip, inner and on the edge; checked to fail
    with the old order); audit in output/scratch/more80/audit (no wall over a head; the tabs over
    heads and the counter fronts over chins left, earlier rulings); mockup
    output/scratch/more80/side_walls.png (`sideWallsInFront`, off).
- Owner 2026-12-13 (round 4): "we can hide the grid numbers on the top and on the right, because the
  top row objects can protrude vertically. The grid can be left where it is today."
  - [x] **Done 2026-12-13 (worktree agent), its own commit on `bravo-borders` (cherry-pickable):**
    column numbers under the grid, row numbers on its left, the margins kept (no layout shift);
    the switch hides all; APP-UX-010, APP-GAM-014; `ink_test`, `tabs_test`.
- Owner 2026-12-13: "in side_walls.png the walls are somehow doubled. Can't we avoid that somehow?": one wall per boundary: a single wall (one cap) centred on the line between two areas, never one strip per side; at the board's edge one wall, not a wall plus a frame line. Also seen in that picture: the bottom wall shows holes where the car's wheels are (the wall cut around the object): the front wall must be whole.
- Owner 2026-12-13, on side_walls.png: where walls meet at a corner (row 2 col 1, the walls of row3,col1 and row2,col2) the side wall is lengthened to reach the upper wall, so the corner is not clipped; walls cast no shadows at all (the shadow bands to the right of and below walls removed; the rooms keep their overall shade; APP-UX-037 updated).
- Owner 2026-12-13 17:36 (input/water_corner_easy111.png, Detective easy-111, zoomed): "Please check water connections at the corners": where a water area's rounded shore meets two land areas at a corner (grass and path), the foam line breaks into stray white pixels; the shore's curve must close cleanly at three-area corners and against the toothed land edges.
- Owner 2026-12-13 17:38 (input/corner_bench_flipped.png, easy-111): "The L shaped bench looks flipped vertically": the corner bench's drawing does not match its L's corner (its backrest on the wrong side); every L kind's turn drawing must match the corner it occupies (nw/ne/sw/se), backs against the walls/outside of the L; check all L kinds.
  - [x] **Done 2026-12-13 (worktree agent, final walls round):** one cap per boundary, centred, one material (inside only on the board's edge and against a car); the doubling was mostly the wall shadows (removed); the bottom wall's windows on the edge opaque panes, the wall whole. Pictures output/scratch/more82/.
- Owner 2026-12-13 (output/scratch/more80/side_walls.png): where walls meet at a corner (e.g. at row 2 col 1: the side wall of row 3 col 1 and the wall above row 2 col 2) the side wall is lengthened to reach the upper wall, so the corner is closed, never clipped; check every T and L join on the contact sheet.
  - [x] **Done 2026-12-13 (worktree agent, final walls round):** a wall down the board runs to the top and foot of the walls across meeting it (`sideSpan`); every join on output/scratch/more82/contact_sheet_*.png closed.
- Owner 2026-12-13: walls cast NO shadows at all: remove the shadow bands drawn to the right of and below walls (APP-UX-037's wall shadows; the rooms keep their overall shade level); APP-UX-037 updated with the owner's words and its tests.
  - [x] **Done 2026-12-13 (worktree agent, final walls round):** the strips of APP-UX-037 and the foot shadows of faces and lips gone; APP-UX-037 rewritten with the owner's words, `grid_light_test` (no strip drawn).
- Owner 2026-12-13 (input/water_corner_easy111.png, easy-111): "Please check water connections at the corners": where a water area's rounded shore meets two land areas at one corner the foam breaks into stray white pixels and the toothed land edge does not meet it; close the shore's curve cleanly at three-area corners, meeting the toothed edges; check every place's water corners; easy-111 before/after.
  - [x] **Done 2026-12-13 (worktree agent, final walls round):** banks and foam stop at an outer corner's curve, which meets each bank at its depth; toothed land edges taper to nothing at the water; easy-111 before/after at 3, 7.5, 12 s in output/scratch/more82/; `border_paint_test`.
- Owner 2026-12-13 (input/corner_bench_flipped.png, easy-111): "The L shaped bench looks flipped vertically": every L kind draws the turn matching its cells, backs on the outside of the L; a test over all L kinds in the packs; easy-111 after.
  - [x] **Done 2026-12-13 (worktree agent, final walls round):** every L kind's drawing matches its squares (`corner_turn_test`, all ways and drawings); the bench's upward Ls were mirrors of its downward drawings, now those turned a quarter, backs outside (`turnedFromSouth`). For the owner: counters and desks opening upwards show their doors outside (a turn lays sinks sideways); kept.
- Owner 2026-12-13 evening: a solved case reopened shows an empty board, to play again (as now; the tick stays). Wanted: an example of the tall wardrobe over the Kitchen ("thinking to simply regenerate the tall and big objects that are obscuring the things behind"); a walk-through of each minor fault with screenshots, and what the slow first start is.
- Owner 2026-12-13 evening, on the candidate's faults: fix before bravo: the wall between the Station Café and the Waiting Room; the hint letter labels never cover an area name; the first-time start shows a "Loading…" text while the art loads (new copy, every language; once the art is ready the home page appears). Romanian ă and the seagull's leaving are fine (the seagull's slow head turn kept). The tall objects: the owner ticks Regenerate/Keep on output/scratch/more83/tall_objects.html.
- Owner 2026-12-13 evening, the tall drawings (output/scratch/more83/tall_objects.html; choices in
  input/tall_choices.txt): 37 to regenerate lower (rising at most about a quarter square), 15 kept,
  with notes (lantern pole nicer same height; bank teller counter not so dark; skylight fits the
  square exactly; two-seat sofa horizontal; cargo pallets without crates; apartment stairs drawn
  new, today's steps kept for museum/jungle; park bench smaller).
  - [x] **Done 2026-12-13 (worktree agent, round r9):** all 35 lines marked Regenerate redrawn
    (PixelLab Pro Flash, front-on, a low canvas a little larger than the squares), rising 0 to 16 art
    px (trunk stack v2 18); the lantern's head kept on a wrought iron post; the bank teller blank in
    medium oak, its glass 45%; the skylight exactly its two squares (128 x 64); the two-seat sofa
    straight on; the pallets with sacks only; the park bench long and low; new apartment stairs
    (`wide/steps_stairs_h1/h2/v1/v2`) chosen by the area (`areaDrawings`, the Stairwell; the stone
    steps stay on the Balcony, Alley and Roofs); the wrapping table's frames made again. Old drafts in
    sprites/pixellab/replaced/*_r9; `install_art.py`/`install_dropins.py --only`. Pictures
    output/scratch/more85/ (31 boards before/after, `sheet_1..6.png`, `drawings_before_after.png`).
    For the owner: the two wardrobes drawn low may read as sideboards; steps v2 a little narrow (131
    of 192 px).
- Owner, same evening: a sprite pack "sapphire" (C:\Users\stefa\github\sapphire): the good sprites
  the game does not use (no defect), organised in folders by category and theme with meaningful
  names, moved out of ruby; recoverable culled images too; maybe sold on itch.io later.
  - [x] **Done 2026-12-13 (worktree agent), the three fixes:** (1) the station wall: the planner and
    painter had it; the warm stone did not read on the Waiting Room's planks; a solid wall between
    two rooms now has the mockup's pale line, darker face and dark foot (`betweenRooms`); every
    station room pair of the packs walled (test); docs/Borders.md 14. (2) The hint's small letter
    discs move off any area name tab (`smallMarkSpots`; every square of every pack, test).
    (3) "Loading…" over the main page while the art loads on a first start (`LoadingCover`; new
    copy `loadingArt`, English "Loading…", the other languages agent drafts); APP-UX-021.
    Pictures output/scratch/more84/; APK output/apk/bravo_candidate_2.apk.
  - Owner: "The old shitty ones should be deleted. Just the ones from pixellab go to sapphire. Let's ensure some quality": only PixelLab drawings go to sapphire, and only those that pass a quality bar (check_art.py clean, no issues in their .md, matches its name, no other kinds inside); old pre-PixelLab drawings the game does not use are deleted, not packed.
  - Owner, corrected: the only bar for sapphire is that a drawing looks nice, not weird; the checker, its .md issues, matching a name or other objects inside do not matter for the pack (a subagent looks at each and keeps the nice ones; doubtful ones listed for the owner).
- Owner 2026-12-13: the 73 still-used Part B drawings ruled (input/partB_choices.txt, notes win over ticks): keep / move to sapphire / copy and regenerate in the game / delete (and regenerate where marked); "In principle delete the old low-pixel ones." Where a moved or deleted drawing was used (glossary cards, the books' 'What you will see' page, Vintage, generated cases), the game points to a kept or regenerated drawing of the same kind.
- Owner 2026-12-13: the display case (redrawn low) shows a red gemstone, easy to confuse with the ruby: its contents become jewellery that is not a findable object: earrings, bracelets, brooches (the finds include the ruby, necklace, crown, pocket watch, gold coin and diamond ring, so no gems, necklaces, crowns, rings, coins or watches; wristwatches avoided as too close to the pocket watch). A standing rule: no drawing shows a lookalike of a findable object (ArtPipeline lesson).
- Owner 2026-12-13 night: (1) heads drawn inside their rooms in depth order: over the objects
  behind them, behind the walls and objects in front of them ("more realistic"): a mockup first
  (heads in depth order beside today's) before deciding how much may be hidden; (2) people in the
  water bob up and down slowly, as floating, with small circular ripples around the head (each out
  of step); (3) the books after bravo: a plan first (what changed since the last build, art,
  layout, covers, title), then the build from the tagged bravo commit.
- Owner 2026-12-13 22:20 (input/plank_bridge_card.png): the plank bridge is drawn off-centre in its square, and its card shows a different (old) picture: every object is drawn centred in its squares (unless its kind sits against a wall by rule), and its card (long press on the board) shows exactly the drawing on the board (the same variant), the glossary card the kind's board drawing; for every object, not just the footbridge; a test that card pictures are board drawings and a centring check for every drawing.
  - Owner, on the mockups (output/scratch/more87): heads in depth order, capped: a head is drawn behind the walls and objects in front of it, but never loses more than its lowest quarter (beyond that it is drawn on top); Borders.md section 12's z-order amended.
  - [x] **Done 2026-12-14 (worktree agent, bravo final):** a head is behind the front walls and the objects of lower rows rising into it, never more than its lowest quarter (`headsInDepth`, `head_depth.dart`); not in a car, under the glass or on paper; docs/Borders.md 12; `heads_depth_test`. Pictures output/scratch/more88/ (`house_*`, `street_lamp_*`).
- Owner 2026-12-13 (output/scratch/more87/heads_depth_5.png, cat-easy-019): the pier's edge is connected wrongly where the pier's boundary steps (row 1 col 3 to row 2 col 4): the edge curls into the squares instead of following the line; every low edge must follow its boundary exactly, with proper outer and inner corner pieces at steps (rounded as ruled), checked on every place.
  - [x] **Done 2026-12-14 (worktree agent, bravo final):** strips owned below or right mirrored like their corners, outer corners take the ground beyond their curve, inner corners come into the corner point (all `*_round_in.png` made again); docs/Borders.md 15; `border_paint_test`.
  - Owner: heads in depth order (capped), the swimmers bobbing and the pier edge corners go into bravo; candidate 3 goes on the phone meanwhile.
  - [x] **Done 2026-12-14 (worktree agent, bravo final):** swimmers (a person in the water with nothing under it) bob one art pixel on their own pace and phase, with flat rings spreading in four steps round them, one still ring with motion off (`swims`, `swimBobAt`, `ripplesAt`, `paintRipples`); `swimmers_test`; output/scratch/more88/`lake_swimmer_*`, `pond_swimmers_*` at 0.6 and 1.4 s.
- Owner 2026-12-13 23:35 (input/grass_bushline.png, a campsite): "Between adjacent grassy areas we should use the grassy bush. So between campsite and field there should be a bushy wall like there is around the woods area": two areas on the same grass ground (Campsite/Field, Lawn/Garden...) are parted by the low bush line (as the woods' edge), not left open; Borders.md's same-ground rule amended.
  - [x] **Done 2026-12-14 (worktree agent, bravo final):** two areas on one grass or meadow ground parted by the bush line, still a shade apart (`grassFloors`); docs/Borders.md 1 and 15; `border_plan_test` (every Tents/Field pair of the packs).
  - Done 2026-12-13 (worktree agent, round r10): every use re-pointed first (`Art.wideName`: the glossary, the books' "What you will see" page and a way with no drawing of its own show the kind's kept board drawing, `_h1`, else `_ne1`, else the first way's blank; the plank bridge's card and page show `plank_bridge_h` and `_v`; long desk h2 now h1; the Vintage mail sacks and trunk stacks are copies of the shared drawings (GEN-095), its reception desk and till counter take the shared blanks), then 47 files out of the game (the 45 ruled, plus the bank teller's unreachable tall h3/h4) and the old book-only `wide/cargo_net` and `wide/window_seat`; their PixelLab drafts marked not ok so a full install never lays them again. Redrawn low (rise at most 9 art px) by PixelLab: the 10 h2s ruled, tool bench h1 and h2, vanity unit h1 and h2 (the kind had no lying drawing left), the two luggage racks (empty). `test/widgets/art_files_test.dart`: no code, tool or art json names a missing drawing, the removed stay out, every kind of every place has its glossary, book and lying drawings. 142 generations.
- Owner 2026-12-13: the display case drawings show a red gemstone that can be taken for the ruby: redraw their contents as jewellery that is no find (earrings, bracelets, brooches; no gems, necklaces, crowns, rings, coins or watches), low rise kept; a lesson in docs/ArtPipeline.md (no drawing may show a lookalike of a findable object); scan the installed drawings for lookalikes and list them.
  - Done 2026-12-13 (worktree agent, round r10): the four display case drawings (lying and standing; no blanks) redrawn by PixelLab with earrings, bracelets and a brooch; lesson L34 in docs/ArtPipeline.md; the prompts say it. The scan of the installed drawings' descriptions found, left for the owner: the Christmas market stall v2 (a framed picture among its goods), the safe v2 (a key-shaped handle), the two phone boxes (a small crown on top).
- Owner 2026-12-13 (input/plank_bridge_card.png): the plank bridge sits off-centre in its square (shifted left over the grass); every object drawing is placed centred in its squares (but kinds that stand against a wall by rule); a check over every installed drawing; the object card from a long press shows EXACTLY the drawing on that board, the glossary card the kind's main board drawing, never an old or other picture; a test for both over every kind.
  - Done 2026-12-13 (worktree agent, round r10): the bridge's drawing and its placement were centred (content 2 to 62 of 64); what pushed it over the grass is the shore, the land's bank drawn about 5.5 of 64 pixels into the water's square on the bank side only: the bridge is now centred on the water that shows (`BoardObjects._bankShift`, `shoreMeanDepth`). A check over every installed object drawing (`art_files_test`): centred across its canvas, its frames taken together, within two pixels (L turns and the window seat against its wall not measured); it found only the upright fence v1 (at the left edge, now centred). The card on a board now takes its drawings from the board's own layout (`BoardObjects.layout`: variant, blank, turn, mirror, plank bridge way, train nose); the glossary card the kind's board drawing (an L's `_ne1`, not its older first drawing: the kitchen corner counter showed the old one). Tests over every kind of the packs and of every place.
- Owner 2026-12-14 00:02 (input/boat_reflection.png): "Boat should have no reflection if adjacent squares underneath it are not water or outside the grid": a floating object's reflection is drawn only when the square(s) below it are water; none on the last row or above land/shore.
- Owner 2026-12-14 00:05 (input/cafe_window_lizard.png, a beach): "Cafe's bottom left window is not see through" (a window on a side wall drawn as an opaque blue pane: windows are see-through glass on every wall side); "The lizard critter has its shadow too far apart from it so it seems as if it's floating" (walkers' shadows sit right under their feet; check every critter's shadow offset).
- Owner 2026-12-14 00:07: "The dune should have no shadow underneath": ground-level kinds (dune, and likewise rugs, blankets, towels, floor-flat things) cast no object shadow.
- Owner 2026-12-14 00:12: the glossary pictures still show grid numbers on four sides: every glossary/lesson example grid shows numbers only below and on the left, like the board; the "Row and column" card's text becomes "Columns and rows carry numbers, written below and to the left of the grid: columns from the left, rows from the top. ..." (every language; owner approved).
- Owner 2026-12-14: cards opened from a statement's grid word show only their text (no small grid picture, it takes too much height) and the real board highlights the place meant: 'column N' / 'row N' that column or row; 'corner of the grid' the four corners; 'edge of the grid' the edge squares; 'same row / same column' and similar the row or column meant; and look for more such words (owner: "look for more things like these"). Opened from the menu's Glossary (no board), the cards keep their small grid picture.
- Owner 2026-12-14 00:20 (input/corner_sofa_flipped.png, a house's Living Room): the corner sofa is still drawn upside down for its corner (its back on the wrong side); the earlier fix covered the corner bench only: every L kind, every corner direction, checked by eye on a rendered sheet.
- Owner 2026-12-14 00:22 (input/kitchen_L_offset.png): the L kitchen counter is drawn shifted (and likely flipped), so row 3 columns 1-2 look free though nobody can stand there: every object's drawing must visibly cover exactly the squares it blocks (no free-looking floor on a blocked square, no drawing over a free square); check all multi-square kinds.
  - Done 2026-12-14 (worktree agent, bravo final round): straight drawings only. 346 of the 417 two- and three-square drawings stretched over their squares by `tool/pixellab/fill_footprints.py` (ends to 3 art px, a lying one's top to 2 below its squares), the bus v2, park bench v2 and steps v1 standing redrawn by PixelLab (18 generations); `footprint_art_test` holds them to 6 px (rafts, window seat left; surfboard and lane rope lying along only). Contact sheets output/scratch/more91/. The L corners (the kitchen counter's offset and flip) are not done in this round.
  - Done 2026-12-14 (worktree agent, bravo final 3): the L corners. 60 L drawings (kitchen corner counter, corner sofa, bench, desk, cafe counter, hedge, flower bed, flower bed frames with them) remapped piecewise by `tool/pixellab/fill_ell_footprints.py`: outer edges to 3 art px of their squares' sides, the leg's and the arm's inner edges onto the line between the squares, a tap above the back as a small rise; the kitchen counter's se and sw drawings (top arm half a square low, the screenshot's) now fill their three squares. Turns unchanged and checked by eye (backs outside). `ell_footprint_art_test` holds every L drawing to 6 px; fence and reeds left (thin, loose). Sheets output/scratch/more92/ (`L_sheet_after.png`, `tool/`). Known: the teal corner desk se2 keeps its chair in the free square.
- Owner 2026-12-14 00:26 (input/beside_same_area.png): "Why is 'beside the plank bridge' not valid on the Path?" (beside counts only within the same area). Ruled: keep the rule and explain it: the hint step names it when a neighbouring square lies in another area ("the Path is another area, so its squares are not beside it"), and the 'beside' glossary card says "in the same area" plainly; every language; no case changes.
  - Owner, refined: a 'beside' statement gains ", in the same area as the <object>" only where it matters: when the object (any one of that kind on the board) borders another area a person could stand in; otherwise the statement stays as now ("She was beside a plank bridge, in the same area as the plank bridge."); same for 'not beside' and 'on exactly N sides' where sensible; every language; the books follow; no case changes (wording only).
  - Done 2026-12-14 (worktree agent, bravo final round, GEN-106): the statement adds ", in the same area as the plank bridge" where an object of the kind borders another area one can stand in (`besideCrossesAreas`), for beside, not beside and on exactly N sides; the hint step says "The **Path** is another area, so its squares are not **beside** it." (`besideOtherAreas`); the card says "in the same area; across an area's border it does not count". Every language (agent drafts: "in the same area" without the object's name outside English). No case changes.
- Owner 2026-12-14: "Generate a random case" uses the filter's location (and size) when a filter is set in that mode's list, otherwise as today; random cases appear in Recent, and Recent's rows look like the book page's rows, with the small board picture (the cached pictures).
  - Done 2026-12-14 (worktree agent): the button (and "Generate another") draws the place among the filter's places and the grids among its sizes of that level (GEN-105; a field leaving nothing is let go; no filter, as before; no pack changes); a case made ahead is taken only when it passes. Random cases were in Recent already; tested with a filter on, reopened from Recent. Recent's rows are the Book page's cards: the board at 112 px (cached, solved when solved), name over mode and place, the find or the half-done hourglass (APP-UX-040, APP-UX-042). Picture output/scratch/more90/recent_1.png.
- Owner 2026-12-14 00:35 (input/ski_chairs_summit.png): the ski chairs on one lift are two different drawings: one drawing (same style, same facing) for every chair on a lift; the Summit's border marked by a rope line on small orange posts (low edge, as ski-area boundaries), between the Summit and the other snow areas.
- Owner 2026-12-14 01:17 (input/snowbank_small.png): "Snowbank should be bigger, I get the impression characters can be there": the lying snow bank fills only a thin strip at the bottom of its two squares; it must fill its squares (the cover-exactly-its-squares rule).
- Owner 2026-12-14 00:02 (input/boat_reflection.png, a forest lake): "Boat should have no reflection if adjacent squares underneath it are not water or outside the grid": a floating object's (and a swimmer's or a person on a float's) reflection only where the square directly below it is water; none on the board's last row, none above land or the shore; a test.
  - [x] **Done 2026-12-14 (worktree agent, bravo final):** a float's or a person's reflection only where every square directly below is the same floor (`floorBelow`); `swimmers_test`.
- Owner 2026-12-14 00:05 (input/cafe_window_lizard.png, a beach Café): (a) "Cafe's bottom left window is not see through": windows on every wall side are see-through glass (the floor behind shows through, as the top walls' windows); check side and bottom walls' windows everywhere; (b) "The lizard critter has its shadow too far apart from it so it seems as if it's floating": every walker critter's shadow right under its feet (lizard, crab, rat, hedgehog, frog, snail, ladybird...); tests.
  - [x] **Done 2026-12-14 (worktree agent, bravo final):** (a) every window seen through (top faces, inner lips, walls down the board, whose opening was a solid sill) is glass: a pale sheen and two streaks over the floor beyond (`_glass`); the edge's bottom windows stay opaque panes as ruled; (b) the crawlers drawn from above (gecko, crab, ladybird) cast their shadow under the middle of their body (`seenFromAbove`); `critters_test`. The Café rebuilt in output/scratch/more88/`cafe_window_*`.
- Owner 2026-12-14 00:09 (input/pier_edges_2.png, a generated beach): the pier's rail curls at a one-square neck and at a step, and runs along the pier's edge against the sand too: only against water (the piles); against land as Borders.md's table says.
  - [x] **Done 2026-12-14 (worktree agent, bravo final):** rebuilt as `test-pier-neck` (a generated case, in no pack); the neck and the step follow their lines; against land the deck has its plank without piles (`deck_land_edge`, docs/Borders.md 3's DECK/land rows); output/scratch/more88/`pier_neck_*`.
- Owner 2026-12-14: "The dune should have no shadow underneath": the dune and the other flat, ground-level kinds (rugs, picnic blanket, towels, mats, the piste...) cast no object shadow; a test listing them.
  - [x] **Done 2026-12-14 (worktree agent, bravo final):** the dune, the snow bank and the snow pile join the flat kinds (rugs, mats, blanket, towels, air mattress, ...); the Piste is an area with no shadow; `flat_kinds_test` lists them.
- Owner 2026-12-14 (approved copy): the small example grids of the glossary cards and the lessons show the numbers like the board: columns only below, rows only on the left; the "Row and column" card: "written round the grid" becomes "written below and to the left of the grid" (and the same in the other nine languages, agent drafts); tests.
  - [x] **Done 2026-12-14 (worktree agent, bravo final):** the glossary's small grids number columns below and rows on the left; 'Row and column' says "written below and to the left of the grid" in the card and the books, the other nine languages agent drafts; `rowcol_numbers_test`.
- Owner 2026-12-14 00:20 (input/corner_sofa_flipped.png): the corner sofa is still drawn upside down for its corner (backrest inside the L); every L kind in all four ways with its backs on the outside; a sheet of every L kind in the four corners; a test over the mapping.
  - [x] **Done 2026-12-14 (worktree agent, bravo final):** the corner sofa opening to the top left is its downward drawing turned (backs outside), as the bench; every other L kind checked in the four corners (output/scratch/more88/L_sheet.png, before and after); `turnedFromSouth` by way; `corner_turn_test`.
- Owner 2026-12-14 00:22 (input/kitchen_L_offset.png): the kitchen corner counter sits low, so its top squares look free though "Nobody can stand there": every object's drawing visibly covers exactly the squares it blocks (a rise of at most 16 px excepted); check every multi-square kind; a test that each drawing's footprint matches its cells.
  - [x] **Done 2026-12-14 (worktree agent, bravo final):** every unturned L drawing laid so that what shows of it starts at most four art pixels below its squares' top and stands on their foot (stretched down the board when drawn low; the kitchen counter's top squares now covered); `corner_turn_test` checks every L kind. Not done: the straight two- and three-square drawings, many of which start 10 to 50 art pixels below their squares' top (front views drawn low); a list for the owner in the report, a stretch of those would distort them.
- Owner 2026-12-14: a glossary card opened from a word of a statement on a case (column N, row N, corner, edge, same row or column...) shows only its text, no small grid, and the board under it lights the squares meant; from the menu's Glossary the cards keep their small grids; widget tests.
  - [x] **Done 2026-12-14 (worktree agent, bravo final):** column N, row N, a corner of the grid and the edge in a statement light their squares and the card shows only its text (`gridWordSquares`, `showTermLit`); from the Glossary the card keeps its picture; `grid_words_test`, `object_lit_test`.
- Owner 2026-12-14 (input/beside_same_area.png): "beside" counts only in the same area: a hint step for beside, "not beside" or "on exactly N sides" that leaves out squares of another area says so ("The Path is another area, so its squares are not beside it."); the 'beside' card says it plainly; and the statement gains ", in the same area as the <object>" only where an object of that kind has a neighbouring square of another area where a person could stand (an engine function, tested); every language (agent drafts); no case changes.
- Owner 2026-12-14 00:35 (input/ski_chairs_summit.png): (a) the chairs of one ski lift show one drawing, same style and facing; (b) the Summit's border with the other snow areas (Piste, Car Park) is a rope on small orange posts (a low edge, matching the Piste's poles), by the border planner; tests.
  - [x] **Done 2026-12-14 (worktree agent, bravo final):** every ski chair shows the first drawing (`oneDrawingKinds`); the Summit roped off with `marker_poles`; `variants_test`, `border_plan_test`.
- Owner 2026-12-14 (input/snowbank_small.png, a frozen lake): "Snowbank should be bigger, I get the impression characters can be there": the snow bank, lying and standing, visibly fills its squares (a heap of snow over the whole footprint, low rise allowed).
  - [x] **Done 2026-12-14 (worktree agent, bravo final):** laid like the Ls, its visible part stretched down the board to fill its squares from four art pixels below their top to their foot (`BoardObjects.heapKinds`; no generation spent); `corner_turn_test` checks it lying and standing.
- Owner 2026-12-14: the 'beside' card text approved ("...directly above, below, left or right of the object, in the same area; across an area's border it does not count..."); the straight two- and three-square drawings that start below their squares' top are fixed before bravo (each covers its squares).
  - Done 2026-12-14 (worktree agent, bravo final round): the lying snow banks stretched up to 2.2 times to fill their squares, with every other straight drawing (see the footprints entry above); output/scratch/more91/footprints_11.png.
- **Owner 2026-12-14 ~02:40 (input/18-25.jpeg), "specify, clarify, implement and test":**
  - 18: the platform floor too detailed (objects hard to tell apart): regenerated dimmer with little
    detail; floor tiles in general low-detail; snow behind the window between Platform 2 and the
    Waiting Room must be the Waiting Room's floor; every lamp flickers (R2C1 and R4C4 did not);
    R1C1's door sits lower than the wall on R1C2 (door and wall at the same level).
  - 19: the woods floor likewise dimmer and less detailed; the Piste needs no orange poles
    around it now that the Summit has its rope line.
  - 20: falling snow drawn behind walls and only over outdoor/ice areas (not between Santa and
    the wall behind him); outside the window on R1C3 the page's white background, not pink; the
    winter lake's "Island" area name checked and a better one proposed.
  - 21: cats get common cat names in each language (looked up online), else their breed's name
    (amethyst's cats level has breeds translated), matched to the heads.
  - 22, 23, 25: unclear where adjacent rooms on the same floor end ("Sala de sport"/"Sala
    festivă", "Prova"/"Punte"): more floor styles, adjacent areas never share one.
  - 24: apartment buildings get interior staircases (the red-carpet grand stair kept in the
    sprites, not used there); its size (squares) must read clearly.
  - [x] **Done 2026-12-14 (worktree agent, bravo final 4):** 18 the snowy path (platforms) and 19
    the snowy forest (woods, island) redrawn calm by PixelLab, the busiest other floors (straw,
    meadow, metal, rock, forest) at half their contrast, cobbles redrawn (`calm_floors.py`; every
    floor over 115, seamless; ArtPipeline L36); a window in a room's front wall shows the room's
    floor; every light kind flickers (the black lantern had four flame pixels and the street,
    floor and reading lamps none: their light is tinted in three frames, `lightFrames`); a
    room's wall on one line keeps one level (the Station Cafe's door with its wall). 19 the
    Piste's poles removed. 20 rain and snow fall behind the walls (`wallBands`); an edge window
    opens on the mode's page colour; "Island": a proposal for the owner below. 21 cats named by
    letter and sex in every language (`catCast`, `<lang>_cat_names.dart`; no pack change; the
    books still show people's names). 22, 23, 25 floor styles: wood, carpet, tile, stone, metal,
    deck, Christmas carpet and straw have two or three drawings, touching areas never share one
    (`floorStyles`, `floor_styles_test`). 24 the Stairwell's plain staircase
    (`wide/steps_apartment_*`), the red-carpet stair kept unused. Pictures output/scratch/more93/;
    APK output/apk/bravo_final_4.apk. PixelLab 48 generations. docs/Borders.md 16, docs/Art.md 22.
  - **For the owner (20):** the frozen lake's "Island" is placed anywhere by the layout, so it
    touches the board's edge and the huts and is seldom ringed by ice: "Pine Point" (a point is
    land running into a lake, joined to the shore; its pines, rocks and logs fit) is proposed;
    not renamed (not a data mistake: a name to choose).
- Owner 2026-12-14: cat names approved (Romanian list to be shown for a native check); the winter lake's "Island" renamed "Pine Point" (every language); where a beside statement already names 'the X', the same-area phrase is ", in its area" ("She was beside the round rug, in its area."), with 'a X' it stays ", in the same area as the X".
  - [x] **Done 2026-12-14 (worktree agent, bravo rc):** "Pine Point" in every language (agent
    drafts; Romanian "Promontoriul cu pini"), the Christmas pack and the book cases made again;
    ", in its area" after "the" in every language (GEN-106); the Romanian cat names in
    output/scratch/ro_cat_names.txt for the native check; APK output/apk/bravo_rc.apk.
- Owner 2026-12-14: Romanian cat names Bianca, Ema, Ionuț, Iris, Jasmina, Jimmy to change (too human / unfit); every language's cat names reviewed with ChatGPT (typical, gentle pet-cat names in that language, the right letter and sex, not people's names).
  - [x] **Done 2026-12-14 (worktree agent, bravo rc2):** every language's cat names reviewed
    with ChatGPT in two rounds (docs/features/Translation.md, "Cat names"); the Romanian six
    replaced (and ten more), the English (UK) keys too (Ellie, Freya, Gracie, Josie, Alfie,
    Dexter, Ernie, Freddie, George, Harvey went); no pack or book change; the ten lists in
    output/scratch/cat_names_all.txt; APK output/apk/bravo_rc2.apk. Left: the owner's look.
- Owner 2026-12-14: the three door pictures on the main page redone as tiny board scenes in the game's art with real heads, each showing its rule: Detective two people on separate rows and columns (one in a room beside its door, one outside) with faint row/column tints; Cats a cat on the bank beside water, not in it; Christmas Frosty outdoors in the snow by a village street; gently animated (ripples, falling snow, a flickering lamp), still with reduced motion.
  - [x] **Done 2026-12-14 (worktree agent):** each mode door shows a 3 x 4 board drawn by the board
    itself (`DoorScene`, `lib/data/door_scenes.dart`, `CaseGrid.scene`: faint lines, no names, no
    crosses, no numbers) in the 192 x 128 of the drawn doors: Anna in the Living Room by its door and
    Ben in the Garden, their rows and columns washed gold and blue; a cat on the meadow at a pond with
    a duck; Frosty on the snowy village lane under the Bakery's door, a fir tree, a lantern, a sledge.
    Lamp, ripples, duck and snow live; still with reduced motion. Pictures in output/scratch/more94;
    APK output/apk/bravo_rc3.apk. The drawn doors `ui/door_*` stay in the bundle, unused.
- **Owner 2026-12-14 ~20:15 (input/26.jpeg to 45.jpeg, phone screenshots of bravo rc3), "specify, clarify, implement and test". RESUMABLE BLOCK: written while the owner was short of credits; work may stop mid-way and resume. Each issue is R26-n, independent unless it says so. Status marks: `[ ]` open, `[?]` waits on an owner answer, `[~]` started (see output/progress/issues26.md for where it stopped), `[x]` done. Whoever works on it updates the mark AND output/progress/issues26.md after every step, and commits each green step (gates as in CLAUDE.md). Board crops of the screenshots: output/scratch/issues26/.**
  - [x] **R26-1 Windows show what is behind them (26, 27, 30, 32, 38, 39, 43).** The bravo-final `_glass` fix (a pale sheen and streaks over a fill) still reads as an opaque pane: in 30 the bedroom's bottom window is a flat pink block, in 32/38 a pale block, in 39 the three windows have three different shades. Wanted: the pane is a hole in the wall with a light glass tint, through which the real rendered pixels behind it show: floor texture, objects (26: the bookcase of the Hall above the R5C2 window), critters, heads; same look on every wall side (top, bottom, left, right) and every place. Test: a golden/pixel test that a window's pixels equal the scene behind it blended with the tint; a sheet of every window side in output/scratch/.
    2026-12-15: a window shows the floor AND the objects and critters of the square behind it, under a light tint (top walls: shifted as the floor is, `BorderPainter.behind`, `paintOnSquare`); side walls and front walls are holes over what the board drew there. Owner 2026-12-15, by pictures: "Nothing shifted": the pane shows what really reaches into it at its own place (objects, critters; heads on top as everywhere), else the floor behind (output/scratch/more98/unshifted_*.png). Done.
  - [x] **R26-2 Critters behind walls and objects; never floating (26).** The mouse at R5C5 is drawn over the front wall, and its shadow sits too far below it (it floats). Wanted, first: a walker's shadow right under its feet (the lizard fix of bravo final did not cover the mouse/rat: check every walker); a critter is drawn in depth order, so a wall or object lower on the board hides it, and through a window (R26-1) it is seen. OWNER ANSWER (2026-12-14): critters prefer squares with no object and walk in the middle of the square, and are drawn in depth order (walls and lower objects hide them; a window shows them).
    Done 2026-12-15: the critters are drawn with the objects in depth order (after the walls and objects of their row, before those below; `paintCritter`, CaseGrid `crittersAbove`); walkers keep to free squares (as before) and walk in the middle of the square, their shadow at their feet (`walkerGround`, 22 of 32).
  - [x] **R26-3 No chair right in front of a sofa (27).** A dark red armchair stands on the square directly below (in front of) the long green sofa at R1C1-2, and two different armchair drawings share one room. OWNER ANSWER (2026-12-14): the square directly in front of a sofa's seat side stays free of anything that stands up (chairs, tables...); a flat thing such as a rug may lie there (e.g. a rug in front of a sofa is good). Generator rule plus a test over every pack; changes the packs.
    Done 2026-12-14: no standing thing in front of a sofa's seat (`sofaFrontFault`, lib/gen/gen_scene.dart; a rug may lie there); attempts per slot 1500 -> 4000; every pack made again; test/gen/sofa_front_test.dart.
  - [x] **R26-4 No plants on the Roofs (28, Cats, area 'Roofs', lib/data/cats.dart:487).** Potted plants stand on the roof tiles. Replace them on the Roofs with roof things: a TV antenna and a satellite dish (no cat can sit on either: `sit: false`), keep the chimneys; new PixelLab drawings (the art rules of docs/Art.md: drafts for the owner). The Roof Terrace (31) may keep its pot plants (a terrace, not a roof). Changes the Cats pack: regenerate and say so.
    Done 2026-12-14: the Roofs hold a chimney, an 'aerial' and a 'satellite dish' (PixelLab drafts, objects/aerial, objects/satellite_dish), no plant; names drafted in all languages, read by no native speaker.
  - [x] **R26-5 Tulips are tulips (29, 33).** The area is 'Tulip Beds', shown "Tulip Garden" (lib/engine/lang/en/en_gb.dart:157, lib/data/cats.dart:194), but the L flower bed and the beds drawn hold round five-petal flowers (red, yellow, purple), not tulips (cup-shaped, pointed petals on a straight stem). OWNER ANSWER (2026-12-14): keep the name, redraw the flower beds (every way, the L and the straight ones, the Tulip Garden's beds) with TRUE tulips: cup-shaped blooms of pointed petals on straight stems with long blade leaves, red, yellow and purple (PixelLab, drafts for the owner; compare with a reference before installing). Either way: write what each planter/flower bed drawing contains (the flower, its colours) in the drawing's description md (docs/Art.md rows / the PixelLab spec of the kind), and check every kind named after a plant against its drawing.
    Done 2026-12-14: the four L flower beds redrawn with true tulips (PixelLab, two drawings mirrored; the old beds and their sway frames in sprites/pixellab/replaced/flower_bed/). The planters hold herbs, not tulips, and stay.
  - [x] **R26-6 No log piles in the Cellar (31, 34; Cats house, lib/data/cats.dart:334 'Cellar'; also settings.dart's log piles).** A flat's cellar with firewood makes no sense. OWNER ANSWER (2026-12-14): BOTH, for variety: a 'Basement' (crates, storage boxes, shelves, maybe a stair) and a 'Wine Cellar' (wine racks, barrels) as two area options of the flats; the generator picks one per case. New names are player-facing copy in ten languages: propose the wording (before/after) to the owner first; new kinds drawn by PixelLab as drafts. Log piles stay only where firewood fits (cabin, campsite, farm, shed): list every area that holds one and check it. A rename is player-facing copy in ten languages.
    Done 2026-12-14: the flats' Cellar gave way to a Basement (crates, boxes, shelves, ladder, candle) and a Wine Cellar (barrels, shelves, a new wine rack, PixelLab draft), one a case (`eitherAreas`); names as approved wine rack named in every language (drafts, no native reader). Cats pack made again.
    Owner 2026-12-14: names 'Basement' and 'Wine Cellar'; the other nine languages still to be proposed.
  - [x] **R26-7 Small things stand on a free part of a counter (32, 41, 44).** The teapot is drawn on the sink basin of the kitchen corner counter. Every drawing that carries tops (`kindTops`, lib/widgets/board_objects.dart ~450) gets its own defined spots (connection points, in drawing pixels) where a top may stand: the counter's flat worktop, never the sink, hob or an edge; documented with the drawing; a test that every top spot of every drawing lies on its worktop (opaque, flat colour) and not on the sink region.
    Done 2026-12-14: spots set by hand off the sinks and hob (tool/make_top_spots.py FIXES); a test holds them.
  - [x] **R26-8 Platform benches narrow and centred (35, the Station).** The platform bench stands against the yellow line at the square's right edge. On platforms: a narrow bench (a slim seat, about half a square deep), centred in its squares. New drawing if needed (PixelLab, draft).
    Done 2026-12-14: the park bench standing is slim (34 of 64) and centred in its squares (old in sprites/pixellab/replaced/park_bench_v1_wide.png).
  - [x] **R26-9 What went wrong with the L shapes (36, 39, 44, 45).** 36: the kitchen corner counter of the campsite's kitchen is broken: sink floating at the top edge, a dark cabinet block stretched under it. 39/44: the corner sofa (cabin's green one, the house's pink one) looks deformed: cushions doubled, seat lines broken, arms in the wrong place. 45: the pink corner sofa sits right but lacks its ink contour lines. Prime suspect: `tool/pixellab/fill_ell_footprints.py` (bravo final 3), which remapped 60 L drawings piecewise, and the turned drawings of the corner sofa fix. First write the analysis (which step broke which drawing, before/after pictures per L kind, per corner) in output/progress/issues26.md, then fix: an L drawing is made whole for its footprint (one PixelLab drawing per way, or turned/mirrored whole, never cut and stretched in pieces), with a 1-px ink outline like the other objects. A sheet of every L kind in the four corners for the owner.
    Owner 2026-12-14: keep the plain new corner bench for now.
    Done 2026-12-14: tool/pixellab/compose_ells.py makes the sofa, bench and counter Ls whole; output/scratch/more93/ell_fixed.png (drafts).
  - [x] **R26-10 Objects fit their area (37, and "timelines").** A lounge corner bench stands in the Gym. Every kind gets a list of the area types it fits (gym: benches, mats, ball carts, nets; living room: sofas, armchairs...) and, for the coming History mode, the eras it fits (modern, Victorian, Roman...: an `eras` field, modern by default). First a proposal table (kind -> area types, eras) in docs/Settings.md for the owner to approve, then the generator places a kind only in an area it fits; a test that no pack places a kind outside its list. Changes the packs: regenerate and say so. Ties to R26-6 (log piles), R26-4 (roof plants) and R26-3.
    Done 2026-12-15 (owner's answers): the strict table applied as reviewed; the corner bench kept in the Bakery and the Gallery; also out: school desks from the post rooms, candles from three workshop rooms, the deck hatch from the Pier, the deckchair from the Bow; the bicycle stays in the Stairwell; every kind 'modern'. test/gen/sofa_front_test.dart; every pack made again.
    2026-12-14: draft table in docs/Settings.md, reviewed by ChatGPT (output/translation/ai/r26_10_review.md). WAITS ON THE OWNER's approval of the reviewed list before the generator changes.
    Owner 2026-12-14: the first draft of the table is strict; every kind marked modern only (eras filled with History mode).
  - [x] **R26-11 Adjacent wooden floors turned (40, 41).** The Cabin and the Bridge (40), the Bridge, Deck and Cabin of the boat (41) are wood planks running the same way. Where two areas on a wood floor touch, one has its planks turned 90 degrees (as well as the `floorStyles` choice of bravo final 4); same for any striped floor. Test in `floor_styles_test`.
    Done 2026-12-14: two touching areas in planks (wood, deck) run their planks two ways (`plankTurns`, floor_styles.dart); only where three touch one another can two match.
  - [x] **R26-12 Door drawn as wall (42, the museum).** Between the Hall and the Gift Shop (R2C1/R3C1) and between the Cafe and the Hall (R4C3/R3C3) the door shows the wall's pattern instead of the blue-grey door; every door between two indoor areas drawn as a door (lib/widgets/border_plan.dart). Find why these two lost it; a test on that case.
    Owner 2026-12-14: "the top edge of the wall, it's brick, whereas it should be the same material (other than brick) for the door." Done: the wall's cap over a closed door is in the door's colour (border_paint.dart `_door`).
    Asked 2026-12-14: in 42 both places show small blue double panels in the wall; is the fault that the panels are mostly hidden behind the wall, or something else?
  - [x] **R26-13 Lamp light stops at walls (43).** The floor lamps of the Hall (R1C2, R1C3) light the Garage and the Bedroom across the wall. A light's glow is clipped to its own area (or room), and through a window only as a faint spill if at all. Test: no light pixel past a wall.
    Done 2026-12-14: a lamp's light and glow stay in its own area; daylight still goes through a door.
  - [x] **R26-14 Corner sofa with contour lines (45).** Part of R26-9: the redrawn corner sofa has the ink outline of the other furniture.
- [x] **Owner 2026-12-14: "could you please check why the old critters are shown (bird, snail) instead of the new generated ones?"** Cause: the PixelLab frames `sprites/pixellab/anim/life_{bird,snail,butterfly,bee}*` were never installed; tool/pixellab/install_dropins.py kept the creatures' 2026-12-11 frames (docs/Art.md 14). Compare: output/scratch/more94/critters_old_new.png. Owner: all four new, small like now. Done 2026-12-14 (tool/pixellab/install_first_critters.py; drafts).
- [x] **Owner 2026-12-14: corner bench (every way) and corner sofa ne1/nw1/ne2/nw2 "have the wrong perspective... seen from up top, whereas they should be seen from the same perspective, above, and front. Please draw using MCP."** Done: four PixelLab drawings (sprites/pixellab/raw_r26/), mirrored for the other ways, fitted whole (tool/pixellab/compose_ells.py); sheet output/scratch/more93/ell_fixed_v2.png. Their seats are narrower than a square, so the floor shows inside the L (left out of ell_footprint_art_test). Drafts.
- [x] **Owner 2026-12-15 (R26-10 answers): "lifeboat from the deck, it looks odd, perhaps we can think of other things to have on the deck. The lifeboat looks like a regular boat."** The lifeboat is off the Deck (done); what else could stand on the Ship's Deck is to be proposed to the owner (e.g. a coil of rope, a life ring on a stand, a ventilator funnel, deck lockers), drawn by PixelLab as drafts. Done 2026-12-15: rope coil, life ring and ventilator funnel (see the walk-through entry below).
- [x] **Owner 2026-12-15: the roof object is 'aerial' in UK English** ('antenna' in US English).
- [x] **Owner 2026-12-15 (input/46.jpeg): "it sounds weird if we say for each 'beside' ... that the character was 'in the same area'. Especially when there are 2 lamps."** Asked: wording only. Done: only a crossing (footbridge, plank bridge) says its area (`crossingKinds`, GEN-106 amended).
- [x] **Owner 2026-12-15 01:43 (phone screenshot, a town's Square, garden bench R2C3): "The garden bench appears to be overlaping the wall. It should be displayed behind the wall."** Done: the bench's arms lay over the walls beside it (the Shop's and the Cafe's); the walls down the board now stand in front of the objects of their row (`sideWallsInFront`, option B of the 2026-12-13 mockup, output/scratch/more80/side_walls.png).
- [x] **Owner 2026-12-15 (walk-through): the Ship's Deck gets a coil of rope, a life ring on a stand and a ventilator funnel** (PixelLab drafts, one square each). R26-1: windows show everything behind (floor, objects, critters, heads). R26-2: now. School desk in the post rooms: shown the pictures (output/scratch/more95/school_desk.png), the owner said "Put it back" (done: an office desk there).
- [x] **Owner 2026-12-15 08:07 (phone screenshot, the beach's Pier/Cafe, a till counter on row 4): "The objects on the checkout counter appear to be behind the wall that is behind the checkout counter ... Or maybe simply cropped somehow. These should not be cropped."** Done: the tops are stepped down below the wall at the table's top, where `paintLayout` clips them (board_objects.dart `_topRects`).
- [x] **Owner 2026-12-15: "Once you're done please use a subagent to analyze this z ordering and make sure that everything is in order. Please make sure that this is specified and the docs are up to date."** After R26-1/R26-2: a subagent audits the board's draw order (floors, walls across/down, objects, tops, critters, windows, shade, heads, tabs) against code, tests and docs (docs/Borders.md 12, docs/ArtStyle.md, docs/features/BoardLife.md), and the docs are brought up to date.
  2026-12-15, the audit: docs done (Borders.md 12 rewritten as one list of 24 layers with 12.2 to 12.5; ArtStyle 9, BoardLife 1 and 13, APP-UX-008, APP-UX-043; History.md). No layer drawn out of the ruled order found. Left for code (not done, docs-only audit):
  - [x] Stale code comments (fixed 2026-12-15): `case_grid.dart` ~1092 (the order list: no critters, doors "after the glass") and ~1155 ("walls down the board here, under every object"); `border_paint.dart` ~40 (`sideWallsInFront` "Not decided ... off") and ~941 (`byLine`: "one down the board ... with the top line of its row"); `test/widgets/side_walls_mock_test.dart` header ("A, as built") and its tearDown setting `sideWallsInFront = false` (only with RUBY_SHOTS, own isolate: harmless, but wrong default).
  - [x] Tests missing per pair (docs/Borders.md 12.5): a critter under a lower row's object or front wall and over its own row's objects (zorder_test only checks it after the first object); the shade between objects and heads; the weather between heads and crosses; a window in a front or side wall showing a critter. Owner 2026-12-16 (multiple choice): write them now, before bravo. Done 2026-12-16: zorder_test (the critter row by row, among the objects above and below and the front walls; the shade; the rain between heads and crosses), front_window_test (a front wall's window shows the sofa behind, the whole wall hides it; a side wall's window takes the floor's colour). The cables stay unpinned.
  - [x] Window copy (`paintOnSquare`): the object behind is drawn without its car bob, float lift or `ridden` state, so in a bobbing car or on a seesaw the pane can differ from the board by a pixel or a tilt. Owner 2026-12-16 (multiple choice): fix before bravo (the pane copies the bob, lift and ridden state exactly). Done 2026-12-16: `paintOnSquare` takes the board's `ridden` and shift (car bob, float lift), one shift for both; window_copy_test (pixel for pixel).
- [x] **Owner 2026-12-15 (two screenshots, a tap on the tree and its card): "Can you please display consistently ... nobody can stand there? We have at the bottom hint nobody can be there."** Ruled: "Nobody was there." on the tap and the card, every language (agent drafts outside English).
- [x] **Owner 2026-12-15: build numbers.** Ruled "Auto build number": the build is `git rev-list --count HEAD` (tool/build_release.ps1, docs/process/Releases.md); the version name stays in pubspec.yaml.
- [x] **Owner 2026-12-15: "When pressing back from a game, the most recent played game should show the magnifying glass over the question mark if not finished."** Owner 2026-12-16 (multiple choice, own words): "only the last played, but pulsating magnifying glass over the question mark": only the case just left, if unfinished, gets the glass, pulsing (still with reduced motion, APP-UX-020); other started cases keep their plain mark. Before bravo. Done 2026-12-16: `ui/mark_last` (agent's draft, `tool/draw_last_icon.py`), `StartedMark(last:)`, `Recent.isLast`; the lists and the Recent page; started_mark_test; APP-GAM-012.
- [x] **Owner 2026-12-16: "Can you please open subagents to clarify the following?"** Answers (multiple choice): this pass committed and pushed once the gates are green; History: all twelve places, report only (no PixelLab, no code), into output/history_audit_2026-12-16/; the audit on the emulator, a report with screenshots plus safe fixes on a branch for the owner to judge, copy and design choices back to him as multiple choice.
  Done 2026-12-16 to 18: H1 and H2 reports (output/history_audit_2026-12-16/), the owner's answers there; E1 the player audit (output/audit_2026-12-16/) and its four fixes (64ed0ee2).
  - [x] H1 "are the other areas in history mode ready to be generated? Like do we have their arrangement, and placement concepts done?" A subagent audits docs/drafts/History.md (the twelve places), History_questions.md and history_research against what the generator needs (areas, kinds, map rules, neighbours, 13.3), and reports place by place what is ready and what is missing. Report only. Done 2026-12-16: output/history_audit_2026-12-16/H1_readiness.md (none generable yet; History.md behind rounds 6 to 9; 12 questions for the owner).
  - [x] H2 "are all the prompts of the images to be done in history mode clear and defined, and do they fit the place / time setting?" A subagent checks every History drawing's prompt (docs/drafts/History.md, the Castle pilot, docs/ArtSpecPixelLab.md, L28 to L30) for clarity and period fit, and reports. Report only, no generation. Done 2026-12-16: output/history_audit_2026-12-16/H2_prompts.md (only the Castle pilot has prompts; fixes listed; 12 questions for the owner).
  - [x] E1 "once the last commits are in after this pass, and in parallel with 1 and 2, can you please begin an exploratory testing auditing the gameplay and UI from a end user's / player's perspective?"
- [x] **Owner 2026-12-16 (output/scratch/more99/compare_barrier_christmas-hard-094.png): "what happened to the barrier ... why is it green???"** The station variant of the barrier (`wide/barrier_station_*`, commit 33daaee7) was the road-works barrier recoloured green, and it reads as a plank. Owner's choice (multiple choice): "Ticket barrier": redraw the station barrier as a station ticket gate (grey posts, a turnstile or flap), PixelLab drafts, lying and standing, with a before/after picture in a new output/scratch folder. Done 2026-12-16: PixelLab drafts of a line of ticket gates (turnstiles; glass flaps), lying and standing, 20 generations; the green ones in sprites/pixellab/replaced/; pictures output/scratch/more100/.
- [x] **Owner 2026-12-16 (output/scratch/more99/compare_clothes_rack_cat-easy-017.png): "what's up with ... I don't understand".** The before and after are the same: the hall variant of the clothes rack was drawn lying across only (PixelLab's standing tries came out turned), so a rack standing down a column in a Hall keeps the shop rail with garments. Owner's choice (multiple choice): "Keep it as it is" for bravo; revisit after.
- [x] **Owner 2026-12-16 (output/scratch/more99/compare_reading_lamp_cat-easy-052.png): "the POS payment machine is cutoff the top. Did we fix that?"** Not fixed: the 2026-12-15 fix steps a top down only as far as the counter's front edge, and the choice of top measured the cut against the squares' top, not the real cut line. Owner's choice (multiple choice): "Let it rise over the wall": a top is not cut at the wall at its table's top; it shows over the wall's edge, as a sofa does at a room's top. Done 2026-12-16: tops are no longer cut at a wall between areas (`_topCut`) nor at the table's drawing (`paintLayout`); only the board's top frame still cuts; the choice of top measures the real cut. board_audit_test; picture output/scratch/more101/card_reader_before_after.png.
- [x] **Owner 2026-12-16 (output/scratch/more99/compare_wardrobe_cat-easy-178.png): "the wardrobe in the top right corner is facing the wrong way. The wine cellar racks don't look like wine cellar racks, they look like walls, perhaps we need to make them more clearly visible that there are bottles in there".** (a) A wardrobe standing down a column against a side wall faces into the room (its door and handle toward the room, not the wall); the fault is in the wardrobe's own standing drawings too, not only the back-room variant. (b) The wine rack (`objects/wine_rack*`, R26-6 draft) redrawn so its bottles read clearly (necks and coloured glass in the cells), PixelLab drafts. Done 2026-12-16: (a) the fault was the back-room variant only (`wide/wardrobe_backroom_v1`, `_v2` missing from `drawnBacks`, never mirrored); the wardrobe's own standing drawings were listed and turn to the room. Listed, and the larder shelves standing (drawn from the side) backed and listed too; facing_test. (b) two PixelLab looks (a cabinet of lying bottles with upright bottles on top; an open ladder rack), 10 generations. Pictures output/scratch/more100/.
- [x] **Owner 2026-12-16: History prompts, Sapphire, itch.io.** Answers (multiple choice): prompt.md is a plain description per image (what, size, view, colours, tags, use), never naming how it was made, and the licence keeps "no use to train AI"; Sapphire takes EVERY PixelLab drawing, the game's live art too; History: the owner answers the 24 questions of the two History reports first, then an agent updates History.md and writes every prompt and a second agent checks them; itch.io showcase: category sheets and "example arrangements of the sprites in a beautiful way, cozy, and relaxed vibe, not cluttered".
  Done 2026-12-16 to 18 (sub-items below).
  - [x] P1 "please ensure that the prompts that we will use to generate the history art, are clear and detailed enough, and that these describe correctly the object in sufficient detail, so that we won't have to loop several times the prompt to pixellabs to achieve the desired generated design" (see output/history_audit_2026-12-16/H2_prompts.md: only the Castle pilot has prompts; History.md is behind rounds 6 to 9).
    Done: History.md brought to rounds 6 to 9, 520 prompts written and checked twice (P1_check.md), the Castle pilot drawn (branch worktree-agent-ae9d9d885f55c47e3); the owner's Castle review in progress (see the Castle items).
  - [x] S1 "please update github/sapphire to include all the designs that we have generated with pixellabs, and please organize them by tags. Include for each image a prompt.md file describing the image, so that AI can be used with the image set."
    Done: Sapphire 1.1.0 on master, tag v1.1.0 (local, 07ef9b3): 2,587 sprites, prompt.md and tags for each.
  - [x] S2 "Please prepare an updated draft for website posting on itch.io with the whole set of instructions and so on? Please try to showcase beautiful composed images including the images in use. Please review each screenshot in order to ensure that it is beautiful enough."
    Done: ITCH_PAGE.md, description.html, eight refilled scenes, eleven sheets, two covers; the upload is the owner's.
- [x] **Owner 2026-12-16 (History question H1 Q5, follow-up): every campfire glows, "Everywhere".** The campfire becomes a light kind in every place (reversing the ruling of 2026-12-10 that a campfire is not a light); the Camp and Forest packs are regenerated. Not started: after bravo unless the owner says otherwise (a pack change). Done 2026-12-18 (before bravo, owner's choice): `campfire` in `lightKinds` (it was already in `fireKinds`, so it flickers); the Forest's Cave now keeps its candle or its campfire as its light (GEN-088), so 55 Detective Forest cases changed (tutorial 5, easy 8, normal 14, hard 6, expert 13, huge 9; 6 of them book cases, book-detective-03-25 to 03-30); no Camp, Cats or Christmas case changed. grid_light_test; pictures output/scratch/more111/.
- [x] **Owner 2026-12-16 (a standing rule): "When we reject an image because it looks wrong, then we delete it. But if the image looks good, but somehow doesn't fit our requirements, we should add it to sapphire."** Into docs/ArtPipeline.md (the review stage) and the Sapphire update (S1).
  Done 2026-12-18: into docs/ArtPipeline.md stage 8, in its widened form of 2026-12-17.
- The owner's answers to the 23 History questions: output/history_audit_2026-12-16/owner_answers.md (2026-12-16), for P1.
- [ ] **Owner 2026-12-16: "are the books ready to be regenerated, with the recent updates? (3 volumes, 10 languages)"** Answer given: technically yes (disk 78 GB free, book cases sound with the packs), but the owner's rulings of 2026-12-12 and 2026-12-13 put the build after the bravo tag, from that commit, after a plan. Owner's choice (multiple choice): "Plan now, build at bravo": write the plan now (what changed since the last book build: art, layout, covers, title, codes, TODO 343), build all 30 PDFs from the bravo tag once tagged.
- [x] **The player audit of 2026-12-16 (E1, emulator, build 638): output/audit_2026-12-16/report.md.** No crash, freeze or lost input; no fixes made (none was a clear bug with an obvious fix). For the owner: F1 the magnifying glass leaves every row when another case is only opened or a solved one only viewed; F2 Recent shows a half-done case's board empty; F3 the hall coat rack (front-on) rises above the board's top over the Hall's wall (cat-easy-119); F4 the station clock (a tall longcase) rises above the board and covers the "Waiting Room" tag (christmas-easy-002, expert-079, huge-115); F5 the other drafts fit; F6 an area tag can drop onto the outer wall on a solved board; F7 a typed book code shows without its dash. Cold starts of 25 to 35 s on a loaded emulator (7 s first launch): check on the phone.
  Done: F1, F2, F6, F7 built (64ed0ee2), F3 and F4 kept as drawn, F5 kept.
  - Owner's answers (2026-12-16, multiple choice): F1 "Only after a move": a case enters Recent (and becomes the last played) only after its first move; F2 a half-done case's picture shows the pieces placed so far (Recent and the lists); F3/F4 "It is ok to rise above the board's top edge. Keep as drawn. Show me a picture" (pictures shown); F6 the area tag stays inside its area, faded over a head, never moved onto a wall; F7 the book code field adds the dash while typing (904-855). F5 the other drafts kept.
    Done 2026-12-16 (F1): a case enters Recent and becomes the case played last at its first move (`CaseSession.moves`, `BoardKeeper`); opened and left, or a solved one looked at, nothing changes. The ruling of 2026-12-13 superseded (docs/History.md). started_mark_test, filters_recent_test.
    Done 2026-12-16 (F2): a half-done case's picture shows its pieces on Recent and in the lists (`CasePicture.board`); half_done_picture_test.
    Done 2026-12-16 (F6): a tab standing on a bottom wall stands on top of it, inside its area (`tabFeetOf`); a sweep of every solved pack case, English and Romanian: none off its area or on a wall. APP-UX-008, docs/Borders.md 13.
    Done 2026-12-16 (F7): the Book box shows the hyphen as the digits come; pasting with or without it the same (`bookCodeAsTyped`, `BookCodeFormatter`). book_code_test, book_screen_test.
- Owner 2026-12-17 on Sapphire v1.1.0 (branch v1.1.0 in github/sapphire, not pushed): "Do not state the price anywhere in the text because i don't want to change the page when i change the price. Do not include any advice getting pixellabs ok." (done: the price and the advice taken out of ITCH_PAGE.md, description.html and LICENSE_NOTES.md); title "Sapphire Sprite Pack"; covers: both the living room and the Christmas street (both made); AI disclosure: decide at upload; the 25 new doubtful sprites: the owner reviews them (output/scratch/more102/doubtful_review.png). Open: v1.0.0 buyers (replace the download and post a devlog, or keep both).
- Castle pilot (History P1): the prompts checked twice (output/history_audit_2026-12-16/P1_check.md, branch worktree-agent-ae9d9d885f55c47e3, commit 722c3643); the owner's round 3 answers in owner_answers.md (one standing variant per kind first, about 260 generations). Next: draw the Castle pilot.
- Owner 2026-12-17 on Sapphire's doubtful sprites: the bank tellers (3 to 6) removed; "The other doubtful images e.g. 17, 20 and 21 are cut at the top?": yes, cut in PixelLab's own drafts (the drawing runs off the top of the source canvas; output/scratch/more102/cut_tops_raw_vs_installed.png). Every cut counter deleted from _doubtful (only the reception desks stay); the pack checked for other cut sprites (the Sapphire agent).
- [x] **Owner 2026-12-17 (sapphire _itch/page/scenes/06_station.png): "kiosk ... appears cut at the bottom. Please include more objects in each of the scenes".** Check the kiosk sprite (cut at its source: delete from the pack per the owner's rule, or a whole one used), and fill all eight scenes with more objects, still cosy and uncluttered; covers and page rebuilt; v1.1.0 re-tagged (local).
  Done 2026-12-17: the two cut kiosks deleted, a whole one used, all eight scenes refilled (sapphire 67ad765).
- Owner 2026-12-17 on the audit fix F6's side effect (a raised tag near a square's middle; `tabFreeMiddle`, a tap within 12% of a square's middle always places): "As built".
- Castle pilot drawn 2026-12-17 (branch worktree-agent-ae9d9d885f55c47e3, ab54b877; 337 generations by receipts, balance 2,627 -> 2,268): 63 entries, 104 drafts in sprites/pixellab/history/castle/; first-try: one square 92%, lying 70% (90% with free fixes), standing 70%, three squares 25%, heads/looks/finds 100%. Doubts for the owner: long table standing (stopped), long bench standing, loom standing (front view, not edge-on: lying only per the ruling), ladder lying (grass). 18 good misfits in output/scratch/more103/to_sapphire/. Estimate for the other eleven places: ~1,860 first pass, ~2,490 with retries, +~640 second standing variants. Eight prompt changes proposed in History.md ("The pilot's result"), not yet applied. Before any merge: the branch's art test fails on names in history_prompts.py (life/carp, ui/top_history, ui/paper_history, ui/door_history).
- Owner 2026-12-17 (on the phone, multiple choice): Castle pilot "Review first": nothing more changed or drawn until the owner has looked at the drafts (output/scratch/more103/); the four weak drawings, once reviewed: "Rulings + 1 retry" (loom lies across only; the ladder's grass removed; one more try for the long table and long bench standing); the 18 Castle misfits and the service desk's spare go into Sapphire 1.1.0 now (counts, covers, zips rebuilt); merge the service desk redraw (dd694288); push the game's commits; redraw the 11 cut standing drawings the new test found (bamboo x2, beach grass x2, footbridge, planter, reception desk, seesaw, shop counter x2, wagon) where not cut on purpose; install the newest build on the phone when it is plugged in.

- [x] **Found 2026-12-17 from the same check: the service desk (Cats and Christmas places) and the toy counter (Christmas) can stand down a column in the game, and their standing drawings are cut at the top the same way** (`wide/service_desk_v2_blank` and the toy counter's standing drawings; not in `acrossOnly`). To decide with the owner: redraw them standing whole, or make them lie across only (a pack change). Owner's choice (multiple choice): "Redraw standing": their standing drawings redrawn whole with PixelLab, no pack change.
  Done 2026-12-17: the cut ones were the service desk's two standing blanks (`wide/service_desk_v1_blank`, `_v2_blank`; their raw drafts start on the canvas's first row); both redrawn whole by PixelLab in the lying blanks' woods (22 generations), installed and stretched over their squares; the cut drafts in `sprites/pixellab/replaced/*_2026-12-17cut`. The toy counter's standing drawings were checked and are whole (redrawn in the audit of 2026-12-12). standing_top_art_test; docs/Art.md 24; pictures output/scratch/more104/.
- [x] **The other standing drawings cut at the top (found 2026-12-17 by standing_top_art_test):** `wide/bamboo_v1`, `_v2`, `beach_grass_v1`, `_v2`, `footbridge_v1`, `planter_v1`, `reception_desk_v1`, `seesaw_v1`, `shop_counter_v1`, `_v2`, `wagon_v1`: their raw drafts run off the top of their canvas. For the owner: which are meant (a bamboo stand, a footbridge's planks) and which to redraw whole; each redrawn one leaves the test's `stillCut`.
  Done 2026-12-17 (owner: "Redraw the 11 cut ones"): cut by fault and redrawn whole by PixelLab (20 generations): `planter_v1`, `seesaw_v1` (with tilt frames by script), `wagon_v1`, `footbridge_v1`. Not a fault (leaf tips and blades touch the top): bamboo v1, v2, beach grass v1, v2. Cut but never shown (`acrossOnly`): reception desk v1, shop counter v1, v2. The seven stay on `stillCut` with their reasons; docs/Art.md 24; pictures output/scratch/more105/.
- [x] **Owner 2026-12-17 (the standing rule widened): "there's no need to send only the rejected good-looking (and factually accurate) images to sapphire. Send every good-looking (and factually accurate) image to sapphire basically. Don't send the rejected images that are either bad-looking or factually inaccurate (e.g. flying submarine or whatever)".** Into docs/ArtPipeline.md stage 7 (replacing the 2026-12-16 wording). Open: the Castle pilot's kept drafts and its 41 good spares (output/scratch/more103/spare/) go to Sapphire under this rule. Owner's choice (2026-12-17): after his review of the Castle sheets, in a Sapphire v1.2.0 (1.1.0 uploads as it is).
  Done 2026-12-18: docs/ArtPipeline.md stage 8; the Castle art goes to Sapphire v1.2.0 after the owner's review.
- Owner 2026-12-18: "Rope is good. Please push and install."
- [x] **Owner 2026-12-18 (output/scratch/more106/easy-068_before_after.png): "the person on row 3 column 4 ... is behind the window but the window shows the floor, where it should show part of her chin and neck. Is there a way to audit analyze and fix z-ordering, how easy would be to fix this"** A head behind a wall's window: the pane must show the head's chin and neck (the head in depth, docs/Borders.md 12.3, redraws the walls over its lowest quarter, the pane with its floor copy included). Audit the heads against walls, windows and doors in every pack case, fix, test, pictures.
  Done 2026-12-18: the pane is a hole when the walls are drawn again over a head's lowest quarter, the glass laid over the head after (`cutHead`, `BorderPainter.cutPanes`); window_head_test; docs/Borders.md 12.3, 12.4; audit of every pack case (test/explore/zorder_audit.dart), pictures output/scratch/more107/. Open for the owner: the see-through top wall over a chin, the bottom edge's opaque pane over a chin (DoneLog).
- [x] **Owner 2026-12-18: "or maybe even analyze the alternative of switching to godot 4, so that we can have a rotatable 3d diorama ... Maybe we could do this with flutter/flame, or with godot"** (his pasted outline: a 3D ground of chunky blocks, 2D pixel-art sprites as billboards facing the camera, the camera rendered at a low resolution and scaled up, the 3D engine doing the z-ordering). An analysis only: Godot 4 vs Flutter with Flame (or flame_3d) vs staying 2D, against the game as it is (engine in pure Dart, packs, ten languages, books, art at 64 px a square, phones), cost, risk, what is kept and what is redone, a recommendation, for the owner.
  Done 2026-12-18: output/analysis_3d_diorama_2026-12-18.md; the owner: no depth buffer now, no 3D for now.

- [x] **Owner 2026-12-17 (phone, the Ship's Deck): "The rope coil looks like shit. Would you please regenerate it?"**
  Done 2026-12-17: redrawn by PixelLab (10 generations), a flat golden hemp coil whole in its square (`objects/rope_coil.png`; docs/Art.md 25). Pictures output/scratch/more106/; good candidates in its to_sapphire/. No pack changes.
  - The analysis: output/analysis_3d_diorama_2026-12-18.md (recommendation: stay 2D and fix; a 2-day 2.5D depth-buffer spike after bravo; no Godot). Owner 2026-12-18: asked what "3-5 weeks if adopted" and "5-7 months" mean (answered: developer working time for the whole switch; shorter elapsed with agents, the review and risk the same); if 3D ever comes, the camera turns freely ("Free rotation"). The depth buffer and 3D questions asked again after the explanation.
  - Owner 2026-12-18 after the explanation: the 2.5D depth buffer "Not now"; 3D "No 3D for now".
- [x] **Owner 2026-12-18, on the z-order audit's two questions (mockups output/scratch/more108/):** Q1 "B, faint chin": a head just above a room's top wall facing outdoors shows its chin faintly through the half see-through face (as between two rooms); Q2 his idea, "B, no bottom wall": no wall along the board's bottom edge (the floors run to the edge; the bottom row's objects and heads whole; the edge window's opaque pane goes with it); every other wall and window unchanged. Build both for real (mockup branch worktree-agent-a1097426162540620).
  Done 2026-12-18 (agent): both built on branch worktree-agent-a1097426162540620; `chin_face_test`; docs/Borders.md 12.4, 13; before/after in output/scratch/more108/built_*.png.
- [x] **Owner 2026-12-18 (output/scratch/more108/q2_bottom_book-detective-07-61.png: the man on row 4 col 3 behind the street lamp of row 5, the lamp "trimmed at the top"): "please audit the z-ordering again ... Please ensure z-ordering is completely clear, specified and documented into requirements, that are unambiguous, then check the implementation, and then test the implementation against the different specified requirements, most of which should already be part of todos. finally please commit and push. what else was outstanding? Please ask me any clarifications".** Cause: the capped heads (owner 2026-12-13, docs/Borders.md 12.3): an object of a lower row is drawn over a head's lowest quarter only; above it the head wins, so a tall thin object (a street lamp, a longcase clock) in front of a head loses its top behind the face. Clarifications asked before the work.
  - Owner's answers (2026-12-18): "Object in front wins": an object (or wall) in front of a head is drawn whole over it (replacing the cap of 2026-12-13 for objects; to specify for walls with the owner if unclear); the z-order written as one requirement per rule in docs/requirements (app register), each with reason, date and test; the audit and tests over all pack cases solved, moving things (critters, floats, cars, seesaw, weather), lessons and door scenes, and the book pictures. After the chin and bottom-wall work (branch worktree-agent-a1097426162540620) lands.
  Done 2026-12-18 (worktree agent): the z-order as 33 requirements, one per rule, APP-UX-044 to APP-UX-076, each with its reason and tests; docs/Borders.md 12 points to them. "Object in front wins" built (APP-UX-062; `cutHead`, `headFigureOf`): the lamp whole over Carl and the clock over Dan (object_front_test); the walls keep the quarter (APP-UX-063) and their question goes to the owner (output/scratch/more110/walls_question.png, `wallCover`). A test per requirement (zorder_test split, new tests; 071 and the flight part of 074 not pinned); the front wall over a moving critter restored on an inner wall (test-front-critter); the bottom-row tolerance explained and halved. Sweep: every pack case solved by object kind in front (test/explore/zorder_audit.dart, 177 kinds, sheets in output/scratch/more110/). No contradiction among the rules found; no pack changes.
- [x] **Owner 2026-12-18 (same picture): "the platform 1 terrain has z-racing-like effect, lighter yellow patches, the grid of tiles seems broken, do we need to generate again the tiles for platform 1?"** Not z-fighting: the "stone" floor tile (Platform 1 to 3 and other places, lib/data/floors.dart) has a few light-yellow bricks that repeat once per square and a brick bond that breaks at every tile edge. Owner's choice: "Regenerate with PixelLab": a new seamless stone paving tile.
  Done 2026-12-18: the faulty drawing was the second style, `floors/stone_2` (sandstone; `floors/stone` is the plain asphalt of 2026-12-13 and was not touched). Redrawn by PixelLab (one create_tiles_pro sheet, 15 generations): seamless warm sandstone slabs in a running bond, even tone (docs/Art.md 26). Pictures output/scratch/more109/; good candidates in its to_sapphire/.
- Owner 2026-12-18 on the z-order work (33 requirements APP-UX-044 to 076, merged f5ffd179): walls in front of a head keep the lowest quarter ("B, lowest quarter"); a tall object of the row below hiding most of a face is "OK as built".
- Owner 2026-12-18 (multiple choice): every campfire glows "Before bravo" (the Camp and Forest packs regenerated now); the other 7 area variants (floor lamp, bookcase, corner bench, small table, long table, stool, corner desk) "Now", PixelLab drafts for his review; History's generator features after bravo. The Castle sheets re-sent to him in the chat (he had not found them). The 2 untested z-order requirements (APP-UX-071, the in-flight part of APP-UX-074) get their tests now.
- [x] **Owner 2026-12-18 (Castle sheet_looks.png): "Not sure how the "looks" are fitted on the characters. Can we please check? Try overlapping these on characters please and show me pictures".** Render every Castle look on the Castle heads (and on a couple of today's heads) exactly as the game lays looks on heads, and show the pictures.
  Done 2026-12-18: output/scratch/more113/ (2 of 8 fitted), then redrawn (next item).
- Owner 2026-12-18, Castle review (sheet_objects_3square_lying.png): "The ladder_lying_v1 has grass and earth underneath, should not have this" (already one of the four weak drawings: the grass and earth removed by an edit, no generation).
- Owner 2026-12-18, Castle review (sheet_objects_1square.png): "the beehive looks odd, are you sure it looked like this?" Answered: a straw skep on a bench is the usual medieval hive, but the research marks it "own knowledge, to verify", and the draft is very large and too regular. His choice asked.
- Owner 2026-12-18, Castle review: "drop the beehive please, the loom standing is hard to tell apart, drop the loom standing too." (the beehive out of the Castle; the loom lies across only.)
- The Castle looks fitted on heads (output/scratch/more113/, render only): 2 of 8 fit (barbette and fillet v1, hood v1). The game stretches a look's whole 64-px image over the head (`paintLooks`, piece.dart); the Castle looks are 48-px, centred, and five are drawn with the face filled in or from the wrong view (veil, net and fillet, linen coif, flower crown, wool shawl); the straw hat only needs placing; the wimple was never drawn.
- [x] Owner 2026-12-18: the Castle looks "Redraw on a head": PixelLab draws each failing look (veil, net and fillet, linen coif, flower crown, wool shawl, the missing wimple) in place on a Castle head on the 64-px head chart, the head cut away; one look tried first; the straw hat moved onto the chart by an edit.
  Done 2026-12-18: all six fit every head (History branch b72fb646; output/scratch/more114/); the method is now the prompts' way for every place.
- [x] Owner 2026-12-18, Castle review: "please remove the top parts of the bed_lying, just leave there the basic bed in order not to obstruct things behind it. The mattress shouldn't be that straight, it might have been filled with things like straw for example, should be a bit more irregular. Please regenerate bed_lying" (the canopy on cords dropped for the bed; a plain medieval bed with a lumpy straw-filled mattress, regenerated).
  Done 2026-12-18 (b72fb646): a plain low bed with a lumpy straw mattress; the standing bed still shows the canopy (about 6 generations, in the Castle fix round).
- [x] **Owner 2026-12-18 07:54 (phone screenshot, a school case: Gym, Classroom, Hall, Library, Yard): "The two dark bookcases small and wide should be redone. The new ones should be like the small lighter one".** The wide dark bookcase (row 3, columns 3-4) and the small dark one (row 5, column 2) redrawn in the style of the small light one (row 4, column 1: light wood, colourful books); PixelLab drafts.
  Done 2026-12-18 (more115): objects/bookshelf_2 (pale birch) and wide/bookcase_h1 (honey) and h2 (light oak) redrawn with bookshelf_v1 as the style image; every place with a bookcase or bookshelf outside the shops (docs/Art.md 27).
- [ ] **The Castle fix round (History, after the owner's review of the sheets in output/scratch/more103/; his notes of 2026-12-18 so far):** the ladder's grass and earth removed by an edit; the beehive dropped from the Castle; the loom lies across only (no standing loom); one more try for the long table and long bench standing; the standing bed without its canopy (about 6 generations); then the 8 prompt fixes of the pilot (History.md, "The pilot's result") applied to every place, and the Castle's good drawings with this week's to_sapphire folders (more103 to more115) into a Sapphire v1.2.0. Waiting for the owner's "the rest is fine" or more notes.
- [x] **Owner 2026-12-18 09:25 (phone screenshot, a home case: the Bedroom's bed on row 1, a mouse in the Hall): "the top wall on the top row should be at the top row line, and slightly overflowing above the whole grid. This way, the bed on the first row won't look as if it were climbing the wall. Please give me options to choose from using pictures like you did before."** Options as mockup pictures first; then the ruling into the z-order requirements (APP-UX-044 to 076), the tests and the code. After the smoke test. Done 2026-12-18: "C", every top wall wholly above its line, the board's top above the grid (APP-UX-078; docs/Borders.md 17; pictures output/scratch/more118/).
- [x] **Owner 2026-12-18 (same screenshot): "the mouse shadow is too far under the mouse so the mouse looks like it's floating. Please ensure correct shadow placement under each critter."** Every critter's shadow placed right under it (touching its feet for walkers); a requirement, a test per critter kind, the fix. After the smoke test. "make sure what we discuss here becomes part of the requirements specification, the tests and implementation." Done 2026-12-18: APP-UX-077 (DoneLog, more117).
  - Owner's answers (2026-12-18): flying critters (birds in flight, butterflies, bees) cast "No shadow"; walkers' shadows right under their feet. The top-wall mockups show both the board's top edge only and every room's top wall.
- [x] **Owner 2026-12-18 (same screenshot, the Living Room's corner sofa on rows 2 and 3 against the left wall): "Also please add requirements and test for the couch situation on rows 2 and 3. Problem is that it appears behind the wall on row 3, but in front of the wall in row 2".** Cause: an object two rows tall is drawn with its bottom row; a wall down the board goes with its own row (APP-UX-0xx, docs/Borders.md 12.1: "under the side walls of its bottom row and over those of its upper row"), so one object is behind the wall on one row and in front on the other. Mockup options for a consistent rule, then a requirement, a test and the code. Done 2026-12-18: "G, everywhere", every object in front of the walls down the board of its rows (APP-UX-051 amended; the 2026-12-15 garden bench ruling reversed, docs/History.md).
- Smoke test before bravo, 2026-12-18, build 673 on the emulator: PASS (output/smoke_2026-12-18/report.md). Cold start 7.7 s first launch (+ ~2 s "Loading..."), 5.3 s after. Two small things seen, not faults: on the very first launch the door pictures show grey placeholder boxes for ~5 s while the art loads; in landscape the status-bar clock is black on the dark red side rail.
  - [x] Owner 2026-12-18: fix both before bravo (the doors' grey placeholders on the first launch; the status-bar icons light over the dark rail in landscape). The top wall, the sofa against the side wall and the critter shadows: "Before bravo" (bravo waits for them). The bookcases: merge, push, install.
    Done 2026-12-18: the doors' scenes hidden (their panel showing) until the art is in or failed (APP-UX-021); in landscape a strip of wood under the phone's bar across the page and light icons (APP-UX-033). docs/process/DoneLog.md.
  - Owner 2026-12-18 on the mockups (output/scratch/more116/): top wall "C": every top wall drawn wholly above its line (side effect seen on normal-106: a wall over the chin of a head on row 2). The side wall: he asked what the 2026-12-15 garden bench ruling was, leaning to "G" (the object in front of the side wall on every row); asked again with the explanation.
  - Owner 2026-12-18: "Would you please show me a picture?" (the side-wall rule for tall objects): mockups of F everywhere / G for tall only / G everywhere on a one-row bench case and a two-row sofa case.
- [x] **Owner 2026-12-18 (output/scratch/more116/top_walls_normal-106.png): "there appears to be some blue thing cropped part of the kitchen counter in row 1 col 6. Please regenerate that kitchen counter".** It is a blue bowl, a top laid on the worktop's back edge on row 1, cut by the board's top frame (tops are cut there since the audit of 2026-12-12, A-18; inner walls stopped cutting them 2026-12-16). Options asked: tops rise over the board's top edge too (fits the new top walls, C) or the bowl steps down the counter. Done 2026-12-18: the tops rise over the board's top wall (APP-UX-079, test in board_audit_test).
  - Owner's rulings 2026-12-18 (output/scratch/more116/side_walls_explained.png, bowl_options.png): side walls "G, everywhere": every object is drawn in front of the side walls of every row it covers (reverses the garden bench ruling of 2026-12-15 for all objects); the tops of a row-1 table "Rise over the top wall, add a requirement and test for it" (no cut at the board's top edge). With the top walls "C". Build all three for real: requirements (amend the z-order APP-UX ids), tests, code. Before bravo.

- [x] **Owner 2026-12-18, build 684 on the phone (school case, two screenshots), three requests:**
  - The pigeon's peck: "the pigeon's head was clipped, the head was on the left side of the pigeon and it appeared to be cut off." Found: peck frames 2 to 4 (assets/art/life/pigeon_peck_f2..f4.png) run off the right edge of their 32-pixel frame, so the head is cut in the file (the pigeon walks left mirrored). Fourteen more animations touch a side of their frame (bat stretch, bird, fish, koi, gecko dash, hedgehog sniff, mouse scurry and sniff, rat scurry and sniff, robin hop, snail): sheet in output/scratch/pigeon/edges.png. Scope asked.
  - "instead of tall bookcase could we use the word large?" (the two bookcases: small and tall; one can see one is big). Player-facing copy in all ten languages (en_gb 'bookcase': 'tall bookcase' since 2026-12-07, problem 112); before/after asked.
  - "dana said she was in front of a window. Could we please make the window keyword highlighted like in front of? When pressing on the window keyword, the windows should be highlighted." Today only "in front of" is a term; the door/window noun is plain bold (en_statements FrontOf). The card can light one opening (term_lit.dart); lighting every window is new. Details asked.
  - Owner's answers 2026-12-18: critters "All cut ones" (redraw every animation whose drawing is cut, on a bigger frame, each checked by eye); bookcase "large bookcase" (every language, glossary, books); window tap: "For windows please highlight windows and their squares in front of each. Similar for doors, highlight them and what is in front of each" ("window" and "door" become terms like "in front of"); timing "Before bravo" (a new candidate for the owner to check, then the tag).
  - Owner 2026-12-18: "Please check the frames, the mouse whiskers also are not present in every frame. Make sure the generated ones are ok and have no such issues." Every critter animation is checked frame by frame for parts that come and go (whiskers, tails, ears and so on), not only for edge cuts, and every new frame is checked by eye before it is kept.
  Done 2026-12-18 (build 689): the cut critter animations redrawn on 48-pixel frames and every animation checked frame by frame (APP-UX-080, test in critter_feet_test; sheets in output/scratch/more117/); "large bookcase" in all ten languages; "window" and "door" are terms that light every window or door and the squares in front of each (APP-UX-004). docs/process/DoneLog.md.
- [x] **The new door card of the glossary (2026-12-18), new player-facing copy in ten languages, waits for the owner's approval:** "A door sits on one side of a square, in a wall. Whoever stands on that square is in front of it. Open or closed, it counts." Approved by the owner 2026-12-18 (build 689 on the phone).
- [x] **Owner 2026-12-18 (output/scratch/more116/side_walls_explained.png, cat-easy-112): "could you please check if the walls can be connected? please check besides the car rear and the square to the left of the car rear".** Seen at 2x (output/scratch/more116/car_corner_zoom.png): where the wall under the car row ends at the left, and the side wall going down from that point starts, the corner is not filled (a notch: the side wall begins below the wall's top band, a thin grey strip above it). Check every such L or T join of a wall across and a side wall, show before and after, then fix.
  Done 2026-12-18: the car corner already joined on main (the mockup predates the top walls rising; the grey line is a grid line). An audit of ~750 cases found ~140 open corners, all cut by a door or window in a side wall; each opening now keeps 4 art pixels clear of a wall across (APP-UX-081, border_paint_test; output/scratch/more118/walls_join_before_after.png). Left: the lesson highlight of a moved opening is a few pixels off.
- [x] Owner 2026-12-18: free disk space. Approved and done: the 61 agent worktrees merged into main and clean removed (77 GB free -> 121 GB). Kept: the History/Castle and seven-variants worktrees (not merged). The Temp, old book batch and APK copies were not approved and stay.
- [x] **Owner 2026-12-18: "once that's done please can we update the books? I think a lot has changed, perhaps we can generate a fresh batch of books".** After the wall-join fix: a fresh build of the books (3 volumes, 10 languages, 30 PDFs). Earlier ruling (2026-12-16): build from the bravo tag after a plan. Built 2026-12-19 (output/20261219_103206: 3 volumes, 10 languages, 0 problems, no code drawn or withdrawn), with the doors, the pencil and the waterfalls on the stream.
  - Owner 2026-12-18: "Draft books now": all 30 from main right after the wall fix, as drafts for the owner to look over; the books of bravo come later from the tag.
  - 2026-12-18: the English proof checked (output/book_proof/en-gb_detective_kdp_a4_sheet.png): the maps are the app's board, cards and pictures fine. The full run: pictures of ten languages, then --order-only and number_book (it may move codes the app uses: to look at before the PDFs), then the pages.
- [x] Owner 2026-12-18: "Please stop older test processes": the 47 leftover flutter_tester/dart processes of this session's test runs stopped (free memory 9.8 -> 16 GB). The books' PDF run and a gate run had been stopped by Claude Code for low memory.
- [ ] **Owner 2026-12-18, build 689 (forest case, Cabin, two screenshots): "please add a requirement and test for the door/window highlight which appears to be slightly offset lower than the door/window".** The lit band of the Cabin's closed door (row 3/4, col 4) and of its window (col 6) sits lower than the drawn door and window: the openings are drawn in the top wall, which stands wholly above its line since 2026-12-18 (top walls "C"), but the light is still placed on the line. Requirement, test and fix: the light covers exactly the drawn opening, for doors and windows, in top, bottom and side walls (side openings also move since APP-UX-081), the long press and the term tap alike.
- Owner 2026-12-18: "let's say that the game name is final" ("Ruby Detective Sudoku", TODO 49), "Please proceed with the outstanding", the rest asked as multiple choice.
  - Owner's answers 2026-12-18 (multiple choice): copyright page "Approve as written" (all ten languages; TODO 298 copy approved); covers "Decide on the drafts" (built with the draft books, the three English covers sent to the owner); freeze at the release "Codes and cases": each book code keeps its case AND the 360 book cases are kept as they are through later regenerations, so a printed book always matches the app (TODO 343 (c), 270 (a): a freeze to design and build for the bravo tag); languages "All ten as they are" (publish all ten; later editions fix what readers report; TODO 142 no longer blocks the books).
  - Owner's answers 2026-12-18 (TODO 270 (d), (e)): book-code wording "Take all three" (the prompt names the code in the case heading; "There might be a typo in that code. Check each digit."; "The game doesn't recognise this book code. Check the code or update the game."; every language as ChatGPT proposed in output/translation/ai/book_codes_copy_chatgpt.md); the Book door "Keep the stand-in" (the bookshelf with the three finds is final).
- [x] Owner 2026-12-18: the door/window light sits on the opening as drawn (APP-UX-082, opening_light_test; output/scratch/more119/opening_light_before_after.png). Done, merged.
- [ ] **Owner's rulings 2026-12-18 (multiple choice), before bravo:**
  - The book numbering loop (found today: the page order numbers the cases, and gen_packs lays the book slots out in a pack by those printed numbers, so a renumbering changes the Cats and Christmas packs): "Cut the loop": the generator stops reading the printed numbers and keeps the book cases in the book's own fixed order; the packs regenerated once now; then the books numbered; then the freeze ("Codes and cases").
  - Windows on the board's bottom edge (drawn nowhere since the bottom wall went, 2026-12-18, yet placed by the generator and usable by "in front of a window"): "No openings there": the generator puts no window or door on the board's bottom edge; packs regenerated.
  - Also in this round: the three book-code lines (above) and the freeze of the 360 book cases and their codes.
- [ ] **Owner 2026-12-18 (draft book output/20261218_202943/en-GB/etsy_pdf/detective_en-gb_vol1_a4.pdf, page 14): "the corner bench and the corner sofa ... appear to be oddly shaped from a wrong perspective. Could you please confirm that these objects have been regenerated? They are no longer in the game, correct?"** Found: both are in the game, drawn on the board by their turned drawings (`_ne1`...), but the glossary, the object cards and the books take `wide/<name>.png` first, and 8 old first drawings survived the 2026-12-13 move (corner_bench, corner_sofa, hedge (an L), flower_bed, corner_desk, corner_cafe_counter, kitchen_corner_counter, seesaw; 57 more bases are exact copies of the board's first drawing). The 8 removed, so every picture shows the board's drawing. Test to add: no `wide/<name>.png` differs from the board's first drawing.
- [ ] **Owner 2026-12-18 on the draft books: "Please make sure that all the images have been updated in the books, as in the apps. Please ensure that the weird-perspective objects are regenerated. In the books, in the "Try ideas here" secondary grid, please ensure that the lighting effects are disabled. On page 20 ... the grid has too high brightness such that the details can no longer be seen. I would even suggest an increase in contrast, so that the contours become sharper. Currently they are quite blurry, especially with the PDF downsizing and the slight reduction in resolution. ... ensure we have some requirements and tests to ensure that the same images used by the app, are reaching the same images in the book."** First fix: the 8 old `wide/<name>.png` first drawings replaced by the board's (test wide_base_test). Clarifications asked.
  - Owner's answers 2026-12-18: the practice grid "A: grey, more contrast" (floors ~45% ink, walls and outlines dark and sharpened), drawn with the lighting off; the Etsy files: "Try to explore if the sharper colors cause an increase in size. Please provide a picture with the grey image that results after applying both the sharpness and the reduction in size"; the old objects: "Board drawings are fine" (no redraw).
  - Owner 2026-12-18 on the size exploration (output/scratch/more120/etsy_sharpness.png): the Etsy download "Grey grid only": the practice grid A (8 greys, sharpened, floors ~45%, no lighting) in every target; the colour map of the Etsy files stays at 560 px JPEG 60 (a sharper one would pass 20 MB). KDP files full resolution as before.
- [x] **Owner 2026-12-18: "is the asset pack ready to be uploaded?"** Not quite: Sapphire 1.1.0 (local tag at 07ef9b3) holds the cut critter animations fixed today and the two odd drawings of the corner sofa and corner bench (corner_sofa_ne_v1_c, corner_bench_ne_v1_d). Owner: "Yes, fix then upload": the fixed frames in, the two deleted (bad-looking), the pack rebuilt (sheets, covers, index, page text, zips), the local v1.1.0 tag moved; then the owner uploads.
  Done 2026-12-19: sapphire e7f35c2, local tag v1.1.0 moved there (not pushed): 14 critter animations from the game on 48 x 48 frames, the two drawings removed; 2585 sprites, 3394 PNG files, 148 animated; _itch/sapphire_v1.1.0.zip 14.8 MB and the free sample 0.3 MB rebuilt. The owner uploads.
- [ ] **Owner 2026-12-19 (draft book .../detective_en-gb_vol1_letter.pdf page 36): "the pillars of the guardrail on row 5, columns 5 and 6 appear on top of the guardrail. However looking at the brown line it seems that only there you have the round small pillars. Can you please check that this kind of border is being drawn consistently? e.g. either with pillars everywhere, either no pillars nowhere."** Clarifications asked.
  - Found 2026-12-19: drawn by the owner's ruling of 2026-12-13 (piles only against water, docs/Borders.md 3, border_plan.dart deck_edge vs deck_land_edge); the piles overlap the plank. Owner: "Show me mockups" for both (where the piles go; how they sit).
  - Owner 2026-12-19 on output/scratch/more122/pier_options.png: "B: no piles anywhere"; on how they sit: "no piles nowhere". Every deck edge against water or ice (the Pier, the frozen lake's Jetty) draws the plain plank, like against land; the piles strip leaves the game.
- Owner 2026-12-19: "When done, please make sure we update the app and the generated books with this new piles approach." Asked whether a regeneration keeps the pages and codes the same with only the pier redrawn: answered (from this build on, yes: the cases are frozen; against the draft batch of 2026-12-18 evening, most puzzles differ because the packs were regenerated once before the freeze).
- Owner 2026-12-19: "can we re-align the cases, so that the app matches the books? I have not published anything yet": they match (one set of frozen packs for both). The phone's saved progress on changed cases: "I don't care about the saved progress. Clear if needed": the next install on the phone is a clean install (uninstall, then install), no code for it.
- [x] **Owner 2026-12-19: "once you finished those, then please regenerate the sapphire bundle, so the design in the book/app/bundle matches".** After the books and the clean install: Sapphire brought in line with the game as built (e.g. the pier edge without piles, any drawing changed since e7f35c2), rebuilt and re-tagged v1.1.0 locally; the owner uploads.
- [x] **Owner 2026-12-19 (draft book output/20261219_031920/ro/kdp_pdf/detective_ro_vol1_a4.pdf, page 15): "Please check all the book data, because there seem to be some objects shown in the books that are no longer used, e.g. ... "Usa deschisa" / "Usa inchisa" / "Fereastra", maybe there could be others as well. Instead of "Try your ideas here" could we please use a pencil image, e.g. a horizontal image of a pixel-style classical pencil. Please ask me any clarifications".** Done 2026-12-19: commit 84b7efb3; the fresh books (output/20261219_103206, 30 PDFs, 0 problems) show it.
  - Found 2026-12-19: (1) every chapter's "What you will see" page lists the doors and the window (added 2026-12-11, owner: "the doors and windows should be explained in the books as objects too") under "Nobody can be on these", with the old fallback drawings objects/door, door_open, window; the board draws them in its walls with the wall drawings (brick_face_door...), so the page shows drawings a player never sees. (2) Each page lists every object of the place: many never appear in that book's cases (24 of 41 in Detective's Home; 7 to 23 per chapter). (3) The pencil: candidates drawn for the owner to choose. Clarifications asked.
  - Owner's answers 2026-12-19 (output/scratch/more125/openings_options.png, pencil_options.png): the doors and windows "shown inside the walls, in a small sub section of their own. Latest pictures of objects/windows/doors must be used, not old drawings": a sub-section headed "Doors and windows", the line "They sit in the walls. Whoever stands on the square beside one is in front of it." (copy approved, ten languages), each opening drawn in a short wall of the place's own wall style as the board draws it, named as now, shown only where the chapter's cases have it; the objects: "Only those in the cases" (each chapter lists the objects on at least one of its grids); the pencil: "C: PixelLab 2" (output/scratch/more125/pencil_pl2.png), "Pencil alone", in place of the words "Try ideas here" over the grey grid.
- [x] **Owner 2026-12-19 (draft book .../ro/kdp_pdf/detective_ro_vol1_a4.pdf): "page 51, row 2 column 4 ... shows a corner waterfall which doesn't make any sense. A waterfall would make more sense to be on the page 49 grid, column 3, in the 1-square wide "Stream" column. Or maybe also on the stream from page 47, row 3. Or maybe also in the lake, but only at the point where a stream is connected to the lake. At page 45, row 4, col 3, it doesn't make sense for the waterfall to be there. Can you please ask me any clarifications, fix the waterfalls placements and then regenerate the impacted boards, update the app, book, maybe check also the sapphire?"** Clarifications to ask (the book cases are frozen, GEN-108: a change of placement changes frozen cases).
  - Found 2026-12-19: the waterfall stands anywhere in the Forest's Lake and the Park's Pond (owner, 2026-12-11), one square or two across; the Stream holds only the plank bridges (GEN-094) and never touches a lake (GEN-096). 73 pack cases have one, 8 of them frozen book cases (book-detective-03-21, 03-22, 03-28, 03-29, 11-102, 11-103, 11-107, 11-109).
  - Owner's answers 2026-12-19 (output/scratch/more125/waterfall_options.png): "Anywhere on the stream" (any free square of the 1-wide stream, not on a bridge); "No, one square only" (the two-square waterfall leaves the game, its drawing stays in the art folder and Sapphire); "No, stream only" (no waterfall in a lake or pond; a board without a stream has none); the 8 frozen book cases "Remake, keep their codes" (made again under the new rule, same page and code, frozen again; the other 352 untouched). Then the packs regenerated, the books and the app updated; Sapphire: the drawings are unchanged (placement only), nothing to rebuild for it.
  Done 2026-12-19 (worktree agent): GEN-109; the waterfall one square on the Stream of the Forest and the Park only; the eight book cases remade in their slots with their codes; packs made again (274 cases changed). The books, the app and Sapphire wait for the main session.
- [ ] **Owner 2026-12-19: "please see C:\Users\stefa\github\ruby\input\ruby_feedback.pdf ... please help me implement their feedback where you agree"** (Testers Community report on the Play alpha: no crash or bug found; suggestions: a dynamic walkthrough for new players, ASO keywords in the description, feature screenshots with text overlays, a "Rate" option and a timed review prompt, a "Share app" option, an exit confirmation on Back from the main page; extras: a feedback channel, seasonal content, accessibility (screen readers, font sizes, contrast), community, performance monitoring). Each weighed against the game as built; proposals and questions to the owner. 2026-12-19: Rating and feedback, Share the game, the review card and the Tutorial first merged (APP-UX-083 to 086); the store description draft 5 proposed; the store screenshots still to make.
  - Owner's answers 2026-12-19 (multiple choice): build "Tutorial first for new players" (a mode door's list opens on the Tutorial tab the first time), "Share the game" (menu line, the share sheet with the Play link and one sentence), and instead of "Rate the game": "The "rate" should be "Rating and feedback" and should open a new window, which should have the email address hello@jini.solutions, and similar guidance as in amethyst, but put it simply e.g. "Did you found a problem? Do you have a suggestion or feedback for us? Please send us an email at hello@jini.solutions" followed by checkboxes to include in email app version, phone model, language used, that would appear pre-filled in the email." (written "Did you find"); the review card "Once, after the 10th solve" (Google's in-app review, at most once); no exit confirmation; the store page: a description with keywords and feature screenshots, drafts for approval. New copy in ten languages to be shown to the owner.
  - Owner's answers 2026-12-19 (multiple choice): the store description names all ten languages ("Name all ten"); the store screenshots "English only" (one set of 6 to 8, game and captions in en-GB); the share text "Plain": "Ruby Detective Sudoku, a logic puzzle with a small mystery inside." and the Play link.
- [x] Owner 2026-12-19, Sapphire and the piles: "Keep piles, add plain edge": the pack keeps edges/deck_edge (with piles) as an extra and gains the plain plank edge the game now draws (deck_land_edge), with the other differences found in the comparison.
  - Comparison 2026-12-19 (output/scratch/more125/sapphire_diffs.png): 1799 sprites equal to their source; 550 sources since tidied out of ruby's sprites/ (no change of drawing); 14 differ from working files in sprites/pixellab/raw|replaced reused later (the pack keeps its own); 12 differ from the game's own assets/art (bank teller counter, bookcase h1, h2, bookshelf_2, footbridge, rope coil, stone_2, corner cafe counter, corner desk, hedge, kitchen corner counter, seesaw); the plain deck edge (assets/art/borders/deck_land_edge_*) is not in the pack. Owner: "Add game's, keep good old": each of the 12 gets the game's current drawing beside the old, except the five old first drawings fixed today (corner cafe counter, corner desk, L hedge, kitchen corner counter, seesaw), which are dropped; plus the plain deck edge; the pack rebuilt, the local v1.1.0 tag moved, the owner uploads.
  - Built 2026-12-19 on branch worktree-agent-aa51976b663c6c8e5 (164b6566): APP-UX-083 (the Rating and feedback page), 084 (share), 085 (the review card once after the 10th solve, asked on leaving a solved case), 086 (Tutorial first, per mode, for a new player); plugins device_info_plus, share_plus, in_app_review. The fourteen new strings in ten languages (output/scratch/more125/new_copy.md): owner "Approve all as written" (2026-12-19). To merge after the book run.
- [ ] **Owner 2026-12-19: "Please when you're done with the tasks queued, update also the website information -> C:\Users\stefa\github\jini.github.io".** The site is generated by amethyst's lib/wizard/website/ into ../jini.github.io; Ruby's pages brought up to date with the game as built (after the queued work).
  Done 2026-12-19: sapphire 270c93b, local tag v1.1.0 moved there (not pushed): the plain pier edge added (edges/deck_edge_plain, the piled set kept); the game's current drawings added for 10 of the 12 (the hedge and the seesaw were in the pack already); the five old first drawings dropped; 2594 sprites, 3403 PNG files, 148 animated; zips 14.8 MB and 0.3 MB. The owner uploads.
  - Owner's answers 2026-12-19 on the website: Play status "Keep 'coming soon'"; the privacy policy: "Yes, draft them for me" (the feedback email's optional details, Google Play's rating card, the share sheet; shown before publishing); the page: the new store screenshots, the facts brought up to date, the printed books mentioned as "Coming soon"; publishing: "Show me first, then push".
  - Owner 2026-12-19: "please include the sapphire in the ruby detective sudoku, a short mention, e.g. "All the sprites used by the app are available for sale." And please provide the itch link https://everythinglowercase.itch.io/sapphire-sprite-pack" (on Ruby's page of the website; the owner uploads the latest Sapphire to itch.io).
- [x] **Owner 2026-12-19: "yes, add it to the About page too"** (the Sapphire line): the About page gets "All the sprites used by the app are available for sale." and the link "Sapphire sprite pack" to https://everythinglowercase.itch.io/sapphire-sprite-pack. Copy approved as written in ten languages (2026-12-19): DE "Alle Sprites, die die App verwendet, sind käuflich erhältlich." FR "Tous les sprites utilisés par l’application sont en vente." ES "Todos los sprites que usa la app están a la venta." IT "Tutti gli sprite usati dall’app sono in vendita." PL "Wszystkie sprite’y użyte w aplikacji można kupić." PT-BR "Todos os sprites usados pelo app estão à venda." PT-PT "Todos os sprites usados pela app estão à venda." RO "Toate sprite-urile folosite de aplicație sunt de vânzare." After the merge of the menu work. Done 2026-12-19: `aboutSprites` in ten languages, the link in lib/screens/about_card.dart, APP-UX-023 amended, test/screens/about_test.dart.
- [x] **Owner 2026-12-19: "In the books, in the \"What the words mean\" section, there are examples given. For those examples, e.g. for \"On\" we have \"She was on the stool\". Just an editorial remark, I would like to have something like this, Example: [lightbulb] \"She was on the stool\" instead of She was on the stool. Please ask me any clarifications".** Mockup options and questions to the owner (label word in ten languages, quote marks, where else it shows). Owner's answers (2026-12-19): look A (label, lightbulb, the sentence in quotes); label words approved as written (DE "Beispiel:", FR "Exemple :", ES "Ejemplo:", IT "Esempio:", PL "Przykład:", PT "Exemplo:", RO "Exemplu:", EN "Example:"); each language's own quote marks; on the books' words pages, the books' small word cards and the app glossary. Done 2026-12-19: APP-UX-087, test/widgets/example_line_test.dart, seen in an English proof.
- [x] **Owner 2026-12-19: "show me the store description draft 5", then "ok please go ahead!"** Draft 5 approved, the book block left out until the books are on sale (docs/marketing/StoreListing_Draft.md). Next: the English store screenshots, then the website.
- [x] **Store screenshots (2026-12-19, from the testers' report; owner: "English only", "Feature screenshots"):** seven captioned shots from the release build on the emulator (output/scratch/more128/store/, raw captures and the helper's README in raw/); captions proposed, for the owner's approval. Owner 2026-12-19: "Approve as they are. It is what it is, and is considered acceptable. No bug fix".
- [ ] **Found by the screenshot audit of 2026-12-19 (output/scratch/more128/raw/README.md), to show the owner:** (1) [owner 2026-12-19: "No fix, leave as-is"] a head hidden behind a tall object of the row below (Home: Ben behind the bookcase; Christmas Grandma's House: Blitzen behind the coat rack), a draw-order fault; (2) the magnifying glass's handle over a cat's face on the Farm; (3) the Beach's Hills and Sand look alike, no border seen; (4) area tags move as pieces are placed; (5) hint marks crowd on 10x10 grids; (6) struck marks off-centre on the car; (7) a Cats hint cut to one line; (8) Winter Town tags cut ("Chocolate Sh...") or over the stalls; (9) the Cats list opened on Very easy for what may have been a new player (APP-UX-086; to check whether a lesson was solved first). Owner 2026-12-19 on (2) to (9): "Show me pictures first". Shown (output/scratch/more128/findings_sheet.png); owner 2026-12-19: "Fix nothing, leave as-is for now" (all of (1) to (9)); (7) goes into the small-screen item below.
- [ ] **Owner 2026-12-19: "Fix nothing, leave as-is for now, mark todo -> fixes / adjustments on small screens e.g. \"give the hint box room for at least two or three lines before it scrolls, and push the cards below down a little.\" maybe also removing ornaments on small screens, such as the top ornament (per-place design) and the cat-corner-things in the top corners of hints, and Removing \"Step x of y\" on small screens. There's some measures that need to be provided to improve gaming experience on smaller screens".** Later, not before bravo. Seen in the screenshot audit (a Cats hint showing one line before its scroll arrow, output/scratch/more128/raw/02_hint_e_cats_scrolltext.png). Measures to propose with mockups: (a) the hint box keeps room for two or three lines before it scrolls, the cards below pushed down; (b) on small screens, drop the per-place top banner, the corner ornaments of the hint note (the cats, the holly) and the "Step x of y" line; (c) a definition of "small screen" (height in logical pixels) and a test at that size; others found on the way.
- [ ] **Owner 2026-12-19: "yes, publish the website and push amethyst. Then please walk me through updating 1) the itch.io page, 2) the play console, new release \"bravo\", please keep in mind that \"alpha\" release is in the closed testing phase, it has about one more week to go, until the prerequisite testers/days are met, and 3) uploading the english books on KDP, and 4) uploading the pages on Etsy".** Website published (jini.github.io 65a5a81, amethyst a37809554). Bravo tagged on 31c2eb53 and its bundle built (output/play/ruby-1.1.0+717.aab, release key). Walk-throughs given; the owner does the uploads.
- [ ] **Owner 2026-12-19, on the feature graphic (Park, hard-011, row 4 col 3): "The person with the gray hat ... Appears to be behind the door, but not quite, his chin is cropped out ... If this is a bug in the app, this is one more reason for us to switch to the 3d approach and overhaul the graphics. It is happening quite often, that z-ordering is incorrect. Meanwhile, for this release, could you please pick another image, and check if there's an issue, or if any level from the books is impacted?"** Found: not a fault of the code but the rules of 2026-12-18 at work: the café's top wall stands in front of a head on the row above and covers its lowest quarter (APP-UX-063, "B, lowest quarter"); an object of the row below covers a head whole (APP-UX-062, "Object in front wins": Ben behind the bookcase, Blitzen behind the coat rack). The books are not touched: on paper the people are letters and nothing is cut (APP-UX-067, `onPaper`). Feature graphic: two boards with nothing in front of any head proposed (Beach normal-074, Camp normal-009; output/scratch/more128/feature_graphic_clean.png). Later, the owner's call: revisit the depth rules (e.g. heads always whole) or the 3D overhaul.
- [x] **Owner 2026-12-19: "That man should be shown behind the door, not like that. Please ask me clarifications, give me options and let's fix this thing, for this particular scenario let's add a requirement and a test. We should fix this issue inside the app. Please regenerate the feature graphic for now."** Options drawn by the game (output/scratch/more134/options.png); owner: "C, but also the part from the chin down to the neck and shoulders should be shown transparently", "Every wall in front". Done: APP-UX-088 (walls in front laid over the whole head at half, `WallCover.through`), test/widgets/head_behind_wall_test.dart (hard-011, row 4 column 3), APP-UX-063 marked replaced, docs/Borders.md 17; feature graphic redrawn from the fixed Park board (sprites/feature_graphic.png).
- [x] **Owner 2026-12-19: "the stockings above the fire gif appear to be blinking, this may be due to the fact that they have some alpha cut inside them. Please check and manually correct the specific graphic, as well as the bundle zip, and impacted new_animated_v1_1.gif".** Found: frames 1 to 4 of the fireplace (Sapphire animated/fireplace_v1; the game's assets/art/objects/fireplace_f2 to f5) had the stockings' white cuffs cut out (32 pixels each). Restored from the first frame in both; Sapphire's new_animated_v1_1.gif, the animated sheet GIF and the zip remade (Sapphire ce7b8ca + fix, local tag v1.1.0 moved). A scan flagged 20 other animations with white pixels that come and go, most of them motion (wings, hops); listed to the owner, not changed.
- [ ] **Owner 2026-12-19: "Please update the app_icon to be red in color to match the ruby in the question mark. The bravo app is already uploaded, so we will provide a patch v1.1.1 to the app. For the sapphire ... let's use the same version of the sapphire to match the books and to match everything. 1 version \"release\" across all digital media ... IN the future, starting now, let's limit the number of places where we state the version number please ... walk me through what i need to do ... Maybe could i add another release in the play console too?"** Answers: icon A (the question mark in the ruby's reds, white ground); 1.1.1 = charlie (the extra languages move to delta); the version as text in few places only (About, the books' copyright line; Sapphire's zip and folder name, README, CHANGELOG, one itch line), in no picture, one file per repo read by the tools; Sapphire's unpublished 1.1.0 renamed 1.1.1. To do: icon, 1.1.1 = charlie tag and bundle, Sapphire 1.1.1 (pictures without the version), the books from charlie, the website icon, a walk-through.
