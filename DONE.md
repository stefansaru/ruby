# DONE — Ruby Detective Sudoku (ruby)

The items of [TODO.md](TODO.md) that are done (or closed as obsolete or merged), moved
here with their number, which never changes: other docs cite "TODO <n>", and a number
that is no longer in TODO.md is here. *Why:* owner, 2026-12-08: "Please move from the
TODO.md all the things that are done, and put them into DONE.md". What each day
changed, in more detail, is in [docs/process/DoneLog.md](docs/process/DoneLog.md).

Grouped by the TODO.md section the item stood in; in each, in the order it stood.

## 1. Rules and content (engine and generator)

5. [x] **Done 2026-12-11, morning, as TODO 340** (owner, by multiple choice: "Add at Hard and up"): the census of 2026-12-10 (docs/testing/ClueCensus.md) ruled; the five forms in `listCandidates` from Hard; `allothers` and `beside x3` offered but true in no case. Was: Use the clue types the engine has but the generator never draws: everyone except, two-axis exact offsets, "on exactly 1 or 3 sides", negated front/corner.

7. [x] Two-grid cases: split areas by floor or side sensibly (no Garden upstairs). Done
   2026-12-02 (GEN-057: rooms pinned to grids, a grid named after a room holds it).
13. [x] **Done 2026-12-10:** CI (`.github/workflows/dart.yml`) runs the five gates of `doctor.ps1` / `doctor.sh`: the tests with `--coverage`, then `dart run test/support/coverage_floor.dart` as the fifth step; the commit checklist's row 5b says so. Made in a worktree and not pushed: the first run on GitHub is watched under item 55. Was: **Coverage floor.** Since 2026-12-01 `doctor.ps1` / `doctor.sh` run it as the fifth gate (`dart run test/support/coverage_floor.dart`, floor 99% on `lib/engine` + `lib/gen`, measured 99.73%; docs/testing/Coverage.md). Left: add the fifth gate to CI (`.github/workflows/dart.yml`) and a line in the commit checklist. **(gate)**

## 2. The playable case

16. [x] **Merged 2026-12-08 into** item 269 (the solved card's wording). Was: Win check. Draft done: a "Case solved" card naming the murderer and the
    area, with "Next case". Left: a proper solved screen, the wording approved by
    the owner. **(owner)**

18. [x] Tutorial: built 2026-11-26 as a tab of thirteen hand-written lessons with a
    walkthrough (docs/features/Tutorial.md). The easiest tier is now called "Very easy".
    The "How to play" sheet left the menu and the app on 2026-12-01 (owner); the
    lessons are the one place the game is taught. Copy: item 99.

## 3. Notes and hints

24. [x] **Merged 2026-12-08 into** item 269. Was: Hint sentences: turn a `LogicStep` into a sentence per technique
    (docs/Techniques.md has proposals). Draft done: `describeStep` in
    `lib/engine/wording.dart`, one sentence per technique, used by the hint on the
    grid (`lib/engine/hint_story.dart`). Player-facing copy.
    **(owner)** to approve the wording.

25. [x] **Done 2026-12-12** (owner, 2026-12-11, night, batch 9: "all as proposed"): the technique's label per step with ten glossary cards, the count on the area's tab, the group in its colours, the dead end's chain, the long press on a card (docs/features/Hints.md; TODO.md, batch 9). Was: Hint ladder on screen: show squares, who is next, explain and place
    (docs/features/Hints.md). **Since the night of 2026-12-01 the hint is told on the
    game's own grid** (`hintWalk`; the hint page of 2026-11-29 is gone, see the
    DoneLog, and a Place button is ruled out: the player taps the green mark). Left of
    the ladder: the technique's name, squares for a person the player chooses, a
    picture of *why* for counting, shared rows and dead ends, and items 108, 129, 130.
    **Proposed on 2026-12-10 (night), nothing built:** the labels per technique, the
    three pictures, the long press for a chosen person, and the state of 108, 129 and
    130, in docs/features/Hints.md, "Proposed (2026-12-10, night)". Left: the owner's
    ruling on the proposals (the labels need ten glossary cards in every language);
    then build in the order given there. **(owner)**

26. [x] **Merged 2026-12-08 into** item 268: the instant red of a wrong piece is a line of item 268; if it stays, nothing more is wanted. Was: "Something is wrong" hint when the player's placements contradict the clues.
    Partly there: a broken statement shows a red cross as soon as it is contradicted,
    and since 2026-12-01 a wrongly placed piece turns red at once with "Incorrectly
    placed." (APP-GAM-015; item 117 asks whether that is too easy). Left: decide with
    item 117 whether anything more is wanted; if the instant red stays, close this.
    **(owner)**

## 4. Money (no ads: owner ruling 2026-11-25; paid once: owner ruling 2026-12-07)

35. [x] **Obsolete 2026-12-08:** no in-app purchase: the game is paid once at the store (owner ruling 2026-12-07; docs/strategy/Monetisation.md; APP-PAY-001 to 003 retired 2026-12-08). Was: One purchase that unlocks everything beyond the free packs (it was "remove
    ads, v2"; it is now the whole model and v1). Billing on Google Play, restore,
    works offline once bought. **(gate)**

56. [x] **Obsolete 2026-12-08:** the price is the app's own: USD 3.49 (owner, 2026-12-07; Monetisation.md, "Price"). Was: Confirm the price ($4.99 / EUR 5.49 / GBP 4.49 recommended) and the regional
    tiers; re-check the rivals' live listings first. **(owner)**

57. [x] **Obsolete 2026-12-08:** nothing is free and nothing is gated: the app is bought once at the store and everything in it is open (owner ruling 2026-12-07; Monetisation.md). Was: Decide what is free (recommended: tutorial and easy) and build the gate on
    the other tabs: the price is shown before anything is locked. **(owner)** for
    the split.

61. [x] **Obsolete 2026-12-08:** nothing is sold inside the game (Monetisation.md, rule 2; owner ruling 2026-12-07). Selling anything later needs a new ruling first. Was: Decide whether extra statements ("+") or hints are ever sold. Today both are
    free. **(owner)**

80. [x] **Obsolete 2026-12-08:** there is no purchase inside the game; future packs come with the app (Monetisation.md). Family sharing is the one point left: Monetisation.md, "Open". Was: Decide whether future packs are included in the one purchase (recommended:
    yes) and whether family sharing is on (docs/strategy/Monetisation.md).
    **(owner)**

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

89. [x] **Merged 2026-12-08 into** item 268. Was: Judge the art on the phone: can every object be named at a glance, do the
    tokens read on every floor, is anything soft or out of style? Redo single
    sheets as needed. **(owner)** **(device)** First verdict 2026-11-26: five
    points, all taken up (DoneLog); judge the result: MT-17 in the manual plan.
    Since 2026-12-01 a person is a head or a letter, not a whole token: item 110.

90. [x] Done 2026-12-01: the screens are drawn with the `ui` art (APP-UX-012, the
    DoneLog's sixth round; TODO 139 closed) and cat mode shows cats' heads. What is
    left: 149 (art drawn and unused) and 150 (still Material).

78. [x] **Done 2026-12-08:** the Android adaptive icon (`mipmap-anydpi-v26`, foreground and background), the iOS `AppIcon` set (both made by `tool/cut_icon.py`, APP-AST-005) and the splash screen (92baf19) exist; seeing the iOS ones on an iPhone is item 247. Was: Android adaptive icon (foreground and background layers), the iOS icon set
    and a launch screen. The Android launcher icon is the accepted drawing
    (2026-11-25); the launch screen is still Flutter's default.

79. [x] Overtaken 2026-12-01: the owner asked for a font choice. The menu has "Font"
    (the device's own, Jersey 15, VT323) and the area names are in Tiny5; what is left
    is item 126.

110. [x] **Merged 2026-12-08 into** item 268. Was: Judge heads and letters on the phone (MT-18.6 to 18.9, MT-22.5): which of the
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

115. [x] **Done 2026-12-08:** built, and in use on the owner's phone through the reviews of 2026-12-06 to 2026-12-08 (nine languages since German and Italian, 2026-12-07). Left: the native review (item 142) and the language decisions in item 269. Was: **The Language menu and the eight languages** (owner, 2026-12-01;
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

46. [x] **Dropped 2026-12-11 (owner):** "I don't think I'll want notifications enabled or daily puzzles, so i think we can cross that one out too, we can mark it as such in the strategy" (docs/strategy/Objectives.md, "Not planned"; docs/features/DailyCase.md kept as the record). Was: Daily case: one shared case per day from a date-seeded slot (docs/features/DailyCase.md).
47. [x] **Dropped 2026-12-11 (owner), with 46:** a streak and a calendar belong to the daily case. Was: Streak and calendar.

## 8. Release

51. [x] **Done 2026-12-08:** the privacy policy is live at https://jini.solutions/ruby/privacy/ (TODO 266); the store's own forms (data safety, content rating) are item 50. Was: Privacy policy and the legal checks that still apply without ads (children, data safety).
52. [x] **Done 2026-12-10:** `tool/build_release.ps1` (`flutter build apk --release` with the signing config of `android/app/build.gradle.kts`, refused without `android/key.properties`; the APK's path, size and version; `adb install -r` on the one device `adb devices` lists, or `-Device`; never `flutter install`) and `tool/build_internal.ps1` (`--debug`, or `--profile` with `-Profile`; installs only with `-Install`, since the debug key cannot update the release-signed game); both judge by exit codes, take `-WhatIf`, were syntax-checked and dry-run; docs/process/Building.md, "The build scripts". The release build itself was not run (the key is the owner's). Was: `build_internal` / `build_release` script twins. (Signing since 2026-12-05, item 245, and versions with codenames since 2026-12-07, docs/process/Releases.md, are done.)

54. [x] **Done 2026-12-08:** the page https://jini.solutions/ruby/ is live, with its privacy policy (TODO 266). Was: **Website page for Detective Sudoku** on jini.solutions: a `SiteApp` entry,
    page and privacy modules in `amethyst/lib/wizard/website/`, an icon, then
    `py -3 lib/wizard/wizard.py --website`. Deliberately not done yet (owner,
    2026-11-24): keep it here until the game has a name check and an icon.
55. [x] **Done 2026-12-11, morning:** CI green on all five gates (run 48725913454, commit fb4383b), the first green run since 2026-12-02. Two causes: CI took the newest stable Flutter while the desk runs 3.47.0 (pinned, 92dbe6f), then one test, `ink_test.dart`'s gap round the grid numbers, where Linux draws the foot of the "1" apart from its stem (the measure skips a pale row thinner than a logical pixel); the log read with `gh`, installed and signed in by the owner that morning. Was: CI on GitHub: confirm the workflow in `.github/workflows/dart.yml` runs green on the first push (all five gates since 2026-12-10, TODO 13).

## 9. Modes and copy (added 2026-11-25)

58. [x] **Merged 2026-12-08 into** item 269. Was: Approve or change the new player-facing copy: hint lines (`describeStep`;
    the hint's own sentences are item 128), "How to play" (`howToPlay`; printed in the books only since
    2026-12-01), the solved line, the cat-mode words (docs/features/Modes.md has them
    side by side). **(owner)**

60. [x] **Merged 2026-12-08 into** item 268. Was: Play the new build: are the ticks, the "+", the greyed cards and the area
    names right? Is any title or object pairing still odd? **(owner)**

63. [x] "Missing item" is no longer a mode of its own: since 2026-11-26 every mode has
    four finds (detective: victim, wallet, gun, necklace; cats: mouse, kitten, fish, ball
    of wool) and the existing cases take turns through them (GEN-043).

64. [x] **Merged 2026-12-08 into** item 268. Was: Time a random hard and expert case on the phone (ManualTestPlan MT-16.10),
    and since 2026-12-01 a random Very hard one (MT-18.3: up to two minutes on a
    desktop, never timed on a phone; the button says "a few minutes"). If it is slow,
    pre-generate a spare case per tier in the background. **(device)**

65. [x] Expert pack size: 100 since 2026-12-01 (owner), as Very hard.

67. [x] Closed 2026-12-01 by the owner's ruling "No submit": the check runs by itself
    when the last person is placed, as built; APP-GAM-002's submit step is retired.

69. [x] Closed 2026-12-01 by GEN-046: a long object lies whole or is not drawn, and
    `checkShipped` refuses one that has not its shape. (It was: a wide object that the
    generator gave one square only is drawn as the whole object, small.)

84. [x] **Obsolete 2026-12-08:** since the three doors (APP-UX-017, 2026-12-02) no telling is the default; the store listing says "Three stories". Was: Cat mode in the store: say in the listing and the content rating which
    telling is the default, if cat mode is to widen the audience
    (docs/features/Modes.md). **(owner)**

93. [x] **Merged 2026-12-08 into** item 269. Was: Approve or change the Christmas copy and the cast names
    (docs/features/Modes.md). **(owner)**

94. [x] **Obsolete 2026-12-08:** the Christmas pack is in the paid app like every pack, behind its own door on the main page (APP-UX-017). Was: Christmas pack: free or behind the purchase; point to it from the home screen
    in December? **(owner)**

95. [x] "Person" wording in cat and Christmas statements: settled by the owner's
    ruling of the evening of 2026-12-01 (cats: cat, male, female; Christmas: friend,
    boy, girl; in every language). Polish at Christmas is item 145.

96. [x] The `things` sheet (wallet, gun, necklace, kitten, fish, ball of wool): arrived
    and cut on 2026-11-26; `assets/art/things/` is in `pubspec.yaml`.

97. [x] **Obsolete 2026-12-08:** no murder and no theft any more (GEN-059, GEN-060; owner, 2026-12-02 and 2026-12-07): each mode has its ten lost things, and the words are "lost" and "found". Was: Approve or change the finds and their copy (docs/features/Modes.md, "What a case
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

99. [x] **Merged 2026-12-08 into** item 269. Was: Approve or change the copy of the tutorial: the titles and one-line summaries
    of the thirteen lessons and their 161 steps (`tool/write_lessons.py`), told as
    detective, cats and Christmas. Also to judge on the phone: the size and place of the
    step card, and whether a Back button is wanted. **(owner)**

101. [x] Glossary with a small lit grid per word, and the key words of a statement as bold
    links to it (built 2026-11-27, docs/features/Glossary.md). Open: its copy (owner;
    28 explanations since 2026-12-01, the new words in item 112), and whether the links
    get in the way of selecting a card (judge on the phone; more of a statement is a
    link now that "in" and the object words are, MT-17.18 and MT-18.11b).

105. [x] **Merged 2026-12-08 into** item 142 (the same work). Was: Translations: the review: see 142. (Since 2026-12-01 a review prompt is made
    by the game from what it really says, `dart run tool/write_review.dart <code> |
    all`, one per language with a file of every grammatical form; all eight are
    written. The brief of 2026-11-27, `translation_review_prompt.md`, is superseded.)
    Left: send each prompt to a native reader and bring the answer back **(owner)**.

106. [x] **Merged 2026-12-08 into** item 269. Was: English copy found while listing the sentences (2026-11-27), to approve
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

108. [x] **Merged 2026-12-08 into** item 269. Was: Lesson 2, "The Controls", and the menu. (The hint part was done on the night
    of 2026-12-01: lesson 2 walks the hint on the grid in three steps, copy in item 128;
    `describeHint` and "Tap the square the hint named." are gone.) Left: the app bar of
    a lesson has the three-dots menu (greyed while the walkthrough leads, no modes
    after), and lesson 2 says nothing of it nor of heads and letters: should it?
    **(owner)**

109. [x] **Merged 2026-12-08 into** item 268. Was: Judge the new packs (made again 2026-11-29): are the statements varied enough
    with relative ones capped at a third, and do the doors make sense everywhere?
    Ice is not water: a door may still open onto the Ice Rink or the Frozen Pond.
    **(owner)** The packs were made again on 2026-12-01 (item 113); the questions stand.

112. [x] **Merged 2026-12-08 into** item 269. Was: Approve or change the copy of 2026-12-01 **(owner)**:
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

113. [x] **Merged 2026-12-08 into** item 268. Was: Judge the packs of 2026-12-01 (MT-18.12 to 18.15): do landmarks standing once
    make the rooms look right; do long and cornered objects read as one object while
    they are labelled shapes; are there too many or too few of them; does "beside a
    counter" or "on exactly 2 sides" of one corner counter read fairly? **(owner)**

114. [x] The books after 2026-12-01: done the same day. The owner ruled people in print
    (a card: the head with a letter badge; a solved map: lettered discs; a map on
    paper never shows heads), and the three books were made again with the long
    objects, the four fonts and the numbered maps (docs/features/Books.md, "The books
    of 2026-12-01"). What is left of the books is in items 102 and 151 to 153.

116. [x] **Merged 2026-12-08 into** item 269. Was: Approve or change the copy of the afternoon of 2026-12-01 **(owner)**. Every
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

117. [x] **Merged 2026-12-08 into** item 268. Was: Judge on the phone what was built on the afternoon of 2026-12-01 (MT-19)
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

119. [x] **Merged 2026-12-08 into** item 269. Was: Decisions on the languages **(owner)**. Built one way on 2026-12-01 so that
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

120. [x] **Merged 2026-12-08 into** item 268 (the Language entry is in daily use since 2026-12-06). Was: Seen on no phone: the Language entry, the flags (emoji: drawn by Android and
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

122. [x] **Obsolete 2026-12-08:** the gold ring is gone (owner: the silent piece is drawn bare, `lib/widgets/piece.dart`), and since GEN-059 the silent piece is a thing, not a person. Was: **The gold ring of the silent piece** (the agent's choice, 2026-12-01)
    **(owner)** **(device)**. The victim is to look like anybody ("just use a regular
    person"), so its ring is what tells it: gold between two thin dark lines, thicker
    than a suspect's dark ring, the same round the mouse, the wallet, the star, and
    round the black "V" disc in the letters view. Alternatives: another colour (red is
    taken by a clash, white by the selection); a small badge on the ring; no mark on
    things, which are told by being things; or keep one head for all victims.
    `silentGold` and `_silentRing` in `lib/widgets/piece.dart`.

123. [x] **Merged 2026-12-08 into** item 269. Was: **Approve or change the copy and the names of the evening of 2026-12-01**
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

124. [x] **Merged 2026-12-08 into** item 268; its last bullet is the last bullet of item 144, in item 269. Was: **Judge the packs and the rooms of the evening of 2026-12-01 on the phone**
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

127. [x] **Merged 2026-12-08 into** item 268. Was: **Judge the night's build of 2026-12-01 on the phone** (nothing of it has been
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

128. [x] **Merged 2026-12-08 into** item 269. Was: **Approve the copy of the night of 2026-12-01** (proposed, in use). **(owner)**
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

132. [x] (Done the same night: the six languages were written in full and are offered;
    kept for the record.) **The six stub languages need the members of the night of 2026-12-01**:
    `squareName`, `gridNumbersLabel`, `hintStepOf`, `hintTaken`, `hintOneLeft`,
    `hintOnlyLeft`, `hintWrongStatement`, `hintWrongClash`, `hintNotAmong`,
    `hintTakeOff`, the `{sq:...}` lesson placeholder and about 75 new lesson lines
    (`docs/process/AddingALanguage.md`, "What changed on the night of 2026-12-01").

## 10. Other screens (investigated 2026-11-25, docs/features/Screens.md)

88. [x] **Done 2026-12-08:** the owner's phone holds the build of dc001b2 (installed 2026-12-08). Whether the app stays on the BRAVIA goes with item 74. Was: Put the build with the area-name tabs on the owner's phone (it was not
    connected on 2026-11-25), and decide whether the app stays on the BRAVIA.
    **(device)** **(owner)**

## 11. Found on 2026-12-01 (night) and after

134. [x] **Merged 2026-12-08 into** item 269. Was: **Copy of the object card, to approve** (with item 128): "It covers 2 or 3
    squares." for an object of two sizes (a hedge), and for an object that blocks
    only "It covers 3 squares." without "Someone on one of them is on it, not beside
    it." (proposed by the generator agent, built 2026-12-01). **(owner)**

137. [x] **Merged 2026-12-08 into** item 268. Was: **Owner judges the magnifying glass on the phone** (APP-GAM-016, built
    2026-12-01 with a glass drawn by the game): the five seconds, its size, the pop,
    how long it lingers on the found piece (0.45 s), the slow pulse and that it rests
    after about a minute (38 pulses); and that 33 of the 1213 cases never show it
    (their boards leave more than one square for the last piece). **(owner)**

138. [x] **Done 2026-12-08:** the 27 sounds and the three of the motions are in `assets/sounds/` and have been heard on the phone (the owner's rulings on them of 2026-12-05 to 2026-12-07: the clean sound, the doors' pops, one click per object, the jingle; DoneLog). The ElevenLabs licence for a paid app moved to item 50. Was: **Sounds**: the owner makes the 27 effects (prompts in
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

140. [x] **Merged 2026-12-08 into** item 269. Was: **Copy to approve, second batch** (2026-12-01): the menu entry "Sound"; the
    button "Last step" in the bar of a long hint (shown while more than three steps
    are still to come; it goes straight to the last). **(owner)**

143. [x] **Cast names in other languages**: ruled 2026-12-01 by the owner, "Keep
    English names (for now)": "Santa", "Mrs Claus" and the rest stay English in every
    language, as built; to be revisited after the native review (item 142). The options
    stay in docs/features/Translation.md, "The names of the Christmas cast".

144. [x] **Merged 2026-12-08 into** item 269 (the capital "He", "1 rows" and "1 people" are fixed in the code since). Was: **English copy to approve, found by the translators** (2026-12-01; nothing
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

146. [x] **Merged 2026-12-08 into** item 142 (for the native reviewers). Was: **Romanian and Polish say "Incorrectly placed." without agreement**
    ("Loc greșit.", "To złe pole."; French, Spanish and Portuguese agree with the
    piece since 2026-12-01). Kept: the neutral line reads better than a
    gendered one there. For the native reviewers. **(owner)**

147. [x] **Make the books again** with `drawnLostThings` at 10: done at the final run of
    2026-12-01 (`output/20261201_192835/`, docs/features/Books.md).

148. [x] **Merged 2026-12-08 into** item 268. Was: **Judge the pixel interface on a phone** (2026-12-01, APP-UX-012): MT-27 in
    `docs/testing/ManualTestPlan.md`; seen only in rendered pictures
    (`output/shots/ui_art/`). In particular the wooden bar under the status icons, the
    pressed button, the speed of the star burst, the panel scale (a third) and the
    paper's grain. **(device)** **(owner)**

153. [x] **Merged 2026-12-08 into** item 269. Was: **The books' own copy** (`tool/make_book.py`, books agent, 2026-12-01), to
    approve **(owner)**: the Christmas book calls the cast "suspects" in the line under a
    title while the engine says "friends"; "2 squares" under a long object; the
    titles; the tips; the Christmas titles repeat their adjective ten times in a row
    ("The Wandering Present", "The Wandering Star" ...: the adjective changes every
    `drawnLostThings` cases so that no title comes twice).

155. [x] **Stale code comments** (fixed by the robustness audit, 2026-12-01) (found by the docs audit, 2026-12-01; code was not
    touched by the audit): `lib/lessons/telling.dart` `lessonsFor` ("its cast has none in
    a statement"); `lib/engine/hint_story.dart` `WalkCause.fallback` and the
    `hintOnlyLeft` comments in `lib/engine/lang/` ("never in a shipped case": one walk
    in a shipped case ends there, item 133); `lib/widgets/art.dart` `head()` ("a reindeer
    has no drawing at all yet"); `lib/widgets/zoom_view.dart`, the corner button's
    comment cites TODO 136, which is about something else.

157. [x] **Done 2026-12-12** (owner, 2026-12-11, night, batch 10, on `output/scratch/more37/rules_group.png`): "Case rules" and "Statements" headings (APP-UX-027). Was: **Case-wide clues in a group of their own** (left over from APP-UX-007, retired
    2026-12-01 by the owner's ruling "Automatic ticks"): that file also asked for the
    case-wide clues (the rules) to be visibly apart from the people's statements; no
    other requirement carries it. Wanted? **(owner)**

158. [x] **Merged 2026-12-08 into** item 268. Was: **Ticks among the placed, on a phone** (owner's ruling, late 2026-12-01; GEN-036
    rewritten, built and tested the same night): a statement about everybody else is
    ticked among the people placed and the tick can turn into a cross. Play it (MT-29.1
    to 29.5) and judge whether a tick that later turns into a cross reads as fair.
    **(owner)**

159. [x] **Done 2026-12-08:** 83 second drawings of one-square objects are in `assets/art/objects/` (`<name>_2.png`, APP-UX-013); seeing them on the phone is item 268. Was: **Second drawings of the one-square objects** (owner's ruling, late 2026-12-01;
    APP-UX-013): the game looks for `assets/art/objects/<name>_2.png` and alternates
    as for the long objects (built and tested with substitute images). Waiting: the
    prompts (art agent, same night), the owner's images, the cut. Then MT-29.6 and 29.7.
    **(art agent, owner)**

163. [x] **Merged 2026-12-08 into** item 268: built, and the peeking cats are cut (TODO 252); judging the looks is in item 268. Was: **A look per mode: Christmas and cats** (owner, 2026-12-01). Built
    2026-12-02 as the owner chose, approach (c) (APP-UX-015,
    `lib/theme/mode_look.dart`, docs/features/Modes.md "The look of each mode"):
    Christmas complete (paper, ink, a band of snow, lights and holly on the top bar,
    holly on the hint note, snow on the solved card); cats with what is drawn (paper,
    ink, ginger accent, the tail on the note, paws on the solved card). Left: the owner
    judges it on a phone (MT-36), and the three peeking cats (`ui_ornaments_cats_2`) are
    cut; they then show by themselves (listed in `ornaments.json`, no code).
    **(owner, then art agent)**

164. [x] **Done 2026-12-08:** `objects_dune` and `objects_snow_pile` came back and were accepted, both variants (docs/Art.md, the table after 12.40). Was: **Dune redrawn with cacti** (problem 28): the prompt `objects_dune` is first in
    `output/prompts/all_prompts.txt`; the old drawing is kept in
    `output/old/dune_before.png`. The snow pile has the same fault (a pale heap on pale
    snow): redraw it too? **(owner, then art agent)**

165. [x] **Merged 2026-12-08 into** item 81 (the same wish: keep a board in progress). Was: **Keep a board in progress when a case is left** (2026-12-01, found with
    APP-GAM-017): neither the pieces nor the player's crosses are kept when the player
    goes back to the list; a case opens empty. Wanted? If so, one saved board per case
    (pieces, crosses, extra statements already are). **(owner)**

166. [x] **Merged 2026-12-08 into** item 268. Was: **Judge the view round of 2026-12-01 (evening) on the phone** (MT-31 to
    MT-33): faces whole with a green or red edge hugging them, the gold edge of the
    silent piece, the cross on a wrong piece and no tick on a right one; black letters
    on the cards; letters centred in their discs and discs in their squares; black
    crosses; the player's own crosses (long press), told apart from the game's by
    weight: enough, or a pencil grey instead? The numbers round the grid at an even
    distance on all four sides; "Next case" across the solved card. **(owner)**
    **(device)**

167. [x] **Merged 2026-12-08 into** item 268. Was: **A wrong piece: cross badge or dashed outline** (2026-12-01): with the green
    tick gone, a right piece is told by green alone and a wrong one by red and its
    cross. The agent kept the cross (APP-ACC-001). Alternative: no badge at all, the
    red edge dashed. Confirm. **(owner)**

168. [x] **Merged 2026-12-08 into** item 142: the English is approved (2026-12-02); the drafts wait there. Was: **Hint copy** (hint agent, 2026-12-01; APP-GAM-006): the crossing-step
    sentences and "Previous" **approved as written in English** (owner, 2026-12-02);
    left: native readers of the five drafts (item 142). **(owner)**

169. [x] **Merged 2026-12-08 into** item 268. Was: **Judge the hint round on a phone** (problems 24 to 29): one step per statement
    with struck letters, highlighted squares and areas, Previous, the bar's layout.
    **(owner)** **(device)**

170. [x] **Merged 2026-12-08 into** item 269. Was: **Copy to approve, view round** (2026-12-01, evening): the object card's
    sentence for every object of several squares one can be on now follows the
    owner's approved English for the bed ("If someone is standing on one of the
    squares, it is considered "on" the bed, not "beside" the adjacent bed square.")
    with each object's name; the five drafts (es, fr, pl, pt, ro) say the same meaning
    and wait for TODO 142. The silent piece in the letters view is a letter: `V` in
    every everyday case (Viola the kitten, the wallet, the gun), `?` for what is lost
    at Christmas (its id): confirm. The "+" of the cards is the lightbulb, as the
    bar's hint is: two lightbulbs, two meanings (more statements, a hint): confirm.
    **(owner)**

171. [x] **Merged 2026-12-08 into** item 268. Was: Problem 33 done (GEN-050, 2026-12-01): the diving board's plate stands on the
    pool's edge. See it on the phone: tutorial-010's plate should now be at row 4.
    **(owner)**

156. [x] **Done 2026-12-12** (`CaseSession.solvedLine`, `showsLooks` in `lib/engine/story.dart`, `test/engine/view_decisions_test.dart`; moved here by the architecture pass of 2026-12-13). Was: **Two decisions the case screen makes itself** (robustness audit, 2026-12-01;
    behaviour not changed, listed for the owner): (a) the solved card reads the
    certified solution straight from the case (`describeSolved(c, c.solution!, mode)`
    in `_solvedCard`, `lib/screens/case_screen.dart`) instead of asking the session
    for the solved line; (b) a person's card decides by itself whether it shows their
    looks (`_personCard`: no looks for a silent piece unless the find is named, as
    the mouse and the kitten). Both are game decisions in the view, against "the
    engine decides, the view draws": candidates to move into `CaseSession` or the
    wording, with a test each, when the screen is next changed. **(owner)** to agree,
    then **(agent)**.

## 12. The round of 2026-12-02

172. [x] **Done 2026-12-08:** the machine sweep of every case and the three map viewers ran on 2026-12-02 (DoneLog; GEN-051 to GEN-058); the cases played on an emulator as a player are item 187. Was: **Exploratory campaign over every case** (owner, 2026-12-02: "run exploratory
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

173. [x] **Merged 2026-12-08 into** item 268. Was: **Judge the lessons round on a phone** (2026-12-02, APP-GAM-008; MT-34): one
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

175. [x] **Merged 2026-12-08 into** item 269. Was: **Lesson 2's hint steps on a small phone** (2026-12-02): at 360 x 780, "The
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

183. [x] **Merged 2026-12-08 into** item 142. Was: **Native review of the names of the new kinds** (bookshelf, kitchen worktop,
    service counter; and since the evening of 2026-12-02 cargo pallet, cargo net,
    haystack, work table, rock pool, beach grass, lane rope, ball basket; agent drafts in
    all seven); goes with item 142. **(owner)**

178. [x] **Copy to approve: the "Wrong square:" sentences** per reason kind (APP-GAM-015;
    play-screen agent, 2026-12-02): English **approved as written** by the owner the
    same day; the seven drafts wait on item 142. The new line for a broken statement
    about others (item 186) is proposed apart.

179. [x] **Merged 2026-12-08 into** item 268. Was: **Judge on a phone: the tabs** (APP-UX-008; 2026-12-02): 12x12 tab names at the
    numbers' size, every tab see-through (all of them since the owner's problem 35 the
    same day), the white names readable on pale floors. **(owner)** **(device)**

180. [x] **Merged 2026-12-08 into** item 268. Was: **Judge on a phone: cases made ahead** (APP-GAM-018; 2026-12-02): "Generate"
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

188. [x] **Merged 2026-12-08 into** item 268. Was: **Judge the mode looks on a phone** (APP-UX-015, MT-36, 2026-12-02): is the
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

194. [x] **Merged 2026-12-08 into** item 268. Was: **Judge the play screen round on a phone** (2026-12-02; MT-38): press and drag
    for crosses (and erase), the undo arrow, the bar's new order with long titles, every
    tab see-through, the necklace without its halo, no card cut under the solved card.
    **(owner)** **(device)**

195. [x] **Copy to approve: "Undo"** (2026-12-02): the tooltip of the new arrow,
    `Wording.undoButton`: "Undo" (en-GB and en-US), **approved as written** by the owner
    the same day; drafts "Deshacer", "Annuler",
    "Cofnij", "Desfazer", "Anulează" wait on item 142. **(owner)**

196. [x] **Merged 2026-12-08 into** item 268. Was: **Objects with a back** (APP-UX-016; 2026-12-02, B2): owner to judge on a phone
    and in a printed book (`output/shots/facing/compare_*.png`). Open choices: the sunbed
    is left out; a backed object exactly in the middle stays as drawn. **(owner)**
    **(device)**

197. [x] **Merged 2026-12-08 into** item 268. Was: **Judge on a phone: "area" and "grid" as links** (APP-UX-004; 2026-12-02, B4):
    they are now bold links everywhere (statements, the find's card, hints). Not too much
    bold? Do the taps get in the way of selecting a card? **(owner)** **(device)**

198. [x] **Merged 2026-12-08 into** item 142. Was: **Native review: the "Area" and "Grid" cards** (2026-12-02, B4): the six
    language drafts need a native reader; goes with item 142. **(owner)**

199. [x] **Lessons 14 "Two in Two Columns" and 15 "Crossing Squares"** (2026-12-02, owner:
    "teach in the tutorials also the topics depicted in input/problem38 and 39"; boards and
    words of our own): English copy proposed, six languages agent drafts; owner to decide
    whether they move before the case-rule lessons. Ruled 2026-12-02: they stay at the end
    (14, 15); English approved ("Approve, I'll check on the phone"). **(owner)**

200. [x] **Lesson texts carry glossary link marks** for area / grid / same area / same grid
    (26 lines, 2026-12-02): approved 2026-12-02, to be checked on the phone. **(owner)**

201. [x] **Merged 2026-12-08 into** item 269. Was: **Books, copy to approve** (2026-12-02): "Try ideas here" and the running head
    "RUBY DETECTIVE SUDOKU · <mode> · <place>"; should the title page also say "Ruby Detective
    Sudoku"? Batch `output/20261202_203125/`. **(owner)**

202. [x] **Done 2026-12-10 (the tool; whether to sell it is the owner's, TODO 202):** `tool/make_book.py` makes the KDP paperback in US Letter when `--sizes` names `letter` (`extra_sizes` of the KDP target, `sizes_of`; without `--sizes` each target makes its own sizes, KDP A4 only, as before), with the A4 margins in millimetres; `tool/book_cover.py` makes its cover at KDP's 8.5 x 11 in trim and a settings sheet that says "= US Letter", why premium colour is kept, and that this trim is on the Expanded Distribution list. KDP Letter is not in the union of spreads nor in the shared layout, so the frozen page order stays; a case that would not fit is reported. Sample: the English Cats book, `--lang en-GB --book cat --target kdp --size letter`, 2.9 min, 251 pages as the A4 edition (the one page order kept), 115.9 MB, cards 16.4 and 15.3 pt, no problem; cover 453.17 x 285.75 mm, spine 15.02 mm (in a worktree's `output/`, not kept). Was: **KDP Expanded Distribution**: A4 is probably not eligible (from summaries; check kdp.amazon.com). If it is wanted, make the paperback in Letter too (one entry in TARGETS of tool/make_book.py). **(owner)**
203. [x] **Done 2026-12-10 (measured, nothing to change):** the nine English PDFs of `output/20261210_172135/` measured with PyMuPDF (`output/books_measure_2026-12-10.md`): cards 17 to 79 mm high; the free room under them 9.3 to 17.2 mm on a one-page case and 2.7 to 39 mm on a spread's cards page (no page has 1.5 to 2 in free since the HTML layout of 2026-12-08, where Chrome measures every page and the spreads' right page gives both grids the whole height); the smallest grid square 13.2 mm (Etsy Letter 8x8; KDP A4 14.3), map and practice grid alike, none under the 10 mm floor; the frozen books hold 4x4 to 8x8 only, so the four 11x11 and 12x12 cases of the item are not in them, and `check_pdf` already measures the practice grid of every page. Etsy files 18.2 to 18.9 MB in all ten languages, KDP 111 to 116 MB. Was: **Books: measure the cards' height from a first PDF** instead of the estimate, so 9x9 pages can use their free 1.5-2 in for larger statements and a larger practice grid; four cases get a practice grid under the minimum (cat 11-04, 12-04, 12-05, Christmas 12-04). Etsy PDFs are 18.7-19.6 MB, close to 20 MB. **(agent)**
205. [x] **Merged 2026-12-08 into** item 268. Was: **Judge the three doors on a phone** (APP-UX-017; owner, 2026-12-02: "3 big
    doors"; MT-39): the main page, each door's list in its look, the back arrow to the
    main page, no mode in the menu, ticks per door and lessons shared. Pictures:
    `output/shots/doors/`. **(owner)** **(device)**

211. [x] **Done 2026-12-08:** the app, the books, the store listing and the reel scripts carry the working name; the name check before any sale is item 49. Was: **Ruby Detective Sudoku everywhere** (2026-12-02): the app, books, store listing and reel scripts carry the name; the trademark and store check (TODO 49) still runs before any sale. **(owner)**

216. [x] **Merged 2026-12-08 into** item 268. Was: **Judge the tutorial's strip on a phone** (APP-GAM-008, owner's rulings of 2026-12-03 on input/problem40 to 45): the step in a strip under the top bar, the map at its size and the page scrolling what the step lights into view; Previous / Next / X like the hint's bar; "Your move" greyed on a step that waits (English "Your turn", owner 2026-12-03; the Romanian "Acum tu"); "Resume tutorial" / "Start tutorial" (English proposed; agent decision: resume at the step reached with that step's board). Pictures: `output/shots/tutorial_ui/`. **(owner)** **(device)**

217. [x] **Merged 2026-12-08 into** item 268. Was: **Judge the placement pulse on a phone** (APP-GAM-015, 2026-12-03): twice on a right square then the list scrolls (0.7 s), once on a wrong one; with reduced motion no pulse and the list jumps; in a lesson the list is left to the step (agent decisions). **(owner)** **(device)**

220. [x] **Merged 2026-12-08 into** item 268 (what of it is still a choice). Was: **Judge the round of 2026-12-03 on a phone** (owner's rulings in `output/round_1203/decisions.md`; pictures in `output/shots/grid_1203/`, `output/round_1203/screens_shots/`, `output/shots/play_1203/`): the magnifying glass on a solved board (its size; its handle over a neighbour's head on small grids, e.g. lesson 1 over Anna); heads at 90% of the square hiding the object under them (a chair under a head is barely seen); the red corner X on every floor and the dark grey grid lines on dark floors; the lying bunk berth (about a fifth of each end square bare); the luggage rack and the dining table at 40 px; the height of the Christmas snow on the bar; the size of the detective's hat-and-glass mark; the tops repeated along the bars and the doors; the three buzzes (tick, light, strong) and their strength, with the phone's "touch feedback" setting on; "right" at 80%; the French narrow spaces (U+202F, U+2011 are in none of the four fonts: the phone draws its own); and the night's round (APP-UX-015, APP-UX-017; pictures in `output/shots/modecolour_1203/`): the mode colours (carmine; caramel and peach; pine and berry), the bigger detective hat (0.9 of the band), the door gap (28 px) and "Easy, then remember" (the lists open on Easy, then on the tab last used). Note for the owner: the cats' bar is #935A33, darker than your #B8794A, because cream text on #B8794A has a contrast of 3.1, below 4.5; #B8794A is the bar's rim. Then a ManualTestPlan line for APP-UX-018. Since 2026-12-04 the carmine, caramel/peach and pine/berry colours, the 0.9 hat and the three heads are gone; judge instead the round of 2026-12-04 (`output/round_1203/decisions.md`, "Problem 64 and new19" on; pictures `output/shots/design_1204/final/`, `output/pixel_try/crisp_*.png`, `output/pixel_try/shots_cards/`, `output/shots/art_round9/icon_preview.png`): the "C Deep mode colour" colours in every mode (oxblood, caramel-brown, pine bars; brass tabs and buttons; the selected card's muted frame; the detective's quiet stripe instead of the plaid) (APP-UX-015); the hat at 1.5x the band, standing on its foot; the cat on the roof's ridge; five heads per door (APP-UX-017); the new question-mark app icon on the home screen and in the app drawer, round and square masks (APP-AST-005); the bigger area names and margin numbers (0.235 of a square, 8.2 px floor on big grids) and the crisp, nearest-pixel drawing of grid art, pieces and icons (APP-UX-019); the statement cards' heads at 68 px (APP-UX-014). Since the night of 2026-12-04 the hat and glass are gone from Detective everywhere and the doors spread to fill the screen (no 28 px gap); judge also (`output/round_1203/decisions.md`, last sections; pictures `output/shots/anim_1204/`, `output/shots/p67/`, `output/shots/long_press_1204/`): the motions of APP-UX-020 (the three doors landing from left and right with `door_land`, the door opening into its list and closing back, the list rows sliding in, the board drawn on a new case with objects flying from the nearest edge and `board_land`: is 1.8 s too long on a 12x12?, the dust, the placement bounce and the shake of a wrong one (APP-GAM-015), the solved celebration's sparkles, snow or paw prints: the detective's sparkles are small; a tap finishes each, reduced motion shows none); the magnifying glass centred on the find, smaller at an edge (about 0.82 in a corner) and arriving in 1.4 s, with the find at 1.2 under the lens partly cut by the ring in a corner (APP-GAM-016); the hint's Close in the top right corner and the hint explanations of GEN-068 (each of the person's squares named with its reason, "on is not beside"), and a lesson's last hint step without its row of buttons; a long press on an object opening its card with all its squares ringed, the dim of the card's sheet over the rings, and a drag from it painting nothing (APP-UX-004, APP-GAM-017); the vibration now through the game's own Android channel (`com.jinisolutions.ruby/vibration`, amethyst's way: the view's haptic feedback with FLAG_IGNORE_GLOBAL_SETTING, so it buzzes with the phone's "touch feedback" off; owner 2026-12-04: "vibration doesn't work") and the new vibration and undo icons. Then a ManualTestPlan check "long press an object". **(owner)** **(device)**

222. [x] **Draw `icon_vibration`** (APP-UX-018, 2026-12-03): Material's vibration icon stands in on the menu until then. The prompt is written (2026-12-03 night): sheet `ui_icons_3`, since 2026-12-04 prompt 1 of 11 in output/prompts/all_prompts.txt (item 226), with `icon_vibration`, `icon_vibration_off` and `icon_undo` (TODO 192); the drawing is awaited. When it arrives: a `UiArt.vibrationOff` name and the menu swapping it in when the switch is off, as the Sound entry does. **(art, then agent)** Done 2026-12-04 (`input/new20`): `icon_vibration` and `icon_vibration_off` cut, `UiArt.vibrationOff`, the menu swaps them (APP-UX-018 amended; `haptics_test`).

223. [x] **Done 2026-12-08:** `lib/engine/lang/es/es_lessons.dart` no longer says "pieza" (checked 2026-12-08). Was: **Spanish lesson 8's subtitle still says "pieza"** ("cómo cuenta la pieza que no habla", `lib/engine/lang/es/es_lessons.dart`), a word the lessons avoid (APP-GAM-008); needs another word (WORDS, 2026-12-03). **(agent)**

226. [x] **Done 2026-12-10:** `input/clothes.png`, the standing washing line with its washing on one side, cut over `wide/washing_line_v1.png` by round 15's cutter (docs/Art.md 12.57); the sheet drew it thin (half the square's width), the owner ruled "Keep it". Was: **One drawing still owed**: prompt `objects_washing_line_1` (owner, 2026-12-07, problem 129).
227. [x] **The Engine, modern, in both trains** (owner, 2026-12-04, problem 66: "the stove doesn't make sense to be inside the locomotive"; rulings "Control desk + driver seat", "Modern in both trains", "Long control console"; `docs/Settings.md` Train, "The Engine, modern"; `docs/Art.md` 12.34, 12.35; GEN-064): when `objects_train_3` and `objects_long_68` arrive (item 226), the control desk (blocks, the Engine's must; three variants), the driver's seat (can be stood on) and the long control console (two squares, blocks, lying and standing, two variants) go into both Engines; the stove, coal heap and log pile come out of both; names in every language (copy to approve, drafts for item 142); packs and books made again. The Engine then has one long kind, the console (GEN-046's exception). `lib/data` is unchanged until the drawings come. **(owner)** then **(agent)** Done 2026-12-04 (`input/new20`): `objects_train_3` and `objects_long_68` cut; codes i, p, q are the control desk (the Engine's must), the driver's seat (can be stood on) and the control console (two squares, backed); the stove, log pile and coal heap out of both trains; names in every language (English approved: "control desk", "driver's seat", "control console"; drafts for item 142); every pack and the books made again; gates green (1036 tests, core coverage 99.13 %), campaign sweep with no guess or leap.

228. [x] **A third variant for one-square objects** (2026-12-04, pixel round): the control desk has three drawings (`control_desk`, `_2`, `_3`), but `variantsOf` in `lib/widgets/art.dart` knows two (0/1: alternating in a room, a chessboard in clusters, `onlyFirstDrawing`), and `objectName` can only map variant 1 to `_2`. The rule needs rewriting for three, with its tests, before item 227 can show `control_desk_3`. **(agent)** Done 2026-12-04: `oneSquareDrawings`; `variantsOf` and `objectName` know three drawings (APP-UX-013).

230. [x] **The glossary's pictures are crisp too** (owner, 2026-12-04: "Crisp too"): `lib/widgets/term_picture.dart` uses `artFilter` since that evening (APP-UX-019).

231. [x] **The normalise run** (owner, 2026-12-04: "Yes, at the end, as tried"; 2026-12-05: "yes, run the normalise now", before the last sheets of item 226). Done 2026-12-05: `assets/art` 31.0 MB to 7.2 MB at each drawing's own resolution, the cutters' hook in (a later cut comes out at its own size), gates green (docs/process/DoneLog.md, "The normalise run"; `docs/Art.md` 12.44; backup `output/art_backup_2026-12-05/`). Left for the owner: the pictures `output/normalise_run_2026-12-05/compare_*.png` and the phone (item 220). **(agent)**

234. [x] **Make the cat pack again for the Romanian bird** (done 2026-12-04 with the cat rules, GEN-070) (2026-12-04, problem 74): the title word "Pasăre de jucărie" (no diminutive) is longer, and 15 toy-bird titles of `cases_cat.dart` change under the 42-character limit (GEN-033); until then `generate_cases.dart --dry-run` says the cat pack differs. Names and puzzles do not change. **(owner says when; agent)**

236. [x] **The X button's icon** (done 2026-12-04 from `input/new23`, `docs/Art.md` 12.43b: cut to `ui/icon_x_mode.png` and `ui/icon_x_mode_on.png`, drawn by the X button, the stand-in kept for when they are not loaded; to judge on the phone) (owner, 2026-12-04: "I think we need graphics for the new X button active or inactive. Maybe the icon should be a pencil drawing an X"; `docs/Art.md` 12.41): prompt 6 of `output/prompts/all_art_prompts.txt`, sheet `ui_icons_4` (2 x 1, 16:9): `icon_x_mode` (off, cream) and `icon_x_mode_on` (on, lit). The owner generates it and drops it in `input/` **(owner)**; then it is cut to `ui/icon_x_mode.png` and `ui/icon_x_mode_on.png` (128 x 128, as `ui_icons_3`), and the X button swaps the two with its state **(agent)**. The X button itself is built (2026-12-04, APP-GAM-017: `XModeButton` in `lib/screens/case_bar.dart` already asks for `icon_x_mode` / `icon_x_mode_on` through `UiIcon` and draws a Material stand-in until they are cut), so the cut files slot in with no code.

237. [x] **Done 2026-12-08:** all 31 strips are cut and laid on the case bar (`assets/art/ui/place_tops/`, the last four of `place_tops_christmas_3` in 6910d00). Judging them on the phone, the Paris tower and a cat version of the five shared places are in item 268. Was: **A top strip for every place, on the case screen** (2026-12-04, `input/new23`, `docs/Art.md` 12.43b: 27 of the 31 cut and laid on the case bar, the cutter `tool/cut_sheets_round10.py`, the wiring `PlaceTopStrip` / `caseBarLook`, `test/screens/place_tops_test.dart`, pictures `output/shots/place_tops/`. **Left:** `place_tops_christmas_3` (grandma, snowtrain, winterpark, school_xmas) was refused (a green band painted behind its motifs, glows round its lamps) and is prompt 14 again with a "Second try" line **(owner)**, then cut with the same code **(agent)**; the owner judges the strips on the phone and says whether the Paris strip wants its Eiffel Tower and the five shared places a cat version of their own **(owner)**.) (owner, 2026-12-04: "a separate decoration at the top of the screen depending on which setting we are in ... to improve visual variety"; ruled "Case screen only, per place"; the title shows when the strip is tapped; `docs/Art.md` 12.41): prompts 7 to 14 of `output/prompts/all_art_prompts.txt`, sheets `place_tops_detective_1` to `_3`, `place_tops_cats_1` and `_2`, `place_tops_christmas_1` to `_3` (1 x 4, 16:9): 31 strips, every place of the three packs once (the five shared with Cats on the Detective sheets). The owner generates them **(owner)**; then the agent writes the cutter (12.41: rows near an even split, cropped, 768 wide, `ui/place_tops/<setting id>.png`, `place_tops.json`), cuts, and wires the strip into the case screen's bar with the tap that shows the title **(agent)**. The tap that shows the title is built (2026-12-04, APP-UX-022: on the mode's top and the bar's gaps today, `CaseBar` in `lib/screens/case_bar.dart`); what is left is laying the strip there. Ask the owner whether the five shared places want a cat version of their own.

239. [x] **No boat on the Ship's decks: a coil of rope and an anchor winch** (owner, 2026-12-04, problem 79; done 2026-12-04 from `input/new23`, `docs/Art.md` 12.42, 12.43): `objects_deck` cut to `objects/rope_coil.png`, `_2` and `objects/anchor_winch.png`, `_2`; the `ship` SettingDef has `rope coil` (one can be on it) and `anchor winch` (blocks) on the Deck and the Bow, the lifeboat gone from the ship; names "rope" / "anchor" (Romanian "frânghie" / "ancoră"; French, Spanish, Polish and Portuguese drafted, item 142); the cat table (rope yes, anchor no); `docs/Settings.md` Ship; the Ship cases of Detective (48) and Cats (47) and the Detective and Cats books made again. Open: the Deck and the Bow now have two long kinds, not three (`fewLong`): a third long deck thing (a cargo net or a ladder, both drawn) is the owner's to ask for.

240. [x] **Problem 80: rename the areas that share a word with an object of their place** (owner, 2026-12-04: "sometimes there is an ambiguity between the area name and the main object in that area e.g. Chiosc/Chioscuri, Trandafiri"; ruling "Rename areas + a test"). The test is `test/lang/area_names_test.dart` (every language, every place of the packs, content words and their stems); its `waitingForTheOwner` holds the 256 pairs found (220 areas over the eight languages). The list with a proposed name for each area is `output/translation/area_object_pairs_2026-12-04.md`. The owner rules on the names **(owner)**; then the agent renames (English is copy: every language follows), takes the pairs off the list and makes every pack again (titles move under GEN-033) **(agent)**. The Romanian bushes keep "tufă de trandafiri" / "tufiș cu boabe". 2026-12-04, after the review and the owner's rulings ("Three kinds", "Rename the object", "Agent applies, checks art, I see list"): the test sorts every pair into `waitingForTheOwner` (217 to rename), `approvedOverlaps` (37) and `differentWords` (13, of which 11 were the old global look-alikes); the final before/after list (English and Romanian first, art checked) is `output/translation/area_renames_final_2026-12-04.md`, approved by the owner on 2026-12-04 ("Approve all") and applied the same day in every language, with the test widened to stems of three letters (docs/process/DoneLog.md).

241. [x] **Merged 2026-12-08 into** items 268 and 269: the Spanish rows were ruled in the walkthroughs of 2026-12-06 and 2026-12-08 (docs/features/Translation.md); the long tabs are in item 268, lesson 2's "marca verde" in item 269. Was: **Spanish review of 2026-12-04: what was not applied** (`output/translation/review_answer_es_2026-12-04.md`; docs/features/Translation.md, "The Spanish review"): the title word "desaparecido" left (it would read as "perdido", the Lost title word: two titles alike, GEN-033); "Pista:" for a statement about everyone left as "Sobre todos:" ("Pista" is the hint's own word); "macizo de flores" left as "parterre" (it would share "flores" with the Flower Rows' "Flores"); "mesa de control" left as "pupitre de mando" (it would hold the table's "mesa", GEN-069); "Quiosco" for the Kiosk Corner left long (it is the kiosk's own name, problem 80); the Fire Ring "Fogata" left (owner). The tick is "marca verde", and lesson 2 still says "Queda una marca verde" of a hint's mark: the owner to say whether the hint's line changes. Tags still cut at 360 dp on a one-square wall (Garaje, Muelle, Escalera, Comedor, Estación, Cafetería, Ayuntamiento, Rosaleda, 1.ª clase, Monturas, Envoltorios, Rincón del quiosco, 1 to 12 cases each): the grid's narrowest tab, not a long name. Since 2026-12-07 (problem 123) many tabs are the room's whole name and longer than 12 letters in five languages (Romanian "Magazin de suveniruri" 21, "Cameră de împachetat" 20; Spanish "Sala de dinosaurios" 19...; the table in docs/features/Translation.md): to be looked at on a phone with these. **(owner)**

243. [x] **Merged 2026-12-08 into** items 142 and 268: (a) and (c) were done on 2026-12-05; seeing (a) on the phone is in item 268; (b) is item 142. Was: **Christmas rules: the area mark and card, the copy, lesson 10** (2026-12-05, GEN-071; built: the rules in engine, solvers, hints, case text, generator, the Christmas pack and book made again). (a) Done 2026-12-05: the owner ruled "Tap a room's name": nothing new drawn on the grid; a tap on a barred room's name shows its lines ("No reindeer can be here." / "Frosty cannot be here.", `barredHereLines`) in the notice card; other rooms keep the tap of their square (APP-UX-026, `test/screens/room_rules_test.dart`, pictures `output/round_1205/rules/`); to judge on the phone. (b) The seven other languages' lines are agent drafts (item 142). (c) Done 2026-12-05: "Swap Frosty out": the Christmas telling of a lesson passes over Frosty and the reindeer, so lesson 10 has Ginger in the Hall; no other lesson cast either (docs/features/Tutorial.md). **(owner: judge (a) on the phone; (b) with item 142)**

249. [x] **The slim benches** (owner, 2026-12-05, problems 98 and 99; docs/Art.md 12.51, 12.54, 12.55). Done 2026-12-06: the third try (`input/new30`) is cut; the corner benches are right; the long bench is drawn squeezed to 0.45 of a square ("Keep, draw it thinner", APP-UX-013). Open only: is `FirstOnly.indoor` for the long bench still needed (its second drawing is a walnut bench, fit for indoors)? **(owner)**

250. [x] **Reindeer, the case's own rule lines, the open points of 2026-12-05 night** (problems 102, 105, 106; GEN-071, GEN-073). (a) Reindeer are now also off the haystack, mat, sledge, swing, slide, seesaw and mail sacks, since only rugs, hay bales, logs, fallen trees and footbridges count as ground: should the mat and haystack count as ground too? (b) Each area keeps its own preposition in the line ("on the Frozen Pond and in the Paddock"). (c) The cats' list can name up to seven objects (cat-huge-081). (d) A hint that cites the rule names the rooms but lights none (built 2026-12-06, ruled "Hint lights the rooms": it lights the rooms its line names, GEN-071, docs/features/Hints.md rule 8). (e) The frozen lake's 'Open Ice' reads "Lake" in EN/ES/PT but "ice" in RO/FR/PL. Built that night: the case's own rule lines in every language (GEN-071, GEN-073, `test/lang/case_rule_lines_test.dart`); no reindeer in the Snow Train, a Christmas slot too large for a place's cast passed to the next (`christmasPlaceFor`); reindeer only on ground-like things (`reindeerGround`); every pack made again. Ruled by the owner on 2026-12-06, by multiple choice: (a) "No, keep them off" (the mat and the haystack stay off-limits to reindeer); (b) "Each its own"; (c) the full list stays (only "Hint lights the rooms" was chosen of the two); (d) built; (e) "Ice everywhere" (EN "Open Ice", RO "Gheață", FR "Glace", ES "Hielo", PL "Lód", PT "Gelo"; docs/features/Translation.md, rulings of 2026-12-06). The Christmas menu line stays as it is ("Keep it as it is"). Closed.

251. [x] **Done 2026-12-08:** (a) the doubtful names were ruled and applied on 2026-12-06 (docs/features/Translation.md, "Rulings of 2026-12-06"); (b) item 250 is closed; (c) the window seat brings its window into the wall (GEN-080, "Generator + mirror", DoneLog of 2026-12-05 night); (d) titles are not shown (APP-UX-025). Was: **The owner's open decisions of the round of 2026-12-05 night** (problems 98 to 108; docs audit of 2026-12-06). (a) **The doubtful names**: section 2 of `output/translation/name_audit_2026-12-05.md`, 31 rows (Romanian 6: candy cane "acadea", steps "scăriță", Rocks "Stânci", the Back Yard's bold word, Pond "Iaz"/"Lac", mitten; French 7, Spanish 5, Polish 6, Portuguese 7, and a list of the places in no pack yet), each with now / proposed / why; the clear errors were fixed that day (docs/features/Translation.md, "A name means the same thing in every language"). (b) **Item 250 (a to e)**, still open. (c) **Windows in the walls** (agent's note, GEN-080): `_drawOpenings` in `lib/gen/gen_scene.dart` draws at most one window per room indoors, at random, and only on the grid's outline, never on a wall beside a room outdoors; so a window seat on an outer wall seldom has a drawn window beside it, and one against a room outdoors never has one on that wall. Should a window seat bring its window into the wall it faces (a change in the generator and so in the packs), or is the seat's own drawn window enough? (d) The English titles say "in the Balcony" (13 Cats cases), as every title says "in the" (`titleWithArea`); titles are not shown since APP-UX-025, but the books and the packs keep them. **(owner: a, b, c; d only if titles come back)**

252. [x] **Merged 2026-12-08 into** item 268. Was: **Judge the round of 2026-12-05 night on a phone** (not seen on a phone): the peeking cats over the cards and the snow on the Christmas solved card raised (APP-UX-015, problems 97 and 100); no cross on the Cats water and the notices "No cat can go there." / the water rule (APP-UX-032, GEN-070); the corner benches with a back on a wall (GEN-079); the window seats on an outer wall, mirrored to a wall at the right and flush with it (GEN-080, APP-UX-016, docs/Art.md 12.53); the spotlight of an object's card when zoomed (APP-UX-004, problem 107); the hint's lightbulb recut (docs/Art.md 12.52); the case's own rule lines (GEN-071, GEN-073); the Balcony and the renamed names. Pictures: `output/round_1205c/`, `output/round_1205e/`. **(owner)**

253. [x] **Done 2026-12-08:** the reviews run from the command line: seven languages on 2026-12-06, German and Italian on 2026-12-07, the open rows on 2026-12-07 and 2026-12-08. Approving the `llm-review` server in Claude Code is optional. Was: **Translation reviews by ChatGPT and Gemini through their APIs** (owner, 2026-12-06: "help me create an interface e.g. some kind of MCP to ChatGPT and Gemini so that you can review the translations with ChatGPT together"; ruled "API keys + local MCP", disagreements "Two of three, you see a list", order "The 7 we have, then new"; docs/features/Translation.md, "Reviews by ChatGPT and Gemini"). Built: `tool/review_mcp.py` (standard library only; tools `ask_chatgpt`, `ask_gemini`, `list_models`; a command line too) and `.mcp.json`. Set up 2026-12-06: both keys in the owner's user environment (Gemini on paid billing, OpenAI with prepaid credit); defaults `gpt-6.2-sol` and `gemini-4-neon`; the script hardened after both AIs reviewed it. Ruled the same day by multiple choice for every language: the owner's earlier rulings are kept and a contrary AI wish is listed ("Keep yours, list in TODO"); problems in the English are listed with a proposal, never changed ("List only, with a proposal"); all six other languages reviewed now ("All six remaining"); the files and pictures are made again right before each run. All seven done 2026-12-06: Romanian 254, Spanish 255, French 256, US English 257, Brazilian Portuguese 258, European Portuguese 259, Polish 260; every pack and the book cases made again after the changes (titles are unique in every language), five gates green. About $10 of the two APIs' credit for the seven. Left for the owner: restart Claude Code once at the PC and approve `llm-review` (not needed for the reviews, which run from the command line). Then, on the owner's word, the new languages of TODO 242. **(owner: restart once; agent: the reviews)**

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

261. [x] **Merged 2026-12-08 into** item 268: (a) to (d) were ruled on 2026-12-06; (e) is there. Was: **Left open after the review walkthrough of 2026-12-06** (all seven languages reviewed by ChatGPT and Gemini, ruled by the owner and applied; every pack and the book cases made again; five gates green). For the owner:
   - (a) **Five Romanian object names you chose that the name tests refuse** (each would share a word with another name of its place; GEN-069, problem 80): bank teller counter "ghișeu de bancă" (the Bank "Bancă", the bench "bancă", the counter "ghișeu"), bookcase "bibliotecă lată" (the schools' Library "Bibliotecă"), "saci de cafea" (Winter City's "Cafenea"), camp chair "scaun pliant" (the chair "scaun"), drying rack "raft de uscare" (the shelf "raft"). **Ruled 2026-12-06:** the owner kept "ghișeu de bancă", "bibliotecă lată", "saci de cafea" and "scaun pliant", with their overlaps allowed (test exceptions in `area_names_test.dart` and `object_names_test.dart`). The drying rack is now the **toy rack** in every language (owner: "Toy rack"; the id and drawing keep "drying rack"): "raft de jucării", "étagère à jouets", "estante de juguetes", "regał na zabawki", "estante de brinquedos". Its overlap with the shelf is allowed in ro, fr, es and pl ("Allow, as in Romanian"). The Workshop's area "Toy Bench" now reads "Toy Workshop" / "Atelier de jucării" (owner; "Toy Room" / "Montaj" until then), its overlap with the toy rack allowed.
   - (b) **Romanian lesson 15's title**: your "Rânduri și coloane" is already lesson 4's title (titles are unique, GEN-033). **Ruled 2026-12-06:** "Căsuțe excluse" stays.
   - (c) **Polish: the vehicle card said people can be "w środku" (inside)** any vehicle, which is odd for the sledge. **Ruled 2026-12-06:** one card for every vehicle, "w środku lub na nim" (inside or on it).
   - (d) **The rows the second opinion rejected** (French, Spanish, Polish, Portuguese; the `<code>_second_*.md` files): kept, for the native reviews of TODO 142.
   - (e) **Look on a phone** at the tabs left long (Spanish, Polish, Portuguese "Sala do Coral", "Sala de Leitura") and the Polish mitten card. **(owner)**

262. [x] **Done 2026-12-06: all 47 in the game (the second try, `objects_light_4`, from input/new31/lastone.png; the standing bank teller counter is still a little slanted, the owner to judge on the phone).** **The dark drawings, drawn anew and lighter** (owner, 2026-12-06, by multiple choice: "As light as the rest", "Only the dark drawings", "Fresh drawings"; docs/Art.md 12.56). Asked: three sheets, `objects_light_1` (1:1, 4 x 4), `objects_light_2` and `objects_light_3` (4:3, 4 x 3), the three prompts of `output/prompts/all_art_prompts.txt` (`tool/sprite_prompts_round14.py`). The "blocks = darker" rule is gone from every generator and from docs/Art.md section 1. When the sheets come: copy them to `sprites/`, run `py -3 tool/cut_sheets.py` (it warns on a drawing still dark, below 95), look at them beside the old ones (`output/old/<name>_before_light.png`). **Came 2026-12-06 (input/new31):** 34 accepted and in the game (all of sheet 3, sheet 2 but the standing bank teller counter, sheet 1's standing drawings); refused: sheet 1's eight lying drawings (seen from a corner, too short) and the standing bank one (owner: "Keep old, ask again", "Accept, redo the bank one"). Asked again: `objects_light_4`, the one prompt of `output/prompts/all_art_prompts.txt`. Note: a full run of `tool/cut_sheets.py` rewrites some 128 unrelated drawings; after a cut, restore every file outside the round with git (docs/Art.md 12.56). **(owner: generate objects_light_4)**

263. [x] **Done 2026-12-08:** (a) the owner approved the proposed store and reel lines ("we can approve the new store and reel lines"); they are in place in `docs/marketing/StoreListing_Draft.md` (draft 4) and `docs/marketing/ReelScripts.md`, the old lines in docs/History.md; the lines no proposal covered (short description A, hooks 1 and 2, E3) are in item 269. (b) the books were made again on 2026-12-08 with the new words (`output/20261208_085232/`). Was: **Lost and found (owner, 2026-12-07, problems 109, 110 and 112): built in the game, two parts left.** Detective says "lost" and "found" instead of "stolen", "took" and "thief" in every language (GEN-059, GEN-060; `test/lang/no_theft_words_test.dart`); "Stolen" left the title words and sixteen Normal and Very hard titles changed; the bookcase is "tall" in every language. Left: (a) the store listing and the reel scripts keep their approved theft lines until the owner approves the proposed ones (`docs/marketing/StoreListing_Draft.md`, top table; `docs/marketing/ReelScripts.md`); (b) the books carry the new words only when they are made again (`tool/make_book.py`, docs/features/Books.md). The other six languages' new lines are agent drafts (TODO 142).

266. [x] **Done 2026-12-08:** (a) the Play Console app is created as Paid (owner, 2026-12-07); (b) the price is USD 3.49 (owner, 2026-12-07), and Monetisation.md's "Price" and "Revenue sketch" are redone for a paid app; (c) APP-PAY-001 to 003 are retired, STRAT-MIS-001 rewritten, and the "free to try" wording is gone from the docs (strategy, marketing, requirements, the manual test plan, Ads.md; DoneLog). Left in the game: only a code comment, `lib/main.dart` line 22, "No purchase yet (see TODO.md)". Family sharing and local prices: Monetisation.md, "Open". Was: **A paid app, bought once (owner, 2026-12-07: "the game is paid once at the beginning. This is not a free game").** Done the same day: docs/strategy/Monetisation.md (the model, rules; the old free-to-try model in History.md), CLAUDE.md, the store listing draft's "Pay once, play everything" block (proposed copy), and the website (https://jini.solutions/ruby/ and its privacy policy, published). Left: (a) the Play Console app is created as **Paid**, with a payments profile (a free app can never become paid); (b) the price, and the "Price" and "Revenue sketch" sections of Monetisation.md redone for a paid app; (c) APP-PAY-001 to APP-PAY-003 (the planned in-app unlock) retired, and any "free to try" wording left in docs or the game removed. **(owner: a, b)**

267. [x] **Merged 2026-12-08 into** item 268: (b) and (c) are done; (a) is there. Was: **Left after the owner's walkthrough of 2026-12-08** (every open translation row and tester question ruled and applied; docs/features/Translation.md, "The owner's walkthrough of 2026-12-08"; DoneLog). (a) **On a phone**: the tabs made longer that day, Romanian "Sală de sport", "Târg de Crăciun", "Alei cu flori"; Polish "Klatka schodowa"; Brazil "Loja de Departamentos", "Cabana de Pesca"; the grids "Centro Histórico", "Casco antiguo"; the Christmas rules card with its fifth line in Romanian and Polish (the longest). **(owner)** **(device)** (b) **Done 2026-12-08:** the French lesson-08 step title is "Plus nombreux dans une zone" (owner: fits people and cats). (c) **Done 2026-12-08:** the Romanian title word of the mitten stays "Mănușă" (owner: keep; no pack remade).
264. [x] **Done 2026-12-08:** German open rows: walkthrough of 2026-12-08 applied (ChatGPT; 20 settled, the owner's Q1-Q4); docs/features/Translation.md "The German and Italian walkthrough of 2026-12-08". Was: **German: the owner's decisions after the ChatGPT review** (owner, 2026-12-07: "please translate to German and Italian. Use only Chatgpt for review, do not use Gemini for review (because it is too expensive)"). German is written (`lib/engine/lang/de/`, an agent draft on the menu, TODO 142) and was read by ChatGPT (`output/translation/ai/de_chatgpt.md`, 108 rows); what the agent and ChatGPT agreed on is applied. For the owner, `output/translation/ai/de_owner_list.md`: (A) eleven proposals not applied, among them Mrs Claus "Frau Weihnachtsmann" or "Weihnachtsfrau"; (B) the names and words to confirm ("du", Kater / Katzendame, the three sledges, titles without an article for the 42 characters); (C) five notes on the English source; (E) the test exceptions German needed (six size pairs of GEN-069, two false matches of the area test). **(owner)**

265. [x] **Done 2026-12-08:** Italian open rows: walkthrough of 2026-12-08 applied (42 settled, the owner's Q1-Q12; Twinkling "scintillante" because Sparkling took "brillante", GEN-033). Was: **Italian: the owner's decisions after the ChatGPT review** (owner, 2026-12-07: "please translate to German and Italian. Use only Chatgpt for review, do not use Gemini for review (because it is too expensive)"). Italian is written (`lib/engine/lang/it/`, an agent draft on the menu, TODO 142) and was read by ChatGPT in three parts (the whole file timed out; `output/translation/ai/it_part1_chatgpt.md` to `it_part3_chatgpt.md`, about 200 rows); about 148 applied. For the owner, `output/translation/ai/it_owner_list.md`: (A) 52 proposals not applied, each with its reason (among them shortened case titles, tab names that would need a second sentence form, names a test rule forbids); (B) choices to confirm ("tu", Babbo Natale / Mamma Natale, gatto maschio / gatta, "su" for objects, the short title words and area names that keep every shipped title within 42 characters so that Italian changes no pack); (C) the test exceptions (14 size pairs of GEN-069, one approved overlap and eight false matches of the area test); (D) twelve notes on the English source. **(owner)**
229. [x] **Done 2026-12-08:** deleted at the owner's ruling ("Delete both"), with its sizes.json entry. Was: **Delete the unused plaid** `assets/art/ui/top_detective.png` (2026-12-04): no screen draws it since "C Deep mode colour" (APP-UX-015); left in place by the design agent because the art folder is the art agent's. **(art)**

232. [x] **Done 2026-12-08:** the mark deleted with its code (ModeLook.mark/stripe, markRect, the bar's mark and stripe, ModeDoor.rimTop) at the owner's ruling ("Delete both"); APP-UX-015 and docs/Art.md say so. Was: **The detective's mark, laid by no mode** (2026-12-04 night, owner: "ditch the hat+magnifying glass completely for the Detective mode", ruled "Everywhere in Detective"; APP-UX-015): `assets/art/ui/top_detective_mark.png` and its code (`markRect`, `BarOrnaments.mark`, the stripe) are drawn by no screen now. Remove, or keep for later (with item 229, the plaid). **(owner)**


## 13. The rulings of 2026-12-09 (the campaign report, input 7 and 8, the books)

271. [x] **Done 2026-12-09:** main at d9907f4, the five gates green (1789 tests, 2175 cases sound, core 99.19%). Was: **Merge the six branches into main** (owner, 2026-12-09: "go ahead"): all six merged on `rulings-20261209`; GEN-082 taken twice (the liar rule R02 is now GEN-084); the menu on its side made dense for real (its ticked rows kept 48 px); the books' cases made again and frozen again as drafts (68 of 180 new codes, R14). DoneLog, "The merge of the night's six branches".
272. [x] **Done 2026-12-09:** a cat sits in a canoe and a cart; the water line names every boat, raft and canoe of the case in every language (`orList`; the nine translations agent drafts); the Cats pack drawn again, 8 Cats book cases with new draft codes; the five gates green (1789 tests, 2175 cases, core 99.19%). GEN-070, History, DoneLog. Was: **The cat table, R16** (owner, 2026-12-09: "Check also the canoe ... check again the objects on which cats may or may not sit/enter"; the table `output/cat_rules/audit_2026-12-09.md`; owner: "yes, do the cat table", "the canoe wording is fine"). The flower bed, planter, skylight and air mattress stay closed.

273. [x] **Done 2026-12-09:** `py -3 tool/make_books.py`, 10.0 min, every book in all ten languages in `output/20261209_085026/` (KDP and Etsy PDFs, A4 and Letter, the promos); B1-B8 and the draft codes printed: in the English Detective and Cats books and the Romanian Christmas book each of the 60 codes of `book_codes.json` is printed and no other. Log `output/progress/books_20261209.log`. The owner's reading of the proofs goes on under 270 (a). Was: **The books made again in all ten languages** (owner, 2026-12-09: "rebuild the books"), after 272.
276. [x] **Done 2026-12-10:** `doctor.ps1` judges each gate by its exit code only, as `doctor.sh` does: `$ErrorActionPreference` 'Continue', stderr merged into the output as plain text, `flutter` and `dart` checked on PATH first (a missing tool leaves no exit code); the five stages and the summary lines unchanged in wording. Tried on a scriptblock that writes to stderr and exits 0 (passes) and one that exits 3 (fails), then run whole in the worktree. Was: **`doctor.ps1` stops on a line on stderr**: `dart run` writes "Running build hooks" there and PowerShell takes it for a failure (found 2026-12-09: gate 3 "failed" with every pack unchanged). `doctor.sh` is right. Fix the PowerShell script.

## 14. The owner's requests of 2026-12-09 (afternoon, on the rebuilt books and the game)

278. [x] **Done 2026-12-09:** over each solved grid "Case 48" and "page 98" side by side, centred; the code as bare digits under the grid (`tool/make_book.py`, `tool/book_style.css`; Books.md, "The owner's layout requests of 2026-12-09, afternoon"; branch `worktree-agent-ac30ea51c0d3d8c0d`). Was: **Solutions page**: "put the Case number and Page number close together side by
    side, centered horizontally" over each solved grid; "underneath on the bottom side the
    app code, without writing the 'App code', just the 'nnn-nnn'". (Replaces ruling 8 of
    2026-12-08: Case left, page right.)
279. [x] **Done 2026-12-09:** the cases of a chapter in the order with the fewest gaps before a spread (`Book.in_page_order`), numbered in page order; a Notes page only where a chapter has no one-page case left (3 to 7 a book today: the chapters of spreads only; the run names them). Since the evening one page order for every language: the 6x6 spreads are the union over every language built, the order is written to `output/book/order/<book>.txt` for the freeze (`--order-only`, Books.md, same section). Was: **No Notes pages**: "Instead of the Notes pages ... add at convenient places where
    Notes pages used to be, simply the one-page puzzles": a one-page case (4x4 to 6x6) fills
    the gap before a spread; the cases are numbered in page order within their chapter.
280. [x] **Done 2026-12-09:** the list at the body's 16 points, 3 mm between lines (`.cases` in book_style.css). Was: **A chapter's contents** (its first page): "the table of contents should have the
    similar or same font size as most of the rest of the text".
281. [x] **Done 2026-12-09:** the rows of a page at even vertical spacing, the words shared out over the pages (5, 4, 4, 4, 3, 3, 3); pictures and lines for "Statements about everyone", "No touching" and "One false statement" (`bookPictures` in test/book/book_test.dart; the engine's own sentence and rule line, and the new `BookLine.liarExample`, PROPOSED COPY for the owner: "Ben said he was in **row 4**. He is in row 3, so his statement is the **false** one.", agent drafts in the other nine languages). Was: **What the words mean**: "distribute evenly the terms and descriptions at even
    spaces vertically" on each page; "add some examples for 'Statements about everyone',
    'No touching', 'One false statement'" (a picture and a worked line each, as the other
    words).
286. [x] **Done 2026-12-09:** two pages, the objects one can be on, then those that fill their square with the areas; drawings 26 mm (15), a tile with two variants as wide as two, the columns by the count (4, 5 or 7). Was: **"What you will see on the grid" on two pages** ("so that the images would appear
    slightly larger. Some of the images have two variants and they appear quite small").



285. [x] **Done 2026-12-09:** a small book icon (the menu's bookshelf on a cream disc, a stand-in for the owner's art, 270 (d)) at the right end of the case bar's drawn top on any case whose text is a frozen book case, however it was opened (`BookCases.ofText`); at the top of the side bar in landscape; a tap opens a card with an X, "Volume 1 · Edition 1 · Case 48", "This level is in the printed book: Volume 1, Edition 1, Case 48. Find out more on our website." and the link jini.solutions/ruby (APP-UX-036; `lib/screens/book_mark.dart`; docs/features/BookCodes.md). PROPOSED English copy awaiting the owner; the other languages agent drafts. Was: **The book icon on a book level** ("a book icon should appear at the top, in the
    area with the rectangle containing the per-location design", the case bar's drawn top;
    tap: a popup with an X, "this level is available in the book ... volume/edition/case ...
    Find out more on our website", a link to jini.solutions/ruby). English copy to
    propose; every language; the icon stands in until the owner's art (270 (d)).

288. [x] **Done 2026-12-09:** `SOLUTIONS_PER_PAGE = 6`, two columns of three, grids about 75 mm wide (401f696; Books.md, the nine-a-page rule in History.md). Was: **Solutions: six solved grids a page** (owner 2026-12-09 on Gemini's finding that nine were cramped for 7x7 and 8x8), after 278.

282. [x] **Done 2026-12-09:** version 2 of `output/concepts/progression/proposal_2026-12-09.md` (6 Very easy / 47 Easy / 44 Normal / 23 Hard, Hard the top, the looks from chapter 6, the two Expert examples deferred), reviewed by ChatGPT and Gemini and ruled by the owner; `_everyday` in `lib/gen/gen_book.dart`, `bookCases` 120; `test/book/book_plan_test.dart`; all three books generated and frozen as drafts (115 new codes a book). Was: **The progression of the books: 120 levels, 10 per place** (owner's words in DoneLog, "120 levels a book").
283. [x] **Done 2026-12-09:** `_plan` doubled, `christmasTitleCount` 120; the 3600 regenerate in 155 s, 4.2 MB of Dart source with the frozen books; the tests that held the hundreds updated. Was: **The game: 200 levels per difficulty level**, all six levels in all three modes.
284. [x] **Done 2026-12-09:** GEN-085, `lib/gen/gen_packs.dart`, `tool/generate_cases.dart`, `lib/data/cases.dart`; the book cases spread evenly through the pack of their level, text and id kept; a book case opened from the Book door still offers only "Back". Was: **The book levels in the game's lists** ("We should include all the book levels in the app"), ruled inside the 200 of their level.
289. [x] **Done 2026-12-09:** `make_book.py --order-only` (401f696) writes `output/book/order/<book>.txt` from the union of the 6x6 spreads of all ten languages; `tool/freeze_book.dart --order` numbers the frozen cases by it (the freeze of the evening: 120 in page order a book). Was: **One case order for every language.**
290. [x] **Done 2026-12-09:** fixed in c632965; the maps and solved maps of every language drawn again (19 min); the morning's batch deleted. Was: **Maps drawn once in English for every language.**

291. [x] **Done 2026-12-09:** for the Etsy target only, maps 560 pixels at quality 60 (900 at 72), the practice grid 520 pixels in eight greys (720 in sixteen), the solved maps 300 (400), the place strips at their own pixels; English, A4 and Letter alike: Detective 18.2 MB (32.6 before), Cats 18.8 (33.9), Christmas 18.9 (32.9). A map is printed at 114 to 164 dots an inch (183 to 264 before). The KDP files are untouched. Books.md, "The owner's layout requests of 2026-12-09, afternoon", item 6. Was: **Etsy PDFs over 20 MB** (found by the build of 2026-12-09 evening, batch
    `output/20261209_183048/`): with 120 levels, two "What you will see" pages of larger
    drawings and six solutions a page, an Etsy file is 33 to 34 MB; Etsy takes 20 MB a file
    (the 60-level books were about 18 MB). Bring the Etsy target under 20 MB (picture
    resolution or compression for that target only; the KDP files keep print quality) and
    say what the trade was. The layout agent.
292. [x] **Done 2026-12-09:** `tool/make_books.py` prints the free space, refuses to start under 15 GB and, on a whole run, removes the older batches before it builds; the KDP pictures: maps 1300 pixels at quality 88 (1600 at 92), the practice grid 1000 (1300), the solved maps 640 (700), 265 to 410 dots an inch on a map; English A4: Detective 74.3 MB (108 before), Cats 77.0 (112), Christmas 75.1 (108). Books.md, "How it is made" and "The owner's layout requests of 2026-12-09, afternoon", item 7. Was: **The book build filled the disk** (2026-12-09 evening: a batch of the 120-level books
    in ten languages weighs about 9 GB, the KDP files 107 to 111 MB each; with the morning's
    batch still there the drive ran out of space, "No space left on device", and the last
    languages failed). `tool/make_books.py` should remove the older batch before building,
    not after, and refuse to start with less than, say, 15 GB free; and the KDP file size
    (57 MB with 60 cases) deserves the same look as the Etsy one (291).

287. [x] **Done 2026-12-09:** `output/20261209_194922/`, every book in every language (120 PDFs; Etsy 17-19 MB, KDP 71-77 MB; the Etsy and KDP pictures smaller since 291/292); the English A4 Etsy PDFs sent to the owner's phone. Spanish and Romanian made in a second run after the drive filled (293). Was: **The books made again** after 278-282, 286, 288 and 289, the draft freeze with them, and sent to the owner's phone.

293. [x] **Done 2026-12-09 (night):** the leak found and stopped: Chrome's component updater downloaded an 8.5 MB component into %TEMP% on every headless run (`scoped_dir<pid>_*` with CRX_INSTALL, and a `.tmp`), 57 GB in two days; `chrome` in `tool/make_book.py` now disables the updater, extensions and background networking and points Chrome's TEMP at a `chrome_tmp` beside its profile, removed after the run (verified: an order pass over ten languages leaves nothing); `make_one` removes its `_work` folder as soon as the PDF is checked. The leftovers deleted by hand (59 GB); the owner emptied Downloads (173 GB free). Was: **The drive is nearly full** (owner: "Can we please address the following issue with priority?").

294. [x] **Done 2026-12-09 (night):** release APK of d54bbef (80.5 MB, release key) installed as an update on the Pixel (`adb install -r`: Success) and launched; the codes to try are in `output/progress/phone_install_20261209.md`. Was: **Install the build of d54bbef on the owner's phone** (owner: "I'd like to check how inputting the numbers from the book opens the cases in the phone").

## 15. The owner's requests of 2026-12-10 (on the books of `output/20261209_194922/`)

295. [x] **Done 2026-12-10:** the three word cards gone from "How to play"; "Examples" after step 3 with three numbered boxes, one per step (owner's ruling): Read (column 2 ticked), Place (Anna placed, her row and column crossed out), Find (the picture of 2026-12-08); `BookModeLine.exampleRead`, `examplePlace`, `BookLine.examples` in every language (English proposed copy, `output/progress/books_20261210.md`). Was: **"How to play": examples instead of the three words.**
296. [x] **Done 2026-12-10:** `BookLine.stuckApp` (owner's ruling "Short") in place of the Book-door tip, the first page of the solutions filled in and the address a link; every language. Was: **"When you are stuck": the app's hint and the website.**
297. [x] **Done 2026-12-10:** the solved maps without numbers and with the magnifying glass over the find; "Case 35 · page 62 · App code 840-339" over each grid, nothing under it; `tabPlace` never stands a name on a wall another name hangs from (`hung`; APP-UX-008; the game too). Was: **The pages of solutions.**
298. [x] **Done 2026-12-10:** the copyright page as page 2 (`page_copyright`): "First edition, 2026", "© 2026 Jini Solutions. All rights reserved." (owner's ruling), the rights sentence, the PDF licence on the download only, the engine's note, the fonts' credit, the publisher, the website; read by ChatGPT and Gemini (`output/translation/ai/copyright_review_*_2026-12-10.md`); proposed copy until the owner approves the page. Was: **A copyright page.**
299. [x] **Done 2026-12-10:** KDP maps 1600 at quality 92, the practice grid 1300, the solved maps 700 again (`TARGETS['kdp']`). Was: **KDP pictures back to full size** (owner: KDP takes 650 MB a file).
300. [x] **Done 2026-12-10 (night):** the pictures of every language drawn anew (the solved maps without numbers, with the glass; the new examples; the washing line), the page order and the draft freeze computed again (the copyright page moved every page by one; the codes unchanged, 0 drawn), the packs regenerated (the renumbered book cases sit elsewhere in four packs), gates green (1808 tests, 4335 cases sound, coverage 99.10%); `output/20261210_015848/`: 120 PDFs, no problem reported, Etsy 18.4 to 19.2 MB, KDP 113 to 118 MB; the English Etsy A4 PDFs sent to the owner. Was: **The books made again** with 295 to 299 and the new washing line.
301. [x] **Done 2026-12-10:** the engine's note, the fonts' credit and the publisher line struck from the copyright page in every language (`BookLine.engineNote`, `fontsCredit`, `publisher` gone; `page_copyright` prints the name, the edition, the rights line, the rights sentence, the licence on the download and the website); gates green; the batch made again with the pictures reused. Was: **Owner, 2026-12-10, on the English PDFs of 300:** remove the engine's note, the fonts' credit and the publisher line from the copyright page.

## 16. The owner's requests of 2026-12-10, mid-morning (input/1 to 3, and the KDP cover)

302. [x] **Done 2026-12-10:** the books leave the cats' climbing line out of a case's rule lines ("Cats can be on:" lists its objects) and show the statements about everyone behind a lightbulb, the yellow box gone. Was: **input/1:** "ensure no duplicates"; the case-wide line "with lightbulb too (not yellow background)".
303. [x] **Done 2026-12-10 (a finding):** Cats, Normal, case 12 (`book-cat-02-19`) has exactly one solution by both solvers; the last step is the sardine tin's own column (two Field squares in row 2, Adam's column rules one out); the game says that rule only as "the square left over", so a clearer sentence is proposed (TODO 310). Was: **input/2:** "the solution doesn't appear to be unique".
304. [x] **Done 2026-12-10:** "cadă" and the bath word of every language are a chip in the bath lines, linked to the bath's card (`catsBathWord`, `catsWaterLine`); tested in every language. Was: **input/3:** "cada should be bolded/highlighted/clickable too".
305. [x] **Done 2026-12-10:** measured over 25,585 walks: every told step is needed but 666 own statements whose squares the taken lines and the other statements took anyway; the walk leaves those out now (Hints.md, APP-GAM-006); the steps that narrow somebody else first are GEN-052's chain and stay. Was: **The walkthrough hints:** "the minimum steps necessary ... all shown steps relevant".
306. [x] **Done 2026-12-10:** two web agents read the KDP cover calculator and help pages; the numbers in `output/kdp/kdp_facts_2026-12-10.md`. Was: **The KDP paperback cover:** "open one or more subagents to analyze" the two KDP pages.
307. [x] **Done 2026-12-10:** `tool/book_cover.py`: the cover PDF at KDP's exact size (bleed, spine from the even page count, premium colour) with a guide PNG, made with every KDP book (`make_one`) and in a KDP proof; proposed design. Was: **A cover PDF at KDP's exact size, generated together with the books.**
308. [x] **Done 2026-12-10:** the KDP settings sheet beside every cover (`..._kdp_settings.txt`): the three tabs, what to fill in, the sizes, a proposed description, seven keywords, three categories, the printing cost and the lowest price; the owner's decisions marked. Was: **A text file in `output/` with the KDP book settings.**
312. [x] **Done 2026-12-10:** a tag runs across its top row at the face's full width; when the row is too short it stands whole on the area's bottom wall at its left; only then squeezed, then down the column (`tabPlace(fitsFull:)`; the Cats book's cases 3, 4, 7, 8, 9, 11); printed tags half opaque (`tabPrinted`). Was: **Area tags on the grid (input/2.png):** "They should look like bedroom and have slightly more transparency"; "the Livingroom should go on bottom"; "the label of the orchard should appear in the bottom left part of the orchard".
313. [x] **Done 2026-12-10:** "raft", "boat" and "canoe" in the water line are chips that open the object's card, in every language (`catsFloatWord`). Was: **The float words as chips (the Cats book, case 17):** "please make the 'raft' bolded too. Please analyze similar other cases too."
314. [x] **Done 2026-12-10:** GEN-086, the rooms of a home keep their sizes in order (`homeRoomsOk` in `drawScene`); every pack and the three draft books made again. Was: **Room sizes in the home places:** "the bathroom should be the smaller room, and the livingroom the bigger room", ruled "Rule in the home places, regenerate".
315. [x] **Done 2026-12-10:** the Cats book's subtitle is "Enigme de logică cu pisici" in Romanian and "Logic puzzles with cats" in English (proposed), likewise in every language; the mouse no longer named. Was: **The Cats book's subtitle:** "replace 'Pisicile si soricelul: enigme de logica' with 'Enigme de logica cu pisici', and translate in every language".
316. [x] **Done 2026-12-10:** a 24 mm QR code to https://jini.solutions/ in the lower left of the back cover, above the website line (`segno`, installed by the owner). Was: **A QR code on the cover.**
319. [x] **Done 2026-12-10:** the English Cats book and its cover of `output/20261210_115227/` sent; gates green; committed and pushed (d910731). Was: **Owner:** "send me the Cats book when the batch ends"; commit and push when the chain and the gates are green.
320. [x] **Done 2026-12-10:** the release build of d910731 installed on the phone as an update (adb, Success). Was: **Owner:** "can you please install on my phone?"
321. [x] **Done 2026-12-10:** nothing had changed since (the tree clean at f90e8a0, docs only after d910731); the gates were green on this code at 12:43 (1812 tests, core coverage 99.11%); the same release build installed again on the phone as an update (adb, Success). Was: **Owner:** "how are the gates? can you please install the latest on my phone?"
317. [x] **Done 2026-12-10 (the build):** the rooms indoors in shade, APP-UX-037: a 15% dim on every square indoors, a fading shadow strip under and right of each wall of a room (none outdoors), and a lamp, lantern, fireplace or stove indoors lifting the dim in a disc of 1.6 squares with a cream glow; `lib/widgets/grid_light.dart` pure and tested, `paintShade` called by the painter between the objects and what a hint lights; six tests; pictures with the art judged (a street lamp outdoors no longer glows through a wall). Gates green (1818 tests, 99.11%); the build installed on the phone as an update (adb, Success). What still waits on the owner stays as TODO 317. Was: **Owner, noon:** "the indoor rooms should be shaded ... light sources that un-dim / brighten a circular area"; **after noon:** "let's do the lighting first: 15% dim, shadows indoors only."
322. [x] **Done 2026-12-10:** the daylight (APP-UX-037): a window drawn in a wall between a room indoors and the outdoors or the grid's edge, and the window seat from its outer wall (GEN-080), lift the dim from the middle of the wall as a lamp does, with a pale glow; not a window between two rooms, not a door. Night ruled out. One more test; pictures of the flats, the cat cafe and the home judged. Was: **Owner:** "let's go with no night, just windows letting daylight in. Also please note that as i recall, there was a sofa window chair object, that should let light in too."
324. [x] **Done 2026-12-10:** the shade at the strength the owner chose of three drawn side by side (C: dim 35%, strips 52%, glow 42%; at 15% "i can't see or tell what difference"), and every light, lamp or window, clipped to its own room and the rooms a door in its wall opens onto (`GridLight.through`), so no wall is lit from the far side; the scratch renders show the area names. Gates green (1820 tests, 99.11%); installed on the phone; committed and pushed. Was: **Owner:** "please make sure that the lighting from the bottom window only lights up the room ... Please stop the light effect near the wall"; "every light stops at its room's walls"; "Yes, through a door"; "no need to hide the names of the areas in the temporary images".
323. [x] **Done 2026-12-10:** one rule per door (APP-UX-028): "Never two people in one row or one column." for the detectives, "Cats don't go in the water." for the cats, "Frosty never goes indoors or into vehicles." at Christmas (`Wording.doorRule`, one row of `modeRules`), the head beside it kept; the other rules shown nowhere (the owner's ruling); the approved wording kept. The three doors now fit 360x780 in English. Gates green (1821 tests, 99.11%); installed on the phone; committed and pushed. Was: **Owner:** "reduce the text on the main window, in each door we should leave only one bullet, for perspective only ..."; rulings: "Nowhere", "The approved lines as they are", "Keep the head".
325. [x] **Done 2026-12-10:** the batch `output/20261210_172135/` (all ten languages, 120 books and 30 covers, 24.8 minutes, no problem) made with every picture redrawn, so the shade is on every case page and on the covers (the cover's picture is the title page's map, drawn by the same book test); the English Cats book and its cover sent. Was: **Owner:** "Please make sure that the lighting effects appears in the books as well, and also on the book covers."
326. [x] **Done 2026-12-10:** the closing docs of 325 committed and pushed (bca7306); the build of d81dbe6 (the same code, only docs changed since) installed again on the phone, "Success". Was: **Owner:** "commit and push. Please install on my phone."
328. [x] **Done 2026-12-10, evening:** the fir tree a light; daylight reaching 2.5 squares; windows kept as clues and drawn in every room indoors (one per four pieces of outer wall, at most three, GEN-087; GEN-034 for doors only); the window seat's window written into its wall (GEN-080); a lamp in a room with no window where its place lists one (GEN-088); the lamp drawings asked (docs/Art.md 12.58, sheet `objects_lamps`). Every pack made again; gates green (1825 tests, core coverage 99.09%). Not committed, not installed: not asked. **Night of 2026-12-10, the lamps:** the floor lamp, the table lamp and the candle are kinds of the game (`lightKinds`), listed in 46 rooms of 23 places where they had no light (docs/Settings.md, "The lamps indoors"), named in every language (agent drafts; English shows the table lamp as a "reading lamp", GEN-069); five places with no free kind code list none (TODO 337); the packs to be made again by the main session. Was: **Owner:** "The christmas tree should also emit light ... can't Windows also be used as clues? ... the sofa object which has window, that too counts as window ... window light dive further in the room ... let's add some indoor lamps objects too, Especially to dark areas", and the rulings by multiple choice.
329. [x] **Done 2026-12-10, evening:** three levels of shade, 8% in the open, 20% in the half-open rooms (`halfOpenRooms`), 32% indoors ("let's try 8 / 20 / 32, then apply everywhere"); lamps and windows lift to the open air's level only, the daylight without glow, the lamp's glow 30%; shadows 48% indoors, 30% under half a roof, none in the open; a street lamp or lantern in the open a small halo; the campfire no light (APP-UX-037 rewritten). Drawn in `output/scratch/more2/` before and `more3/` after the packs were made again. Was: **Owner:** "light the balconies at 'B' level ... roofs ... 'A' exterior ... The street lights should have a little bit of light", "8, 16, 24 perhaps. The light from the outside should not make things brighter on the inside", and the rulings by multiple choice.
317. [x] **Closed 2026-12-10, evening:** what still waited on the owner was ruled in the answers to 327 and 328: the light kinds confirmed and the fir tree added, a lamp's reach kept at 1.6 and the day's set at 2.5, every strength set anew (APP-UX-037). Was: **Lighting, what still waits on the owner:** the light kinds and the reach confirmed or changed.
309. [x] **Done 2026-12-10:** ChatGPT and Gemini reviewed the algorithm (`output/translation/ai/kdp_cover_review_*_2026-12-10.md`); their corrections (large-trim price, no opacity, the back's text stopped above the barcode, KDP's inches and even pages) taken. Was: **The cover algorithm reviewed by ChatGPT and Gemini.**

## 17. The night of 2026-12-10 (the owner: "plan all the things in the TODOs. I'd like to leave you running overnight")

327. [x] **Closed 2026-12-10, night:** ruled through 328 and 329 the same evening (windows in every room, GEN-087; a lamp where no window is, GEN-088; the lamp sheet drawn and cut as drafts); what is left (the lamps joining the rooms, the code alphabet of four places) lives in 328. Was: **More light sources inside the rooms** (investigation `output/concepts/light_sources_2026-12-10.md`).
204. [x] **Closed 2026-12-10, night:** the big backed objects stand with their back on a wall (GEN-079 as amended; `wallBackedKinds`): a sofa or a bed lies under its wall above, or stands against the wall left or right of it; no bottom-wall sofa faces the wall any more. Was: **Sideways sofas and beds along a bottom wall face the wrong way; a mirror image cannot fix it.**
3. [x] **Closed 2026-12-10, night:** the item does not apply to the car or the boat: the vehicle drawings of 2026-12-01 keep "a free place for a head on each of its squares" (docs/Art.md 12.12: the roof of the car, the seats of the sleigh and the boats), and the owner's ruling of 2026-12-05 restricted the tractor alone (GEN-077, "People seat, cats both"); `backSeatKinds` stays `{tractor}`, its doc comment says why, and `test/gen/vehicle_seats_test.dart` holds that every long vehicle a piece can be on is a back-seat kind or one drawn with a head place on both squares, so a new vehicle must join one list. The mechanism for a vehicle with one usable square exists (GEN-077) and takes a name in `backSeatKinds` when a drawing calls for it. Was: **Partly usable large objects** (front and back seat of a car, the back half of a boat): per-square "can hold a person" inside one object.
186. [x] **Closed 2026-12-10, night (the generator's four):** three of the four became GEN-062 and GEN-063 on 2026-12-02 itself (`extraFault`, `extraUseless`, `sameStatement`, all in `checkShipped`); each is now asked a second way in `lib/gen/gen_check.dart` with a unit test and a sweep over the 3600 pack cases (`test/gen/hint_sweep_test.dart`): `extrasNameSquare` (a suspect's extras with the card and the case's rules leave one square: 153, every one a Christmas case whose rule takes the second square; measured, not enforced, since enforcing changes the Christmas pack; the fix proposed in GEN-062, a drop in `dropUselessExtras` with no random call, then regenerate); `pairKey` and `mirroredStatement` (the same fact told from both sides, "She was with Ben" / "He was with Anna": none in the packs, the sweep holds it at zero; a guard in `chooseClues` proposed for the next regeneration, GEN-063); `spareOnlyStatements` (a speaker's only statement the case does without, GEN-019's exception: 2520 in 1902 cases, printed, not a fault by the owner's ruling of 2026-12-02). No pack changed, no random call moved. Was: **Smaller hint and case findings of the sweep** (2026-12-02): walks, repeats, wrong-square reasons, dead ends, groups and areas, all fixed that day (decisions in `output/progress/hint_order_2026-12-02.md`, the sentences approved by the owner the same evening); left were the generator's four: extras that add nothing (900), two people with one statement (186), an extra that alone gives the square away (97), statements the case does not need (70; 54 a speaker's only statement, 13 inside a dead end, 4 in lessons).
334. [x] **Done 2026-12-10, night (with GEN-092):** the generator lays no clothes rack in either train's First Class (`retiredKinds`, lib/data/settings.dart); the room still lists it for the frozen book cases that hold one (GEN-085), until the books' next freeze; the Luggage Car's trunk stack, mail sacks and luggage rack stay. Was: **Baggage supports instead of clothing racks in the train (owner, 2026-12-10, night):** "In train-4 we can use the baggage supports from the baggage car instead of the clothing racks."
330. [x] **Done 2026-12-10, night (commit 9923718):** the house plan: every place names a plan (GEN-089, `SettingDef.layout`); a house lays its garden as a band along one side, its hall as a corridor one square wide touching every room, and its rooms as rectangles (or an L) on the corridor's two sides, sized by weight, the garage capped (GEN-090); its doors are a tree from the hall to every room with one door to the garden, none onto an object, every one kept on the map (GEN-091); GEN-086 compares rooms indoors only and not the spine; a Hall downstairs and a new Landing upstairs (named in every language as agent drafts; lesson 10's upstairs Hall is the Landing); the Home, the cats' Home and Grandma's House on the plan, every pack made again; pictures `output/scratch/more5/`; gates green (1830 tests, 99.09%). Was: **Regular shapes for the common rooms (owner, 2026-12-10, evening):** "Please try to avoid irregular room shapes for common rooms ... rectangular preferably"; then "rectangular, preferably, or L-shaped ... Ideally the Hall should connect rooms ... Hallways / stairs can be narrow and linear"; "the garage is still too big. The bedroom and bathroom could be larger".
335. [x] **Done 2026-12-10, night:** a name is never set narrower than 80% of the face (`tabLeastWidth` in `lib/widgets/area_tabs.dart`; 60% before); a tab whose place does not hold the name at 80% moves on to the next place of APP-UX-008 (the bottom wall, down the column) and is cut only when none holds it, so "Roof Terrace" runs up its column whole; with it the label point of 331: the doors and windows drawn under the tabs, the tabs now the last layer of the board (`_GridPainter.paint`); the owner's picture rebuilt in `test/widgets/tab_place_test.dart`, the order in `board_order_test.dart` and `tabs_test.dart`; the narrowest name over every pack case in English and Romanian exactly 80. Was: **A stretched area label (owner, 2026-12-10, night):** "in cat-expert-082-360.png, the Roof Terrace label appears stretched." `fitOn` in lib/widgets/area_tabs.dart sets a tab's font as narrow as 60% of its width in a one-square column. With the label fixes of 331.
333. [x] **Done 2026-12-10 (night):** `tool/measure_floors.py` measured every floor's pitch (autocorrelation and seam count, `output/floors_measure_2026-12-10.md`): three coarse, `metal.png` 2 x 2 plates, `stone.png` 3 x 2 flags, `concrete.png` 2 x 2 slabs; the sheet `floors_fine_1` (round 17, chained after round 16) drawn by Gemini in two tries (0.10 and 0.10 USD; try 1's metal had a sheen and its concrete 4 x 4 with cracks), cut to 80 x 80 over the three files (6 x 6 each, brightness 184 to 198; the old ones in `output/old/<name>_before_fine.png`, an 8 x 8 metal in `output/generated/floors_fine/`); AI-drawn drafts for the morning review (docs/Art.md 12.60); art_test green. Was: **The train's floors (owner, 2026-12-10, night):** "The baggage car/engine car floors have too big squares. Those kind of tiles should be finer like in the restaurant for instance. I think we need to redraw those." Ruled: measure every floor's tile pitch, redraw the coarse ones (generated tonight, drafts).
337. [x] **Done 2026-12-11, morning:** a kind code may be a capital letter (the gen test's code rule `[a-zA-Z0-9]`, docs/Levels.md; the parser always took any character, and reads a kind code only where a kind is expected); the five places list their lamps on capitals, `Z` floor lamp, `Y` reading lamp, `X` candle: Home, the cats' Home and Grandma's House a reading lamp in the Bedroom and a floor lamp in the Hall and the Landing (and the Living Room, but Grandma's has its fireplace), the Apartment Building a floor lamp in the Stairwell and the Living Room, a reading lamp in the Bedroom, a candle in the Cellar, the Village a floor lamp in the Bakery and the Post Office. A lamp is laid only in a room with no window (GEN-088): the Village drew none in 40 trial cases. Every pack made again. Was: **The lamps in the five full places** (agent, night of 2026-12-10, from 328; owner, 2026-12-11, by multiple choice: "Allow capital letters").
339. [x] **Done 2026-12-11, morning:** GEN-062 enforced with the case's rules: `dropUselessExtras` lets the last extra of a speaker go when their extras, with the card and the rules, leave one square (no random call), and `checkShipped` asks `extrasNameSquare`; the sweep holds the count at zero (153 before, all Christmas). Every pack made again. Was: **The extras that give a square away** (owner, 2026-12-11, by multiple choice: "Fix it").
338. [x] **Done 2026-12-11, morning (GEN-094):** a stream one square wide in the open-air places, a whole row or column laid by the `House` plan between two lines no area crosses, with every room indoors on one side, crossed by two plank bridges of one square (land on two opposite sides, never side by side); the Park, the Forest, the Farm, the cats' Farm and Winter Park in every case of six squares a side or more, the Stable only on its Paddock grid of a two-grid case. 272 pack cases have one; the bridge named in every language (agent drafts) and drawn by Gemini (docs/Art.md 12.63); the board picks the drawing by the banks, snowy on ice. Pictures `output/scratch/more13/` (`stream_preview.png`, and five pack cases). What is left (crooked and L-shaped streams, the one-grid Stable): TODO 341. Was: **The footbridges nearly gone** (agent, from 331; owner: "can't we have like a stream of width 1?", "go ahead with the stream in the generator").
340. [x] **Done 2026-12-11, morning:** the five forms join `listCandidates` from Hard (docs/testing/ClueCensus.md, "Ruled"; docs/GameRules.md tiers): `Family.allOthers` (weight 1), `beside x3`, `not front door|window`, `not areacorner`, offsets on both axes. In the packs: 176 `not front`, 211 `not areacorner`, 380 two-axis offsets; `allothers` and `beside x3` are true in none of the 600 Hard-and-up cases and so never drawn. Every pack made again. Was: **The five clue families never drawn** (owner, 2026-12-11, by multiple choice: "Add at Hard and up").
342. [x] **Done 2026-12-11 (worktree branch `worktree-agent-a12fcd76e4e0bd39f`):** the 360 book cases are made by the generator with the packs, in the places the frozen cases held, under every rule (GEN-085 amended); `tool/make_book_cases.dart` takes them from the packs; a book code names its slot and keeps it (GEN-082, GEN-083 amended; `book_codes.json` format 2; `tool/freeze_book.dart` became `tool/number_book.dart`); the frozen files `vol00N_ed001.dart`, the frozen sweep, SHA-256, every `book-` exemption and the trains' clothes rack (`retiredKinds`) gone. Every pack made again. What the owner decides: TODO 343. Was: **Unfreeze the book cases** (owner, 2026-12-11: "We should have an homogenous set of grids for both the books and the app, so it's ok to keep working on them, no need to freeze anything. I will tell you when the release happens, so that we can consider that thing too.").

## 18. Waiting on the owner, 2026-12-11 (the unnumbered "Now" items)

- [x] **Done 2026-12-11:** the ship's wheel is a landmark (`landmarks` in lib/data/settings.dart, GEN-045): one to a room, wherever a place lists it. Every pack made again. Was: **One ship's wheel per room (owner, 2026-12-11, input/4):** "there shouldnt be 2 timone in the same room on the boat. The boats could have 'timone' though."
- [x] **Done 2026-12-11 (all but the tram and the coal heap, which stay in TODO.md):** the park bench (three in a line, one sits on it) on the Park's Lawn and Path and Winter Park's Snowy Lawn and Snowy Path; the waterfall (one square, blocks, a landmark, water no cat stands on) in the Park's Pond and the Forest's Lake; the bamboo (two, blocks) on the Park's Lawn and in its Rose Garden and in the Forest's Clearing; the fallen pillar (three, one sits on it, as drawn) in the Museum's Hall and Gallery; the long desk (two, blocks, a desk top a cat climbs, with a chair) in the City's Bank and the Hotel's Lobby; the lifeboat back on the Ship's Deck. Named in every language (agent drafts); "bench / park bench" waits for the owner with "bench / long bench" (GEN-069). docs/Settings.md. Every pack made again. Was: **Place the drawn but unused objects (owner, 2026-12-11, by multiple choice):** the park bench in the Park; the waterfall in the Forest and the Park; the bamboo in the Park and the Forest; the tram on the City's streets; the fallen pillar in the Museum; the long desk in the offices; the lifeboat back on the Ship's Deck. The coal heap: "Not sure".
- [x] **Done 2026-12-11 (worktree branch `worktree-agent-abc86100946d7368d`):** the nine kinds renamed in every place and every mode, keys, drawings and words: garden bench, small table, sales counter, two-seat sofa, school desk, round rug, street lamp, train seat, small rock (docs/Settings.md, the naming rule). Every language re-keyed, the new words agent drafts; 27 drawings `git mv`ed and `assets/art/sizes.json` with them; the pairs of these nine left the GEN-069 waiting lists; the garden bench in a garden area is an approved overlap (the owner's own example). Every pack made again. Was: **No vague object names (owner, 2026-12-11, in words, on "bench" beside "park bench"):** "When two objects such as bench and 'park bench' exist, please rename 'bench' to 'somethingsomething_bench' e.g. 'garden_bench' in order to avoid having vague objects." **Scope ruled by multiple choice: "Same-thing pairs"**: bench → garden bench, table → small table, counter → sales counter, sofa → two-seat sofa, desk → school desk, rug → round rug, lamp → street lamp, seat → train seat, rock → small rock; tree, bush, chair, shelf and bed keep their names (a cat bed or a flower bed is another thing). Each in every language, the drawings' files renamed with them.
- [x] **Done 2026-12-11 (worktree branch `worktree-agent-a5c279bad875bbdcd`):** the garden bench beside the Garden areas stays as built (the approved overlap of `test/lang/area_names_test.dart`); the lessons' sentences name the renamed kinds: 13 English lines of `tool/write_lessons.py` (lessons 3, 10, 11, 14 and 15: "the round rug", "the two-seat sofa", "a garden bench"), `lib/lessons/lessons.dart` written again, and each language's table re-keyed with its own name of the kind (de, es, fr, it, pl, pt-BR, ro 13 lines each, pt-PT 6; agent drafts). Was: **After the renames (owner, 2026-12-11, by multiple choice):** "garden bench" kept beside the Garden areas (the overlap approved); the lessons' sentences updated to the new names ("the round rug", "the two-seat sofa", "a garden bench") in every language.
- [x] **Done 2026-12-11 (with the Vintage places, GEN-095):** `bookSettings` keeps twelve chapters: the Detective book's chapters 7, 8 and 10 are the Steam Train, the Ocean Liner and the Grand Hotel, the Cats book's chapter 6 the Ocean Liner; the slots keep their ids and so their codes (GEN-082: a code names its slot); the book cases made again with the packs. The Cats book has no Train or Hotel chapter, so the Steam Train and the Grand Hotel take none there (for the owner). docs/features/Books.md. Was: **The Vintage places in the books (owner, 2026-12-11, by multiple choice):** "Replace three chapters": the books keep twelve chapters; the Train, the Ship and the Hotel step out and their Vintage twins (the Steam Train, the Ocean Liner, the Grand Hotel) take their chapters, in the Detective and the Cats books. **Answered 2026-12-12:** the owner, "the Steam Train and Grand Hotel do NOT belong in Cats" (already so since commit 75908b1 of 2026-12-11), then widened the same day: all three Vintage places leave every pack before bravo, back in the History mode after it. The Detective book has its Train, Ship and Hotel chapters again; its 30 cases of chapters 7, 8 and 10 made again with the Detective packs. The question of the cat table's rows for the Train's and the Hotel's kinds no longer applies: those kinds stand in no Cats place (GEN-095 amended).

## 19. Waiting on the owner, 2026-12-12 (the unnumbered entries)

Moved here 2026-12-13 (stage 4 of the owner's plan, TODO hygiene): every part done; what is left of each is the owner's look on the phone (item 268).

- Station boards: the street lamp (two squares tall) rises into car shells (hard-007,
  huge-052); a lamp hidden under a bin or head (huge-052); lamp heads and the Ticket Hall
  plant poke into the column numbers (easy-127); the "Engine" label covers the nose; no
  rails under the cars; the train seat reads as a standing figure (hard-007 R4C4); noses
  facing a building wall. Owner to rule on the noses (docs/Art.md 12.74).
- Stale train docs: docs/Levels.md:368, GEN-089.md:8, GEN-057.md:22, the sway rows in
  ArtStyle.md and BoardLife.md, comments in christmas.dart and gen_campaign.dart.
- TODO.md: the "Done 2026-12-11 (the board's part)" block is in twice, and the text after
  the second copy has lost its first lines (since b94b51b).
- Core coverage 99.03%: gen_render.dart has 2 of 19 lines tested.
- Owner 2026-12-12, 23:38 (input/bird_hover.png, a farm case): "Bird seems to hover above that
  bush": a critter stood at the foot of the square just above a hedge.
  - [x] **Done 2026-12-13, night (worktree agent):** a critter never stands on an object's
    square nor on the square just above any object (`critterRoom`, the snails too), nor on a
    person (as before, at draw time); the perched ones keep their crowns, flowers and ice
    holes. Walkers, leapers and the snail have a soft shadow underfoot, a sitting flier a
    faint one (`critterShadow`). `test/widgets/critters_test.dart`; docs/features/BoardLife.md
    14; docs/Art.md 16. To see on the phone.
- **"Behind" (owner, 2026-12-12 22:18, input/behind_1-3.png):** "it's unclear what "behind the
  counter" means because the objects on the counter are facing the opposite way. When placing the
  character behind the counter ... the image of the counter object seems to change in brightness.
  When pushing on the "behind" keyword, the explanation lacks a proper image." Ruled: keep
  "behind" (GEN-099 unchanged) and fix all three: the staff counters redrawn with their props
  facing away from the camera (the till's back; the card reader on the near edge) or a clear
  staff side; the brightness change of a counter under a placed person (a bug); the glossary card
  "Behind" gets a drawn picture (a counter with a head behind it, ticks on its squares) instead of
  text labels.
  - [x] **Done 2026-12-12, night (worktree agent):** the till and the screen seen from their
    backs on the staff counters (`tops/cash_register_back`, `tops/screen_back`), the shop
    counters' registers and the coffee bars' machines turned (PixelLab), the till counters'
    drawings laid from their blanks (docs/Art.md 15); the brightness bug (the counter's front
    redrawn over the head missed the room's shade; fixed, `behind_shade_test.dart`); the card
    "Behind" draws the counter with Anna's head behind it (`behind_card_test.dart`). Pictures in
    output/scratch/more65/. To see on the phone.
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
  - [x] **Done 2026-12-12 (worktree agent):** the filter icon (an agent-drawn funnel) and sheet
    on each mode's list (Location, Size, "Hide grids", Clear, the dot, remembered per mode),
    the board pictures with "Hide grids" off, the Book page's filter (Book, Edition,
    Difficulty, Location, listing the printed cases), the Recent door first (last 200 played,
    a piece placed, lessons left out); APP-UX-040 to APP-UX-042; exploratory pass on the
    emulator in English, Romanian and Polish, upright and on its side
    (`output/scratch/more64/`). Waiting: the owner's word on the twelve new English strings
    and the icon; native readers (TODO 142); the phone.
