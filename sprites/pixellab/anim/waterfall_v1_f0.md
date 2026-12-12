---
file: anim/waterfall_v1_f0.png
id: waterfall
variant: v1
kind: waterfall
group: object
shows: "a waterfall pouring over a mossy grey rock ledge into a foaming pool"
matches_name: yes
canvas: 64x64
object_box: 61x60
squares: "1"
orientation: front
front_on: no
modes: ["detective", "cats"]
periods: ["today"]
places: ["forest", "park"]
areas: ["forest:Lake", "park:Pond"]
floors: ["water"]
occupancy: block
tall: yes
emits_light: no
animated: "yes: frames in anim/: waterfall_v1_f0.png, waterfall_v1_f1.png, waterfall_v1_f2.png, waterfall_v1_f3.png, waterfall_v1_f4.png, waterfall_v1_f5.png, waterfall_v1_f6.png, waterfall_v1_f7.png, waterfall_v1_f8.png; water by code where no frames (fallKinds)"
casts_shadow: yes
blank_top: no
contains: ["mossy grey rocks", "white-blue falling water", "foam", "pool at the bottom"]
contains_other_kinds: []
issues: ["drawn as a corner/side view with the fall turning diagonally, not front-on", "water and rock run to the canvas edge on the left and bottom (cut at the edge)"]
status: draft
review: ""
---
Blue-white water spills over a mossy grey cliff edge that runs from the top left to the right, crashing into foam and a pale pool at the bottom. The rocks and the pool reach the left and bottom edges of the canvas. Frame 0 of its water animation.
