---
file: borders/brick_yard_wall_col.png
id: border_brick_yard_wall
variant: v1
kind: "low brick yard wall"
group: strip
material: "low brick yard wall"
piece: col
seamless: yes
shows: "the strip along a column, seen from above, made to repeat every 64 px"
matches_name: yes
canvas: 12x64
front_on: yes
tool: create_1_direction_object 973438ad-8ad9-40a7-811f-0ac23d341bb5 frame 5 (raw/s6/5.png)
contains_other_kinds: []
issues: ["shows the brick face, not the coping seen from above"]
status: draft
sources: "prompt: material; seen: shows, issues; code: crop and seams"
---

The low brick yard wall strip of docs/drafts/Borders.md 5.2, piece `col`: the strip along a column, seen from above, made to repeat every 64 px. Transparent background, bold dark outline, light from the upper left. Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
