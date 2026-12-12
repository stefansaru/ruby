---
file: raw/bus_standing_v2.png
id: bus_standing
variant: v2
kind: bus
group: object
shows: "redrawn narrow: 38 px wide, 102 tall, down one column"
matches_name: yes
canvas: 192x192
object_box: 38x102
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
contains: [red roof, windscreen, grille, headlights, mirrors]
contains_other_kinds: []
issues: []
status: draft
review: ""
prompt: "red city bus with a row of windows and a door, standing down a column: seen from the front, heading down toward the viewer, the front at the bottom, the roof a long strip running up the picture, nothing on the roof, three squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A red vehicle with a long plain roof, a split blue windscreen, black grille and headlights at the bottom. Straight and solid, but its plain body and van-like nose make it read as a delivery van rather than a bus.

Redraw round 6 (2026-12-12, narrow): the old picture was wider than its one column (docs/Art.md 13); this one is 38 px wide and 102 tall (Pro Flash object 64x192), prompt as before plus "narrow: exactly one board column wide, at most 60 px wide, running from the top of the picture to the bottom, lying on the floor, not upright, not wider than one column". The old picture is replaced/bus_standing_v2_r6.png.
