---
name: "The test game draws almost every frame it runs"
description: "Only `Session.run` asks the cores not to draw the ticks before its last; `until`, `advance` and every `console.run` of the test game's helpers draw, so a core that skips the frames nobody looks at —snes9x, and bsnes since its frame skip patch— saves about 2% of the test game's CPU"
type: optimization
game: [test-game]
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-15T07:49:39-03:00
author: carpintero
agents: [Carpintero]
assignee: taro
links:
  found-in: [bsnes-draws-every-frame-of-the-suites]
---

Measured by Carpintero on 2026-12-15, doing
[`bsnes-draws-every-frame-of-the-suites`](bsnes-draws-every-frame-of-the-suites.md),
at the-advocate `79a4ebb9` (branch `carpintero-suites`, main merged).

**What was seen**: with bsnes skipping the frames it is told nobody will
look at, 3000 frames of the test game's release in batches of eight with
the last drawn cost 4.70 s of CPU against 6.96 s drawing them all. But the
whole test game, `pytest tests -n 8`, cost 5181 s of CPU with the patched
core and 5287 s without it: 2%. The harness only says `draw=False` in
`Session.run(ticks)`, for every tick but the last
(`rm2k-snes/harness/rm2k_snes_harness/session.py`); `Session.until`,
`until_control`, `walk_until_blocked`, `advance()` with its default, and
the test game's own helpers in `play.py` and `battle.py`, which call
`console.run(n)`, draw every frame. ABL's harness and the boot of the
other games skip more (`console.py`'s `_one_frame`, `games.py`'s walks).

**What it would take, not measured**: `until` and its kind draw only when
the condition is looked at with a screen —most read the WRAM, and a test
that captures after them draws the frame it captures—; `Console.frame`
already refuses a screen that was not drawn, so a helper that skips one
too many goes red instead of showing an old frame. The same in the test
game's `console.run` loops that wait for a byte.

**How to see it**: the numbers above come from
`~/scratch/carpintero/suites/time_tg.sh` and `bench_bsnes.py`, with
`BSNES_CORE` at a bsnes built with and without
`rm2k-snes/harness/cores/bsnes-frame-skip.patch`.

## Log

### 2026-12-15, hornero: Promoted to todo

Promoted by Hornero: measured with its numbers and its files, the fix (draw only the frame a condition or a capture looks at) is in no doubt and Console.frame already refuses an undrawn screen, and nothing seen or heard changes; it only saves suite CPU.

### 2026-12-18, Carpintero: done with the suites' time

Done in [`the-suites-take-considerably-less`](the-suites-take-considerably-less.md): `Console.unseen` around the way to each case, and `Session.until` undrawn unless it says `seen`. The evidence that nothing is looked at less is in its log.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
