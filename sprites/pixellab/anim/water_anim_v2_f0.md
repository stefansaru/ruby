---
file: anim/water_anim_v2_f0.png
id: water_anim
variant: v2
frame: 0
kind: "floor: water"
group: floor
shows: a light blue water tile with short white and pale blue horizontal streaks
matches_name: yes
canvas: 64x64
object_box: 64x64
squares: 1
orientation: flat
front_on: n/a
modes: [cats, detective]
periods: n/a
places: [beach, camp, farm, farm_cat, flowers, forest, hotel, hotel_vintage, park]
areas: n/a
floors: n/a
occupancy: n/a
backed: n/a
tall: no
emits_light: no
animated: "yes: 9 frames, anim/water_anim_v2_f0.png, anim/water_anim_v2_f1.png, anim/water_anim_v2_f2.png, anim/water_anim_v2_f3.png, anim/water_anim_v2_f4.png, anim/water_anim_v2_f5.png, anim/water_anim_v2_f6.png, anim/water_anim_v2_f7.png, anim/water_anim_v2_f8.png"
casts_shadow: no
blank_top: no
contains: [light blue water, white wave streaks]
contains_other_kinds: []
issues: []
status: draft
review: "owner 2026-12-12 (review 2, of anim_water_waves): anim_water_waves -> not OK: anim (expected wave animation not droplets)"
prompt: "blue water with a few light ripples, flat ground texture seen straight from above, fills the whole tile, no border, no objects"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A seamless-looking light blue water surface filling the whole 64 tile, broken by short white and pale-blue horizontal dashes that read as small waves. First of nine frames. No border, no objects.
