---
file: raw/toy_shelf_v1.png
id: toy_shelf
variant: v1
kind: toy shelf
group: object
shows: "an open-backed wooden toy shelf with teddy bears, letter blocks and a toy train"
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
contains: [wooden shelf, teddy bears, letter blocks, toy train]
contains_other_kinds: ["lost toy train (find): a toy train on the bottom shelf"]
issues: ["a toy train on the bottom shelf reads as the Christmas find \"lost toy train\"", "no back panel: the spaces between toys are transparent (about 15%), the floor will show through (8b fault 5)", letters on the blocks (no text rule)]
status: draft
review: ""
prompt: "toy shelf with teddy bears, blocks and a toy train"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A light wood shelf of three shelves: teddy bears and letter blocks on the top two, a little wooden train of three cars on the bottom. The back is missing, so the background shows between the toys.
