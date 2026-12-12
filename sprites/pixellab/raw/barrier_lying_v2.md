---
file: raw/barrier_lying_v2.png
id: barrier_lying
variant: v2
kind: barrier
group: object
shows: a red and cream striped barrier bar on two grey posts with concrete feet and amber warning lamps on top
matches_name: yes
canvas: 192x192
object_box: 124x88
squares: 3
orientation: lying
front_on: yes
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
contains: [striped bar, two posts, concrete feet, two amber warning lamps]
contains_other_kinds: []
issues: ["two amber warning lamps on top of the posts: a light source on a kind that is not a light (8b fault 2)"]
status: draft
review: ""
prompt: "red and white striped barrier on two posts, lying across: its long front side facing the viewer, its length running left to right, three squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A straight red-and-cream striped bar between two grey posts on square concrete feet, each post topped by a round amber warning lamp. Front-on and clean; only the lamps break the rule.
