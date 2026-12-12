---
file: anim/fireplace_v1_f0.png
id: fireplace
variant: v1
kind: "fireplace"
group: object
shows: "red-brick fireplace with a dark stone mantel, a burning log fire and two stockings hung from the mantel"
matches_name: yes
canvas: 64x64
object_box: 60x63
squares: 1
orientation: front
front_on: yes
modes: [christmas]
periods: [today]
places: [cabin, workshop, village, ski, frozenlake, grandma]
areas: ["cabin:Parlour", "workshop:Break Room", "village:Inn", "ski:Chalet", "frozenlake:Warming Hut", "grandma:Living Room"]
floors: [festive_carpet, wood]
occupancy: block
tall: yes
emits_light: yes
animated: "yes: 5 frames in anim/ (fireplace_v1_f0.png to fireplace_v1_f4.png)"
casts_shadow: yes
blank_top: no
contains: ["brick chimney breast", "dark mantel shelf", firebox, "burning logs and flames", "two stockings (red and green)", "brick hearth"]
contains_other_kinds: []
issues: ["chimney breast runs to the top edge of the canvas (cut at the top)", "the two hung stockings look like the Christmas find lost_stocking (asked for by the prompt)"]
status: draft
review: ""
---

A front-on red-brick fireplace: a tall chimney breast rising to the top of the canvas, a dark grey mantel shelf, and a firebox with crossed logs and an orange-yellow fire. A red and a green stocking hang from the mantel. It sits on a brick hearth that fills the bottom of the square. First frame of five (f0-f4); only the flames change.
