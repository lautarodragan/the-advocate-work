---
name: "Four of the runtime's branches only other ports assemble are linted by nobody"
description: "`paint_table` (`painted.s`), `sand_table` (`sandstorm.s`), `SHOW_WINDOW_SLOTS` (`show_window.s`) and `WIDE_VARIABLES > 0` (`number_input.s`), some 3,600 lines, are assembled only by Desert Nightmare, Sunset over Imdahl and Zounds; `just lint` goes over the test game's cartridges only, and no other game's suite runs Goombario"
type: test
game: test-game
status: wishlist
status-changed: 2026-12-01T16:07:49-03:00
created: 2026-12-01T16:03:53-03:00
author: chaja
agents: [Chajá]
links:
  found-in: [the-test-game-lacks-content-abl-s-runtime-branches-need]
  relates: [the-lossy-optimisations-offered-as-decisions]
---

Seen by Chajá on 2026-11-25, on the-advocate `e267b6b3` and the ports
`7403613`, and still so on 2026-12-01 (the-advocate `74ed7cb0`, the ports
`2eb099ad`), when ABL's `tests/tooling/test_linter.py` left and the last
branch only ABL assembled became the test game's `lint` cartridge's.

**What was seen**: Goombario runs only in the-advocate's `just lint`,
over the test game's cartridges. These branches of the runtime are
assembled on what a game has, and no cartridge of the test game —nor,
before, of A Blurred Line— has it, so no linter walks them:

| Symbol | Where, lines | Which ports assemble it |
|---|---|---|
| `paint_table` | `painted.s` (1021) | Desert Nightmare, Sunset over Imdahl |
| `sand_table` | `sandstorm.s` (699) | Zounds |
| `SHOW_WINDOW_SLOTS` | `show_window.s` (1825) | Desert Nightmare |
| `WIDE_VARIABLES > 0` | `number_input.s` (75) | Desert Nightmare |

The lines are the instructions and labels inside each, counted on
2026-11-25 by a throwaway script, as in
[`the-test-game-lacks-content-abl-s-runtime-branches-need`](the-test-game-lacks-content-abl-s-runtime-branches-need.md),
whose table listed them apart, as not part of that move.

**How to see it**: build the test game (`SOUNDFONT=… just -f
test-game/justfile cartridges`) and those ports' (`just cartridges` at the
ports' root), and compare the four symbols in each `.sfc.dbg`
(`name="paint_table"`…): only the ports define them, or give them a
non-zero value.

## Log

### 2026-12-01, Hornero: wishlist, by taro

taro, the same day:

> Supongo que eventualmente necesitaremos tener, en el/los juegos de
> pruebas, todas las versiones posibles de optimizaciones lossy, no?
> Horneado de eventos, panoramas, armado de ventanas custom, etc. Por
> ahora, no vale la pena el esfuerzo.

So it waits, as part of the test game carrying every lossy optimisation
the runtime has —see
[`the-lossy-optimisations-offered-as-decisions`](the-lossy-optimisations-offered-as-decisions.md)—.

### 2026-12-23, Carpintero: What is left of it, in a test

Two of the four are the test game's now, painted maps and `ShowWindow`, and so is `WIDE_VARIABLES`. The sandstorm is
still Zounds' alone. The list is no longer written here: `test-game/tests/test_every_branch_is_assembled.py` in
the-advocate reads every conditional of the runtime and is red on a branch no cartridge assembles, and its `NOT_HERE`
names the ones it lets by, with why: the sandstorm, A Blurred Line's shadow, and a dozen lines on the side of a game
that has none of something. Found while doing
[`the-runtime-s-code-banks-are-nearly-full`](the-runtime-s-code-banks-are-nearly-full.md).
