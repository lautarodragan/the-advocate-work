---
name: "A picture whose tone moves under the screen's flash leaves two or three colours of the map wrong"
description: "By reading: a small picture's palette is built over the first sixteen entries of pal_buf, where the screen's flash keeps the map's colours from one frame to the next; in a game whose background starts under entry 16 those go up as the picture's"
type: bug
status: draft
status-changed: 2026-12-25T07:54:41-03:00
created: 2026-12-25T07:54:41-03:00
author: calandria
links:
  found-in: [the-screen-s-flash-leaves-the-black-around-abl-s-map-311-black]
---

By reading, on 2026-12-25, at the-advocate `calandria-flash`; not seen, and not reproduced.

The screen's flash builds the map's colours in `pal_buf` on its odd frame and uploads on the even one. `pic_palette`, in `runtime/picture.s`, builds a small picture's sixteen in the first sixteen of the same table, on every frame its tone moves, and `pic_tick` runs before `flash_tick`: on the even frame it lands in between. It is what `flash_direct` did in [`the-screen-s-flash-leaves-the-black-around-abl-s-map-311-black`](the-screen-s-flash-leaves-the-black-around-abl-s-map-311-black.md). The comment on `pic_tick` in `runtime/boot.s` sees only the case of both on one frame.

It takes a `MovePicture` that changes the picture's tone under a `FlashScreen`, in a game whose `CGRAM_BASE` is under 16: 13 in A Blurred Line. The test game's is 16, so it cannot show it.

A fix: `pic_palette` leaves a mark, and `flash_tick`'s even frame redoes the background when it finds it, as it does with `tint_ready`.
