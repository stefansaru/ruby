---
file: anim/ship_wheel_v1_f0.png
id: ship_wheel
variant: v1 (frame f0)
frame: 0
kind: ship wheel
group: animation
plan_id: F9
shows: "a wooden ship's wheel with eight spoke handles on a wooden pedestal"
matches_name: yes
canvas: 64x64
object_box: 52x61
squares: 1
orientation: front
front_on: yes
modes: [detective, cats]
periods: [today]
places: [ship, ship_vintage]
areas: ["ship:Bridge", "ship_vintage:Bridge"]
floors: [wood]
occupancy: block
tall: no
emits_light: no
animated: "yes: 8 frames, anim/ship_wheel_v1_f0.png .. f7.png, a seamless loop at 150 ms (PixMiniMax, last frame pinned to the first and dropped)"
casts_shadow: yes
blank_top: no
contains: [wheel, spokes, brass hub, pedestal]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

The drawing raw/ship_wheel_v1.png animated in place: the wheel turns a little left and right; the object itself stays still. 8 frames made with animate_image_pixminimax on 2026-12-12 and checked with a difference map (only the moving part changes, no drift). Preview: preview/anim/ship_wheel_v1.gif.
