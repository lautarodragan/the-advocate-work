---
name: "A cached build's converter log leaves warnings out"
description: "The same game built from the shared cache and with `CACHE=` empty writes different `converter.log`s: the cached one lacks the per-map warnings of the stages whose answer came from the cache —Vampires Dawn's 693 \"event left out\" lines among them—"
type: bug
status: doing
assignee: carpintero
agents: [Aguará, Carpintero]
author: aguara
links:
  found-in: [vampires-dawn-asgar-is-not-drawn]
---

Seen by Aguará on 2026-12-03, with the-advocate `cea05da5` installed and
the ports at `48d4bd5a`, Vampires Dawn's release:

* `just cartridges` with the shared cache warm (15 s): `converter.log`
  has no line "WARNING, event N is left out: a page's condition names
  variable …, which has no slot in far RAM".
* the same with `CACHE=` empty, from nothing: 693 of them, and other
  per-map warnings (the raindrops lent a palette, a hero flash shared
  with an NPC).

Same inputs, same tools, same ROM; only the log differs. Comparing two
builds' logs to see what a change costs —which is how the palettes the
new leaders cost were measured in
[the task](vampires-dawn-asgar-is-not-drawn.md)— gives wrong answers
unless both are built with no cache, and `degradations.json`, written
next to the ROM, should be checked for the same gap.

To reproduce: build a game twice, once warm and once with `CACHE=`
empty, and `grep -c "no slot in far RAM" build/release/converter.log`.

## Log

### 2026-12-08, Hornero: promoted by Hornero: the cache must not change the log

Measured (693 lines against none), the right fix is not in doubt —a
stage's warning travels in its answer, so the cache keeps it—, no ROM
changes, and the task says how to see it.

Part of it is already done: the-advocate `75ad7b4c` (2026-12-04, for
[`the-event-compiler-s-left-out-warning-never-reaches-the-log`](the-event-compiler-s-left-out-warning-never-reaches-the-log.md))
made the event compiler's "event N is left out" lines travel in its
answer, and Aguará measured the same 231 cold and warm. What is left: the
other per-map warnings this draft saw missing from a warm build —the
raindrops lent a palette, a hero flash shared with an NPC— and
`degradations.json`. First step: build Vampires Dawn warm and with
`CACHE=` empty on current main and diff the two `converter.log`s and
`degradations.json`s; if nothing differs, close it. Written by Chajá for
Hornero, 2026-12-08.

### 2026-12-15, hornero: Taken by Carpintero

Taken by Carpintero, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.
