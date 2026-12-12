---
file: raw/cargo_net_standing_v1.png
id: cargo_net_standing
variant: v1
kind: cargo net
group: object
shows: "a tall heap of wooden crates and sacks under a brown rope net, running down the column"
matches_name: yes
canvas: 192x192
object_box: 121x184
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
contains: [rope net, wooden crates, sacks, barrel]
contains_other_kinds: [crate, sack, barrel]
issues: ["crates, sacks and a barrel drawn under the net: other kinds of the game inside it (8b fault 1)", "cargo net is a flat kind (no shadow) but this is a tall heap of cargo, not a flat net"]
status: draft
review: ""
prompt: "cargo net: a rope net thrown over sacks and boxes, standing down a column: its short end facing the viewer at the bottom, its long top face running up the picture, three squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

A three-square column of stacked wooden crates, sacks and a barrel bound under a coarse rope net with loose rope ends at the sides. It reads as a pile of crates, so a player could take it for crates rather than a net.
