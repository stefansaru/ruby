---
file: anim/critter_heron_dip_f0.png
id: critter_heron
variant: dip (frame f0)
frame: 0
kind: heron
group: life
plan_id: C26
shows: "a cute grey heron standing tall on long thin legs, facing right; first frame of the dip loop"
matches_name: yes
canvas: 48x48
object_box: 35x45
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [detective, cats]
periods: []
places: [park]
areas: ["park:Pond"]
floors: ["shallow water edge"]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/critter_heron_dip_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["grey body", "long neck", "long beak", "thin legs"]
contains_other_kinds: []
issues: ["a small water ripple is drawn under the beak in two frames (fault 6, minor)"]
status: draft
review: ""
---

The heron of critters/heron.png, animated in place: neck dips to the water. 4 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_heron_dip.gif.
