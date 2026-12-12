---
file: raw/canoe_lying_v1.png
id: canoe_lying
variant: v1
kind: canoe
group: object
shows: "a red canoe with a wooden interior, thwarts and one paddle resting across it"
matches_name: yes
canvas: 128x128
object_box: 116x41
squares: 2
orientation: lying
front_on: yes
modes: [detective, cats, christmas]
periods: [today]
places: [beach, forest, camp, flowers, frozenlake]
areas: ["beach:Sea", "forest:Lake", "camp:Lake", "flowers:Canal", "frozenlake:Boat House"]
floors: [water, concrete]
occupancy: sit
backed: no
tall: no
emits_light: no
animated: "no frame files; floats (floatKinds: bobs on water in code)"
casts_shadow: yes
blank_top: no
contains: [red hull, wooden interior and thwarts, one paddle]
contains_other_kinds: []
issues: []
status: draft
review: ""
prompt: "slim red canoe with pointed ends and one paddle lying inside, lying across: pointed ends left and right, two squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A red open canoe lying across two squares, pointed ends, wooden ribs and seats inside and a single wooden paddle laid diagonally across it. No water under it.
