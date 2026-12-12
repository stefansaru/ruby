---
file: anim/beach_grass_standing_v2_f0.png
id: beach_grass_standing
variant: v2 (frame f0)
frame: 0
kind: beach grass
group: animation
plan_id: F38
shows: "a lumpy sand strip with beach grass tufts and small wooden stakes, running top to bottom"
matches_name: yes
canvas: 128x128
object_box: 60x118
squares: 2
orientation: standing
front_on: yes
modes: [detective, cats]
periods: [today]
places: [beach]
areas: ["beach:Dunes"]
floors: [sand]
occupancy: block
tall: no
emits_light: no
animated: "yes: 8 frames, anim/beach_grass_standing_v2_f0.png .. f7.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [sand strip, grass tufts, small wooden stakes]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The drawing raw/beach_grass_standing_v2.png animated in place: the grass tufts sway; the object itself stays still. 8 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/beach_grass_standing_v2.gif.
