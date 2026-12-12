---
file: raw/palm_v2.png
id: palm
variant: v2
kind: palm
group: object
shows: "a palm tree with a curved trunk, green fronds and a small patch of sand at its foot"
matches_name: yes
canvas: 64x64
object_box: 49x60
squares: 1
orientation: front
front_on: yes
modes: [detective, cats]
periods: [today]
places: [beach]
areas: ["beach:Sand", "beach:Dunes"]
floors: [sand]
occupancy: block
tall: yes
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: ["ringed trunk", "fronds"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

A palm with a strongly curved trunk and dense dark-green fronds; a small patch of sand is drawn at its foot.

Fix round 7 (2026-12-12, minor list): the patch of sand under it erased (Pillow; also in its eight sway frames anim/palm_v2_f0-f7, old frames in replaced/ with _r7); the board draws the sand (8b fault 6). The old picture is replaced/palm_v2_r7.png.
