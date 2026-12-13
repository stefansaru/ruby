---
file: raw/train_nose_e_vintage_v2.png
id: train_nose_e_vintage
variant: v2
kind: train nose
group: object
shows: "a green steam locomotive front seen from the front and above, its boiler with a brass bell and chimney running down one column to the round smokebox door and red buffers"
matches_name: no
canvas: 128x128
object_box: 45x116
squares: 2
orientation: heading_e
front_on: yes
modes: [detective]
periods: [vintage]
places: [train_vintage]
areas: ["train:Engine", "train_vintage:Engine", "snowtrain:Engine"]
floors: [metal]
occupancy: block
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [green boiler, chimney, bell, dome, red wheels, buffers]
contains_other_kinds: []
issues: ["heads down the board, not east: windscreen at the bottom (second gameplay audit, 2026-12-13)"]
status: draft
review: "owner 2026-12-12 (review 2): train_nose_e_vintage -> not OK: v1, v2 (redraw horizontal)"
---

A green steam locomotive from the side heading right with a black chimney, bell and dome, red wheels and buffers. Its left end stops in a straight vertical edge, as if cropped.

Fix round 7 (2026-12-12, minor list): redrawn with create_object_pro_flash (64 x 128, high top-down, the period's own south nose as style image), placed in the middle of the 128 canvas: the train's nose seen from the front-on 3/4 camera going down a column, narrow (one column wide), as asked for tonight's failed east noses; no side view, no rails, no smoke. The old picture is replaced/train_nose_e_vintage_v2_r7.png.
