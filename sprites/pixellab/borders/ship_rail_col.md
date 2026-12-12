---
file: borders/ship_rail_col.png
id: border_ship_rail
variant: v1
kind: "ship's rail"
group: strip
material: "ship's rail"
piece: col
seamless: yes
shows: "the strip along a column, seen from above, made to repeat every 64 px"
matches_name: yes
canvas: 7x64
front_on: yes
tool: create_1_direction_object e9a9dbd2-151c-454f-98a6-5d5552f6118f frame 13 (raw/s3/13.png)
contains_other_kinds: []
issues: []
status: draft
sources: "prompt: material; seen: shows, issues; code: crop and seams"
---

The ship's rail strip of docs/drafts/Borders.md 5.2, piece `col`: the strip along a column, seen from above, made to repeat every 64 px. Transparent background, bold dark outline, light from the upper left. Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
