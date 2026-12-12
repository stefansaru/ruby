---
file: anim/critter_owl_blink_f0.png
id: critter_owl
variant: blink (frame f0)
frame: 0
kind: owl
group: life
plan_id: C18
shows: "a cute round brown owl with big round eyes, sitting, front view; first frame of the blink loop"
matches_name: yes
canvas: 48x48
object_box: 34x40
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [detective, christmas, history]
periods: []
places: [forest, stable, ancient_greece]
areas: ["forest:Pines", "stable:Pine Wood", "ancient_greece:Grove"]
floors: ["the crown of a tree"]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/critter_owl_blink_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["round brown body", "big eyes", "ear tufts", "speckled belly"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The owl of critters/owl.png, animated in place: eyes blink, head turns a little. 4 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_owl_blink.gif.
