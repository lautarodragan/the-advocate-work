---
name: "A teleport's fade lasts the map load longer than RPG_RT's"
description: "On the test game's window and promenade the console's teleport fade is 3 and 6 hardware frames longer than RPG_RT's 67: the map load inside the black runs no ticks but takes frames"
type: bug
assignee: hornero
status: draft
status-changed: 2026-11-30T10:44:45-03:00
created: 2026-11-30T10:44:45-03:00
agents: [mulita]
author: mulita
links:
  found-in: [the-move-walking-and-pictures]
  relates: [teleport-takes-three-frames-too-many]
---

Seen by Mulita on 2026-11-30, doing
[`the-move-walking-and-pictures`](the-move-walking-and-pictures.md), in the
test game, the-advocate `mulita-move2`, `release` in snes9x.

**What is seen**: a `Teleport` to the same map, with its default fade, lasts
from the first darker frame to the first back at full brightness:

| map | RPG_RT 2015 (Wine, 60 fps video) | ROM, ticks | ROM, hardware frames |
|---|---|---|---|
| window, 32 (20x15, a panorama) | 67 | 67 | 70 |
| promenade, 31 (40x40, flowers, five characters) | — | — | 73 |

and the whole lap, step to step, 158 in RPG_RT and 161 frames on the
window. In ticks the ROM is RPG_RT's to the tick —`test_teleport_against_rm2k.py`
asserts that—; the difference is the map load, which runs inside the black
without running the clock and takes hardware frames. A Blurred Line's map 16,
where [`teleport-takes-three-frames-too-many`](teleport-takes-three-frames-too-many.md)
measured it in frames, gave 67: its load took none.

**How it was measured**: the tester's `laps` (the window's runner: twelve
steps right, `Wait 15`, `Teleport` to the same cell, four laps), counting
the console's `frame_count` and then `ticks` with the same marks as the
test; the promenade's number is the same runner put on the promenade at
(20, 25), counted in frames only. RPG_RT's, as the test's docstring says,
on the window only.

**Not known**: whether it matters to see —three to six frames of black—,
and what in the load takes them on these maps and not on ABL's 16 (the
window's panorama, the promenade's size). It is a question for taro if the
fix costs anything: the load could be split across the fade's black frames,
or the fade could start its ramp up counting from the end of the load.
