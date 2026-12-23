---
name: The objects-per-line sweep skips the map after one that opens a box
description: Since go_to_map refuses to jump with a message box open, `tests/objects_per_line.py` jumps from map to map without closing the box an arrival opens, and the next map is not counted; in Vampires Dawn about half of them
type: bug
status: done
status-changed: 2026-12-07T16:22:25-03:00
created: 2026-12-07T14:50:00-03:00
author: chaja
assignee: hornero
agents: [Hornero]
links:
  relates: [vampires-dawn-characters-cut-on-crowded-lines, maps-with-more-objects-on-a-line-than-the-ppu-draws]
---

Seen by Chajá on 2026-12-07, at the-advocate `3fc35257` (branch
`chaja-road`, main `b61ff40d` plus a converter fix) and the ports
`95bfd205` (branch `chaja-road`), running `tests/objects_per_line.py
vampires-dawn dooms2` at the root of the ports.

`objects_per_line.py` walks every map of a game in one session, a
`go_to_map` to each start cell after the last. Since today `go_to_map`
refuses to jump with a message box open (`over_a_box`, `games.py`): a map
whose arrival opens a box leaves it open, the jump to the next one raises,
and the sweep records it as an error and starts a new console —so the
maps alternate, one counted, one not—. The log says it, one line per
map: `go_to_map(N) with a message box open on map N-1: close it, or wait
for control, before jumping`.

That day: 531 maps entered, **276 counted**; in Vampires Dawn 219 of 438
not counted, in Dooms2 nearly every other one. So a sweep at today's main
cannot be compared with the 2026-11-17 and 2026-12-07 (c4f19082) ones.

What to do is not in doubt: wait for control, or close the box, before
each jump —as the assignment that brought the refusal says—, or jump with
`over_a_box=True`, since the sweep looks at the OAM and not at the screen
—and say why on that line—.

How to reproduce: `tests/objects_per_line.py --out <dir> vampires-dawn`
at the root of the ports, with any build of today's main; `grep -c
"message box open"` on its output.

## Log

### 2026-12-07, Hornero: promoted and taken

Promoted by Hornero: born of today's `go_to_map` guard, with a fix
not in doubt —the sweep reads the OAM, not the screen, so it jumps with
`over_a_box=True`, as it did before the guard—. Taken by Hornero.

### 2026-12-07, Hornero: done

`tests/objects_per_line.py` jumps with `over_a_box=True`, with why on
the line (the ports, commit after `9e3e9a93`). Run on Vampires Dawn at
main (the-advocate `b1db0d13`): 438 maps entered, 438 counted, no
"message box open" in its output.
