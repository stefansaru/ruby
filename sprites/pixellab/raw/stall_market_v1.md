---
file: raw/stall_market_v1.png
id: stall_market
variant: v1
kind: stall
group: object
shows: "a wooden market stall with an orange-and-cream striped cloth awning on four poles, bowls of oranges and lemons on the counter"
matches_name: yes
canvas: 64x64
squares: 1
orientation: front
front_on: yes
modes: [detective, cats]
periods: [today]
places: [cairo, india, festival]
areas: ["cairo:Spice Lane", "india:Tea Stall", "festival:Food Court"]
area_style: market
floors: [cobble, path]
occupancy: block
tall: yes
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains_other_kinds: []
issues: []
status: draft
review: ""
---

A wooden market stall with an orange-and-cream striped cloth awning on four poles, bowls of oranges and lemons on the counter. The area drawing of the stall (market), shown only in
the areas above (areaDrawings, lib/widgets/art.dart); elsewhere the kind keeps its own drawings.
Why: the stall's second drawing is a Christmas stall with garlands, shown in Cairo, India and the Festival (audit 2026-12-14). Made 2026-12-14 (more89), create_1_direction_object, size 64, max_colors 20, top-down, the obj64 prefix of plan.json; check_art.py passes.
