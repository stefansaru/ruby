# PixelLab full run: prompts and plan

**Every run now follows [docs/ArtPipeline.md](../../docs/ArtPipeline.md)** (since 2026-12-13): eleven
stages with a gate each, and the lessons L1 to L33 that every prompt carries. The automatic
checker of stage 5 is `check_art.py` (below); the History run's prompts are in
`prompts_history.json` (the Castle pilot, nothing generated yet).

Written by the agent on 2026-12-12 for the owner's "go ahead with the full run" (TODO.md),
to the draft spec [docs/ArtSpecPixelLab.md](../../docs/ArtSpecPixelLab.md): front-on 3/4
top-down orthographic, 64 art pixels a square, see-through glass, variants kept. **Nothing
here has been generated yet.**

## The files

- `prompts.json`: one entry per drawing. That covers every object kind in the three modes'
  packs (lib/data `settings.dart`, `cats.dart`, `christmas.dart`, the Vintage copies of
  `vintage.dart`; `more_settings.dart` is left out because none of its places is in a pack),
  plus the heads, looks, finds, tops, board life, floors and walls. Each entry holds the id (the
  file stem, plus `_lying`/`_standing` or a corner turn), the places, areas and floors that use
  it, its shape, orientation, canvas, `tall`, the variants wanted, the description, the
  misreadings to avoid, the owner's rulings (`notes`), today's files (`existing`) and the names
  a chosen variant takes in today's scheme (`target_files`). `make` is `generate`, or
  `mirror` (flipped from `mirror_of`, at no cost), or `keystone` (approved keystones already
  exist: the bank teller counter and the car, lying).
- `prompts_history.json`: the History mode's Castle pilot (England c. 1300), same fields plus
  `mark` (N/S/R), `era_date`, `period_note`, `emits_light`, `frames` and `tool`
  (docs/drafts/History.md, "Art run").
- `check_art.py`: the checker (docs/ArtPipeline.md stage 5): canvas, standing width,
  orientation, alpha and leftover background, halo, specks, holes, ground under an object,
  brightness, palette; text and `--json`; exit 1 on a hard failure.
  `py -3 tool/pixellab/check_art.py sprites/pixellab/raw --only-flagged`. Tests:
  `py -3 -m pytest tool/pixellab/test_check_art.py`.
- `plan.json`: the calls, grouped by place, tool and canvas. Each call lists its tool, its
  exact arguments (the prefix as `description` and one `item_descriptions` entry per slot)
  and the drawings it makes (`<id>_v<n>`). `summary` gives the costs.

The prompts were built from the data by `output/pixellab/build.py` (not tracked). From now on
`prompts.json` is the source: edit an entry there and rebuild the plan, or edit the plan's
call directly.

## The recipe (the front sheet and the keystones the owner approved)

`create_1_direction_object`, `max_colors` 20, `view` top-down, no `style_images` (they would
set the size), with the prefix:

> cozy game pixel art object for a top-down board game, front-on 3/4 top-down orthographic
> view: seen from the front and above, the front face parallel to the bottom edge of the
> picture and the top face visible above it, no perspective, not isometric, not turned, bold
> dark outline around every part, flat colours with one shade step, single object centred,
> no text

`plan.json` (`common.prefixes`) adds one wording per canvas. Heads, cat heads, the Christmas
cast, looks, finds and tops each have their own prefix; the heads use the keystones' prefix.

Cost, from `search_help(tool="create_1_direction_object")`: you pay for the whole candidate
sheet, so every call costs 10 generations. Size 64 gives 16 candidates, 128 gives 4, 192 gives
1, 48 gives 16 and 32 gives 64. Floors use `create_tiles_pro` (64 px, top-down, segmentation,
16 tiles) at 15 a call. No PixelLab tool promises a tile that repeats seamlessly, so every
floor is tiled 3 x 3 and its seams are fixed by hand (`pixelart_workbench`, free) or with
`inpaint_image`. The fallback is `create_topdown_tileset` (pro, 64 px) at 25 a set. Walls could
also be tried with `create_building_kit` (square_topdown, materials layout, 10 generations a
material) before the plan's 1-direction pieces.

## Running a batch

1. Check `get_balance`.
2. Make the call exactly as the plan's `args`, e.g.
   `create_1_direction_object(description=<prefix>, size=64, max_colors=20, view="top-down",
   item_descriptions=[...])`. It returns an object id. Up to 20 jobs can run at once (Tier 3).
3. `wait_for_jobs(min_finished=...)`, then `get_object(object_id)`. A call with several
   candidates ends in **review** status, and its candidates are listed by index in slot order.
4. Download every candidate's frame URL with curl, e.g.
   `curl -s -o sprites/pixellab/<mode>/<place>/<id>_v<n>.png "<url>"`, named after the call's
   `items` in order. Use the entry's first mode and its `owner` place. Heads, looks, finds,
   tops, floors and walls go under `sprites/pixellab/<mode>/_shared/`.
5. Keep them on PixelLab with `select_object_frames(object_id, indices=[all])`, not
   `dismiss_review`.
6. Make the `mirror` entries by flipping their source left to right.
7. Write a progress note in `output/progress/` after each batch (calls done, generations
   spent).

**Nothing goes into `assets/` before the owner's OK on the review page**
(`output/review/art_redraw/`, docs/ArtSpecPixelLab.md 9). The tracked drafts stay in
`sprites/pixellab/`.

## Open points (for the owner)

- One-square tall kinds (trees, lamps, wardrobes) are drawn in the 64 canvas, as on the front
  sheet. If they must rise up to a square, those calls can move to the 128 canvas ("64 wide,
  up to 128 tall"), which gives 4 to a call.
- The glass keystones (bread and sweet jars behind glass) are not yet tied to a kind: the
  pastry case or the shop counter (the cash desk).
- Corner turns nw and sw are mirrors of ne and se, so their light falls from the upper right.
- The station's rails (`floor_rails`) are drawn by code today, so this entry is optional.
- The blink frames of the heads and the frames of board life and of the animated objects
  (candle, fountain, waterfall) come after the stills: `edit_image` and `animate_object`.
- The wall materials per place are the agent's reading of the places: plaster, brick,
  planks, log, stone, ship steel, Vintage panelling, greenhouse glass, cave rock.

## Prompt rules (from the owner's reviews, 2026-12-12; docs/ArtSpecPixelLab.md 8b)

Add to every object description, and check every result against:

1. Only the kind named: no stool, crate, cat (or anything cat-themed), luggage, window, lamp,
   candle, plant or rug inside or on it. Negative: "stool, crate, cat, luggage, window, lamp,
   candle".
2. No flame or bulb unless the kind is a light.
3. At most one telling part on a surface; the 17 surface kinds also get blank-top variants.
4. Lying: along a row, front face parallel to the bottom edge. Standing: still lying on the floor,
   running from the top of the picture to the bottom. Square edges; never at an angle, trapezoid
   or upright like a tower.
5. No holes: after the download, fill enclosed transparent areas that are not glass, nets, rails
   or gaps (PixelLab's background removal cuts them).
6. No floor, grass, water or shadow drawn under the object.
7. State counts and shapes ("exactly two oars"; "one straight piece").
8. State the form and the facing ("a lantern on a lamp post"; "the screen faces the person behind
   the desk").
9. Looks alone on the head chart, never on a neck or head.
10. Moving kinds get frames; the object still, only the moving part changes.
11. No door drawn ajar: an open door is a gap.

The newer rules (standing objects one column wide, L-shaped objects whole, tall drawings over
row 1, props on staff counters seen from behind, perch points, floating objects, floors, banners,
looks, the raft, History's periods) are lessons L9 to L33 of docs/ArtPipeline.md.
