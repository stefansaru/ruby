---
file: raw/ladder_standing_v2.png
id: ladder_standing
variant: v2
kind: ladder
group: object
shows: a thinner wooden ladder with ten rungs and rope lashings running down the column
matches_name: yes
canvas: 192x192
object_box: 50x153
squares: 3
orientation: standing
front_on: yes
modes: [detective, cats, christmas]
periods: [today]
places: [home, farm, ship, ship_vintage, farm_cat, flowers, flats, cabin, workshop, stable, frozenlake, grandma]
areas: ["home:Garage", "farm:Barn", "farm:Orchard", "ship:Hold", "ship_vintage:Hold", "farm_cat:Barn", "farm_cat:Orchard", "flowers:Potting Shed", "flats:Cellar", "cabin:Pantry", "workshop:Store Room", "workshop:Loading Bay", "stable:Stalls", "stable:Hay Loft", "stable:Sleigh Shed", "frozenlake:Boat House", "grandma:Garage"]
floors: [concrete, wood, meadow, metal, tile, snow, straw]
occupancy: block
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [two rails, ten rungs, rope lashings]
contains_other_kinds: []
issues: ["open between rungs (by nature, about 27%) (disputed and kept, fix round 7, 2026-12-12)"]
status: draft
review: ""
prompt: "wooden ladder lying flat on the ground: two long rails with rungs between them, standing down a column: the rails running from top to bottom, rungs across, three squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A slimmer dark wooden ladder with ten rungs and rope lashings at two joints, straight down the column.

Fix round 7 (2026-12-12, minor list): disputed, kept as it is: the space between the rungs is open by nature (8b fault 5 allows rails and gaps).
