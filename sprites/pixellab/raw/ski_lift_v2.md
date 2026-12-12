---
file: raw/ski_lift_v2.png
id: ski_lift
variant: v2
kind: ski lift
group: object
shows: a rusty brown ski lift pylon with a crossbar and one red-seated chair hanging from it
matches_name: yes
canvas: 64x64
object_box: 53x62
squares: 1
orientation: front
front_on: yes
modes: [christmas]
periods: [today]
places: [ski]
areas: ["ski:Ski Lift"]
floors: [snowy_path]
occupancy: block
backed: no
tall: yes
emits_light: no
animated: "yes: 8 frames, anim/ski_lift_v2_f0.png, anim/ski_lift_v2_f1.png, anim/ski_lift_v2_f2.png, anim/ski_lift_v2_f3.png, anim/ski_lift_v2_f4.png, anim/ski_lift_v2_f5.png, anim/ski_lift_v2_f6.png, anim/ski_lift_v2_f7.png"
casts_shadow: yes
blank_top: no
contains: [brown steel pylon, crossbar with pulleys, hanger, one chair with a red seat]
contains_other_kinds: []
issues: ["open frame of the chair and hanger (by nature, about 20% enclosed) (disputed and kept, fix round 7, 2026-12-12)"]
status: draft
review: "owner 2026-12-12 (review 2): ski_lift (should perhaps animate)"
prompt: chairlift pylon with a hanging chair
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A rusty brown pylon with a wide crossbar carrying pulleys at both ends, a single chair with a red seat hanging from the right. Tall kind; eight frames of the chair swinging exist.

Fix round 7 (2026-12-12, minor list): disputed, kept as it is: the open frame of the chair and hanger is open by nature (8b fault 5 allows rails and gaps).
