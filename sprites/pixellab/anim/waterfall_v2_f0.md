---
file: anim/waterfall_v2_f0.png
id: waterfall
variant: v2
kind: waterfall
group: object
shows: "a wide waterfall falling between mossy grey rocks into a round pool"
matches_name: yes
canvas: 64x64
object_box: 63x62
squares: "1"
orientation: front
front_on: yes
modes: ["detective", "cats"]
periods: ["today"]
places: ["forest", "park"]
areas: ["forest:Lake", "park:Pond"]
floors: ["water"]
occupancy: block
tall: yes
emits_light: no
animated: "yes: frames in anim/: waterfall_v2_f0.png, waterfall_v2_f1.png, waterfall_v2_f2.png, waterfall_v2_f3.png, waterfall_v2_f4.png, waterfall_v2_f5.png, waterfall_v2_f6.png, waterfall_v2_f7.png, waterfall_v2_f8.png; water by code where no frames (fallKinds)"
casts_shadow: yes
blank_top: no
contains: ["mossy grey rocks both sides", "falling water", "foam", "pale blue pool"]
contains_other_kinds: []
issues: ["rocks and water fill the canvas to its edges (cut at the edge on both sides)"]
status: draft
review: ""
---
A broad sheet of white-blue water falls between mossy boulders into a foaming pale blue pool. The drawing fills nearly the whole canvas and touches its sides. Frame 0 of its water animation.
