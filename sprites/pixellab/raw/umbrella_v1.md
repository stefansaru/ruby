---
file: raw/umbrella_v1.png
id: umbrella
variant: v1
kind: umbrella
group: object
shows: "a red and white striped beach umbrella on a pole, with a patch of sand at its foot"
matches_name: yes
canvas: 64x64
object_box: 52x54
squares: 1
orientation: front
front_on: yes
modes: [detective, cats]
periods: [today]
places: [beach, flowers, paris]
areas: ["beach:Sand", "flowers:Tea Garden", "paris:Terrace"]
floors: [sand, grass, stone]
occupancy: block
tall: yes
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: ["red and white striped canopy", "dark pole"]
contains_other_kinds: []
issues: []
status: draft
---

A beach umbrella seen from the front and above: a red and white striped canopy on a dark pole, with a small patch of sand drawn at its foot.

Fix round 7 (2026-12-12, minor list): the patch of sand under the pole erased (Pillow; also in its eight frames anim/umbrella_v1_f0-f7, old frames in replaced/ with _r7); the board draws the sand (8b fault 6). The old picture is replaced/umbrella_v1_r7.png.
