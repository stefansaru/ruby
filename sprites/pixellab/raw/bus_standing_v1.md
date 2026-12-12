---
file: raw/bus_standing_v1.png
id: bus_standing
variant: v1
kind: bus
group: object
shows: "a red city bus seen from above heading down the column, its windscreen and headlights at the bottom, roof vents up the length"
matches_name: yes
canvas: 192x192
object_box: 68x163
squares: 3
orientation: standing
front_on: yes
modes: [detective, cats, christmas]
periods: [today]
places: [city, paris, wintercity]
areas: ["city:Street", "city:Square", "paris:Boulevard", "wintercity:Bus Stop"]
floors: [cobble, stone, snowy_path]
occupancy: sit
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [red roof, roof vents, windscreen, headlights, mirrors, bumper]
contains_other_kinds: []
issues: []
status: draft
review: "owner 2026-12-12 (review 2): bus_standing -> not OK: v1, v2 (v1 should be vertical. v2 should not be transparent)"
prompt: "red city bus with a row of windows and a door, standing down a column: seen from the front, heading down toward the viewer, the front at the bottom, the roof a long strip running up the picture, nothing on the roof, three squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A long red bus roof running from the top of the picture to the bottom with two vents, the front at the bottom showing a dark windscreen with the driver seat, headlights, wing mirrors and a grey bumper. Straight, solid, no holes.
