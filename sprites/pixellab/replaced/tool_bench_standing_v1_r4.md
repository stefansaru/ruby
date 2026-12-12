---
file: replaced/tool_bench_standing_v1_r4.png
id: tool_bench_standing
variant: v1
kind: tool bench
group: object
shows: "a wooden workbench with a pegboard of tools, a vice, drawers and a round stool, drawn upright from the front"
matches_name: yes
canvas: 128x128
object_box: 61x116
squares: 2
orientation: standing
front_on: no
modes: [detective, cats, christmas]
periods: [today]
places: [home, home_cat, grandma]
areas: ["home:Garage", "home_cat:Garage", "grandma:Garage"]
floors: [concrete]
occupancy: block
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [wooden bench, pegboard of tools, vice, drawers, round stool, nails on the floor]
contains_other_kinds: [stool]
issues: ["a round stool under the bench: another kind (8b fault 1)", "drawn upright from the front (pegboard on top), not a bench lying down the column (8b fault 4)"]
status: replaced
review: ""
prompt: "workshop tool bench: a thick wooden top on sturdy legs, a vice at one end, a pegboard of tools behind, standing down a column: its short end facing the viewer at the bottom, its long top face running up the picture, two squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
replaced_note: "fix round 4: drawn upright from the front (pegboard), stool"
---

A brown wooden bench seen from the front with a pegboard of hammers, saws and wrenches above it, a vice on the right, drawers under it and a round wooden stool in front; a few nails lie on the floor.
