---
file: borders/picket_fence_row.png
id: border_picket_fence
variant: v1
kind: "white picket fence"
group: strip
material: "white picket fence"
piece: row
seamless: yes
shows: "the strip along a row, made to repeat every 64 px (a segment cut where it matches itself, widened by repeating flat columns)"
matches_name: yes
canvas: 64x35
front_on: yes
tool: create_1_direction_object fa54794c-7ae5-4085-87c1-3d70f5f263d0 frame 0 (raw/s1/0.png)
contains_other_kinds: []
issues: ["rises 35 px, over the 16 px a low wall may stand (Borders.md 1)"]
status: draft
sources: "prompt: material; seen: shows, issues; code: crop and seams"
---

The white picket fence strip of docs/drafts/Borders.md 5.2, piece `row`: the strip along a row, made to repeat every 64 px (a segment cut where it matches itself, widened by repeating flat columns). Transparent background, bold dark outline, light from the upper left. Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
