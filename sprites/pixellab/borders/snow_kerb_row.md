---
file: borders/snow_kerb_row.png
id: border_snow_kerb
variant: v1
kind: "kerb of packed snow"
group: strip
material: "kerb of packed snow"
piece: row
seamless: yes
shows: "the strip along a row, made to repeat every 64 px (a segment cut where it matches itself, widened by repeating flat columns)"
matches_name: yes
canvas: 64x24
front_on: yes
tool: create_1_direction_object 74cfeb45-c606-4f70-ae20-a3428a02ee10 frame 12 (raw/s2/12.png)
contains_other_kinds: []
issues: ["rises 24 px, over the 16 px a low wall may stand (Borders.md 1)"]
status: draft
sources: "prompt: material; seen: shows, issues; code: crop and seams"
---

The kerb of packed snow strip of docs/drafts/Borders.md 5.2, piece `row`: the strip along a row, made to repeat every 64 px (a segment cut where it matches itself, widened by repeating flat columns). Transparent background, bold dark outline, light from the upper left. Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
