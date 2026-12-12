---
file: borders/low_stone_wall_row.png
id: border_low_stone_wall
variant: v1
kind: "low dry-stone wall"
group: strip
material: "low dry-stone wall"
piece: row
seamless: yes
shows: "the strip along a row, made to repeat every 64 px (a segment cut where it matches itself, widened by repeating flat columns)"
matches_name: yes
canvas: 64x28
front_on: yes
tool: create_1_direction_object f21f3070-58d0-47b8-a411-3455ba0413fd frame 8 (raw/s7/8.png)
contains_other_kinds: []
issues: ["rises 28 px, over the 16 px a low wall may stand (Borders.md 1)"]
status: draft
sources: "prompt: material; seen: shows, issues; code: crop and seams"
---

The low dry-stone wall strip of docs/drafts/Borders.md 5.2, piece `row`: the strip along a row, made to repeat every 64 px (a segment cut where it matches itself, widened by repeating flat columns). Transparent background, bold dark outline, light from the upper left. Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
