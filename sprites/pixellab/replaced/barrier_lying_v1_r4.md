---
file: replaced/barrier_lying_v1_r4.png
id: barrier_lying
variant: v1
kind: barrier
group: object
shows: "a red and white striped barrier board on two dark wooden A-frame trestles, drawn at an angle"
matches_name: yes
canvas: 192x192
object_box: 156x101
squares: 3
orientation: lying
front_on: no
modes: [christmas]
periods: [today]
places: [wintercity, ski, snowtrain]
areas: ["wintercity:Station Hall", "ski:Slope", "ski:Ski Lift", "snowtrain:Platform 1", "snowtrain:Platform 2", "snowtrain:Platform 3"]
floors: [stone, snow, snowy_path]
occupancy: block
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [red and white striped board, two A-frame trestles, metal brackets]
contains_other_kinds: []
issues: ["drawn at an angle: the board recedes and the left trestle is nearer than the right (8b fault 4)"]
status: replaced
review: ""
prompt: "red and white striped barrier on two posts, lying across: its long front side facing the viewer, its length running left to right, three squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
replaced_note: "fix round 4: drawn at an angle"
---

A long red-and-white diagonally striped plank bolted to two splayed wooden trestles. The whole barrier is turned in perspective, its left end lower and nearer, so it is not front-on across its squares.
