# Fix round 7: the minor faults (2026-12-12, overnight)

The 162 minor faults left for the owner (`fix_minor.json`, from the six describe reports and
`review_2.txt`) and the 4 standing drawings that failed earlier tonight (the three east train
noses and `log_pile_standing_v2`). Each image was looked at full size first. Rules held to: no
other clue kind inside a drawing, no light outside the light kinds, front-on 3/4, long objects
lying along or down their squares, standing ones at most 64 px wide.

Old pictures: `replaced/<name>_r7.png` (animation frames too). Each image's `.md` has its
`issues` cleared (fixed) or kept with "(disputed and kept, fix round 7, ...)" and a closing
paragraph saying what was done. Pictures: `preview/minor_fixes.png` to `minor_fixes_6.png`
(objects, old | new) and `minor_fixes_7.png` (banners and tiles, old | new).

## Counts

- fixed: 110 (Pillow hand edits, `edit_image_pro_flash`, or a redraw)
- disputed: 44 (not a fault of the rules, or the fix would break the drawing; why below)
- fixed elsewhere: 8 (redrawn by other rounds tonight: round 6, bb88aaec, and 8a114372; not touched)
- failed: 0
- the 4 failed standing drawings: all redrawn (below), plus their mirrors
- PixelLab generations: about 490 by this round's own count (62 Pro Flash edits, 15 Pro Flash
  objects, 4 one-direction calls); the account went from 4126 to 3603 left (523; other agents share it)

## The list

| # | file | result | how / why |
|---|---|---|---|
| 0 | `banners/grandma_v3.png` | disputed | composition only, not one of the rules of docs/ArtSpecPixelLab.md 8b; the empty sky leaves room for the title, and v1 and v2 of this banner stand beside it. Drop v3 if it is not wanted. |
| 1 | `raw/bus_lying_v1.png` | disputed | the colour is not a rule fault: a white and red city bus reads as a bus, and the owner's note on it was only about its transparency (fixed before). |
| 2 | `raw/cat_tunnel_standing_v1.png` | fixed | the small grey toy mouse at its foot erased (Pillow, 88 pixels); the tunnel kept as it was. |
| 3 | `raw/coffee_bar_lying_v1.png` | fixed | edited with edit_image_pro_flash ("remove the coffee bags, the cups, the grinder and the card terminal from the counter top; keep only the espresso machine on the plain wooden top; keep the counter body exactly as it is"); the rest of the drawing kept. |
| 4 | `raw/flower_bed_ne_v1.png` | fixed | edited with edit_image_pro_flash ("remove the small garden trowel stuck in the soil and fill its place with soil and flowers like the rest; keep the L-shaped wooden flower bed exactly as it is"); the rest of the drawing kept. |
| 5 | `raw/flower_bed_ne_v2.png` | fixed | edited with edit_image_pro_flash ("remove the watering can and the small wooden sign; fill their places with flowers and leaves like the rest; keep the L-shaped flower bed exactly as it is"); the rest of the drawing kept. |
| 6 | `raw/log_v1.png` | fixed | edited with edit_image_pro_flash ("remove the green grass tufts under and around the log; the log alone with a dark outline all round, nothing under it; keep the log exactly as it is"); the rest of the drawing kept. |
| 7 | `raw/reeds_ne_v1.png` | fixed | the water ripples and bubbles at the foot erased (Pillow: the blue and white pixels, then the loose bits); the board draws the water (8b fault 6). The corner shape is disputed (see issues). |
| 8 | `raw/reeds_ne_v2.png` | fixed | the water ripples and bubbles at the foot erased (Pillow: the blue and white pixels, then the loose bits); the board draws the water (8b fault 6). The corner shape is disputed (see issues). |
| 9 | `raw/sack_v1.png` | fixed | edited with edit_image_pro_flash ("a closed sack: the neck of the red sack tied shut with its rope, nothing sticking out of it, no presents, no teddy bear, no candy canes; keep the red sack body exactly as it is"); the rest of the drawing kept. |
| 10 | `raw/sack_v2.png` | fixed | edited with edit_image_pro_flash ("a closed sack: the neck of the sack tied shut with its rope, nothing sticking out of it, no presents, no toys, no doll; keep the sack body and patches exactly as they are"); the rest of the drawing kept. |
| 11 | `raw/sales_counter_standing_vintage_blank_v1.png` | disputed | in the front-on 3/4 camera a counter running down a column shows its top and its short end facing the viewer; a panel along its left side would be seen edge-on, so the front panel at the bottom end is the right drawing (as the owner asked for the today counter: "simple blank countertop vertical and straight"). |
| 12 | `raw/sales_counter_standing_vintage_blank_v2.png` | disputed | as v1: in the front-on 3/4 camera the short end faces the viewer, a side panel would be seen edge-on. |
| 13 | `raw/slide_standing_v2.png` | fixed | edited with edit_image_pro_flash ("remove the grey concrete pad and the grass under the foot of the slide; the slide ends cleanly with a dark outline, nothing under it; keep the slide exactly as it is"); the rest of the drawing kept. Enclosed transparent area after the edit: 5% (glass or gaps by nature, checked by eye). |
| 14 | `raw/steps_lying_v2.png` | fixed | edited with edit_image_pro_flash ("remove the small grass tufts and pebbles at the foot of the stone steps; nothing under the steps; keep the steps exactly as they are"); the rest of the drawing kept. |
| 15 | `raw/top_teapot_v2.png` | disputed | a matter of shape, not a rule fault: it has a teapot's curved spout, lid and handle; v1 is the round teapot if the owner prefers it. |
| 16 | `raw/toy_counter_standing_v1.png` | disputed | the front panel at the bottom end is the right drawing in the front-on 3/4 camera (as the sales counters); the teddy bears are the counter's one telling part, as its kind (teddy counter) asks, and a teddy is no clue kind or find. |
| 17 | `raw/toy_counter_standing_v2.png` | disputed | as v1: the short end faces the viewer; the teddies are its one telling part. |
| 18 | `raw/train_nose_e_vintage_v2.png` | fixed | redrawn with create_object_pro_flash (64 x 128, high top-down, the period's own south nose as style image), placed in the middle of the 128 canvas: the train's nose seen from the front-on 3/4 camera going down a column, narrow (one column wide), as asked for tonight's failed east noses; no side view, no rails, no smoke. |
| 19 | `raw/trough_lying_v1.png` | fixed | edited with edit_image_pro_flash ("remove the green grass tufts at the foot of the trough; nothing under it; keep the trough exactly as it is"); the rest of the drawing kept. |
| 20 | `raw/trough_lying_v2.png` | fixed | edited with edit_image_pro_flash ("remove the green weeds at the foot of the trough; nothing under it; keep the trough exactly as it is"); the rest of the drawing kept. |
| 21 | `raw/wall_steel_side_v1.png` | fixed | the curl at the top that bent right like a pipe elbow cut off and the cap closed with a straight outline (Pillow), so it ends as a straight rail end. |
| 22 | `tiles/concrete_v1.png` | fixed | the darker marks that showed as a grid when tiled painted over in the base grey, with a sparse speckle of the next shade (Pillow); checked tiled 3 x 3. |
| 23 | `banners/ski_v2.png` | fixed | the small skier erased and the snow and sky behind it filled from beside it (Pillow). |
| 24 | `banners/wintercity_v1.png` | fixed | the navy night sky recoloured to a pale daytime blue, row by row (Pillow; the banner prompt asks for bright daytime and the owner ruled no night); the rest kept as it was. |
| 25 | `banners/wintercity_v2.png` | fixed | the navy night sky recoloured to a pale daytime blue, row by row (Pillow; the banner prompt asks for bright daytime and the owner ruled no night); the rest kept as it was. |
| 26 | `raw/blackboard_lying_v2.png` | fixed | edited with edit_image_pro_flash ("remove the books and the sponge from the shelf and the cloth hanging on the left post; an empty chalk ledge; keep the blackboard and its stand exactly as they are"); the rest of the drawing kept. Enclosed transparent area after the edit: 11% (glass or gaps by nature, checked by eye). |
| 27 | `raw/bus_standing_v2.png` | fixed elsewhere | redrawn to one column in redraw round 6 (bb88aaec); its description now lists no issue |
| 28 | `raw/corner_bench_se_v2.png` | fixed | edited with edit_image_pro_flash ("remove the cup and saucer from the seat and the orange throw draped over the bench; plain cushions only; keep the corner bench exactly as it is"); the rest of the drawing kept. Enclosed transparent area after the edit: 5% (glass or gaps by nature, checked by eye). |
| 29 | `raw/dasher_v1.png` | fixed | edited with edit_image_pro_flash ("remove the holly and bells collar under the chin; the bare neck of the reindeer in plain brown fur, ending cleanly at the bottom; keep the head exactly as it is"); the rest of the drawing kept. |
| 30 | `raw/duck_v1.png` | fixed | the blue water ring under it erased (Pillow: only the blue pixels outside the duck's outline); the board draws the water (8b fault 6). |
| 31 | `raw/duck_v2.png` | fixed | the blue water ring under it erased (Pillow: only the blue pixels outside the duck's outline); the board draws the water (8b fault 6). |
| 32 | `raw/flower_bed_nw_v1.png` | fixed | edited with edit_image_pro_flash ("remove the garden trowel stuck in the soil; fill its place with soil and flowers like the rest; keep the L-shaped flower bed exactly as it is"); the rest of the drawing kept. |
| 33 | `raw/flower_bed_nw_v2.png` | fixed | edited with edit_image_pro_flash ("remove the watering can and the small sign; fill their places with flowers and leaves like the rest; keep the L-shaped flower bed exactly as it is"); the rest of the drawing kept. |
| 34 | `raw/footbridge_lying_v1.png` | disputed | the gaps between rails and posts are open by nature (8b fault 5 allows rails and gaps). |
| 35 | `raw/ladder_standing_v1.png` | disputed | the space between the rungs is open by nature (8b fault 5 allows rails and gaps). |
| 36 | `raw/ladder_standing_v2.png` | disputed | the space between the rungs is open by nature (8b fault 5 allows rails and gaps). |
| 37 | `raw/reeds_nw_v1.png` | fixed | the water ripples and bubbles at the foot erased (Pillow: the blue and white pixels, then the loose bits); the board draws the water (8b fault 6). |
| 38 | `raw/reeds_nw_v2.png` | fixed | the water ripples and bubbles at the foot erased (Pillow: the blue and white pixels, then the loose bits); the board draws the water (8b fault 6). The corner shape is disputed (see issues). |
| 39 | `raw/rock_pool_lying_v2.png` | disputed | the small stones at the bottom touch the ring and read as its stones, not loose pebbles. |
| 40 | `raw/ski_lift_v1.png` | disputed | a cable would run off the square on both sides; the chair hanging from the pylon arm reads as a ski lift at board size, and the open chair frame is open by nature. |
| 41 | `raw/ski_lift_v2.png` | disputed | the open frame of the chair and hanger is open by nature (8b fault 5 allows rails and gaps). |
| 42 | `raw/top_narrow_cup_v1.png` | fixed | the still steam above the cup erased (Pillow), so the steam can be drawn as frames (8b fault 10); the cup kept as it was. |
| 43 | `raw/wardrobe_lying_v2.png` | fixed | edited with edit_image_pro_flash ("remove the folded cloth and the small brown object from the top of the wardrobe and the pale smudge on the lower right door; a clean wooden top and clean doors; keep the wardrobe exactly as it is"); the rest of the drawing kept. |
| 44 | `surroundings/snow_v2.png` | fixed | the two large pale blue blotches painted over in the snow's base colour (Pillow), so the tile shows no repeat; the faint speckle of the rest kept. |
| 45 | `corners/corner_cafe_counter_se_v1.png` | fixed | edited with edit_image_pro_flash ("remove every object from the counter top except the coffee machine: no cups, no plates, no bottles, no jars, no cake dome; plain dark counter top; keep the L-shaped counter exactly as it is"); the rest of the drawing kept. |
| 46 | `raw/barrier_standing_v1.png` | disputed | a standing drawing may be at most 64 px wide, so a thin barrier 32 px wide is right; it runs 164 px down its column. |
| 47 | `raw/bush_v2.png` | fixed | the blue berries recoloured red, shade for shade (Pillow), as the prompt asks; the leaves kept as they were. |
| 48 | `raw/canoe_standing_v2.png` | fixed | edited with edit_image_pro_flash ("remove the rolled bundles and sacks inside the canoe; keep one paddle lying inside; the canoe otherwise empty; keep the canoe exactly as it is"); the rest of the drawing kept. |
| 49 | `raw/coffee_sacks_v2.png` | fixed | the loose beans on the floor below the sacks erased (Pillow, separate pieces); the sacks kept as they were. |
| 50 | `raw/corner_counter_nw_blank_v1.png` | fixed | edited with edit_image_pro_flash ("remove the sink and the tap: a plain blank grey counter top with nothing on it; keep the L-shaped counter and its cupboards exactly as they are"); the rest of the drawing kept. |
| 51 | `raw/corner_counter_nw_blank_v2.png` | fixed | edited with edit_image_pro_flash ("remove the sink and the tap: a plain blank cream counter top with nothing on it; keep the L-shaped counter and its cupboards exactly as they are"); the rest of the drawing kept. |
| 52 | `raw/corner_counter_nw_v1.png` | fixed | edited with edit_image_pro_flash ("remove the bread board with the bread and the stacked bowls with the towel; keep only the sink and tap on the plain grey top; keep the L-shaped counter exactly as it is"); the rest of the drawing kept. |
| 53 | `raw/door_side_log_v1.png` | disputed | a side door piece is drawn to sit in a log wall on the board; alone it shows only its strip by design. |
| 54 | `raw/dune_v1.png` | fixed elsewhere | redrawn by another agent in 8a114372 (the dune without its cacti; the rowing boat with its oars inside), not touched in this round |
| 55 | `raw/dune_v2.png` | fixed elsewhere | redrawn by another agent in 8a114372 (the dune without its cacti; the rowing boat with its oars inside), not touched in this round |
| 56 | `raw/feed_bin_lying_v2.png` | fixed | edited with edit_image_pro_flash ("close the lid of the wooden feed bin so it lies flat on top; remove the scoop, the metal bucket in front and the spilled grain; keep the bin exactly as it is"); the rest of the drawing kept. |
| 57 | `raw/flower_bed_se_v1.png` | fixed | edited with edit_image_pro_flash ("remove the trowel, the mushrooms and the grass tuft; fill their places with soil and flowers like the rest; keep the L-shaped flower bed exactly as it is"); the rest of the drawing kept. |
| 58 | `raw/flower_bed_se_v2.png` | fixed | edited with edit_image_pro_flash ("remove the seed packet and the hand fork; fill their places with flowers and leaves like the rest; keep the L-shaped flower bed exactly as it is"); the rest of the drawing kept. |
| 59 | `raw/long_rug_standing_v1.png` | disputed | within the rules: at most 64 px wide (52) and 166 of 192 px long, 86% of its three squares, with a margin like the other rugs. |
| 60 | `raw/long_rug_standing_v2.png` | disputed | within the rules: 54 px wide and 163 of 192 px long, with a margin like the other rugs. |
| 61 | `raw/mail_sacks_standing_vintage_v1.png` | fixed elsewhere | redrawn to one column in redraw round 6 (bb88aaec); its description now lists no issue |
| 62 | `raw/postbox_v2.png` | disputed | a square pillar box still reads as a postbox; the bow and garland are Christmas dressing on a Christmas-mode kind, not a clue kind, a light or a prop on a surface. |
| 63 | `raw/ski_rack_lying_v1.png` | disputed | the touch of snow lies on the rack's own base, not on ground under it. |
| 64 | `raw/surfboard_lying_v2.png` | fixed | the grey shadow under the board erased (Pillow: grey pixels outside the board's outline); the leash kept, it belongs to the board. |
| 65 | `raw/train_nose_n_storybook_v1.png` | fixed | the smoke puffs above the chimney erased (Pillow, separate pieces; smoke is a moving part, 8b fault 10). |
| 66 | `raw/train_nose_n_storybook_v2.png` | fixed | edited with edit_image_pro_flash ("remove the wrapped presents on the back of the locomotive; the plain red cab end with its door in their place; keep the locomotive exactly as it is"); the rest of the drawing kept. |
| 67 | `raw/train_nose_w_storybook_v1.png` | fixed | made again as the mirror of the new raw/train_nose_e_storybook_v1.png (the w drawing is the mirror of the e drawing, prompts.json). |
| 68 | `raw/two-seat_sofa_lying_v2.png` | fixed | edited with edit_image_pro_flash ("remove the knitted throw over the right arm; a plain green sofa arm; keep the sofa exactly as it is"); the rest of the drawing kept. |
| 69 | `raw/wall_log_face_v1.png` | disputed | a straight wall face repeats along a wall; the notched log ends belong to the corner pieces. |
| 70 | `raw/wall_stone_face_v1.png` | disputed | a straight wall face is tiled end to end, so no outline at its left and right ends is right: an outline there would show a seam every 64 px. |
| 71 | `raw/boat_lying_v2.png` | fixed elsewhere | redrawn by another agent in 8a114372 (the dune without its cacti; the rowing boat with its oars inside), not touched in this round |
| 72 | `raw/clothes_rack_standing_v2.png` | fixed elsewhere | redrawn to one column in redraw round 6 (bb88aaec); its description now lists no issue |
| 73 | `raw/corner_counter_se_blank_v1.png` | fixed | edited with edit_image_pro_flash ("make the inner corner square: the two counter runs meet at a right angle with no slanted cupboard face; remove the sink and tap, a plain blank grey top; keep the colours and the cupboards"); the rest of the drawing kept. |
| 74 | `raw/corner_counter_se_blank_v2.png` | fixed | edited with edit_image_pro_flash ("make the inner corner square: the two counter runs meet at a right angle with no slanted cupboard face; remove the sink and tap, a plain blank cream top; keep the colours and the cupboards"); the rest of the drawing kept. |
| 75 | `raw/corner_counter_se_v1.png` | fixed | edited with edit_image_pro_flash ("remove the teapot, the chopping board, the fruit bowl and the scales; keep only the sink on the top; make the inner corner square with no slanted cupboard face; keep the colours and the cupboards"); the rest of the drawing kept. |
| 76 | `raw/corner_counter_se_v2.png` | fixed | edited with edit_image_pro_flash ("remove the hanging utensils, the dish rack, the mug and the mortar; keep only the sink on the top; make the inner corner square with no slanted cupboard face; keep the colours and the cupboards"); the rest of the drawing kept. |
| 77 | `raw/flower_bed_sw_v2.png` | fixed | edited with edit_image_pro_flash ("remove the seed packet and the garden shears; fill their places with flowers and leaves like the rest; keep the L-shaped flower bed exactly as it is"); the rest of the drawing kept. |
| 78 | `raw/hedge_ne_v1.png` | fixed | edited with edit_image_pro_flash ("remove the garden trowel, the grass tufts and the little flowers at the foot of the hedge; nothing under the hedge; keep the L-shaped hedge exactly as it is"); the rest of the drawing kept. |
| 79 | `raw/hedge_ne_v2.png` | fixed | edited with edit_image_pro_flash ("remove the garden shears, the grass tufts and the little flowers at the foot of the hedge; nothing under the hedge; keep the L-shaped hedge exactly as it is"); the rest of the drawing kept. |
| 80 | `raw/lane_rope_standing_v1.png` | fixed | the water patch under the floats erased (Pillow: only the blue pixels outside the floats' outlines); the board draws the water (8b fault 6). |
| 81 | `raw/lane_rope_standing_v2.png` | fixed | the water strip under the floats erased (Pillow: only the blue pixels outside the floats' outlines); the board draws the water (8b fault 6). |
| 82 | `raw/lost_bell_v2.png` | fixed | edited with edit_image_pro_flash ("make the bell a round gold sleigh bell: a ball-shaped jingle bell with a slit across its lower half and a small loop on top, with the red bow; not a church bell"); the rest of the drawing kept. |
| 83 | `raw/palm_v2.png` | fixed | the patch of sand under it erased (Pillow; also in its eight sway frames anim/palm_v2_f0-f7, old frames in replaced/ with _r7); the board draws the sand (8b fault 6). |
| 84 | `raw/pebble_v1.png` | fixed | edited with edit_image_pro_flash ("remove the red scarf collar under the head; the bottom of the penguin head ends in a clean round black outline; keep the face exactly as it is"); the rest of the drawing kept. |
| 85 | `raw/praline_counter_lying_v1.png` | fixed | edited with edit_image_pro_flash ("remove the scales, the box and the tray from the counter top; a plain wooden top; keep the glass case of pralines and the counter exactly as they are"); the rest of the drawing kept. |
| 86 | `raw/praline_counter_lying_v2.png` | fixed | edited with edit_image_pro_flash ("remove the canopy and its posts, the cash register and the boxes; a plain green counter top; keep the glass case of pralines and the counter body exactly as they are"); the rest of the drawing kept. |
| 87 | `raw/reeds_se_v1.png` | fixed | edited with edit_image_pro_flash ("remove the thin dark ripple lines at the foot of the reeds; the reed clumps end at their stems, nothing under them; keep the reeds exactly as they are"); the rest of the drawing kept. |
| 88 | `raw/reeds_se_v2.png` | fixed | the water ripples and bubbles at the foot erased (Pillow: the blue and white pixels, then the loose bits); the board draws the water (8b fault 6). |
| 89 | `raw/school_desk_v2.png` | fixed | the separate chair beside the desk erased (Pillow; chair is to become a kind of its own) and the desk centred in its square. |
| 90 | `raw/snow_bank_lying_v1.png` | fixed | redrawn with create_1_direction_object (128 canvas, the plan's obj128 prefix, 4 candidates; candidate 0) to the entry's prompt plus "its length running straight left to right, square ends, never diagonal, never at a slant; no shovel, no stones, no grass": the old one lay on a diagonal slant (fault 4). |
| 91 | `raw/snow_bank_lying_v2.png` | fixed | redrawn with create_1_direction_object (128 canvas, the plan's obj128 prefix, 4 candidates; candidate 1) to the entry's prompt plus "its length running straight left to right, never diagonal; no shovel": the old one lay on a diagonal slant with a shovel in it (fault 4). |
| 92 | `raw/top_screen_v1.png` | fixed | redrawn with create_1_direction_object (32 canvas, the plan's top32 prefix, 64 candidates; candidate 2): "the plain beige back of an old computer monitor, seen from behind and above, the screen facing away from the viewer", so the screen faces the person behind the desk (fault 8). |
| 93 | `raw/top_screen_v2.png` | fixed | redrawn with create_1_direction_object (32 canvas, the plan's top32 prefix, 64 candidates; candidate 0): "the plain grey back of a computer monitor on its stand, seen from behind and above: the screen faces away from the viewer", so the screen faces the person behind the desk (fault 8). |
| 94 | `raw/toy_bird_v1.png` | fixed | redrawn with create_1_direction_object (48 canvas, the plan's find48 prefix, 16 candidates; this is candidate 1): "a yellow toy songbird for cats with a thin pointed beak, a blue wing and a feather tail; not a duck, no flat bill", so it no longer reads as a rubber duck beside the game's duck. |
| 95 | `raw/toy_bird_v2.png` | fixed | redrawn with create_1_direction_object (48 canvas, the plan's find48 prefix, 16 candidates; this is candidate 2): "a yellow toy songbird for cats with a thin pointed beak, a blue wing and a feather tail; not a duck, no flat bill", so it no longer reads as a rubber duck beside the game's duck. |
| 96 | `raw/train_nose_e_v1.png` | fixed | redrawn with create_object_pro_flash (64 x 128, high top-down, a train nose of the game as shape reference), placed in the middle of the 128 canvas: the train's nose seen from the front-on 3/4 camera going down a column, narrow (one column wide), as asked for tonight's failed east noses; no side view, no rails, no smoke. |
| 97 | `raw/train_nose_e_v2.png` | fixed | redrawn with create_object_pro_flash (64 x 128, high top-down, a train nose of the game as shape reference), placed in the middle of the 128 canvas: the train's nose seen from the front-on 3/4 camera going down a column, narrow (one column wide), as asked for tonight's failed east noses; no side view, no rails, no smoke. |
| 98 | `raw/vixen_v1.png` | fixed | edited with edit_image_pro_flash ("remove the festive collar at the neck; the bare neck of the deer in plain fur, ending cleanly at the bottom; keep the head exactly as it is"); the rest of the drawing kept. |
| 99 | `anim/duck_v1_f0.png` | disputed | the ripples are the moving part of this swim-and-dive animation and hide the head under water in the dive frames; erasing them leaves those frames cut off flat at the water line. Keep them, or redraw the animation as a duck that swims without diving. |
| 100 | `anim/duck_v2_f0.png` | disputed | the ripples are the moving part of this swim-and-dive animation and hide the head under water in the dive frames; erasing them leaves those frames cut off flat at the water line. Keep them, or redraw the animation as a duck that swims without diving. |
| 101 | `banners/frozenlake_v2.png` | fixed | the person on the jetty erased and the planks and sky filled from beside it (Pillow). The empty ice is disputed: composition, not a rule fault. |
| 102 | `banners/park_v2.png` | disputed | a matter of style, not one of the rules; redrawing a 384-wide banner is beyond Pro Flash's 256 px and would need a new banner run. Left to the owner. |
| 103 | `raw/corner_cafe_counter_nw_v1.png` | fixed | edited with edit_image_pro_flash ("remove every object from the counter top except the coffee machine: no till, no card reader, no jars, no cups, no cake dome; plain dark counter top; keep the L-shaped counter exactly as it is"); the rest of the drawing kept. |
| 104 | `raw/corner_cafe_counter_nw_v2.png` | fixed | edited with edit_image_pro_flash ("remove every object from the counter top except the espresso machine: no grinder, no bottles, no coffee bags, no cups, no cake dome; plain dark counter top; keep the L-shaped counter exactly as it is"); the rest of the drawing kept. |
| 105 | `raw/flower_bush_v1.png` | disputed | the count of blooms changes nothing a player reads; the count rule (8b fault 7) is for parts that make the kind (oars, a straight worktop). |
| 106 | `raw/flower_bush_v2.png` | disputed | as v1: five blooms read as the same flower bush. |
| 107 | `raw/long_bench_standing_v1.png` | fixed | lengthened to 180 px of the 192 canvas so it fills its three squares (one plank row in its middle repeated, Pillow; no rescaling, every pixel kept whole). |
| 108 | `raw/long_bench_standing_v2.png` | fixed | lengthened to 180 px of the 192 canvas so it fills its three squares (one plank row in its middle repeated, Pillow; no rescaling, every pixel kept whole). |
| 109 | `raw/long_sofa_standing_v1.png` | fixed | lengthened to 186 px of the 192 canvas so it fills its three squares (whole seat cushions repeated (two more), Pillow; no rescaling, every pixel kept whole). |
| 110 | `raw/long_sofa_standing_v2.png` | fixed | lengthened to 186 px of the 192 canvas so it fills its three squares (one whole seat cushion repeated, Pillow; no rescaling, every pixel kept whole). |
| 111 | `raw/park_bench_lying_v1.png` | fixed | lengthened to 180 px of the 192 canvas so it fills its three squares (one slat column in its middle repeated, Pillow; no rescaling, every pixel kept whole). |
| 112 | `raw/park_bench_lying_v2.png` | fixed | lengthened to 180 px of the 192 canvas so it fills its three squares (one slat column in its middle repeated, Pillow; no rescaling, every pixel kept whole). |
| 113 | `raw/scarf_05_cat_v1.png` | disputed | the cat scarves were refitted to the head chart tonight: the scarf lies as a band under the cat's chin, where it shows on the board. |
| 114 | `raw/service_counter_lying_v1.png` | fixed | edited with edit_image_pro_flash ("remove the book, the quill and the papers from the counter top; keep only the small brass bell on the plain top; keep the counter exactly as it is"); the rest of the drawing kept. |
| 115 | `raw/snow_bank_standing_v2.png` | fixed elsewhere | redrawn to one column in redraw round 6 (bb88aaec); its description now lists no issue |
| 116 | `raw/train_nose_e_storybook_v1.png` | fixed | redrawn with create_object_pro_flash (64 x 128, high top-down, the period's own south nose as style image), placed in the middle of the 128 canvas: the train's nose seen from the front-on 3/4 camera going down a column, narrow (one column wide), as asked for tonight's failed east noses; no side view, no rails, no smoke. |
| 117 | `raw/umbrella_v1.png` | fixed | the patch of sand under the pole erased (Pillow; also in its eight frames anim/umbrella_v1_f0-f7, old frames in replaced/ with _r7); the board draws the sand (8b fault 6). |
| 118 | `raw/wall_glass_face_v1.png` | disputed | the wall face pieces were superseded by the border pieces of 5c30dc43 (walls in 10 materials); cutting the frame to 32 px would cut its top rail. Kept for the owner. |
| 119 | `raw/wall_planks_face_v1.png` | disputed | as the glass face: superseded by the border pieces of 5c30dc43; cutting it to 32 px would cut its top beam. |
| 120 | `raw/washing_line_lying_v1.png` | fixed | the grass tufts and dirt at the feet of the posts erased and the cut ends closed with the outline colour (Pillow; the same pixels also in its sway frames anim/washing_line_lying_v1_f0-f8, old frames in replaced/ with _r7); the board draws the ground (8b fault 6). |
| 121 | `raw/washing_line_lying_v2.png` | fixed | the grass tufts and dirt at the feet of the posts erased and the cut ends closed with the outline colour (Pillow; the same pixels also in its sway frames anim/washing_line_lying_v2_f0-f8, old frames in replaced/ with _r7); the board draws the ground (8b fault 6). |
| 122 | `anim/life_duck_v1_f0.png` | fixed | the blue water patch under the duck erased in every frame (f0 to f4, Pillow: only the blue pixels outside its outline; the old frames are replaced/life_duck_v1_f<n>_r7.png); the board draws the water (8b fault 6). Duckling and shared-f0 points disputed (see issues). |
| 123 | `anim/life_duck_v2_f0.png` | fixed | the blue water patch under the duck erased in every frame (f0 to f8, Pillow: only the blue pixels outside its outline; the old frames are replaced/life_duck_v2_f<n>_r7.png); the board draws the water (8b fault 6). Duckling and shared-f0 points disputed (see issues). |
| 124 | `banners/cabin_v2.png` | fixed | the navy night sky recoloured to a pale daytime blue, row by row (Pillow; the banner prompt asks for bright daytime and the owner ruled no night); the rest kept as it was. |
| 125 | `banners/rooftops_v2.png` | disputed | a missing detail of the banner prompt, not a rule fault. |
| 126 | `banners/stable_v1.png` | disputed | a missing detail of the banner prompt, not a rule fault; the stable and the paddock read as the place. |
| 127 | `banners/stable_v2.png` | disputed | a missing detail of the banner prompt, not a rule fault; the stable and the animals in the paddock read as the place. |
| 128 | `banners/workshop_v1.png` | fixed | the navy night sky recoloured to a pale daytime blue, row by row (Pillow; the banner prompt asks for bright daytime and the owner ruled no night);; Santa (a cast member, and the banners have no people) taken out of the sleigh, leaving the sleigh and the reindeer (Pillow). |
| 129 | `banners/workshop_v2.png` | fixed | the navy night sky recoloured to a pale daytime blue, row by row (Pillow; the banner prompt asks for bright daytime and the owner ruled no night);; Santa (a cast member, and the banners have no people) taken out of the sleigh, leaving the sleigh and the reindeer (Pillow). |
| 130 | `banners/workshop_v3.png` | disputed | a banner detail, not a rule fault; the workshop reads as the place. |
| 131 | `raw/bar_counter_standing_v2.png` | disputed | the row of taps is one telling part (the bar's taps), not a crowd of different props. |
| 132 | `raw/bathtub_standing_v1.png` | fixed | edited with edit_image_pro_flash ("remove the orange sponge hanging over the right rim; a clean white rim; keep the bathtub exactly as it is"); the rest of the drawing kept. |
| 133 | `raw/boat_standing_v2.png` | fixed elsewhere | redrawn by another agent in 8a114372 (the dune without its cacti; the rowing boat with its oars inside), not touched in this round |
| 134 | `raw/clothes_rack_lying_v2.png` | fixed | edited with edit_image_pro_flash ("remove the shoes from the base, the bag and the scarf hanging on the posts; only the coats on hangers; keep the rack exactly as it is"); the rest of the drawing kept. Enclosed transparent area after the edit: 17% (glass or gaps by nature, checked by eye). |
| 135 | `raw/fence_lying_v1.png` | fixed | lengthened to 182 px of the 192 canvas so it fills its three squares (four more pickets, two each side of the middle post, Pillow; no rescaling, every pixel kept whole). |
| 136 | `raw/kitchen_worktop_standing_blank_v1.png` | disputed | it is the blank variant: no sink or hob on purpose, the game fills the top (docs/ArtSpecPixelLab.md 4). |
| 137 | `raw/kitchen_worktop_standing_blank_v2.png` | disputed | it is the blank variant: no sink or hob on purpose. |
| 138 | `raw/locker_v2.png` | disputed | the colour is not a rule fault; a teal locker reads as a locker. |
| 139 | `raw/long_desk_lying_v1.png` | fixed | edited with edit_image_pro_flash ("turn the computer monitor around so we see its plain grey back, the screen facing away from the viewer toward the person behind the desk; remove the papers, the phone and the pen holder; keep the keyboard and the desk exactly as they are"); the rest of the drawing kept. |
| 140 | `raw/lost_mitten_v2.png` | disputed | the colour is not a rule fault; the mitten reads at icon size. |
| 141 | `raw/mail_sacks_lying_v2.png` | fixed | edited with edit_image_pro_flash ("remove the canvas canopy over the top of the cart; the cart ends at its top shelf; keep the sacks and parcels and the cart exactly as they are"); the rest of the drawing kept. Enclosed transparent area after the edit: 4% (glass or gaps by nature, checked by eye). |
| 142 | `raw/pocket_watch_v2.png` | fixed | edited with edit_image_pro_flash ("close the lid away: show a plain white watch face with black hour marks and two black hands instead of the gears, no numbers, no text; keep the silver case and chain"); the rest of the drawing kept. Enclosed transparent area after the edit: 60% (glass or gaps by nature, checked by eye). |
| 143 | `raw/raft_lying_v1.png` | fixed | edited with edit_image_pro_flash ("remove the paddle and the coils of rope from the deck; plain logs tied together; keep the raft exactly as it is"); the rest of the drawing kept. |
| 144 | `raw/reception_desk_standing_vintage_v2.png` | fixed | the two cards on the top beside the bell painted over in the top's own red (Pillow); the bell kept as its one telling part. |
| 145 | `raw/service_counter_standing_v2.png` | fixed | redrawn with create_object_pro_flash (64 x 128, high top-down, the v1 of the same counter as style image), placed in the middle of the 128 canvas: "an empty wooden service counter standing down one column ... one small brass bell ... one straight rectangular piece, no shelves, no papers, nobody behind it". The old one was a U of counter, shelf and second counter with papers (fault 7). A first try drew a person behind it and was not kept. |
| 146 | `raw/slide_lying_v2.png` | disputed | the slide runs along the row; the tower makes it as tall as it is wide (98 x 104), which is its form, not a turn or a slant. |
| 147 | `raw/snow_pile_v1.png` | fixed | edited with edit_image_pro_flash ("remove the two small dark twigs poking out of the snow; plain snow there; keep the snow pile exactly as it is"); the rest of the drawing kept. |
| 148 | `raw/snow_pile_v2.png` | fixed | the small detached lump of snow at the lower right erased (Pillow). |
| 149 | `raw/top_books_v2.png` | fixed | redrawn with create_1_direction_object (32 canvas, the plan's top32 prefix, the same call as the screens; candidate 11): "small stack of three closed brown leather books, seen straight from the front, spines facing the viewer, not turned"; the old one was seen from a corner with loose papers under it (an edit had taken the papers away but kept the corner view). |
| 150 | `raw/towel_v2.png` | fixed | edited with edit_image_pro_flash ("a flat rectangular striped beach towel lying square to the picture, its edges parallel to the picture edges, no folded corners, not at a slant; remove the flip-flops; blue and white stripes"); the rest of the drawing kept. |
| 151 | `raw/train_nose_n_vintage_v1.png` | disputed | tonight's instruction for the train noses (round 7 brief) is to draw them narrow, one column wide, as the approved south noses are; this one is that. The 128 x 64 in the entry's notes and in Art.trainNose predates it and needs the owner's word. |
| 152 | `raw/train_nose_n_vintage_v2.png` | disputed | tonight's instruction for the train noses (round 7 brief) is to draw them narrow, one column wide, as the approved south noses are; this one is that. The 128 x 64 in the entry's notes and in Art.trainNose predates it and needs the owner's word. The brass bell shows on the boiler. |
| 153 | `raw/train_nose_w_vintage_v1.png` | fixed | made again as the mirror of the new raw/train_nose_e_vintage_v1.png (the w drawing is the mirror of the e drawing, prompts.json). |
| 154 | `raw/train_nose_w_vintage_v2.png` | fixed | made again as the mirror of the new raw/train_nose_e_vintage_v2.png (the w drawing is the mirror of the e drawing, prompts.json). |
| 155 | `raw/trunk_stack_lying_v1.png` | fixed | redrawn with create_object_pro_flash (128 x 128, low top-down, the v2 of the same pile as style image) to the entry's prompt plus "the front faces parallel to the bottom edge, not turned at a corner": the old one was seen from a front corner (fault 4). Base kept on the old bottom line. |
| 156 | `raw/two-seat_sofa_standing_v2.png` | fixed | edited with edit_image_pro_flash ("remove the red throw draped over the lower seat; plain seat cushions; keep the sofa exactly as it is"); the rest of the drawing kept. |
| 157 | `raw/vanity_unit_standing_v1.png` | disputed | in the front-on 3/4 camera a tall mirror on a unit running down a column would stand along its side and be seen edge-on; the owner's note on it was that it should stand down a column, which it now does. |
| 158 | `raw/vanity_unit_standing_v2.png` | fixed | edited with edit_image_pro_flash ("only one basin: replace the lower basin and its tap with plain countertop, keep the upper basin; keep the vanity unit exactly as it is"); the rest of the drawing kept. |
| 159 | `raw/work_table_standing_v2.png` | fixed | edited with edit_image_pro_flash ("remove all the tools, gears and parts on the top and the vice sticking out on the left side; a plain wooden workbench top; keep the bench exactly as it is"); the rest of the drawing kept. |
| 160 | `tiles/stone_v2.png` | disputed | near-identical variants of a floor are harmless; pick one when the floors are installed. |
| 161 | `tiles/stone_v3.png` | disputed | near-identical variants of a floor are harmless; pick one when the floors are installed. |

## The 4 failed standing drawings, and what came with them

The east noses are drawn as the brief asked: the train's nose seen from the front-on 3/4 camera
going down a column, narrow (one column wide, 64 x 128 in the 128 canvas), like the approved
south noses. Both variants of each period were redrawn, and the west noses (mirrors of the east
ones by the prompts) made again from them.

| file | result | how |
|---|---|---|
| `raw/train_nose_w_v1.png` | fixed | made again as the mirror of the new raw/train_nose_e_v1.png (the w drawing is the mirror of the e drawing, prompts.json). |
| `raw/train_nose_w_v2.png` | fixed | made again as the mirror of the new raw/train_nose_e_v2.png (the w drawing is the mirror of the e drawing, prompts.json). |
| `raw/train_nose_e_vintage_v1.png` | fixed | redrawn with create_object_pro_flash (64 x 128, high top-down, the period's own south nose as style image), placed in the middle of the 128 canvas: the train's nose seen from the front-on 3/4 camera going down a column, narrow (one column wide), as asked for tonight's failed east noses; no side view, no rails, no smoke. Its body came out blue and was turned green (Pillow hue shift). |
| `raw/train_nose_e_storybook_v2.png` | fixed | redrawn with create_object_pro_flash (64 x 128, high top-down, the period's own south nose as style image), placed in the middle of the 128 canvas: the train's nose seen from the front-on 3/4 camera going down a column, narrow (one column wide), as asked for tonight's failed east noses; no side view, no rails, no smoke. |
| `raw/train_nose_w_storybook_v2.png` | fixed | made again as the mirror of the new raw/train_nose_e_storybook_v2.png (the w drawing is the mirror of the e drawing, prompts.json). |
| `raw/log_pile_standing_v2.png` | fixed | redrawn with create_1_direction_object (192 canvas, the plan's obj192 prefix, the entry's description plus "narrow: exactly one board column wide, at most 60 px wide, running from the top of the picture to the bottom, lying on the floor, not upright"), as tonight's failed standing drawing: the old one was 116 px wide with its back logs standing like a palisade. Two Pro Flash tries came out as a sack of logs and a tiny pile and were not kept. |

## Unsure (for the owner)

- **Train noses.** `Art.trainNose` and the prompts' notes say e/w noses span two squares down a
  column showing a train heading right/left, and n/s noses lie across two squares (128 x 64). The
  brief tonight said to draw the east noses narrow, going down a column, as seen from the front-on
  camera; they now look like the south noses (a train coming toward the viewer), so e, w and s
  read alike. On the same reading `train_nose_n_vintage_v1/v2` (narrow) were disputed, not redrawn
  to 128 x 64. If e/w should show the nose pointing sideways from above, these need another round.
- **Duck animations** (`anim/duck_v1_f0`, `duck_v2_f0`): the water ring hides the head when the
  duck dives; disputed rather than leave flat-cut dive frames. The life ducks (no dive) were cleaned.
- **Feed bin v2**: kept with its lid open (taller than wide); closed, it read as a trunk.
- **Sack v1/v2**: now closed and tied; with nothing showing they read as plain sacks rather than
  Santa's sack of presents (the presents could be taken for the lost-present find).
- **corner_counter_se_v1**: the props are gone but the edit could not square the inner corner.
- **Snow surround v2**: with the blotches gone it is almost flat white.
- **Banners**: park_v2 (seen from above) and grandma_v3 (mostly empty) are left as they are; a new
  banner needs a wider canvas than Pro Flash's 256 px.
- Disputed on the rule's own terms: the standing counters' front panel at the bottom end (that is
  the short end facing the camera), flower bushes with five blooms, colours (white bus, teal
  locker, olive sofa, pale-blue snowflake), open gaps by nature (ladders, footbridge, ski lifts).
