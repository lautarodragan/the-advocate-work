---
name: "The storm's banner stays on screen after it is erased, at stall 260 on bsnes"
description: "test_storm.py's stall 260 on bsnes: with one arrival timing the banner and its colours stay drawn after BAND_KIND goes to none, for good; red on every run with the loads' polling, green with a Wait before the case's jump"
type: bug
game: test-game
status: doing
author: huron
assignee: huron
agents: [Hurón]
links:
  found-in: [a-map-load-still-decompresses-inside-its-tick]
  relates: [the-storm-s-banner-is-wrong-on-one-frame-in-bsnes-now-and-then]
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
