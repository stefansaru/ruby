---
file: raw/coffee_bar_standing_v2.png
id: coffee_bar_standing
variant: v2
kind: coffee bar
group: object
shows: an espresso counter lying down the column with one espresso machine on its top
matches_name: yes
canvas: 128x128
object_box: 48x111
squares: 2
orientation: standing
front_on: yes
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
contains: [counter, espresso machine]
contains_other_kinds: []
issues: [the staff side on the right is not drawn as an opening (minor)]
status: draft
review: "owner 2026-12-12 (review 2): coffee_bar_standing -> not OK: v1, v2 (not vertical)"
prompt: "espresso counter: a wooden counter with a big chrome espresso machine on it, standing down a column: seen from its short end, the long top a strip running up the picture, the front panel along the LEFT side, the staff side on the right left open with room for a person, two squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A counter seen from above running down the column, its top a long strip and its short end face at the bottom, one espresso machine at the top end of its top. It lies down the column rather than standing like a cabinet. Fix round 4 (2026-12-12): redrawn; the old picture is in replaced/.
