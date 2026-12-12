---
file: raw/planter_standing_v2.png
id: planter_standing
variant: v2
kind: planter
group: object
shows: "redrawn narrow: 57 px wide, 113 tall, down one column"
matches_name: yes
canvas: 128x128
object_box: 57x113
squares: 2
orientation: standing
front_on: yes
modes: [cats]
periods: [today]
places: [flowers, paris, flats, rooftops]
areas: ["flowers:Flower Rows", "flowers:Greenhouse", "flowers:Tulip Beds", "flowers:Potting Shed", "flowers:Canal Side", "paris:Terrace", "flats:Roof Terrace", "flats:Courtyard", "rooftops:Balcony", "rooftops:Alley"]
floors: [cobble, tile, soil, wood, path, stone, deck, metal]
occupancy: block
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [weathered grey wooden box, lavender, leafy herbs, garden trowel]
contains_other_kinds: []
issues: []
  - "cut at the top edge of the canvas"
  - "a trowel added (prop)"
status: draft
---

A weathered wooden planter running down, full of lavender and leafy herbs spilling over its right side, with a garden trowel stuck in the soil. The plants are cut by the top edge of the canvas.

Redraw round 6 (2026-12-12, narrow): the old picture was wider than its one column (docs/Art.md 13); this one is 57 px wide and 113 tall (1-direction object, 128 canvas), prompt as before plus "narrow: exactly one board column wide, at most 60 px wide, running from the top of the picture to the bottom, lying on the floor, not upright, not wider than one column". The old picture is replaced/planter_standing_v2_r6.png.
