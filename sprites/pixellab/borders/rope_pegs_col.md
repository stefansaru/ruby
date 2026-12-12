---
file: borders/rope_pegs_col.png
id: border_rope_pegs
variant: v1
kind: "rope on pegs"
group: strip
material: "rope on pegs"
piece: col
seamless: yes
shows: "the strip along a column, seen from above, made to repeat every 64 px"
matches_name: yes
canvas: 4x64
front_on: yes
tool: create_1_direction_object 7291fc28-a484-47fd-aace-1c2e740cdce6 frame 1 (raw/s5/1.png)
contains_other_kinds: []
issues: ["the rope is a faint 1 px line between the pegs"]
status: draft
sources: "prompt: material; seen: shows, issues; code: crop and seams"
---

The rope on pegs strip of docs/drafts/Borders.md 5.2, piece `col`: the strip along a column, seen from above, made to repeat every 64 px. Transparent background, bold dark outline, light from the upper left. Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
