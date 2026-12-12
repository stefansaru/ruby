---
file: borders/bush_line_row.png
id: border_bush_line
variant: v1
kind: "bush line (forest edge)"
group: strip
material: "bush line (forest edge)"
piece: row
seamless: yes
shows: "the strip along a row, made to repeat every 64 px (a segment cut where it matches itself, widened by repeating flat columns)"
matches_name: yes
canvas: 64x29
front_on: yes
tool: create_1_direction_object 74cfeb45-c606-4f70-ae20-a3428a02ee10 frame 0 (raw/s2/0.png)
contains_other_kinds: []
issues: ["rises 29 px, over the 16 px a low wall may stand (Borders.md 1)"]
status: draft
sources: "prompt: material; seen: shows, issues; code: crop and seams"
---

The bush line (forest edge) strip of docs/drafts/Borders.md 5.2, piece `row`: the strip along a row, made to repeat every 64 px (a segment cut where it matches itself, widened by repeating flat columns). Transparent background, bold dark outline, light from the upper left. Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
