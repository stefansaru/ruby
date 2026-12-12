---
file: raw/snow_bank_lying_v1.png
id: snow_bank_lying
variant: v1
kind: snow bank
group: object
shows: "a long bumpy bank of piled snow lying straight across two squares, front-on"
matches_name: yes
canvas: 128x128
object_box: 116x70
squares: 2
orientation: lying
front_on: yes
modes: [christmas]
periods: [today]
places: [stable, village, wintercity, frozenlake, snowtrain, winterpark]
areas: ["stable:Frozen Pond", "village:Ice Rink", "wintercity:Skating Rink", "frozenlake:Open Ice", "snowtrain:Garden", "winterpark:Frozen Pond"]
floors: [ice, snow]
occupancy: block
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: ["piled snow"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

A long bank of white snow with blue shading and a few dry twigs and grass stalks, drawn as a slab running on a diagonal rather than straight across.

Fix round 7 (2026-12-12, minor list): redrawn with create_1_direction_object (128 canvas, the plan's obj128 prefix, 4 candidates; candidate 0) to the entry's prompt plus "its length running straight left to right, square ends, never diagonal, never at a slant; no shovel, no stones, no grass": the old one lay on a diagonal slant (fault 4). The old picture is replaced/snow_bank_lying_v1_r7.png.

Replaced on 2026-12-12 by the gameplay audit fix: straight (B-06) (old drawing in replaced/snow_bank_lying_v1_r7.png).

Merge of 2026-12-12 (main's fix round 7 and the gameplay audit both changed this drawing): both straight; main's kept (the game's wide/snow_bank_h1.png is the audit's low straight bank).
