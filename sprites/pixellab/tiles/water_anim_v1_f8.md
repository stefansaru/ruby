---
file: tiles/water_anim_v1_f8.png
id: water_anim
variant: v1
frame: 8
kind: "floor: water"
group: floor
shows: mid-blue water with short white horizontal wave streaks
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
animated: "yes: frame 8 of 9; tiles/water_anim_v1_f0.png, tiles/water_anim_v1_f1.png, tiles/water_anim_v1_f2.png, tiles/water_anim_v1_f3.png, tiles/water_anim_v1_f4.png, tiles/water_anim_v1_f5.png, tiles/water_anim_v1_f6.png, tiles/water_anim_v1_f7.png, tiles/water_anim_v1_f8.png"
casts_shadow: no
blank_top: no
contains: [blue water, white wave streaks, paler patch]
contains_other_kinds: []
issues: []
status: draft
review: "owner 2026-12-12 (review 2, of anim_water_waves): anim_water_waves -> not OK: anim (expected wave animation not droplets)"
prompt: "blue water with a few light ripples, flat ground texture seen straight from above, fills the whole tile, no border, no objects"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A tile of mid-blue water with short white and pale-blue horizontal dashes and a slightly paler triangular patch at the lower left. Last of nine frames.
