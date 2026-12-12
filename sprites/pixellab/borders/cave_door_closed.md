---
file: borders/cave_door_closed.png
id: border_cave
variant: v1
kind: cave wall
group: wall
material: "rough cave rock"
piece: door_closed
seamless: yes
shows: "a closed door, shut, standing in the wall; the door slice of a PixelLab tile pasted into wall_row so both edges continue the row"
matches_name: yes
canvas: 64x40
cap_px: 7
wall_height_px: 40
front_on: yes
tool: create_tiles_pro d3221f0b-1681-4ddf-a3e7-f74e221335e5 (raw/cave/)
source: "tile 4, columns 23-45"
contains_other_kinds: []
issues: []
status: draft
sources: "prompt: material; seen: shows, issues; code: assembly and seams"
---

The rough cave rock wall class of docs/drafts/Borders.md, piece `door_closed`. a closed door, shut, standing in the wall; the door slice of a PixelLab tile pasted into wall_row so both edges continue the row. Light from the upper left, no dark outline (segmentation mode). Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
