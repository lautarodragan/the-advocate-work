---
name: "El Dorado: characters cut on crowded lines"
description: Crowded maps put more characters on a line than the console draws —nine characters are 36 slivers, past the PPU's 34—, and the ones further back lose columns or vanish; `just objects-per-line <game>` counts them
type: bug
status: todo
status-changed: 2026-11-24T05:14:15-03:00
created: 2026-11-18T01:11:24-03:00
agents: [cardon]
author: mulita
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

* map 4: 11 characters and 42 slivers on cell row 6 (events 3 Gold, 19 Rasen/Akt. Indio 4, 20 Rasen, 21 Rasen, 22 Rasen, 26 Rasen/Akt. Indio 4, 27 Rasen, 33 Rasen, 34 Rasen, 36 Feuer setzen, 51 Wasserschüssel); at the entrance too

How to reproduce: `tests/objects_per_line.py el-dorado` at the root of the ports,
which prints each map's worst lines and the camera X that shows them; the
full report of that day, with captures of a few maps in both cores, is in
`/shared/captures/2026-11-17-objects-per-line/`. Playing, the debug
screen's last page counts the map's frames in `Time over`.

What the report cannot say: whether a line is one the player sees with
everyone on it —a page another switch turns off, people a first scene
sends away—, and what a scene adds later.

## Log

### 2026-11-24, Cardón: to todo

Measured by the sweep (`just objects-per-line`), like its siblings in
`todo` —[ABL's](abl-characters-cut-on-crowded-lines.md), [Book of
Three's](book-of-three-characters-cut-on-crowded-lines.md),
[Zounds'](zounds-characters-cut-on-crowded-lines.md), [Vampires
Dawn's](vampires-dawn-characters-cut-on-crowded-lines.md)—, and taro
already set the way on 2026-11-22 (Book of Three's log): no flicker, the
converter's ways first, a game's patch only if those do not reach, and
that patch is their call. Eight of map 4's eleven are `Rasen`, likely
still tile events. The first step is re-running the sweep at today's main.

### 2026-12-07, Hornero: counted again on main

`tests/objects_per_line.py` again on main (the-advocate `c4f19082`, the
ports `9128d6c0`), against Mulita's of 2026-11-17, now that decorations
are baked into the background and masks: maps over the PPU's line
1 → 1.

* No longer over: none.
* Still over: 4.
* Newly over: none.

The report itself is the command's; its 2026-11-17 folder was deleted.
