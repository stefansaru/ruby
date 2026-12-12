---
file: anim/fountain_v2_f0.png
id: fountain
variant: v2   # frame 0
kind: fountain
group: object
shows: "a two-tier mossy stone fountain spraying water"
matches_name: yes
canvas: 64x64
object_box: 56x58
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
animated: yes   # 9 frames: anim/fountain_v2_f0.png, anim/fountain_v2_f1.png, anim/fountain_v2_f2.png, anim/fountain_v2_f3.png, anim/fountain_v2_f4.png, anim/fountain_v2_f5.png, anim/fountain_v2_f6.png, anim/fountain_v2_f7.png, anim/fountain_v2_f8.png; moving water (BoardLife fallKinds)
casts_shadow: yes
blank_top: no
contains: [round stone basin, upper tier bowl, water spray, moss]
contains_other_kinds: []
issues: []
status: draft
review: "owner 2026-12-12 (review 2): fountain (please make sure to animate the fountains)"
---

A larger fountain: a round lower basin and a raised upper bowl, water spraying from the top and spilling down into the basin. Grey stone with patches of green moss on the rims. Three-quarter view from above, one square.
