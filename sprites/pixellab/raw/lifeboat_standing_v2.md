---
file: raw/lifeboat_standing_v2.png
id: lifeboat_standing
variant: v2
kind: lifeboat
group: object
shows: "redrawn narrow: 56 px wide, 110 tall, down one column"
matches_name: yes
canvas: 128x128
object_box: 56x110
squares: 2
orientation: standing
front_on: yes
modes: [detective, cats]
periods: [today]
places: [ship, ship_vintage]
areas: ["ship:Deck", "ship_vintage:Deck"]
floors: [deck]
occupancy: sit
tall: no
emits_light: no
animated: "no frames (floats: BoardLife bobs it)"
casts_shadow: yes
blank_top: no
contains: [orange hull, white rim, grey-white thwarts, two orange and white lifebuoys on the sides, bow at the bottom]
contains_other_kinds: []
issues: []
  - "two lifebuoys on its sides read as the swim ring kind (fault 1, minor)"
status: draft
review: ""
---

An orange lifeboat seen from above with a white rim, four pale seats across and its bow at the bottom. Two orange and white lifebuoys hang on its left and right sides.

Redraw round 6 (2026-12-12, narrow): the old picture was wider than its one column (docs/Art.md 13); this one is 56 px wide and 110 tall (1-direction object, 128 canvas), prompt as before plus "narrow: exactly one board column wide, at most 60 px wide, running from the top of the picture to the bottom, lying on the floor, not upright, not wider than one column". The old picture is replaced/lifeboat_standing_v2_r6.png.
