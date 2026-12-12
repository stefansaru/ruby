---
file: anim/washing_line_standing_v1_f0.png
id: washing_line_standing
variant: v1
frame: 0
kind: washing line
group: object
shows: "a washing line between two posts running top to bottom, clothes pegged on it, a laundry basket and grass"
matches_name: yes
canvas: 192x192
object_box: 60x175
squares: 3
orientation: standing
front_on: yes
modes: [cats]
periods: [today]
places: [rooftops]
areas: ["rooftops:Roofs", "rooftops:Back Yard"]
floors: [roof_tiles, concrete]
occupancy: block
tall: yes
emits_light: no
animated: "yes: 9 frames (f8 returns to f0, loop f0-f7 at 150 ms), anim/washing_line_standing_v1_f0.png, anim/washing_line_standing_v1_f1.png, anim/washing_line_standing_v1_f2.png, anim/washing_line_standing_v1_f3.png, anim/washing_line_standing_v1_f4.png, anim/washing_line_standing_v1_f5.png, anim/washing_line_standing_v1_f6.png, anim/washing_line_standing_v1_f7.png, anim/washing_line_standing_v1_f8.png"
casts_shadow: yes
blank_top: no
contains: [two wooden posts, rope, quilt, clothes, socks, laundry basket, grass patches]
contains_other_kinds: [basket]
issues: [a laundry basket at its foot (fault 1), grass patches under the posts (fault 6), hanging socks could be read as the sock find, "animation: mid-loop the quilt and trousers turn edge-on and look squashed (same on a retry, and on three more tries on 2026-12-12)"]
status: draft
review: ""
---

Two wooden posts, one at the top and one lower down, with a rope between them hung with a patchwork quilt, brown and blue clothes and socks; a wicker laundry basket of clothes beside the lower post, grass patches under each post. First of nine frames: the clothes sway gently side to side while the posts stay still (PixelLab PixMiniMax, 2026-12-12, owner: "small animation for the clothes on the wire").

Retry 2026-12-12 (owner: "one more try"): raw/washing_line_standing_v1.png re-animated three times, 8 frames with the last pinned to the first, with "the hanging clothes swing slightly left and right like pendulums, keeping their full width and shape facing the viewer at every moment; they never turn edge-on; the posts and the line do not move" (high top-down; low top-down, seed 7) and a variant asking them to slide a pixel or two sideways (seed 3). Every try turned the quilt and the trousers edge-on mid-loop, so these frames were kept; contact sheets of the tries are in output/scratch/anim_r5/.
