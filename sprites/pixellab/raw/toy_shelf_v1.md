---
file: raw/toy_shelf_v1.png
id: toy_shelf
variant: v1
kind: toy shelf
group: object
shows: "an open-backed wooden toy shelf with teddy bears and letter blocks, wooden blocks on the bottom shelf"
matches_name: yes
canvas: 64x64
object_box: 56x60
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
contains: [wooden shelf, teddy bears, letter blocks, wooden building blocks]
contains_other_kinds: []
issues: ["no back panel: the spaces between the toys are transparent (fault 5)", "letters on the blocks (no text rule)"]
status: draft
review: ""
prompt: "toy shelf with teddy bears, blocks and a toy train"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

An open-backed wooden toy shelf with teddy bears and letter blocks, wooden blocks on the bottom shelf. Seen parts: wooden shelf, teddy bears, letter blocks, wooden building blocks.

Fix round 4 (2026-12-12, edit list): the toy train (read as the lost toy train) replaced by wooden building blocks (edit_image_pro_flash); the rest of the drawing kept as it was. The old picture is replaced/toy_shelf_v1_r4.png.
