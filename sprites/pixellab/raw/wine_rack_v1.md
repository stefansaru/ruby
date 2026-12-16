---
file: raw/wine_rack_v1.png
id: wine_rack
variant: v1
kind: wine rack
group: object
shows: "a light oak wine cabinet, two open shelves of wine bottles lying on their sides, green and dark red glass, four upright bottles with corks standing on its top"
matches_name: yes
canvas: 64x64
squares: 1
orientation: front
front_on: yes
modes: [cat]
periods: [today]
places: [flats]
areas: ["flats:Wine Cellar"]
floors: [stone]
occupancy: block
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains_other_kinds: []
issues: ["the base fills about 95% of the square's width (the spec asks 80-90%)"]
status: draft
review: ""
---

A light oak wine cabinet, two open shelves of wine bottles lying on their sides, green and dark red glass, four upright bottles with corks standing on its top.
Why: the owner, 2026-12-16, on output/scratch/more99/compare_wardrobe_cat-easy-178.png: "The wine cellar racks don't look like wine cellar racks,
they look like walls, perhaps we need to make them more clearly visible that there are bottles in there" (the R26-6 draft, a dark lattice
with bottle ends as dots, is kept in replaced/wine_rack_r26_2026-12-16.png). Made 2026-12-16 (output/scratch/more100),
create_1_direction_object, size 64 (sixteen candidates, 10 generations), max_colors 20, top-down, the obj64 prefix of plan.json; candidate
6 of the call (slots 7-8: a low rack with upright bottles on its top). Kept as drawn; check_art.py passes.
