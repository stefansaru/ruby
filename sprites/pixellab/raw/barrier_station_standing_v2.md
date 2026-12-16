---
file: raw/barrier_station_standing_v2.png
id: barrier_station_standing
variant: v2
kind: barrier
group: object
shows: "a weathered station-green bar between two posts, running down a column"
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

A weathered station-green bar between two posts, running down a column. The area drawing of the barrier (station), shown only in
the areas above (areaDrawings, lib/widgets/art.dart); elsewhere the kind keeps its own drawings.
Why: it was a red-and-white road-works barrier on the station platforms (area_fit.md row 2); the owner, 2026-12-16: draw the seven clearest misfits as area variants. Made
2026-12-16 (output/scratch/more99), no PixelLab: a free edit by script of the kind's own PixelLab draft raw/barrier_standing_v2.png (its stripes painted one station green); the script is output/scratch/more99/make_variants.py; check_art.py passes.
