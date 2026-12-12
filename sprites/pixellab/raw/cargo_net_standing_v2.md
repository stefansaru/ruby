---
file: raw/cargo_net_standing_v2.png
id: cargo_net_standing
variant: v2
kind: cargo net
group: object
shows: "an irregular heap of sacks and small crates under a rope net, running down the column"
matches_name: yes
canvas: 192x192
object_box: 101x166
squares: 3
orientation: standing
front_on: yes
modes: [detective, cats]
periods: [today]
places: [ship, ship_vintage]
areas: ["ship:Hold", "ship_vintage:Hold"]
floors: [metal]
occupancy: block
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: no
blank_top: no
contains: [rope net, sacks, small crates]
contains_other_kinds: [crate, sack]
issues: ["crates and sacks drawn under the net: other kinds of the game inside it (8b fault 1)", cargo net is a flat kind (no shadow) but this is a lumpy heap of cargo]
status: draft
review: ""
prompt: "cargo net: a rope net thrown over sacks and boxes, standing down a column: its short end facing the viewer at the bottom, its long top face running up the picture, three squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A lumpier, narrower heap of burlap sacks and small wooden crates held by a rope net, loose net ends trailing at the sides and bottom.
