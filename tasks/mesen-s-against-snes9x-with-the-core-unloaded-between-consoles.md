---
name: "mesen-s against snes9x, with the core unloaded between consoles"
description: "ABL's test_cores.py leaves mesen-s out because it dragged state from one console to the next; that was measured while the harness never unloaded a core, which it does since 2026-12-05"
type: test
game: abl
status: todo
status-changed: 2026-12-05T23:40:32-03:00
created: 2026-12-05T01:27:03-03:00
author: tijereta
links:
  found-in: [the-test-game-s-msu-effects-break-bsnes-late-in-the-suite]
---

Seen by Tijereta on 2026-12-05, doing
[`the-test-game-s-msu-effects-break-bsnes-late-in-the-suite`](the-test-game-s-msu-effects-break-bsnes-late-in-the-suite.md).

ABL's `tests/rpgmaker/test_cores.py`, in the ports, explains why mesen-s
is not the third core: its four cases gave zero against snes9x run alone
and 38,775 and 52,892 pixels in `walking` and `close-400` run one after
the other, because "a libretro core is not unloaded between one
`retro.Console` and the next". Until 2026-12-05 the harness called
`retro_init` again over a core that still had the previous game, without
`retro_unload_game` or `retro_deinit`; on the-advocate `tijereta-msu` it
unloads the game and deinitialises the core before every new load
(`_tenant` in `rm2k-snes/harness/rm2k_snes_harness/retro.py`), and
`test_cores.py`'s docstring now says the measure predates that.

Not measured: whether the four cases, one after the other, still differ
on mesen-s with the harness unloading.

## Log

### 2026-12-05, Hornero: promoted to todo

A measurement whose premise changed today. Measure; whether mesen-s then joins test_cores.py, at what suite time, goes to taro.
