---
file: raw/blackboard_standing_v2.png
id: blackboard_standing
variant: v2
kind: blackboard
group: object
shows: "redrawn narrow: 40 px wide, 120 tall, down one column"
matches_name: yes
canvas: 128x128
object_box: 40x120
squares: 2
orientation: standing
front_on: yes
modes: [detective, cats, christmas]
periods: [today]
places: [school, school_xmas]
areas: ["school:Classroom", "school_xmas:Classroom"]
floors: [wood]
occupancy: block
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [green board, wooden frame, chalk ledge]
contains_other_kinds: []
issues: []
  - "drawn upright facing the viewer, not lying down a column (fault 4)"
  - "a metal bucket added beside it (prop)"
status: draft
---

A school blackboard lying down the column seen from above: a dark green board in a wooden frame, a chalk ledge with a stick of chalk along its right side, no writing. Not on an easel. Fix round 4 (2026-12-12): redrawn; the old picture is in replaced/.

Redraw round 6 (2026-12-12, narrow): the old picture was wider than its one column (docs/Art.md 13); this one is 40 px wide and 120 tall (1-direction object, 128 canvas), prompt as before plus "narrow: exactly one board column wide, at most 60 px wide, running from the top of the picture to the bottom, lying on the floor, not upright, not wider than one column". The old picture is replaced/blackboard_standing_v2_r6.png.
