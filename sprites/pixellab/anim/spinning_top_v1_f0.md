---
file: anim/spinning_top_v1_f0.png
id: spinning_top
variant: v1 (frame f0)
frame: 0
kind: spinning top
group: animation
plan_id: F16
shows: "a red, yellow and green striped toy spinning top with a small wooden handle, standing on its point"
matches_name: yes
canvas: 32x32
object_box: 24x29
squares: 1
orientation: front
front_on: yes
modes: [christmas]
periods: [today]
places: [workshop]
areas: ["workshop:Toy Bench"]
floors: []
occupancy: n/a
tall: no
emits_light: no
animated: "yes: 4 frames, anim/spinning_top_v1_f0.png .. f3.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [striped body, wooden handle, point]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The drawing raw/spinning_top_v1.png animated in place: the top spins on its point, stripes turning; the object itself stays still. 4 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/spinning_top_v1.gif.
