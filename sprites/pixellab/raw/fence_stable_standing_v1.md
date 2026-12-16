---
file: raw/fence_stable_standing_v1.png
id: fence_stable_standing
variant: v1
kind: fence
group: object
shows: "stall boards running down a column: the top of the plank wall a strip, post caps, the end post's front at the bottom"
matches_name: yes
canvas: 192x192
squares: 3
orientation: standing
front_on: yes
modes: [christmas]
periods: [today]
places: [stable]
areas: ["stable:Stalls"]
area_style: stable
floors: [straw]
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

Stall boards running down a column: the top of the plank wall a strip, post caps, the end post's front at the bottom. The area drawing of the fence (stable), shown only in
the areas above (areaDrawings, lib/widgets/art.dart); elsewhere the kind keeps its own drawings.
Why: it was a white picket fence indoors in the stable's Stalls (area_fit.md row 8); the owner, 2026-12-16: draw the seven clearest misfits as area variants. Made
2026-12-16 (output/scratch/more99), no PixelLab: drawn by the agent in code (Pillow, output/scratch/more99/make_variants.py) to keep the round within the owner's cap of about 30 generations; a draft to redraw with PixelLab if the owner wants it; check_art.py passes.
