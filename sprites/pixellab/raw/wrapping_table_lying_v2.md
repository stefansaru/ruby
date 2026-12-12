---
file: raw/wrapping_table_lying_v2.png
id: wrapping_table_lying
variant: v2
kind: wrapping table
group: object
shows: "a Christmas wrapping table with a rack of paper rolls, ribbon spools, presents, tape and a waste basket beside it"
matches_name: yes
canvas: 128x128
object_box: 92x106
squares: 2
orientation: lying
front_on: yes
modes: [christmas]
periods: [today]
places: [workshop]
areas: ["workshop:Wrapping Room"]
floors: [festive_carpet]
occupancy: block
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [wooden table, rack of paper rolls, ribbon spools, wrapped presents, tape, scissors, drawers, waste basket]
contains_other_kinds: [basket (the waste basket), "lost present (find): wrapped presents"]
issues: [a waste basket on the floor beside it (basket is a kind), "presents read as the Christmas find \"lost present\"", crowded top (8b fault 3), taller than wide (92x106) for a lying object (check 5)]
status: draft
review: ""
prompt: "parcel bench: a long table with a paper roll, ribbon and presents being wrapped, lying across: its long front side facing the viewer, its length running left to right, two squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A wooden table with a tall rack of patterned paper rolls and ribbon spools behind, presents, tape and scissors on top, drawers beneath and a wicker waste basket of scraps on the floor at the right.
