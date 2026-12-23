---
name: "The screen letters' battle missed its commands once in bsnes"
description: "test_screen_letters.py::test_the_battle[bsnes] went red once in a full test game run —the battle did not reach its command window in 1200 frames— and green in six runs after; bsnes starts WRAM with garbage, so it may be the ROM reading memory it never set"
type: bug
game: advocate
status: draft
status-changed: 2026-11-28T00:41:52-03:00
created: 2026-11-28T00:41:52-03:00
author: hornero
links:
  relates: [the-name-box-and-items-screen-test-is-flaky-in-bsnes]
---

Seen by Hornero on 2026-11-28, verifying the-advocate `bb4c4a4c` (the
packing that leaves unchanged generated files alone, which changes no
ROM byte: the nine ports' releases equal `/shared/builds`) with `just
test-game`: `tests/test_screen_letters.py::test_the_battle[bsnes]`
failed with "the battle did not reach its commands" —1200 frames
without `menu_open` and `BA_MODE` at `BA_M_COMMAND`—. snes9x's run of
the same test passed. Right after, the test alone five times and the
whole suite once more were green.

**Why it may matter**: bsnes starts WRAM with garbage and snes9x with
zeros (AGENTS.md, "The rule that holds everything up"), so a battle
that waits on something it never initialised can hang only in bsnes,
and only when the garbage lands on a value that breaks.

**How to reproduce**: not yet. `pytest tests/test_screen_letters.py -k
battle` in a loop, in `test-game/` of the-advocate, under load like a
full suite's; whether bsnes's garbage changes between runs, and how it is
seeded, is the first thing to find out.

## Log

### 2026-11-28, Hornero: seen a second time

Hurón, verifying `huron-gold-palette` with main merged:
`test_screen_letters.py::test_the_battle[bsnes]` failed once with "the
battle did not reach its commands" and passed rerun alone (`--lf`), with
the CPU full of seven agents' suites. Same test, same core, same message
as the first time: it looks like load, not the change.

### 2026-11-28, Cardón: twice in a row under load

Cardón, on `cardon-adeleine-restarts` (Adeleine's restarts and wally's
memo, `689ccac1`): the same test, same core, same message, red in two
consecutive `just test-game --lf` runs while the other games' `just
boot` rounds ran beside it; then green five times alone
(`just test-game tests/test_screen_letters.py -k battle`). The
restarts change no battle timing the test game reaches —its battle
background did not move a golden—, so it is still the flake, but it can
repeat.
