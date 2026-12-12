---
file: anim/reeds_nw_v1_f0.png
id: reeds_nw
variant: v1 (frame f0)
frame: 0
kind: reeds
group: animation
plan_id: F4
shows: "a clump of reeds and bulrushes, taller at the right, with water ripples at the base"
matches_name: yes
canvas: 128x128
object_box: 112x117
squares: corner
orientation: nw
front_on: yes
modes: [detective, cats, christmas]
periods: [today]
places: [forest, farm, camp, park, farm_cat, flowers, stable, frozenlake, winterpark]
areas: ["forest:Lake", "farm:Pond", "camp:Lake", "park:Pond", "farm_cat:Pond", "flowers:Canal", "stable:Frozen Pond", "frozenlake:Open Ice", "winterpark:Frozen Pond"]
floors: [water, ice]
occupancy: block
tall: no
emits_light: no
animated: "yes: 8 frames, anim/reeds_nw_v1_f0.png .. f7.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [green reeds, brown bulrush heads, water ripples, bubbles]
contains_other_kinds: []
issues: ["mirrored from anim/reeds_ne_v1 (the raw nw/sw turns are mirrors of ne/se)"]
status: draft
review: ""
---

The drawing raw/reeds_nw_v1.png animated in place: the reeds and cattails sway; the object itself stays still. 8 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/reeds_nw_v1.gif.
