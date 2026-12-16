---
file: raw/fence_pier_standing_v2.png
id: fence_pier_standing
variant: v2
kind: fence
group: object
shows: "the rope rail running down a column: the rope a strip between post caps, the end post's front"
matches_name: yes
canvas: 192x192
squares: 3
orientation: standing
front_on: yes
modes: [detective, cats, christmas]
periods: [today]
places: [beach, frozenlake]
areas: ["beach:Pier", "frozenlake:Jetty"]
area_style: pier
floors: [deck]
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

The rope rail running down a column: the rope a strip between post caps, the end post's front. The area drawing of the fence (pier), shown only in
the areas above (areaDrawings, lib/widgets/art.dart); elsewhere the kind keeps its own drawings.
Why: it was a white picket fence on the Pier and the Jetty (area_fit.md row 8); the owner, 2026-12-16: draw the seven clearest misfits as area variants. Made
2026-12-16 (output/scratch/more99), no PixelLab: drawn by the agent in code (Pillow, output/scratch/more99/make_variants.py) to keep the round within the owner's cap of about 30 generations; a draft to redraw with PixelLab if the owner wants it; check_art.py passes.
