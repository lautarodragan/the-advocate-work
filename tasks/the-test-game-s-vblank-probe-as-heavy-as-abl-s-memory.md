---
name: "The test game's vblank probe, as heavy as ABL's memory"
description: "ABL's test-vblank measures the heaviest vblanks a real game gave —the memory's sepia, a window over the layer above, the arrow's colours, the water—; the test game's terrace measures the same window code lighter. A scene that stacks the same load, proven by going red on the runtime before the 2026-11-15 fix, lets ABL's cartridge go"
type: test
game: test-game
status: done
status-changed: 2026-11-30T06:50:05-03:00
created: 2026-11-29T21:03:59-03:00
assignee: hornero
agents: [aguara]
author: hornero
links:
  part-of: [abl-s-test-cartridges-become-test-game-cases]
  relates: [a-transparent-message-keeps-the-layer-above, the-test-game-a-transparent-box-over-a-scrolling-panorama]
---

ABL's `test-vblank` cartridge —`--vblank-probe`, case `vblank-memory`,
`tests/rpgmaker/test_vblank_budget.py` in the ports— walks A Blurred
Line's memory: map 4's sepia, then maps 5 and 6 with their message
windows without background over tiles of the layer above, the arrow's
colours and the ChipSet's water. On 2026-11-15 those vblanks ran past
their end on the console, green in every golden
([`a-transparent-message-keeps-the-layer-above`](a-transparent-message-keeps-the-layer-above.md)).

The test game's `test-vblank` —the terrace, map 9, `tests/test_terrace.py`
in the-advocate— measures the same window code over a scrolling panorama,
walkers and rain, but without a tint, without layer-above tiles under the
box and without animated water: lighter.

taro chose, on 2026-11-29, to move it with proof
([`abl-s-test-cartridges-become-test-game-cases`](abl-s-test-cartridges-become-test-game-cases.md)):

> Vamos con eso: creemos un test case que ponga a prueba todo eso, igual que el recuerdo de ABL, tal cual sugeriste. Apuntemos a eliminar todos los cartuchos de ABL (excepto release, obvio, y eventualmente release y debug separados).

**What to do**: a test game scene —the terrace loaded, or a map next to
it— that stacks the memory's load in one vblank: a tint, message windows
without background over layer-above tiles, the arrow's colours, animated
water; and a test that asks of the probe what ABL's asks (`MARGIN`). It is
proven as heavy if it goes **red on the runtime before the 2026-11-15 fix**,
as ABL's did (62 frames late). If it is, ABL's `test-vblank` cartridge, its
case and `test_vblank_budget.py` go. If it cannot be made red, that is
written here with what was tried, and ABL's stays.

## Comments

## Log

### 2026-11-29, Aguará: the grove, map 43

From the-advocate `fc1845ae` and the ports `876295f0`, branches
`aguara-vblank-twin`; scratch in `~/scratch/aguara/vb/`.

The terrace could not take the load: it is flattened —its panorama is
BG2 in mode 3—, so it has no layer above for a box to carry. So a map of
its own, the grove, map 43: a strip of grass along the top with the hero
and two walkers, a pond of the ChipSet's animated water below, and over
it a canopy of the Exterior's round crowns —upper tiles 4, 5, 10 and 11,
above the hero in ChipSet 1— set as a chessboard of 2x2 blocks. A
parallel page tints sepia at once, the memory's (100, 60, 0) with
saturation 0, and shows six boxes without their window, three at the
bottom and three in the middle. The guide's "Grove", and the case `grove`
on `test-vblank`.

**The layer above was never carried in the test game**: a cartridge
whose boxes type a colour bakes nothing (`Text::of` in rm2k-snes-mapdata's
`layer_text.rs`), and common event 2, `Escapes`, typed `\c[2]Escapes\c[0]`,
which every cartridge carries. `test_escapes.py` says the colour is done
since 2026-10-20 and only `\$`, `\_` and `\q` are dropped, so the colour
went from that box: with it `test-vblank` assembles `layer_text_on` and the
`TEXT_INK_ENTRY = 0` side. `release` still types colours —the tester's
`colours`, on the meadow— and keeps the old look; the grove's goldens are
therefore `test-vblank`'s. The converter: "map 43: under a message without
its background, 2 colour(s) of the layer above give way to the text's
inside the cells with letters" —the copies' path, as on A Blurred Line's
map 5, but with two colours giving way where map 5 gave none—.

**Measured on main's tools** (the global ones, the-advocate `fc1845ae`),
the window's writes per frame, `VBLANK_WRITES_LINE`: the grove, 445
frames, the worst on line 258 —15 frames there, `VBLANK_WRITES_END`
exactly—, on snes9x and bsnes; the terrace, 578 frames, the worst on 255.
A Blurred Line's memory, when the fix was made: 257.

Map 18 was taken first and moved to 43: Hornero handed out 17, which is
the forest, and 18 is Carpintero's; 43 is past every range handed out,
and Hornero wrote it in the brief.

### 2026-11-29, Aguará: red on the runtime before the fix

The fix is the-advocate's `7f2a0ae2`, and its parent `ce69b86f` carries
the probe already. `7f2a0ae2` does not revert on today's runtime —three
files in conflict, two weeks of the ceiling, the second chance and
`show_window.s` on top—, and the tools of `ce69b86f` predate
`advocate export`, so the test game was built in two halves: the RM2k
files with today's `advocate export` (the binary format does not move),
then `ditto unpack` and `rm2k-snes-cartridges test-vblank` of a worktree
at `ce69b86f` (`just install-local` of every Rust project there, the
runtime its own), with today's `advocate.toml` plus `[paths] build`. The
old converter bakes the grove the same: `layer_text_on`, "2 colour(s) of
the layer above give way". That ROM was run by today's harness through a
stand-in `build/advocate.json` naming it, and `test_grove.py`'s probe test
without its `VBLANK_FORCED_N` lines, which that runtime has not.

| runtime | frames with window writes | worst line | past 258 | past 261 |
|---|---|---|---|---|
| `ce69b86f`, before the fix, snes9x | 437 | 269 (screen line 7) | 41 | 20, on screen lines 2, 5, 6 and 7 |
| `ce69b86f`, bsnes | 437 | 269 (screen line 7) | 41 | 20, on screen lines 2, 5, 6 and 7 |
| `fc1845ae`, main, snes9x and bsnes | 445 | 258 | 0 | 0 |

A Blurred Line's memory gave 62 frames on the screen's lines 0 to 7, over
its 34 boxes; the grove's six give 20, about twice as many per box. So
**red**, and ABL's cartridge goes.

### 2026-11-29, Aguará: the ceiling's test moves with it

ABL's `test-vblank` had a second user: `test_window_wait_ceiling.py`,
which fills the vblank with `VBLANK_STALL` at 251 and asks that the boxes
still go up, under forced blank past `WAIT_CEILING`, on snes9x and on the
audit core. It moved into `test_grove.py` on the grove (snes9x, bsnes and
the audit core). Shown red with the ceiling jumped over —a `jmp
no_ceiling` at the ceiling's check in `runtime/vblank.s`, built with this
worktree's `advocate`, not committed—: on all three, "the scene did not
end with the vblank full: 0 boxes, msg_state 1, msg_upload 1, msg_waited
255", the first box never opening, as ABL's was red.

### 2026-11-29, Aguará: what changed, and verified

- the-advocate `aguara-vblank-twin`: `206e24fc` the Escapes box without
  its colour and its golden; `178e9438` the grove, its case, the guide's
  entry, `test_grove.py`, `test_hub.py`, the READMEs and `advocate.toml`;
  `b9acac77` the two goldens.
- the ports `aguara-vblank-twin`: `fe446c07` ABL's `test-vblank`, its case
  `vblank-memory`, `test_vblank_budget.py` and `test_window_wait_ceiling.py`
  gone; `tests/README.md` and `test_display_accesses.py`'s docstring.
- the book `aguara-vblank-twin`: `a445306`, the progress page and the
  emulators' page.

Run: the test game's whole suite with this branch's `advocate` (no Rust
changed: the global tools' binary, rebuilt locally only for the red
proof), 251 passed, 7 skipped; `just lint` at the root green, now over
`layer_text_on` and `TEXT_INK_ENTRY = 0` in `test-vblank`; the root's
Python tests, 31 passed. ABL: `advocate build --list` without
`test-vblank`, `release` still 367 cases; `just cartridges` and
`tests/tooling` with the global tools, 153 passed. ABL's whole suite
was not run: the change only takes a cartridge and two tests away.

The goldens, side by side with ABL's memory under the sepia and the
escapes golden before and after: `/shared/captures/2026-11-29-vblank-twin/`.

Nothing to install: no Rust changed, and the runtime is not touched.

What it does not cover: the console's timing; a tint that changes while
the boxes are typed (the memory's does not either); a camera that moves
under the box.

### 2026-11-30, Hornero: merged and done

Merged into main with the other groups of the move; taro looked at the
captures: "Las vi todas. All good."
