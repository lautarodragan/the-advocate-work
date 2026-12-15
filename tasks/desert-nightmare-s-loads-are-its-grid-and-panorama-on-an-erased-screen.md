---
name: "Desert Nightmare's loads are its grid and panorama on an erased screen"
description: "A door in Desert Nightmare adds some 20 frames of black to what RM2k shows, and none of it can go into the fade's black ticks: its doors erase the screen and its teleports show the next map with the cut"
type: refactor
game: desert-nightmare
status: draft
author: huron
links:
  found-in: [a-door-that-shows-the-screen-after-its-jump-still-carries-the-maps-bytecode, a-map-load-still-decompresses-inside-its-tick]
---

Seen by Hurón on 2026-12-15, measuring
[`a-door-that-shows-the-screen-after-its-jump-still-carries-the-maps-bytecode`](a-door-that-shows-the-screen-after-its-jump-still-carries-the-maps-bytecode.md)
and [`a-map-load-still-decompresses-inside-its-tick`](a-map-load-still-decompresses-inside-its-tick.md),
with the-advocate `2fe65e74` (branch `huron-loads`) and the ports
`8cbbbdba`, in snes9x.

**What was seen**: Desert Nightmare's real doors are `EraseScreen`,
`Wait`, `Teleport`, `ShowScreen`. 55 of them, walked into, add a mean of
20.5 frames and up to 27 (map 114's door 3) to what RM2k takes; a load
requested like `go_to_map` adds 19.9 on average, up to 30 (map 48). Its
teleports show the next map with the cut, and a screen erased by an event
ends the teleport's fade on the load's own tick, so **there are no black
ticks after the load**: the polling that puts a load's frames into those
ticks (`LOAD_POLL` in `runtime/enter_map.s`) does nothing here, and the
carried tail of `a-door-that-…` took about one frame off. In a Mesen2
profile of one load (map 114 to map 1), 12.7 frames, 12 of them the grid's
stream and the panorama's (`lz2_grid`, `pano_unpack`).

So what is left of a Desert Nightmare door is the load's own speed: the
streams, the panorama's tiles, the sprites.

**To reproduce**: `just build` in `desert-nightmare/`, and
`~/scratch/huron/loads/doors.py` (or any plain door of the game), counting
hardware frames from the first step into the door to control on the other
map, minus the ticks.
