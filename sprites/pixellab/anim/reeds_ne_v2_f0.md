---
file: anim/reeds_ne_v2_f0.png
id: reeds_ne
variant: v2 (frame f0)
frame: 0
kind: reeds
group: animation
plan_id: F4
shows: "three clumps of cattail reeds in a row with ripples"
matches_name: yes
canvas: 128x128
object_box: 107x105
squares: corner
orientation: ne
front_on: yes
modes: [detective, cats, christmas]
periods: [today]
places: [forest, farm, camp, park, farm_cat, flowers, stable, frozenlake, winterpark]
areas: ["forest:Lake", "farm:Pond", "camp:Lake", "park:Pond", "farm_cat:Pond", "flowers:Canal", "stable:Frozen Pond", "frozenlake:Open Ice", "winterpark:Frozen Pond"]
floors: [water, ice]
occupancy: block
tall: no
emits_light: no
animated: "yes: 8 frames, anim/reeds_ne_v2_f0.png .. f7.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [reeds, cattail heads, ripple rings]
contains_other_kinds: []
issues: ["the water ripples at their foot change a little too"]
status: draft
review: ""
---

The drawing raw/reeds_ne_v2.png animated in place: the reeds and cattails sway; the object itself stays still. 8 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/reeds_ne_v2.gif.
