---
file: raw/ski_lift_v1.png
id: ski_lift
variant: v1
kind: ski lift
group: object
shows: a dark green ski lift pylon with an arm holding one empty chair on a hanger
matches_name: yes
canvas: 64x64
object_box: 51x62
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
animated: "yes: 8 frames, anim/ski_lift_v1_f0.png, anim/ski_lift_v1_f1.png, anim/ski_lift_v1_f2.png, anim/ski_lift_v1_f3.png, anim/ski_lift_v1_f4.png, anim/ski_lift_v1_f5.png, anim/ski_lift_v1_f6.png, anim/ski_lift_v1_f7.png"
casts_shadow: yes
blank_top: no
contains: [green steel pylon, arm, hanger, one empty chair with a safety bar]
contains_other_kinds: []
issues: ["no cable drawn: the chair hangs from the pylon arm itself (disputed and kept, fix round 7, 2026-12-12)", "open frame of the chair and hanger (by nature, about 16% enclosed) (disputed and kept, fix round 7, 2026-12-12)"]
status: draft
review: "owner 2026-12-12 (review 2): ski_lift (should perhaps animate)"
prompt: chairlift pylon with a hanging chair
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A slim dark green pole with a crossbar at the top and an arm on the right from which a single empty chair with a pink-purple frame hangs. Rises above its square as a tall kind. First drawing of a set with eight frames of the chair swinging.

Fix round 7 (2026-12-12, minor list): disputed, kept as it is: a cable would run off the square on both sides; the chair hanging from the pylon arm reads as a ski lift at board size, and the open chair frame is open by nature.
