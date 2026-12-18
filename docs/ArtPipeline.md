# The art pipeline: one process for every PixelLab run

**Status: in force from 2026-12-13.** Every PixelLab art run follows these eleven stages, in this
order. Each stage has a **gate**; the next stage starts only when the gate passes. A run is any
batch of drawings: a new place, a redraw round, a set of looks, a History era.

*Why:* the owner, 2026-12-13 morning: "write the art pipeline (docs/ArtPipeline.md: one process
with a gate per stage, all lessons learned folded in, a period-accuracy step for History), the
checker ... and prepare it to generate images". Until now the process lived in pieces
(tool/pixellab/README.md, DESCRIBE.md, docs/ArtSpecPixelLab.md 8b and 9, docs/Art.md 13 to 17,
TODO.md), and the same faults came back round after round: two owner reviews on 2026-12-12 (76
sets not OK in the second), 557 images flagged by the description pass, 45 standing drawings too
wide, ten floors too dark, a pedal boat filed as the raft.

Who owns what: the **look** is docs/ArtSpecPixelLab.md (view, sizes, palette, keystones); the
**rules of each drawing** are the lessons below (section "Lessons", L1 to L36); this document owns
the **order of work and its gates**. The board's code side (how a drawing is laid) is
docs/Art.md 13 to 17 and docs/features/BoardLife.md.

## The stages at a glance

| # | Stage | Input | Output | Tool | Gate |
|---|---|---|---|---|---|
| 1 | Plan | the data (`lib/data/*.dart`), the owner's request, the History draft | entries in `prompts.json` (or `prompts_<run>.json`), calls in `plan.json` | by hand, `output/pixellab/build.py` | every kind has its entries; budget fits; owner rulings attached |
| 2 | Prompts | the entries | each entry's `description` and `negative` | by hand, from the lessons | every applicable lesson is in the prompt (checklist) |
| 3 | Generate | the calls | `sprites/pixellab/<folder>/<id>_v<n>.png` | PixelLab MCP | balance before/after logged; every slot downloaded and named |
| 4 | Cut and clean | the downloads | clean transparent PNGs on their canvas | Pillow, `pixelart_workbench`, `remove_background` | no leftover background, no holes, no specks |
| 5 | Check | the PNGs | `output/pixellab/check_<run>.json` | `tool/pixellab/check_art.py` | no hard failure (exit 0) |
| 6 | Describe | the PNGs | `<name>.md` beside each | subagents, tool/pixellab/DESCRIBE.md | every PNG has its .md; `describe_report_<part>.json` written |
| 7 | Triage | check + describe reports | `fix_free.json`, `fix_edit.json`, `fix_redraw.json`, `fix_minor.json`, disputed list | by hand | every fault verified, sorted, fixed or kept with a reason |
| 8 | Review | the fixed drawings | the owner's review page, multiple-choice questions | `make_review.py`, `make_fault_report.py` | the owner's OK (or comments that go back to stage 2) |
| 9 | Install | the approved drawings | `assets/art/...`, `sizes.json` | `install_art.py`, `install_dropins.py`, `install_hills.py` | protected drawings untouched; install report clean |
| 10 | Render | the installed art | board pictures in a new `output/scratch/moreNN/` | `test/explore/review2_render.dart` (Flutter) | every changed kind seen on a board, before and after |
| 11 | Gates and phone | the branch | a green tree, an APK on the phone | the five gates, adb | all five gates green; the owner's look on the phone |

---

## 1. Plan

**Input:** the owner's request; the kinds as the data has them (`lib/data/settings.dart`,
`cats.dart`, `christmas.dart`, `vintage.dart`; for History, `docs/drafts/History.md`); today's
art (`assets/art/sizes.json`).

**Output:** one entry per drawing in `tool/pixellab/prompts.json` (or a run's own file such as
`tool/pixellab/prompts_history.json`, same fields), and the calls in `tool/pixellab/plan.json`
(tool, exact arguments, the slots `<id>_v<n>`, cost).

What an entry must settle (the fields of prompts.json `fields`):

- **kind and group** (object, head, look, find, top, life, floor, wall, banner, screen, critter);
- **variants**: two of everything (GEN-056; owner, 2026-12-12: "keep all, all are beautiful, the
  duplicates can be kept as separate variants"); the 17 **surface kinds** of
  `lib/data/table_tops.dart` also get blank-top variants (L5);
- **shape and orientation**: one square (`front`), two or three in a line (`lying` across a row and
  `standing` down a column: two separate drawings, L8), a corner (`ne/se/nw/sw`, the empty
  quarter; nw and sw may be mirrors of ne and se), a train nose (`heading_*`). Kinds in
  `acrossOnly` (the six staff counters, the volleyball net, the waterfall's two squares) get no
  standing drawing (owner, 2026-12-12);
- **canvas**: 64 a square (owner's ruling, ArtSpecPixelLab 2): 64, 128, 192; finds 48, tops 32;
  standing drawings on a canvas one column wide (L9);
- **places, areas, floors, periods and modes** (the .md metadata of stage 6 comes from here):
  the Steam Train and the Grand Hotel are not in Cats (owner, 2026-12-12), the three Vintage places
  are in no pack until History (L31);
- **tall** (may rise into the square above, L12), **sit** (people can be on it), **emits light**
  (L2), **animated** (what moves, L22), **holds water** (GEN-101), **floating** (L23), **perch
  points** for critters (L21);
- the owner's rulings for that kind (`notes`), with their dates.

**Budget:** check `get_balance` (free) and write the plan's total against it. Costs (from
`search_help`, free, 2026-12-12 and 2026-12-13): `create_1_direction_object` charges the whole
candidate sheet, **10 generations a call**: size 64 gives 16 slots, 128 gives 4, 192 gives 1, 48
gives 16, 32 gives 64. `create_object_pro_flash` with `n_directions=1` charges one image by its
longest side: 5 up to 96 px, 6 from 100 to 208, 9 from 212 to 256. `create_tiles_pro` 15 for 16
tiles. Plan one round of redraws on top (about 40% of the first pass: ArtSpecPixelLab 11). Tier 3
runs 20 jobs at once; the allowance (10,000 a cycle) refills on the reset date `get_balance`
gives (2027-01-12 for the cycle of 2026-12; 3,573 left on 2026-12-13).

**History runs** add a period step here: each kind gets an `era_date` and a `period_note` from
the place's research note (`docs/drafts/history_research/`), see "History" below.

**Gate 1:** every kind of the run has its entries (lying and standing, turns, blanks, variants);
every entry has its places, periods and owner rulings; the plan's cost plus 40% fits the balance;
the owner's request is in TODO.md (working agreement) before the first call.

## 2. Prompts

**Input:** the entries. **Output:** each entry's `description` and `negative`, and the call's
prefix.

The recipe the owner approved (tool/pixellab/README.md): `create_1_direction_object`,
`max_colors` 20, `view` top-down, no `style_images` (they would fix the size), the prefix of
`plan.json` `common.prefixes` for its canvas (front-on 3/4 top-down orthographic, bold dark
outline, flat colours with one shade step, single object centred, no text, light from the upper
left). Heads, looks, finds and tops have their own prefixes. For `create_object_pro_flash` pass the
style example (the front sheet, `poc_pixelart/pixellab/front/`, ArtSpecPixelLab 5) or the kind's
own approved drawing as `style_image` (it must fit inside the canvas).

Each description follows ArtSpecPixelLab 6's template: `<object>, <material and colour>, <its
telling feature>, <state>, <how it lies>, front-on 3/4 top-down orthographic ..., no text`, with a
negative of the kind's usual misreadings **plus** the common negative of L1:
"stool, crate, cat, luggage, window, lamp, candle" (drop a word when the kind is that thing).

**Gate 2 (the checklist):** for every entry, each lesson that applies to its group is in its
words: L1 to L8, L34 and L35 for every object; L9 to L13 for long, tall and cornered ones; L14 to L17 for floors
and walls; L18 to L20 for looks and heads; L24 to L27 for banners; L28 to L30 for History. A
second reader (a subagent, or the agent re-reading) ticks the list before stage 3.

## 3. Generate

**Input:** the calls. **Output:** the candidates, downloaded under `sprites/pixellab/` (objects
in `raw/`, corners in `corners/`, floors in `tiles/`, frames in `anim/`, critters, banners,
screens, borders, decor in their folders).

| Asset kind | Tool | Per call |
|---|---|---|
| objects, one square | `create_1_direction_object`, size 64 | 16 slots, 10 generations |
| objects lying, two squares | the same at 128 | 4 slots, 10 |
| objects lying, three squares | the same at 192 (1 slot, 10) or `create_object_pro_flash` 192 x 128 | 6 an image |
| objects standing (down a column) | `create_object_pro_flash`, 64 x 128 or 64 x 192, `n_directions` 1, the lying drawing as style image | 6 an image |
| corners (L of three) | `create_1_direction_object` at 128; a faulty turn redrawn from an L-shaped front-on guide (`create_image_pixflux`, init image) | 4 slots, 10 |
| heads | `create_1_direction_object`, size 64, the keystone heads' prefix | 16, 10 |
| looks (hats, glasses, scarves) | drawn ALONE at the size worn (about 48 px), size 48 | 16, 10 |
| finds, artefacts | size 48 | 16, 10 |
| tops | size 32 | 64, 10 |
| floors | `create_tiles_pro` 64 px top-down (fallback `create_topdown_tileset`, 25) | 16 tiles, 15 |
| walls, strips | `create_tiles_pro` or `create_image_pro_from_style` at 128, cut by hand (docs/drafts/Borders.md 5, 6) | ~10 |
| frames (flames, water, swings) | `animate_image_pixminimax` (4 to 8 frames) from the approved still | |
| fixes | `edit_image_pro_flash`, `inpaint_image`, `remove_background`, `pixelart_workbench` (free) | |

How (tool/pixellab/README.md, "Running a batch"):

1. `get_balance`; write it in the run's progress note (`output/progress/`).
2. Make each call exactly as `plan.json` says; at most **20 jobs at once** (Tier 3), in batches of
   about ten calls, one place at a time so a place's drawings share a hand.
3. `wait_for_jobs`, then `get_object`; a call with several candidates ends in review status.
4. Download every candidate's frame URL with curl and name it after the call's `items`, in slot
   order (`<id>_v<n>.png`).
5. Keep them with `select_object_frames(object_id, indices=[all])`, never `dismiss_review`.
6. Make the `mirror` entries by flipping their source (free).
7. `get_balance` again; the note gets calls made, generations spent, failures.
8. Commit each green batch of drafts (memory: overnight runs commit each green step).

**Gate 3:** every slot of every call is on disk under its right name (a count against the plan);
the balance spent matches the plan within 10%; no job left running.

## 4. Cut and clean

**Input:** the downloads. **Output:** PNGs with a real alpha channel, the background gone, the
drawing whole, on its canvas.

- **Background:** PixelLab removes it, but not always: a light band of sky, a white margin, a
  floor patch can stay. Remove leftover background with a flood fill from the corners over its
  near-uniform colour (Pillow), or `remove_background`. A ground patch drawn under the object is
  not background: it is erased by `edit_image_pro_flash` (stage 7, "edit").
- **Holes:** the remover also cuts inner areas of a similar colour (a rug, a bus, a pool table's
  felt, a suitcase, a trunk: ArtSpecPixelLab 8b fault 5). Fill every enclosed transparent area
  that is not glass, a net, a rail, a gap between legs or a ring (L4).
- **Specks:** delete small islands of pixels away from the body.
- **Halo:** no half-transparent pixels except glass at about 45% (ArtSpecPixelLab 4) and shadows.
- **Trim and grid:** keep PixelLab's canvas in `sprites/pixellab/` (the drafts); the laying on the
  game's grid of 64 is install_art.py's job (stage 9: the drawing cut round what it shows, centred
  across its squares, its foot 2 art pixels above their bottom, the canvas higher by its rise).
  Flat and floating kinds keep PixelLab's centring.
- Keep the replaced file in `sprites/pixellab/replaced/` with a round suffix (`_r8`), never
  delete it.

**Gate 4:** stage 5 passes on the cleaned files.

## 5. Check (automatic)

`py -3 tool/pixellab/check_art.py <folders or files> [--plan tool/pixellab/prompts.json]
[--json output/pixellab/check_<run>.json] [--only-flagged]`. Pillow only; it changes no file.
Its tests: `py -3 -m pytest tool/pixellab/test_check_art.py` (or run the file with plain python).

| Check | Kind | What it looks at |
|---|---|---|
| unreadable | hard | the file does not open |
| no_alpha | hard | an object, head, look, find or top without an alpha channel (floors are exempt) |
| canvas | hard | the size its entry (or folder) asks for: 64, 128, 192, 48, 32 |
| empty | hard | nothing drawn |
| too_wide | hard | a standing drawing over 64 + 4 art pixels wide (L9) |
| orientation | hard | a standing drawing of two or three squares wider than tall (L8) |
| background | hard | half the canvas border opaque, or a flood of one colour from the corners over 12% of the canvas |
| floor_dark | hard | a floor tile's mean brightness (Rec. 601) 115 or less (APP-AST-004, L15) |
| edge | warn | the drawing touches the top edge (cut off?) |
| orientation, small | warn | a lying drawing taller than wide; a lying drawing of two or three squares under 70% of its width (the bus, the coffee bar, 2026-12-12) |
| halo | warn | semi-transparent pixels over 3% of the drawing (glass kinds exempt) |
| specks | warn | islands of 12 px or less, 2 px or more from the body |
| holes | warn | an enclosed transparent area over 5% of the drawing (see-through kinds exempt; never the rug, bus, pool table, suitcase, trunk) |
| ground | warn | grass, water or sand colour under the object (L6): a quarter of its bottom quarter, across 60% of its width, in colours its upper part does not use, and reaching its lowest pixels (a drawing ends in its outline, ground does not) |
| dark, light | warn | the drawn pixels' mean brightness under 50 (owner, 2026-12-06: "as light as the rest", docs/Art.md 12.56) or over 215 |
| palette | warn | over 48 colours (resampled or blurred?) |

**Calibration (2026-12-13)** on `sprites/pixellab/raw` (1,047 PNGs) and the older drafts in
`replaced/`: the hard checks flag the faults the owner had found by eye: the cargo nets and
pallets and raft standing v2 too wide (the five that install_art.py keeps out), the toy counter's
hand redraw on a 64 x 128 canvas, the rails floor at 112; in `replaced/` the 128 standing drafts
that were redrawn narrow and the dark floors of the first pass (24 files). The ground check finds the park bench's grass,
the plank bridge's banks and water, the duck's water ring and the volleyball net's grass line, all
faults the owner or the describers had named; it also flags two cabinets whose blue or green front
has no outline at the bottom (kitchen worktop standing v2, toy counter standing r7): a warning,
for the triage. The holes check finds the old bus's cut windows. A random sample of 200 from raw:
1 failure, 17 with warnings. Thresholds and their reasons are at the top of check_art.py.

**Gate 5:** exit code 0 (no hard failure) on the run's folder; the warnings go to stage 7 with the
report.

## 6. Describe

Every PNG gets `<name>.md` beside it, per **tool/pixellab/DESCRIBE.md** (owner, 2026-12-12: "Each
generated image should have a .md file beside it describing in detail what it contains", after a
"salt and pepper" top that showed coffee cups and a pedal boat filed as the raft). The front
matter carries the data facts (places, periods, areas, floors, tall, light, animated, shadow,
blank top, perch points) and the seen facts (what it shows, `matches_name`,
`contains_other_kinds`, issues). Subagents describe in parts of about 150 images (more subagents
allowed, owner 2026-12-12) and each writes `describe_report_<part>.json`.

The check_art.py findings of an image go into its `issues` (as `check: <code>`), so the .md is the
one record.

**Gate 6:** every PNG of the run has its .md; every `matches_name: no` and every non-empty
`contains_other_kinds` is in a describe report.

## 7. Fault triage: free, edit, redraw

**Input:** the check report, the describe reports. **Output:** four lists in `sprites/pixellab/`:
`fix_free.json` (renames, specks, trims, a recolour by script: no PixelLab),
`fix_edit.json` (a part removed or turned with `edit_image_pro_flash` / `inpaint_image`: another
kind inside, ground under it, a prop on a staff counter facing the wrong way), `fix_redraw.json`
(a new generation: wrong angle or orientation, too wide, wrong kind, wrong count, period fault),
`fix_minor.json` (small faults left for the owner's eye), and a **disputed** list.

- **Verify each fault first.** A describer's or checker's finding is a claim: open the picture at
  full size and at phone size before acting. *Why:* the owner, 2026-12-13: judgement calls cost
  redrawing; a redraw spends generations and may lose a drawing he liked.
- **Keep disputed ones with a reason.** Where a finding is wrong or against an owner's ruling,
  keep the drawing and write why (as the gameplay audit did on 2026-12-12: A-10 two variants is
  the owner's rule; B-12 the window seat's pane past the wall is the ruling of 2026-12-06).
- Cheapest first: free, then edit, then redraw. An edit that loses parts (the raft standing v2's
  edit lost its top logs) is a redraw instead.
- **Period check (History runs):** each drawing against its entry's `period_note` and the
  research note: see "History" below.

**Gate 7:** every finding is in exactly one list or in the disputed list with its reason; the
free and edit lists are done; check_art.py passes again on the fixed files.

## 8. Review for the owner

- `py -3 tool/pixellab/make_review.py`: the review page (`output/review/pixellab/index.html` and
  the one-file `review_pixellab.html` for the phone): one line per image set, a "not OK" tick per
  version in its own column, only problems marked (owner, 2026-12-12), a comment box; its button
  writes the review as a prompt to paste back.
- `py -3 tool/pixellab/make_fault_report.py`: the fault report (`faults.html`) of what was
  flagged and how each was fixed.
- Questions as **multiple choice with a mockup picture per option** (memory, the owner likes
  these; e.g. `counter_behind_options.png`, the border mockups `more53`, `more54`). Pictures go to
  a new `output/scratch/moreNN/` folder each batch.
- Before asking the owner to look at boards, a subagent audits them on an emulator with
  screenshots (memory, "emulator audit").

**Gate 8:** the owner's OK on the page, or comments: each comment becomes a prompt change (stage
2) and, when it is a rule, a new lesson below with its date.

**Every candidate is sorted** (owner, 2026-12-16, widened 2026-12-17: "Send every good-looking (and
factually accurate) image to sapphire basically. Don't send the rejected images that are either
bad-looking or factually inaccurate (e.g. flying submarine or whatever)"): a candidate that looks
good and is factually right goes to the Sapphire sprite pack (github/sapphire), chosen for the game
or not, with a plain description (its `prompt.md`, never saying how it was made); one that looks
bad or is wrong for its place or period is deleted. Each run puts its Sapphire candidates in
`output/scratch/moreNN/to_sapphire/` with a `list.txt` line each, for the next Sapphire version.

## 9. Install

`py -3 tool/pixellab/install_art.py [--dry-run]` lays the approved drawings into `assets/art/`
at 64 a square and records them in `assets/art/sizes.json` (`"how": "pixellab64"`); then
**`install_dropins.py` again** (it lays an animated drawing's still and frames on one canvas;
without the second run the seesaw, ski lift, pig, beach grass, washing line and wrapping table
stand off their frames); `install_hills.py` for the decor hills, the boat and the dune only.
Reports in `output/pixellab_install.json`, `output/pixellab_dropins.json`.

install_art.py skips a drawing whose .md says `matches_name: no`, lists another kind, or the
owner marked not ok, and an object wider than its squares or rising more than a square.

**Never overwrite** (the owner's later rulings and the audits' own fixes, laid after the drafts;
docs/Art.md 13 to 17): the **raft** (four log rafts only; `test/widgets/raft_art_test.dart` fails
on any change or a pedal boat); the **boat** (oars inside its two squares, owner input/11.jpeg);
the **coffee bars and shop counters** with their props turned away (Behind, Art.md 15; their raw
drafts are older than the turned props); the **till counters** laid from their blanks; the bank
teller counters lying, the long benches standing, the snow piles, the snow banks lying, the toy
counter standing (the gameplay audit of 2026-12-12); the desks' front-view `tops/screen`; the
**east train noses** (hand-drawn; their PixelLab drafts' .md say `matches_name: no`;
`train_nose_art_test`); the kitchen corner counter's se and sw turns recoloured to ne's browns
(`corner_counter_look_test`); the window seat (laid by its window band, `SKIP_KINDS`). A new
protected drawing gets a test of its own, like the raft's.

**Gate 9:** the install report lists no protected file as written; `git diff --stat assets/`
shows only the run's targets; sizes.json is valid.

## 10. Render boards and look

The Flutter side (run by whoever runs Flutter that day; not in the same session as a long
PixelLab run, memory ran short on 2026-12-13): `RUBY_SHOTS=<folder> flutter test
test/explore/review2_render.dart` writes boards of named cases; pictures before and after into a
new `output/scratch/moreNN/` with `compare_*.png`. Look for: the drawing on its squares, its rise
over the square above (L12), walls over objects behind them (L17), heads readable on the floors,
placed pieces not changing an object's shade (L33), critters perched where they belong (L21).

**Gate 10:** every kind the run changed is seen on at least one board, still and alive, before
and after.

## 11. Gates and the phone

The five gates of CLAUDE.md (`flutter analyze`, `flutter test --coverage`, `generate_cases
--dry-run`, `check_cases`, the coverage floor), all green; then the APK on the owner's phone by
`adb install -r` (memory: never `flutter install`; signed with the release key). The owner's look
on the phone is the last gate: his findings go into TODO.md at once and back to stage 1 or 7.

**Gate 11:** five gates green, committed; the owner has looked.

---

## Lessons (every rule learned, with its date and the owner's words)

Each lesson goes into the prompts it applies to (stage 2) and, where a machine can see it, into
check_art.py (stage 5).

**Every object**

- **L1 Only the kind named; no other clue kind inside a drawing** (owner, 2026-12-12, two
  reviews: stools at bar and service desks, crates in lifeboats, a cat on a sofa, luggage by train
  seats; "no drawing may contain another clue kind as a part of it"). Negative "stool, crate, cat,
  luggage, window, lamp, candle"; nothing cat-themed. Wagons and carts empty; the cargo pallet
  carries sacks and barrels only because the owner said so (2026-12-12). Describe:
  `contains_other_kinds` must be empty.
- **L2 No lights except the light kinds** (owner, 2026-12-12: candles on a piano, a lamp on a
  vanity unit). Only the light kinds (candle, lantern, lamps, fireplace, campfire, stove, hearth)
  carry a flame or a bulb.
- **L3 One telling part, drawn big** (ArtSpecPixelLab 4; owner, 2026-12-12: "the checkout counter
  should have no other objects than the cash register"). No text, letters or numbers.
- **L4 No holes** (8b fault 5): fill what the remover cut; glass is the only see-through surface
  (about 45%, owner 2026-12-12), with nets, rails and gaps.
- **L5 Blank tops for the surface kinds** (owner, 2026-12-12: "Do blank tops AND keep the baked in
  props"): the 17 kinds of table_tops.dart get blank variants beside the ones with props; the
  canteen counter standing gets no game tops ("might need its own set of objects").
- **L6 No ground under an object** (8b fault 6: grass under a park bench, banks and water under
  bridges): the board draws the floor; a bridge is its planks and rails, its ends on the banks
  (owner, 2026-12-12, as plank_bridge_snow_h). check_art.py: `ground`.
- **L7 Counts and shapes stated** (8b fault 7: three oars, a C-shaped worktop, a beach ball cut):
  "exactly two oars, one on each side", "one straight piece"; the whole object inside the canvas.
- **L8 Form and facing stated** (8b fault 8): "a lantern on a lamp post"; a desk's screen faces the
  person behind it. Lying = along a row, front face parallel to the bottom edge; standing = still
  lying on the floor, running from the top of the picture to the bottom; square edges, never a
  corner view, a trapezoid or a tower (8b fault 4: standing counters slanted, a fallen tree
  upright). check_art.py: `orientation`.
- **L34 No lookalike of a findable object** (owner, 2026-12-13: the display case "show[s] a red
  gemstone that can be mistaken for the ruby"; its contents redrawn as jewellery that is no find:
  earrings, bracelets, brooches, round r10). No drawing may show anything a player could take
  for a find of any mode: the Detective's ten lost things (ruby, wallet, necklace, crown, pocket
  watch, painting, gold coin, diamond ring, key, piggy bank), the Cats' hidden things and the
  Christmas lost things; so no gems, necklaces, crowns, rings, coins, watches, keys, wallets or
  framed pictures inside another kind. Negative "gem, jewel, crown, ring, coin, key, wallet,
  painting" (drop a word when the kind is that thing). Describe: list any such part in `issues`.
  Found by the scan of 2026-12-13 and left for the owner: the Christmas market stall v2 (a framed
  picture among its goods), the safe v2 (a key-shaped handle), the phone boxes (a small crown on
  the top).
- **L35 A drawing fits every area it stands in** (owner, 2026-12-13 13:39, input/station_chair.png:
  "The Chair in the station room should look like a station area specific chair"; then the
  standing rule: "In principle, the objects design must be representative of the design specific
  in their compatible destined areas"). At stage 1, list every area of every place that allows
  the kind (indoor or out, its floor); a drawing that would misfit one of them (a carriage seat in
  a waiting room, a garden bench indoors, a kitchen item in a shop, Christmas garlands outside
  Christmas) gets an **area variant**: drawn as `objects/<name>_<style>` and `_<style>_2` (a
  table also `_<style>_blank`, `_<style>_2_blank`) or `wide/<name>_<style>_h1`..., and chosen by
  the area in `areaDrawings` (lib/widgets/art.dart); the kind and its rules stay one. The audit
  of 2026-12-14 (output/scratch/more89/area_fit.md) drew the station's waiting-room seats, the
  stadium seats, the summer market stall and the office desk, and listed fourteen more for the
  owner; the round of 2026-12-16 (owner: the seven clearest now, the rest after bravo;
  output/scratch/more99) drew the station clock, the station barrier, the cafe lamp, the
  back-room cupboard, the hall coat rack, the stable and pier fences and the gym net; the round of
  2026-12-18 (output/scratch/more112) the other seven, the public brass lamp, the shop shelving,
  the outdoor corner bench, small table and stool, the station stool, the market trestle table
  and the bank's corner desk (docs/Art.md 23): all fourteen of the audit are drawn. A long kind may have its area drawing one way only (lying across): the other way shows the
  kind's own.

**Long, tall and cornered objects**

- **L9 Standing objects at most one column wide** (owner, 2026-12-12: "redraw the 45 standing
  objects narrow enough for one column"): drawn on a canvas 64 wide (`create_object_pro_flash` 64
  x 128), since a 128 square canvas drew them wide. check_art.py: `too_wide` (64 + 4).
- **L10 Lying objects down or across their squares**: a lying drawing fills its two or three
  squares' width (the bus and the coffee bar came out small, 2026-12-12); the rowing boat within
  one row ("it reads as 2x2", owner input/11.jpeg). check_art.py: `small`.
- **L11 L-shaped objects drawn whole over their inner square** (owner, 2026-12-13 09:04: "The
  corner object should be drawn on top of the square from row 2 col 5"): the L's drawing covers
  the floor of its empty inner square; it is never cut there. Corner turns nw and sw may be mirrors.
- **L12 Tall drawings overlap upward, and over row 1** (owner, 2026-12-13: drawn "as they are,
  overlapping upward, in row 1 over the column numbers (no shrinking, no cap)"; "The tall objects
  on the top row shouldn't be cut at the top of the border").
- **L13 Staff counters: props face away from the camera** (owner, 2026-12-12 22:18: "it's unclear
  what 'behind the counter' means because the objects on the counter are facing the opposite
  way"): the till, the screen and the espresso machine show their backs (Behind; Art.md 15); the
  staff counters lie across only. Desks people sit at keep the front-view screen.

**Floors and walls**

- **L14 No big square floor tiles** (owner, 2026-12-12: they "confuse the player with the grid";
  2026-12-13: "Square tiles in the square are hard to tell apart from the grid lines ... Basic
  asphalt should be ok"): square tiles only small (8 px at 64 a square), else planks, running bond,
  mosaic, cobbles, plain asphalt.
- **L15 Floors light enough for heads** (APP-AST-004: mean brightness over 115; the Pines floor at
  72 hid the pawns, 2026-11-26; ten PixelLab floors redrawn lighter, 2026-12-12). check_art.py:
  `floor_dark`. Floors seamless (tiled 3 x 3 and checked; no tool promises a seamless tile).
- **L16 Walls and borders kit** (docs/drafts/Borders.md, owner 2026-12-12): inner walls in the
  building's own material; nothing on the board's outer edge (R6); soft natural edges drawn by
  code (R1); walls a little taller, the face see-through, the bottom lip solid (R2); **an open door
  is a gap, only a closed door is drawn** (R2; 8b fault 11, ajar doors refused); windows "an
  opening with a sill"; strips under 16 px high so they hide no head; posts on railings; castle
  openings narrow (the first border pieces failed on all three, 2026-12-12). Wall pieces fill their
  canvas edge to edge (check_art.py exempts them from `background`).
- **L17 Objects are drawn over the wall behind them** (owner, 2026-12-12: "keep as is, draw object
  over the wall. The wall is behind the object"; input/7.jpeg "draw couch on top of wall"): only a
  room's bottom lip covers objects. The art leaves the object whole; the view orders it.

- **L36 Floors calm; neighbours differ** (owner, 2026-12-14 ~02:40, input/18, 19, 22, 23, 25.jpeg:
  the platform floor "too detailed (objects hard to tell apart): regenerated dimmer with little
  detail; floor tiles in general low-detail"; adjacent rooms on one floor "unclear where [they]
  end"): a floor is a calm ground, low contrast and little detail, so objects and heads read on it;
  measured by the mean step between neighbouring pixels (the snowy path was 30 with a spread of 41,
  straw 52; calmed to under 25), still over the brightness bar (L15) and seamless. Prompts say
  "calm, low contrast, very little detail"; PixelLab's calm tiles came out nearly flat, so a busy
  floor can also be calmed by code (`tool/pixellab/calm_floors.py`: half its contrast round its
  mean). Every floor that two touching areas share gets two or three drawings (wood, carpet, tile,
  stone, metal, deck, the Christmas carpet, straw: `floorStyleCounts`), the board giving
  neighbours different ones (`floorStyles`, lib/widgets/floor_styles.dart).

**Heads and looks**

- **L18 Looks drawn alone** (owner, 2026-12-12: scarves "drawn as overlays ready to lay on a head,
  not on a neck"; 8b fault 9): each look drawn ALONE by PixelLab at the size it is worn (about 48
  px), its own outline, then placed on the head chart and checked over four heads or more (cutting
  from a drawing on a head left ragged edges: "hats that are incorrectly placed and incorrectly
  cut").
- **L19 Hats and glasses large enough** (owner, 2026-12-12: the cat hats "far too small: Please
  make these larger, even if it looks a bit off"; "same goes for people too").
- **L20 Glasses with a two-tone frame and tinted lenses** (owner, 2026-12-12: "a two-tone frame
  and lenses with a glass-like shade (a pale tint and a glint), to stand out on the face").

**Living and moving things**

- **L21 Perch points per kind** (owner, 2026-12-13: "Bird lands on top of square not on top of
  object itself. Should define bird landing point coordinates on objects. An object can have
  several bird landing points, for example a tree ..."): each kind a perching critter may use gets
  one or more points in art pixel coordinates (a crown, a fence rail, a bench's back), in its .md
  (`perch_points`). No critter on an object's square otherwise (2026-12-12, "Bird seems to hover
  above that bush").
- **L22 What lives moves** (8b fault 10): the kinds of docs/features/BoardLife.md get frames, the
  object still and only its moving part changing (flames, water, swings, the seesaw only when
  ridden, coffee steam as frames, never still smoke or steam: round 7 erased them).
- **L23 Floating objects bob, out of step** (owner, 2026-12-13 09:11: "The surfboard and other
  floating objects should bob like the boat when on the water. People standing on them should bob
  too"; then: "Objects in the water should not bob synchronous"): the art draws the object
  without its water ring (the duck's was removed, round 7); the view bobs each on its own phase,
  the person on it in step with it.

**Banners and screens**

- **L24 Banners legible at the bar's size** (owner, 2026-12-13 09:04: the beach's banner "is
  hardly legible. Please regenerate it"): three to five big motifs, judged at the real bar height
  (about 45 dp on a 360 dp phone).
- **L25 Banners by day** (round 7, 2026-12-12: the night banners were made day).
- **L26 No Santa and no people or animals in banners** (round 7: "Santa and people taken out";
  docs/Art.md: no people, faces or animals, no find of any mode, no text).
- **L27 Screens keep their contrast** (APP-UX-012: a large label 3:1 or more; the button's v1 at
  2.98:1 was refused for v2 at 3.11:1).

**History**

- **L28 Period accuracy**: every drawing fits its place's date (docs/drafts/History.md section 0:
  the Castle and the Monastery England c. 1300, the Pyramid c. 2400 BC, Rome AD 70, ...). No carved
  four-poster in 1300 (a 16th-century form), no wardrobe, bookcase or rug at c. 1300, no hay bale
  before c. 1850, a mail shirt not plate armour, a horn lantern, no chariot or body-shaped mummy
  case in an Old Kingdom pyramid, no espresso machine at c. 1930.
- **L29 Gentle history** (owner, 2026-12-12): weapons may stand, never in use; no dungeons,
  prisons or slavery shown; mummies only as a closed painted case; no dinosaurs with people; no
  god, altar, shrine or rite; no real coat of arms; no famous person.
- **L30 Era looks and casts**: adults only (20s to 70s), every head bare, headwear as looks; an era
  look instead of glasses where glasses did not exist (owner, 2026-12-12).

**Data and records**

- **L31 Places and periods in the metadata** (owner, 2026-12-12: "compatible places, times ...");
  "the Steam Train and Grand Hotel do NOT belong in Cats"; the Vintage places wait for History.
- **L32 The raft is logs, never a pedal boat** (owner, 2026-12-12, input/6.jpeg: "6: not a raft");
  the pedal boat is its own kind after bravo; `raft_art_test.dart` guards it. In general: a picture
  filed under a kind must show that kind (`matches_name`).
- **L33 A placed piece must not change an object's shade** (2026-12-12, the Behind round: the
  counter's front redrawn over the chin of the head behind it missed the room's shade and the hint
  light, so the occupied square looked brighter; `behind_shade_test`, retired with GEN-099 on
  2026-12-13). The art draws no shade into
  a drawing (ArtSpecPixelLab 1: shadows are the view's); the render stage checks an occupied
  square against an empty one.

## History: the period step

History runs (after bravo; owner's plan, 2026-12-12) add three things to the stages above.

1. **Plan (stage 1):** each place's era and its date come from docs/drafts/History.md section 0;
   each kind's `period_note` from its research note (`docs/drafts/history_research/medieval.md`,
   `egypt.md`, `rome.md`, ...), which marks what was read, what was only a search abstract, and
   what is "own knowledge, to verify". A kind resting only on "to verify" is drawn in its safest
   attested form (the spinning wheel's alternative, a distaff and spindle, is Q23).
2. **Prompts (stage 2):** the era named in the description ("medieval, England c. 1300"), the
   period's materials (oak, iron, wool, horn, clay; no glass but where the note allows), and its
   anachronisms in the negative.
3. **Triage (stage 7), the period check:** every drawing is read against its `period_note`: no
   form later than the date (carvings, plate, glass panes, printed text, modern hardware), the
   right material and colour (woad and madder: browns, greens, blues, reds; no purple velvet at
   the Castle), the gentle-history rules (L29). A doubt is a question to the owner, with the
   note's evidence beside each option (as History_questions.md does), not a redraw.

The first History run is the Castle pilot: docs/drafts/History.md, "Art run".
