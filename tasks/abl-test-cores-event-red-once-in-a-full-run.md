---
name: "ABL's test_cores test_event went red once in a full run"
description: "bsnes drew an empty message box over the event case and snes9x did not; alone the test passes"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-10-17T23:56:00-03:00
agents: [cardon, Carpintero]
author: carpintero
assignee: taro
links:
  relates: [abl-test-cores-big-picture-return-red-once-in-a-full-run, the-test-games-ci-job-went-red-once]
  duplicated-by: [abl-test-cores-big-picture-return-red-once-in-a-full-run]
  found: [the-message-arrow-came-up-a-frame-off-in-bsnes-once]
---

Seen by Carpintero on 2026-10-17, in a full run of ABL's suite on the
branch `carpintero-zounds-events` (the-advocate `5b3c2a9f` before merging
`main`, ports `f2beb59`), with that branch's tools.

`tests/rpgmaker/test_cores.py::test_event` failed: snes9x and bsnes differed
in 31.72% of the pixels, and bsnes's capture had an empty message window
over the bottom of the screen. bsnes starts the WRAM with garbage, so it
says something read memory nobody wrote.

It did not come back: `test_cores.py` alone passed eight times out of eight
on the branch and three on `main` (ports `1d93da4`), and the next full run,
on the merged tree, was green. The branch's one new variable that could be
read before it is written, `twins_here` (direct page), only decides whether
the twin table is walked, and on a map without twins that walk answers "no
twin" anyway; it was not proven to be unrelated.

**How to reproduce it**: `just tests` in `abl/` of the ports, several times;
the captures stay in `tests/snapshots/cores/`.

## Log

### 2026-10-19, Carpintero: seen again

**Seen again** by Carpintero on 2026-10-19, the same way —bsnes drew an
empty box over a black screen, snes9x the tinted map, 89% of the pixels—,
in a full run on the branch `carpintero-faces` merged with `main`
(the-advocate `148d2fe2` plus `b168c362`, ports `bfebe37`), with that
branch's tools and `events` installed from it. Alone, `test_event` passed
twenty times out of twenty on the same tree, and two full runs before the
merge were green. That branch's change only writes the message face, never
reads uninitialised memory: it was not proven to be unrelated either.

### 2026-11-24, Cardón: to todo

Seen three times (2026-10-17, 2026-10-19, and the big picture case of
[`abl-test-cores-big-picture-return-red-once-in-a-full-run`](abl-test-cores-big-picture-return-red-once-in-a-full-run.md),
now a duplicate of this one), all with bsnes drawing a message window
piece snes9x did not. A red in `test_cores.py` is what AGENTS.md says it
means: the ROM reads memory nobody wrote; a bug, nothing to choose. Not
seen in a task since 2026-10-19, so the first step is to make it reproduce
—several bsnes power-ons of those two cases— and then find the read.

### 2026-12-15, hornero: Taken by Carpintero

Taken by Carpintero, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, carpintero: Not reproduced; and the case had stopped looking at map 4

On the-advocate `carpintero-fixes` (tools from `591d23fb`) and ports `carpintero-fixes`, `release` built with them.

**The case had changed under the test.** Since 2026-12-02 `release` boots on the debug map, and `session(None)` leaves the hero in the room with its arrival page held off; `test_event` still called `session(None)`, so for two weeks it compared the debug room in both cores, not map 4's tint. No golden, so nothing showed it. Fixed in ports `34e65cd7`: the case arrives at the game's start first (`cartridges.game_start()`), and the destination map is tinted again. `test_cores.py` green, 10 tests.

**Trying to make it red**, bsnes with `bsnes_entropy` High against one snes9x capture, 240 ticks, each a fresh power-on (`~/scratch/carpintero/fixes/cores-flake/`):

* the room, as the test stood: 40 runs, 0 differ;
* map 4's page, as the case was in October and is again: 40 runs, 0 differ;
* map 4's page with an `abl.srm` beside bsnes's ROM —a real save, and 32 KB of garbage—, 10 each, because until the harness fix of 2026-12-05 (`784c265b`) every bsnes console loaded the previous console's SRAM: 0 differ. (The room with the same: 8 each, 0.)

So in 116 power-ons it did not show. The three sightings (2026-10-17, 10-19 and the big picture's on 10-19) were all in full runs, before that harness fix, which also stopped bsnes keeping every console's `Program` alive; nothing ties them to it beyond the timing, and the runtime has changed a great deal since. Not seen in any task since 2026-10-19.

To testing: with the case looking at map 4 again, the full runs from here on are the measurement; if it shows again, its captures stay in `tests/snapshots/cores/` and this reopens.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
