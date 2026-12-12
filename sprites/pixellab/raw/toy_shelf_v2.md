---
file: raw/toy_shelf_v2.png
id: toy_shelf
variant: v2
kind: toy shelf
group: object
shows: "an open-backed green toy shelf with bunnies, teddies, wrapped presents, a toy soldier and a jack-in-the-box"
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
contains: [green shelf, toy bunnies, teddy bears, wrapped presents, toy soldier, jack-in-the-box]
contains_other_kinds: ["lost present (find): wrapped presents on the shelves"]
issues: ["wrapped presents read as the Christmas find \"lost present\"", "no back panel: transparent between the toys (about 9%) (8b fault 5)", touches the bottom edge of the canvas]
status: draft
review: ""
prompt: "toy shelf with teddy bears, blocks and a toy train"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A dark green shelf unit of three shelves with toy bunnies, teddies, red wrapped presents, a toy soldier and a jack-in-the-box. Open back, background visible between the toys.
