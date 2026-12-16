---
file: raw/wine_rack_v2.png
id: wine_rack
variant: v2
kind: wine rack
group: object
shows: "an open pine ladder wine rack, three rows of wine bottles lying in it, their green and dark red bodies, necks and corks clearly drawn"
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

An open pine ladder wine rack, three rows of wine bottles lying in it, their green and dark red bodies, necks and corks clearly drawn.
Why: the owner, 2026-12-16, on output/scratch/more99/compare_wardrobe_cat-easy-178.png: "The wine cellar racks don't look like wine cellar racks,
they look like walls, perhaps we need to make them more clearly visible that there are bottles in there" (the R26-6 draft, a dark lattice
with bottle ends as dots, is kept in replaced/wine_rack_r26_2026-12-16.png). Made 2026-12-16 (output/scratch/more100),
create_1_direction_object, size 64 (sixteen candidates, 10 generations), max_colors 20, top-down, the obj64 prefix of plan.json; candidate
2 of the call (slots 1-4: three open shelves, bottles lying along their length). Kept as drawn; check_art.py passes.
