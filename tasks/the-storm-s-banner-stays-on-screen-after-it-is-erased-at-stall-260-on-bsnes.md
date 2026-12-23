---
name: "The storm's banner stays on screen after it is erased, at stall 260 on bsnes"
description: "test_storm.py's stall 260 on bsnes: with one arrival timing the banner and its colours stay drawn after BAND_KIND goes to none, for good; red on every run with the loads' polling, green with a Wait before the case's jump"
type: bug
game: test-game
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-15T08:27:52-03:00
author: huron
assignee: taro
agents: [Hurón]
links:
  found-in: [a-map-load-still-decompresses-inside-its-tick]
  relates: [the-storm-s-banner-is-wrong-on-one-frame-in-bsnes-now-and-then]
  found: [a-band-leaving-late-after-a-full-vblank-on-two-more-paths]
---

Seen by Hurón on 2026-12-15, verifying the merged tree of
[`a-map-load-still-decompresses-inside-its-tick`](a-map-load-still-decompresses-inside-its-tick.md),
with the-advocate's branch `huron-loads` at `9d2c079d`.

**What fails**, every run:
`tests/test_storm.py::test_the_band_and_the_box_keep_their_colours_on_every_frame[bsnes-260]`:

    AssertionError: stall 260: wrong on frames the box after the banner: 299 of them, from 317

Two frames after the banner is erased —`BAND_KIND` none, `BAND_SLOT` 0—
it is still drawn, and the box under it keeps the banner's colours, until
the end of the test:

![bsnes, stall 260, 60 frames after the erase](images/the-storm-s-banner-stays-on-screen-after-it-is-erased-at-stall-260-on-bsnes/bsnes-260.png)

snes9x and the other stalls pass.

**Why it is not only the polling's**: with the loads' polling (a load
inside a fade counts its frames as the fade's black ticks, so the storm is
reached a few frames earlier) it is red; with the polling turned off by
hand it is green; and with the polling on and a `Wait` of 1, 2 or 3 before
the case's `Teleport` (`cases/storm.json`) it is green again. So it is one
alignment of the arrival against the stalled vblanks that leaves the band
on, the family of
[`the-storm-s-banner-is-wrong-on-one-frame-in-bsnes-now-and-then`](the-storm-s-banner-is-wrong-on-one-frame-in-bsnes-now-and-then.md),
where the stall of 258 went wrong on one frame one run in five. bsnes-only,
so likely memory read before it is written.

**To reproduce**: `just test-game -k "test_storm and bsnes-260"` on
`huron-loads`.

## Log

### 2026-12-15, hornero: Promoted to todo

Promoted by Hornero: reproduced on every run with its case and its stall, bsnes-only so most likely memory read before it is written, and the fix is the banner going away as RM2k does; nothing to choose. It blocks pushing huron-loads: that branch turns it red in CI.

### 2026-12-15, hornero: Taken by Hurón

Given to Hurón, who found it, on top of the-advocate's local main (huron-loads merged with the three batches, aea9b284): the merged tree's chain is green but for this case. Its fix is what lets huron-loads be pushed.

### 2026-12-15, Hurón: the cause, and the fix on huron-storm

**The cause.** Not memory read before written: red with `bsnes_entropy`
at None too. With a box up, the band's leaving happens in
`band_with_window`, which `flush_video` runs after the arrow and the box's
typing. With the vblank filled to line 260 that point falls on line 1 or
2 every frame (a temporary probe of `vblank_probe` at the gate, not
committed), so the window's tables, built again only "while the vblank
lasts, or the next one", were never built (`BAND_MSG` stuck at 1 from the
erase on), and `band_hide`'s write of palette 0 and the ink landed on the
screen's lines, which bsnes does not take: the banner stayed, and the
box's text in the band's ink. The loads' polling only moved the arrival;
before it the erase came on a frame that still fit.

**The fix** (the-advocate `dc2d6352`, branch `huron-storm` from main
`aea9b284`): `band_msg_tables`, from `flush_video` first thing with a
window up, does the band's hide (`BP_HIDE`: palette 0, channel 5 given
back) and the tables' rebuild there, where a window's opening asks for its
own. With the rebuild alone the banner went and the ink stayed wrong (108
pixels of text); both are needed. 4 bytes in bank 0 (the `jsl`), the
rest in `FAR4`.

**Not covered**: a band taken off by a pick or by a window it cannot
share (`lose` in `band_with_window`) still leaves late, and
`band_vblank`'s tables with no box have the same "next one"; no test
fills a vblank for those.

**The older task**
([`the-storm-s-banner-is-wrong-on-one-frame-in-bsnes-now-and-then`](the-storm-s-banner-is-wrong-on-one-frame-in-bsnes-now-and-then.md)),
stall 258: not the same cause. That one was channel 5's address
rewritten across the HDMA's line-0 read while the band was up, fixed by
Tijereta in `face_channel`; this one is the band leaving. Its stalls (258
and the rest) stay green with this fix: `test_storm.py -k bsnes` 10 runs
in a row, 50 of 50.

### 2026-12-15, Hurón: verified, to testing

On `huron-storm` at `dc2d6352` (main `aea9b284` has not moved), with its
`advocate` from `install-local`: `just test-game -n 6` with FluidR3, both
cores: 1742 passed, 55 skipped, 1 xfailed, none red; `just lint` green
(the `lint` cartridge's bank 1 still 10 B: this touches bank 0 and FAR4);
`just test` 31 passed; the ports' `just boot` 269 passed; ABL's `just
tests` 659 passed. No golden moved. The ports need no branch: nothing
of theirs changed.

### 2026-12-15, hornero: Merged and verified

Merged into main and pushed (the-advocate dc2d6352, ports 814eebb4, docs fa480c1). The loads' merge with the three batches went through the whole chain (just test, lint, rust tests, the test game on both cores with the patched bsnes, the ports' boot, ABL's suite): green but for the storm at stall 260, which Hurón's dc2d6352 fixed on top with main unmoved and its own full run green (test game 1742 passed, boot 269, ABL 659).

### 2026-12-15, hornero: What is left

Left a draft for the two paths Hurón named as still uncovered: a-band-leaving-late-after-a-full-vblank-on-two-more-paths.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
