---
file: replaced/floor_stone_v1.png
id: floor_stone
variant: v1
kind: "floor: stone"
group: floor
shows: "dark brown streaky horizontal bands like wood grain or layered earth, not stone"
matches_name: no
canvas: 64x64
object_box: 64x64
squares: 1
orientation: flat
front_on: n/a
modes: [cats, christmas, detective]
periods: n/a
places: [catcafe, city, flats, hotel, hotel_vintage, museum, paris, snowtrain, train, train_vintage, village, wintercity, wintertown]
areas: n/a
floors: n/a
occupancy: n/a
backed: n/a
tall: no
emits_light: no
animated: no
casts_shadow: no
blank_top: no
contains: [brown horizontal streaks]
contains_other_kinds: []
issues: ["does not show stone: dark brown horizontal streaks that read as wood grain, bark or layered soil"]
status: replaced
review: ""
prompt: "pale grey stone flagstones, flat ground texture seen straight from above, fills the whole tile, no border, no objects"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A tile of dark brown and tan horizontal streaks with no flagstones, joints or grey tones. A player would take it for dark wood or earth, not a stone floor.

Fix 2026-12-12 (free fixes): replaced by the seamless tiles tiles\stone_v1.png, tiles\stone_v2.png, tiles\stone_v3.png; moved from raw/ to replaced/ (not used).
