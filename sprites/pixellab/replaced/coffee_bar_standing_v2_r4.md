---
file: replaced/coffee_bar_standing_v2_r4.png
id: coffee_bar_standing
variant: v2
kind: coffee bar
group: object
shows: "a narrow pale wood counter strip with a silver espresso machine at the top end, reading as an upright cabinet"
matches_name: yes
canvas: 128x128
object_box: 32x110
squares: 2
orientation: standing
front_on: no
modes: [detective, christmas]
periods: [today]
places: [train, train_vintage, wintercity, snowtrain]
areas: ["train:Station Cafe", "train_vintage:Station Cafe", "wintercity:Coffee House", "snowtrain:Station Cafe"]
floors: [tile, wood]
occupancy: "behind (Detective and Christmas; block in Cats, a furniture top a cat climbs)"
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [pale wood counter, slatted base, silver espresso machine]
contains_other_kinds: []
issues: ["reads as an upright narrow cabinet, not a counter lying down the column with its front along the left (8b fault 4; review 2: not vertical)"]
status: replaced
review: "owner 2026-12-12 (review 2): coffee_bar_standing -> not OK: v1, v2 (not vertical)"
prompt: "espresso counter: a wooden counter with a big chrome espresso machine on it, standing down a column: seen from its short end, the long top a strip running up the picture, the front panel along the LEFT side, the staff side on the right left open with room for a person, two squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
replaced_note: "fix round 4: drawn upright like a cabinet"
---

A pale oak strip with a silver espresso machine at its top end and a slatted base panel facing the viewer at the bottom. Same tower reading as v1.
