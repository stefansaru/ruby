---
file: surroundings/edge_snowbank_v2.png
id: edge_snowbank
variant: v2
kind: surrounding
group: surrounding
shows: a wavy horizontal band of snow in white and blue layers
matches_name: yes
canvas: 64x64
object_box: 62x32
squares: n/a
orientation: flat
front_on: yes
modes: []
periods: [today]
places: []
areas: []
floors: []
occupancy: n/a
tall: no
emits_light: no
animated: no
casts_shadow: no
blank_top: no
contains: [snow band]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

A wavy snow bank edge, white on top shading to blue, outlined in dark, 62 by 32; it stops one pixel short of both side edges.

Fix 2026-12-12 (free fixes, Pillow, no PixelLab): filled the transparent left and right columns with the columns beside them so it tiles without a seam.
