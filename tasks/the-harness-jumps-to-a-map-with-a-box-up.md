---
name: "The harness jumps to a map with a message box up"
description: "`go_to_map` forces a door's fade from outside even while a box is open, and the map loads under it: the window's tiles and the face's palette break, in a capture that looks like a bug of the game"
type: bug
status: done
status-changed: 2026-12-07T08:32:44-03:00
created: 2026-12-07T07:37:11-03:00
author: hornero
assignee: hornero
agents: [Hornero]
links:
  relates: [vampires-dawn-lights-and-shadows-over-the-hero, a-teleport-from-a-parallel-page-under-an-open-box]
---

Seen on 2026-12-07 in `map-399-18-55-before-after.png` of
`/shared/captures/2026-12-07-vd-shades/` (Cardón's): Vampires Dawn's
Wald12 (map 399) with Asgar's box "Asran ... How long have I been gone
from here now ?" over it —the map's tiles in the window's top, the face
in the window's palette, two lines mixed—. The text is `EV0058` of map
225, Asran, an autorun on arrival: the captures jumped from 225 to 399 in
a row, and the harness's `go_to_map`
(`rm2k-snes/harness/rm2k_snes_harness/session.py` in the-advocate) writes
`fade_map`, `entry_x`, `entry_y` and `fade` from outside without looking
at whether a box is up. In RM2k a door cannot be crossed with the same
page's box open. taro saw it only in the capture, not playing.

**What to do** (taro's, 2026-12-07): `go_to_map` refuses with a box up,
with an assertion that says which, so a capture or a test that jumps
there fails instead of drawing a broken frame that looks like a bug.

## Log

### 2026-12-07, Hornero: opened in todo

At taro's word in the chat: "me parece bien implementar eso en el
go_to_map".
