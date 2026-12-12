---
file: borders/sand_fence_row.png
id: border_sand_fence
variant: v1
kind: "slatted sand fence"
group: strip
material: "slatted sand fence"
piece: row
seamless: yes
shows: "the strip along a row, made to repeat every 64 px (a segment cut where it matches itself, widened by repeating flat columns)"
matches_name: yes
canvas: 64x28
front_on: yes
tool: create_1_direction_object 8318692b-6b2f-486f-bb83-ed86656447b3 frame 8 (raw/s4/8.png)
contains_other_kinds: []
issues: ["uneven slats, the repeat is busy", "rises 28 px, over the 16 px a low wall may stand (Borders.md 1)"]
status: draft
sources: "prompt: material; seen: shows, issues; code: crop and seams"
---

The slatted sand fence strip of docs/drafts/Borders.md 5.2, piece `row`: the strip along a row, made to repeat every 64 px (a segment cut where it matches itself, widened by repeating flat columns). Transparent background, bold dark outline, light from the upper left. Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
