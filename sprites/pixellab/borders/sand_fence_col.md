---
file: borders/sand_fence_col.png
id: border_sand_fence
variant: v1
kind: "slatted sand fence"
group: strip
material: "slatted sand fence"
piece: col
seamless: yes
shows: "the strip along a column, seen from above, made to repeat every 64 px"
matches_name: yes
canvas: 8x64
front_on: yes
tool: create_1_direction_object 8318692b-6b2f-486f-bb83-ed86656447b3 frame 9 (raw/s4/9.png)
contains_other_kinds: []
issues: ["wobbly line of slat tops"]
status: draft
sources: "prompt: material; seen: shows, issues; code: crop and seams"
---

The slatted sand fence strip of docs/drafts/Borders.md 5.2, piece `col`: the strip along a column, seen from above, made to repeat every 64 px. Transparent background, bold dark outline, light from the upper left. Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
