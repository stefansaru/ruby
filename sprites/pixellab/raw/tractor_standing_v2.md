---
file: raw/tractor_standing_v2.png
id: tractor_standing
variant: v2
kind: "tractor"
group: object
shows: "redrawn narrow: 46 px wide, 74 tall, down one column"
matches_name: yes
canvas: 128x128
object_box: 46x74
squares: 2
orientation: standing
front_on: yes
modes: [detective, cats]
periods: [today]
places: [farm, farm_cat]
areas: ["farm:Barn", "farm:Field", "farm:Yard", "farm_cat:Barn", "farm_cat:Field", "farm_cat:Yard"]
floors: [wood, soil, path]
occupancy: sit
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: ["rusty red bonnet", "bull bar", "big and small wheels", "seat with steering wheel", "canvas canopy"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

A rusty red tractor with a canvas canopy. Seen parts: rusty red bonnet, bull bar, big and small wheels, seat with steering wheel, canvas canopy.

Fix round 4 (2026-12-12, edit list): the wooden crates on the mudguards removed (edit_image_pro_flash); the rest of the drawing kept as it was. The old picture is replaced/tractor_standing_v2_r4.png.

Redraw round 6 (2026-12-12, narrow): the old picture was wider than its one column (docs/Art.md 13); this one is 46 px wide and 74 tall (Pro Flash object 64x128), prompt as before plus "narrow: exactly one board column wide, at most 60 px wide, running from the top of the picture to the bottom, lying on the floor, not upright, not wider than one column". The old picture is replaced/tractor_standing_v2_r6.png.
