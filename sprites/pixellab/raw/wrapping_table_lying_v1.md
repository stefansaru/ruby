---
file: raw/wrapping_table_lying_v1.png
id: wrapping_table_lying
variant: v1
kind: wrapping table
group: object
shows: "a Christmas wrapping table with paper rolls, ribbon spools, presents, scissors and a round stool under it"
matches_name: yes
canvas: 128x128
object_box: 104x103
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
contains: [wooden table, paper roll, ribbon spool rack, wrapped presents, scissors, tape, bowl, presents under the table, paper scraps, round stool]
contains_other_kinds: [stool, "lost present (find): wrapped presents"]
issues: ["a round stool under the table: another kind (8b fault 1)", "wrapped presents on and under it read as the Christmas find \"lost present\"", paper scraps on the floor and a crowded top (8b fault 3)]
status: draft
review: ""
prompt: "parcel bench: a long table with a paper roll, ribbon and presents being wrapped, lying across: its long front side facing the viewer, its length running left to right, two squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A wooden table covered with a paper roll, a rack of ribbon spools, red and green presents, scissors and tape, more presents underneath, scraps of paper on the floor and a round stool in front.
