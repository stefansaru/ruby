---
file: raw/wagon_standing_v2.png
id: wagon_standing
variant: v2
kind: wagon
group: object
shows: "redrawn narrow: 54 px wide, 99 tall, down one column"
matches_name: yes
canvas: 128x128
object_box: 54x99
squares: 2
orientation: standing
front_on: yes
modes: [detective, cats, christmas]
periods: [today]
places: [farm, farm_cat, flowers, workshop, stable, village, wintertown]
areas: ["farm:Barn", "farm:Field", "farm:Yard", "farm:Orchard", "farm_cat:Barn", "farm_cat:Field", "farm_cat:Yard", "farm_cat:Orchard", "flowers:Flower Rows", "flowers:Tulip Beds", "workshop:Loading Bay", "stable:Sleigh Shed", "stable:Paddock", "village:Market", "village:Snowy Lane", "wintertown:Christmas Market"]
floors: [wood, soil, path, meadow, cobble, snow, concrete]
occupancy: sit
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [canvas hood, wagon bed, four wheels, coiled rope, shaft fittings]
contains_other_kinds: []
issues: []
status: draft
review: ""
prompt: "wooden farm wagon with four spoked wheels and slatted sides, standing down a column: seen from the front, its bed a long strip, wheels on both sides, two squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A covered wagon with a canvas hood seen from behind, a coil of rope inside, running down the column. Seen parts: canvas hood, wagon bed, four wheels, coiled rope, shaft fittings.

Fix round 4 (2026-12-12, edit list): the sacks inside removed (edit_image_pro_flash); the rest of the drawing kept as it was. The old picture is replaced/wagon_standing_v2_r4.png.

Redraw round 6 (2026-12-12, narrow): the old picture was wider than its one column (docs/Art.md 13); this one is 54 px wide and 99 tall (Pro Flash object 64x128), prompt as before plus "narrow: exactly one board column wide, at most 60 px wide, running from the top of the picture to the bottom, lying on the floor, not upright, not wider than one column". The old picture is replaced/wagon_standing_v2_r6.png.
