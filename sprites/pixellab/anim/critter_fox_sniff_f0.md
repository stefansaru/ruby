---
file: anim/critter_fox_sniff_f0.png
id: critter_fox
variant: sniff (frame f0)
frame: 0
kind: fox
group: life
plan_id: C20
shows: "a cute orange fox with a white-tipped bushy tail, standing, facing right; first frame of the sniff loop"
matches_name: yes
canvas: 48x48
object_box: 44x41
squares: 1
orientation: "facing right (mirrored for left)"
front_on: n/a
modes: [christmas]
periods: []
places: [stable, ski, frozenlake]
areas: ["stable:Pine Wood", "stable:Paddock", "ski:Pine Forest", "frozenlake:Shore", "frozenlake:Pine Point"]
floors: [snow, forest, "ice edge"]
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/critter_fox_sniff_f0.png .. f3.png, a seamless loop at 120 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: ["orange body", "white chest", "white-tipped tail", "dark legs"]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The fox of critters/fox.png, animated in place: nose lowers to the ground. 4 frames, made with animate_image_pixminimax on 2026-12-12, checked with a difference map (the critter keeps its colours and shape, no drift). Preview: preview/anim/critter_fox_sniff.gif.
