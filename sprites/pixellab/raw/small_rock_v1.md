---
file: raw/small_rock_v1.png
id: small_rock
variant: v1
kind: small rock
group: object
shows: a grey boulder
matches_name: yes
canvas: 64x64
object_box: 44x36
squares: 1
orientation: front
front_on: yes
modes: [detective, cats, christmas]
periods: [today]
places: [beach, forest, farm, camp, park, farm_cat, flowers, ski, frozenlake]
areas: ["beach:Sea", "beach:Dunes", "beach:Rocks", "forest:Clearing", "forest:Pines", "forest:Lake", "forest:Path", "forest:Cave", "farm:Pond", "camp:Fire Ring", "camp:Lake", "camp:Woods", "park:Pond", "farm_cat:Pond", "flowers:Canal", "ski:Summit", "frozenlake:Pine Point"]
floors: [water, sand, rock, grass, forest, path, snow, snowy_forest]
occupancy: block
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [grey rock]
contains_other_kinds: []
issues: []
status: draft
review: ""
prompt: small grey boulder with a lighter top and a few cracks
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A rounded grey rock with light facets on top, one square, no ground.
