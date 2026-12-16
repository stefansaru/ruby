---
file: raw/barrier_station_standing_v2.png
id: barrier_station_standing
variant: v2
kind: barrier
group: object
shows: "a line of modern station ticket gates running down a column: pale grey cabinets with green reader lights, pale blue glass flaps between them, the last cabinet's front at the bottom"
matches_name: yes
canvas: 192x192
squares: 3
orientation: standing
front_on: yes
modes: [christmas]
periods: [today]
places: [snowtrain, wintercity]
areas: ["snowtrain:Platform 1", "snowtrain:Platform 2", "snowtrain:Platform 3", "wintercity:Station Hall"]
area_style: station
floors: [stone, snowy_path]
occupancy: block
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains_other_kinds: []
issues: []
status: draft
review: ""
---

A line of modern station ticket gates running down a column: pale grey cabinets with green reader lights, pale blue glass flaps between them, the last cabinet's front at the bottom. The area drawing of the barrier (station), shown only in
the areas above (areaDrawings, lib/widgets/art.dart); elsewhere the kind keeps its own drawings.
Why: the owner, 2026-12-16, on output/scratch/more99/compare_barrier_christmas-hard-094.png: "what happened to the barrier ... why is it green???" (the road-works barrier painted station green read as a green plank); his choice "Ticket barrier": a station ticket gate. The green recolour is kept in replaced/barrier_station_standing_v2_2026-12-16g.png.
Made 2026-12-16 (output/scratch/more100), create_1_direction_object, size 128 (four candidates a call, 10 generations), max_colors 20, top-down; the first call with the obj128 prefix, the second (the lying ones) with the two standing candidates of the first as style images so that no cabinet is drawn slanted. This is g1_c3 of the first call, drawn two squares long and made three squares long by repeating one whole gate module of its own three times (one cabinet and its flaps, 25 art px), by output/scratch/more100/extend.py; nothing redrawn or recoloured; check_art.py passes.
