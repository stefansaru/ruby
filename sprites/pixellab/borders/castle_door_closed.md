---
file: borders/castle_door_closed.png
id: border_castle
variant: v1
kind: castle wall
group: wall
material: "rough castle blocks, narrow shuttered opening"
piece: door_closed
seamless: yes
shows: "a closed door, shut, standing in the wall; the door slice of a PixelLab tile pasted into wall_row so both edges continue the row"
matches_name: yes
canvas: 64x40
cap_px: 9
wall_height_px: 40
front_on: yes
tool: create_tiles_pro 19a8f9f1-b62e-4d32-9afe-9f3ed57672b2 (raw/castle/)
source: "tile 4, columns 17-47"
contains_other_kinds: []
issues: []
status: draft
sources: "prompt: material; seen: shows, issues; code: assembly and seams"
---

The rough castle blocks, narrow shuttered opening wall class of docs/drafts/Borders.md, piece `door_closed`. a closed door, shut, standing in the wall; the door slice of a PixelLab tile pasted into wall_row so both edges continue the row. Light from the upper left, no dark outline (segmentation mode). Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
