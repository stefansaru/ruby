---
file: borders/float_line_row.png
id: border_float_line
variant: v1
kind: "float line"
group: strip
material: "float line"
piece: row
seamless: yes
shows: "the strip along a row, made to repeat every 64 px (a segment cut where it matches itself, widened by repeating flat columns)"
matches_name: yes
canvas: 64x6
front_on: yes
tool: create_1_direction_object 7291fc28-a484-47fd-aace-1c2e740cdce6 frame 4 (raw/s5/4.png)
contains_other_kinds: []
issues: ["floats only 6 px tall; the rope between them is hardly visible"]
status: draft
sources: "prompt: material; seen: shows, issues; code: crop and seams"
---

The float line strip of docs/drafts/Borders.md 5.2, piece `row`: the strip along a row, made to repeat every 64 px (a segment cut where it matches itself, widened by repeating flat columns). Transparent background, bold dark outline, light from the upper left. Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
