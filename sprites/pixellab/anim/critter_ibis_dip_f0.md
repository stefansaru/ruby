---
file: anim/critter_ibis_dip_f0.png
id: critter_ibis
variant: dip (frame f0)
frame: 0
kind: ibis
group: life
plan_id: C26 (ibis recolour)
shows: "the heron recoloured white as an ibis, facing right; first frame of the dip loop"
matches_name: yes
canvas: 48x48
object_box: 35x45
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [history]
periods: []
places: [pyramid]
areas: ["pyramid:River's edge", "pyramid:Riverbank"]
floors: ["shallow water edge"]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/critter_ibis_dip_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["white body", "long neck", "long beak"]
contains_other_kinds: []
issues: ["recoloured from critter_heron_dip; water ripple as the heron"]
status: draft
review: ""
---

The ibis of critters/ibis.png, animated in place: neck dips to the water. 4 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_ibis_dip.gif.
