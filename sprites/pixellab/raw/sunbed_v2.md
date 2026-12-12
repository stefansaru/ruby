---
file: raw/sunbed_v2.png
id: sunbed
variant: v2
kind: sunbed
group: object
shows: a blue and white striped sun lounger with a folded yellow towel on it
matches_name: yes
canvas: 64x64
object_box: 60x51
squares: 1
orientation: front
front_on: yes
modes: [detective, cats]
periods: [today]
places: [beach, flats]
areas: ["beach:Sand", "flats:Roof Terrace"]
floors: [sand, deck]
occupancy: sit
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [striped cushion, white frame, raised back, folded yellow towel]
contains_other_kinds: [towel]
issues: ["a folded towel lies on it: the towel is a kind of its own (8b fault 1)"]
status: draft
review: ""
prompt: "beach sunbed: a flat white frame with a long striped cushion and a raised back end"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A blue-and-white striped lounger on a white frame with a folded yellow towel draped over its middle.
