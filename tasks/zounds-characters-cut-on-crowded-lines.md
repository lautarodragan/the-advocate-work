---
name: "Zounds: characters cut on crowded lines"
description: Crowded maps put more characters on a line than the console draws —nine characters are 36 slivers, past the PPU's 34—, and the ones further back lose columns or vanish; `just objects-per-line <game>` counts them
type: bug
status: todo
status-changed: 2026-11-24T05:14:16-03:00
created: 2026-11-18T01:11:24-03:00
author: mulita
agents: [cardon]
links:
  found-in: [maps-with-more-objects-on-a-line-than-the-ppu-draws]
---

Seen by Mulita on 2026-11-17 with the ports' `just objects-per-line`, at
the-advocate `7dab7d82` and the ports `e87e936` (branch
`mulita-objects-per-line`), from
[`maps-with-more-objects-on-a-line-than-the-ppu-draws`](maps-with-more-objects-on-a-line-than-the-ppu-draws.md).

The console fetches at most 34 slivers of 8 pixels per line; every
character is a 32x32 object, four slivers, so **nine characters on a line
go over** and the ones with the highest OAM index —the ones further back—
are cut, a column or whole. The worst line of each map, under the camera
that shows the most, on a new game with every switch off, after entering
with a teleport:

* map 183: 15 characters and 55 slivers on cell row 22 (events 10 Object 1, 36 Object 4, 37, 38, 39, 40, 41, 42, 43, 44, 45 Object 4, 46 Object 4, 48 Object 3, 52 Object 4, 53 Trabajador)
* map 75: 11 characters and 44 slivers on cell row 7 (events 7, 12, 23, 27, 33, 34, 43, 44, 48, 108, 109)
* map 65: 9 characters and 36 slivers on cell row 19 (events 1 Reja, 2 Reja, 3 Reja, 4 Reja, 13 Reja, 14 Reja, 15 Reja, 16 Reja, 31 Switch)

How to reproduce: `tests/objects_per_line.py zounds` at the root of the ports,
which prints each map's worst lines and the camera X that shows them; the
full report of that day, with captures of a few maps in both cores, is in
`/shared/captures/2026-11-17-objects-per-line/`. Playing, the debug
screen's last page counts the map's frames in `Time over`.

What the report cannot say: whether a line is one the player sees with
everyone on it —a page another switch turns off, people a first scene
sends away—, and what a scene adds later.

## Log

### 2026-11-24, Cardón: to todo

As its siblings —[ABL's](abl-characters-cut-on-crowded-lines.md), [Book of
Three's](book-of-three-characters-cut-on-crowded-lines.md), [Desert
Nightmare's](desert-nightmare-characters-cut-on-crowded-lines.md), all
`todo`—: measured by the sweep, and taro set the way on 2026-11-22 (no
flicker; the converter's ways first; a game's patch is their call). Three
maps; the first step is the sweep again at today's main.

### 2026-12-07, Hornero: counted again on main

`tests/objects_per_line.py` again on main (the-advocate `c4f19082`, the
ports `9128d6c0`), against Mulita's of 2026-11-17, now that decorations
are baked into the background and masks: maps over the PPU's line
3 → 3.

* No longer over: none.
* Still over: 65, 75, 183.
* Newly over: none.
* With the hero on the line: 109, 165 → 109, 165.

The report itself is the command's; its 2026-11-17 folder was deleted.
