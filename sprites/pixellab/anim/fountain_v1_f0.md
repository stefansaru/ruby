---
file: anim/fountain_v1_f0.png
id: fountain
variant: v1   # frame 0
kind: fountain
group: object
shows: "a round stone fountain basin with a single jet of water from a central pedestal"
matches_name: yes
canvas: 64x64
object_box: 54x52
squares: 1
orientation: front
front_on: yes
modes: [detective, cats]
periods: [today]
places: [park, paris]
areas: ["park:Rose Garden", "paris:Plaza"]
floors: [meadow, stone]
occupancy: block
tall: yes
emits_light: no
animated: yes   # 9 frames: anim/fountain_v1_f0.png, anim/fountain_v1_f1.png, anim/fountain_v1_f2.png, anim/fountain_v1_f3.png, anim/fountain_v1_f4.png, anim/fountain_v1_f5.png, anim/fountain_v1_f6.png, anim/fountain_v1_f7.png, anim/fountain_v1_f8.png; moving water (BoardLife fallKinds)
casts_shadow: yes
blank_top: no
contains: [round grey stone basin, blue water, central pedestal, water jet]
contains_other_kinds: []
issues: []
status: draft
review: "owner 2026-12-12 (review 2): fountain (please make sure to animate the fountains)"
---

A round grey stone basin full of blue water, a short square pedestal in the middle throwing up a pale blue jet that falls back in arcs. Drawn from above at three-quarters, so the basin reads as an oval ring. One square.
