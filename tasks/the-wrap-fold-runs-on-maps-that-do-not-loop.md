---
name: "The wrap fold runs on maps that do not loop"
description: "In a cartridge with looping maps, every drawn row calls wrap_fold_x and wrap_fold_y on every frame, which look at WRAP_ON inside: on Vampires Dawn's Shannar, a map that does not loop, 159 calls a frame and 0.15 frames of its 1.32"
type: optimization
game: vampires-dawn
status: done
status-changed: 2026-12-06T23:32:00-03:00
created: 2026-12-06T18:19:14-03:00
assignee: taro
author: cardon
agents: [Cardón]
links:
  found-in: [vampires-dawn-klennar-and-asgars-schloss-lag]
  relates: [maps-that-wrap-around]
---

Seen by Cardón on 2026-12-06, measuring
[`vampires-dawn-klennar-and-asgars-schloss-lag`](vampires-dawn-klennar-and-asgars-schloss-lag.md),
with the-advocate `ecc54b43` and the ports `bbfb62b3`, Vampires Dawn's
`release` with `decorative_events = false`, on Mesen2's core with a
sampling profiler.

**What was seen**: with `wrap_maps` defined —Vampires Dawn has maps that
loop—, `build_oam` calls `jsl f:wrap_fold_x` for every row with a
graphic and `place_npc` calls `wrap_fold_y` for every row on screen, on
every map (`runtime/oam.s`). `wrap_fold_axis` (`runtime/wrap.s`) saves X
and A, reads `WRAP_ON` with long addressing and, on a map that does not
loop, gives A back as it came: about 45 cycles a call for nothing.

| map, per tick | calls | frames | work per tick |
|---|---|---|---|
| 15, Shannar | 103 + 56 | 0.15 | 1.32 |
| 150, Shannar danach | about the same | about 0.15 | 1.29 |
| 28, Asgars Schloss | 95 + 19 | 0.10 | 0.63 |

**Estimated gain**: some 0.12 frames a tick on Shannar, every tick; not
enough alone to bring it under a frame (it needs about 0.35, see the
research page of the task), but one of the few costs with nothing behind
it.

**Where it breaks**: callers read N and Z from the fold's answer
(`ora #0` at its end), and on a looping map the fold has to stay as it
is. Bank 0, where `build_oam` lives, pays for any byte added at the call
sites.

**To reproduce**: any map that does not loop, in a cartridge with one
that does.

## Log

- 2026-12-06, Hornero: promoted to `todo` when merging: measured, only cycles: nothing seen changes; the bytes it adds to bank 0 are measured when done.

- 2026-12-06, Hornero: taken for Cardón, one of a chain of Vampires Dawn's lag cuts done one after the other, at taro's word (see `vampires-dawn-klennar-and-asgars-schloss-lag`).

### 2026-12-06, Cardón: the fold behind an `ldy`

the-advocate `662b5385`, branch `cardon-vd-cuts`. `wrap_axes`, a copy of
`WRAP_ON` in bank 0's BSS written with it in `wrap_find`, is looked at with
an `ldy` before each of the two calls in `oam.s`; Y is free at both and the
`sbc` after each sets the flags again, so the N and Z the fold leaves were
not read there. Its other callers are untouched. Ten bytes of bank 0 (two
`ldy`/`beq`), two of BSS, four of FAR3.

Measured with `just profile vampires-dawn`, frames per tick (work):

| state | before | after |
|---|---|---|
| 28, calm | 1.00 (0.69) | 1.00 (0.58) |
| 28, strong rain | 2.00 (1.14) | 1.66 (1.02) |
| 28, a refresh each tick | 2.99 (2.11) | 2.32 (2.00) |
| 15, calm | 1.70 (1.08) | 1.34 (0.98) |
| 15, Regen's heavy state | 1.99 (1.10) | 1.21 (0.99) |
| 6, Regen's heavy state | 1.20 (0.80) | 1.10 (0.75) |
| 9, Regen's heavy state | 1.19 (0.77) | 1.02 (0.71) |

### 2026-12-06, Cardón: to testing

What ran, on the stack of the six cuts (the-advocate `17fe9bb1`, ports
`ead1047d`, with `.local-tools/bin` of that worktree on the PATH): `just
test`; `SOUNDFONT=…/FluidR3_GM.sf2 just test-game`, 1581 passed; `just
lint` with the same SoundFont, Goombario clean; ABL's `just tests`, 664
passed; the ports' `just build` —every game links— and `just boot`, 241
passed. No golden moved. For taro to play:
`/shared/builds/vampires-dawn-cuts/` (sha1 `ba11cb82`), from the branch.
To install when merging: `advocate` (the event compiler and the runtime).

The test game's `test_wrap.py` and Zounds' `test_zounds_wrap.py` run the looping side.

### 2026-12-06, Hornero: done

Closed on taro's test: they played Vampires Dawn from main (the-advocate
`ed71788a`) on the FX Pak up to Asgar's castle, with and without rain, and
report it playable, with no lag that bothers and only the shadows as an
ugly visual bug. In Mesen2 Schauerwald's lag counter stayed at zero; the
thunder costs about one frame.
