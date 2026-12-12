---
file: raw/toy_shelf_v2.png
id: toy_shelf
variant: v2
kind: toy shelf
group: object
shows: "an open-backed green toy shelf with bunnies, teddy bears and a toy soldier"
matches_name: yes
canvas: 64x64
object_box: 58x62
squares: 1
orientation: front
front_on: yes
modes: [christmas]
periods: [today]
places: [wintertown]
areas: ["wintertown:Toy Shop"]
floors: [wood]
occupancy: block
backed: no
tall: yes
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [green shelf, toy bunnies, teddy bears, toy soldier]
contains_other_kinds: []
issues: ["no back panel: transparent between the toys (fault 5)", "touches the bottom edge of the canvas"]
status: draft
review: ""
prompt: "toy shelf with teddy bears, blocks and a toy train"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

An open-backed green toy shelf with bunnies, teddy bears and a toy soldier. Seen parts: green shelf, toy bunnies, teddy bears, toy soldier.

Fix round 4 (2026-12-12, edit list): the wrapped presents (read as the lost present) replaced by teddy bears and bunnies (edit_image_pro_flash); the rest of the drawing kept as it was. The old picture is replaced/toy_shelf_v2_r4.png.
