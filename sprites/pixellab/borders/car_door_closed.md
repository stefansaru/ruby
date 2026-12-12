---
file: borders/car_door_closed.png
id: border_car
variant: v1
kind: car wall
group: wall
material: "train car partition, mahogany panelling, sliding door"
piece: door_closed
seamless: yes
shows: "a closed door, shut, standing in the wall; the door slice of a PixelLab tile pasted into wall_row so both edges continue the row"
matches_name: yes
canvas: 64x40
cap_px: 4
wall_height_px: 40
front_on: yes
tool: create_tiles_pro 4dc7b45c-2f49-4c6a-bf04-71866b6845e4 (raw/car/)
source: "tile 4, columns 21-45"
contains_other_kinds: []
issues: ["a hinged-looking panel door with a glass pane; reads as the sliding door only by context"]
status: draft
sources: "prompt: material; seen: shows, issues; code: assembly and seams"
---

The train car partition, mahogany panelling, sliding door wall class of docs/drafts/Borders.md, piece `door_closed`. a closed door, shut, standing in the wall; the door slice of a PixelLab tile pasted into wall_row so both edges continue the row. Light from the upper left, no dark outline (segmentation mode). Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
