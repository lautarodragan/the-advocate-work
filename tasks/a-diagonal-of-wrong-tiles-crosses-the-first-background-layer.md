---
name: "A diagonal of wrong tiles crosses the first background layer"
description: "In The Frozen World's intro (map 10) and Vampires Dawn's map 66 a staircase of 8x8 cells, one column further each row, shows the wrong tile in BG1: black in Frozen World, a dull purple in Vampires Dawn. Mesen's tilemap viewer shows it in the tilemap itself"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-20T21:18:40-03:00
assignee: taro
author: taro
agents: [Carpintero]
---

taro, 2026-12-20, with Mesen captures:

> Un bug viejo, que me llamó la atención recientemente. En The Frozen World, durante la intro, hay una línea recta de tiles negros. En su momento lo ignoré (siempre estuvo así), pero recientemente vi lo mismo en Vampires Dawn y me llamó la atención. En el screenshot de TFW están ocultas todas las capas menos BG1. Los de VD tienen ambas versiones: uno con todas las capas (que, igualmente, solo tienen algo BG2 y la capa de objetos), y otra en la cual el ShowText no está y la capa de objetos está oculta. En la de VD la línea no es de tiles negros. Adjunto también otras dos de VD, un screenshot y el Tilemap según Mesen, en el mismo frame.

* [The Frozen World, map 10 "Town Stopped", hero at (31, 39), BG1 alone](images/a-diagonal-of-wrong-tiles-crosses-the-first-background-layer/frozen-world-map-10-bg1-only.png)
* [Vampires Dawn, map 66 "Verwandlung 3", hero at (9, 8), every layer](images/a-diagonal-of-wrong-tiles-crosses-the-first-background-layer/vampires-dawn-map-66-all-layers.png)
  and [without the message nor the objects](images/a-diagonal-of-wrong-tiles-crosses-the-first-background-layer/vampires-dawn-map-66-bg-only.png)
* [Another frame](images/a-diagonal-of-wrong-tiles-crosses-the-first-background-layer/vampires-dawn-map-66-other-frame.png)
  and [Mesen's tilemap at that frame](images/a-diagonal-of-wrong-tiles-crosses-the-first-background-layer/vampires-dawn-map-66-tilemap-mesen.png):
  the staircase is in the tilemap, and breaks where the 32-column halves meet.

## Log

### 2026-12-20, carpintero: Reproduced, and the cause

Reproduced in the ports' harness at the-advocate `cb9c33a0`, ports `0219b7e7`:
Frozen World's intro, played from the title tapping A, reaches map 10 at
tick 3271 and its camera pans up and to the left; by tick 3700 BG1's
tilemap has a staircase of zero words —the black cell— one per row.

Traced frame by frame (VRAM diffed each frame): each zero lands on the
frame a row **and** a column come in together, at the cell where the two
cross. `stream_map` builds the rows first (`one_row`, then `one_column`,
in `runtime/map_window.s`), so the row is built for the columns the
window held *before* the step, `[win_col - 4, win_col + 60)` of the old
`win_col`; when the window steps left, the new column's slot is, in that
row, the cell 64 columns to the right —past Frozen World's 80-cell-wide
map, so empty—. `push_strips` (`runtime/vblank.s`) uploads the columns
first and the rows after, so the stale cell of the row overwrites the
column's right one. Nothing rewrites that slot until the window comes
round again. Stepping right is harmless: the new column's cell is in the
row's range with the same map column.

The panorama has the same shape: `pano_tick` (`runtime/pano.s`) builds
its row before its column —"The rows first: a column is built for the
ring's rows as they are."— and `pano_vblank` uploads the column first;
Vampires Dawn's map 66 shows its panorama, which scrolls on both axes, so
there the wrong cell is another piece of the panorama, a dull purple.

`git blame`: the order of `stream_map` is `0f704142` (2026-09-29), of
`push_strips` `9997bf27` (2026-09-22, the spare strips) and before that
`3fc8060b` (2026-09-02); the panorama's order is from its own commit. Nobody
chose the upload order for the crossing: the comment in `pano_tick` shows
the column was meant to be the right one there, and the upload undid it.

### 2026-12-20, carpintero: The fix, and two tests red before and green after

Correction to the entry above: the panorama's order is from `a67ce9c5`
(2026-10-05), and the map's rows-before-columns is as old as the moving
window, `3fc8060b` (2026-09-02); `0f704142` only split it into `one_row`
and `one_column`.

The fix, in the-advocate, branch `carpintero-diagonal`: **build the
columns before the rows**, in `stream_map` (`runtime/map_window.s`) and in
`pano_tick` (`runtime/pano.s`). The uploads stay as they were, columns
first and rows last, so the row —now built for the window's columns after
their step, right everywhere— is the one left at the crossing; the column,
built for the rows before theirs, has the row that left at that slot,
which the row covers. Changing the build order and not the upload order
also covers what goes past the map's left edge (a row built with the new
`win_col` writes it empty), BG3's shades, a painted map's strips and a
looping map's, which are built inside `build_column` and `build_row` and
uploaded in the same order.

Tests, in the test game:

* `test_camera.py::test_the_window_follows_the_camera_going_up_and_left`,
  a new tester case `camera-fast-diagonal` (the patchwork, the hero
  walking up and to the left 24 cells, through walls, at speed 6). Red at
  `cb9c33a0`: 23 wrong cells, the staircase; green with the fix. It found
  a harness race too: control can come back on the tick that built the
  last row, before its vblank, so `window_after` now waits one tick more
  before reading the VRAM (the old cases never ended on such a tick).
* `test_carousel.py::test_the_panorama_s_ring_holds_the_panorama`: the
  carousel's panorama scrolls 8 px a frame on both axes, and the test
  compares every cell of the ring in VRAM against the panorama's tilemap,
  leaving out the strips still waiting for their vblank. Red at
  `cb9c33a0`: 31 cells, one a row, a step to the right each; green with
  the fix. snes9x only: bsnes's core exposes no VRAM.

The carousel's golden had the staircase baked in (1088 pixels, a
diagonal of 8x8 cells and no other difference): it changes, in a commit of
its own.

### 2026-12-20, carpintero: Verified, and to taro

Branches, `carpintero-diagonal` in both repos, on `cb9c33a0` and
`0219b7e7` (neither `main` moved meanwhile):

* the-advocate: `087dcf37` the fix and the two tests, `d2dc1e4d` the
  carousel's golden.
* ports: `92419530` ABL's `panorama-255-b` golden: one 8x8 cell of the
  bridge's water at the top left, 18 pixels, the crossing's stale cell.
  At that shot every cell of the ring in VRAM is the panorama's tilemap's
  (checked cell by cell with the carousel test's check, on ABL's session).

What ran, with this branch's `advocate` (`just install-local .local-tools
advocate`):

* `just test`: 41 passed. `just lint`: exit 0.
* `SOUNDFONT=…/FluidR3_GM.sf2 just test-game`: 2527 passed, 8 skipped,
  1 xfailed (with the new carousel golden; before it, only
  `test_what_it_looks_like` of the carousel was red, on both cores).
* Ports, from the root, `just boot` (builds every game): 326 passed.
* ABL, `just tests`: 659 passed, 2 skipped, 1 failed —the
  `panorama-255-b` golden above—; with it replaced, `--lf` 1 passed.
* By hand, with the ports harness: The Frozen World's intro at tick 3700
  on map 10 and Vampires Dawn's map 66 after 400 ticks, before and after.
  Both staircases gone; in Frozen World's tilemap the only zeros left are
  the three slots past the map's right edge.

Captures, before and after, in `/shared/captures/2026-12-20-bg1-diagonal/`.

What no test covers: a map's window crossing a row and a column while
going **down** and left (the same path as up and left, the test walks
up); the shades' BG3, a painted map's and a looping map's strips, which
follow the same order but no case moves one diagonally; the console
itself. Not a finding but worth knowing: ABL's harness has its own
`wrongly_drawn_cells` that reads the VRAM as soon as control comes back,
the same race `window_after` had in the test game; it can only make a
test red, never hide a bug, and none of ABL's is.

To install when merging: `advocate` (the runtime only; no Rust changed).

### 2026-12-20, hornero: In main, verified

Merged and pushed. Verified on the merged tree with its tools installed: `just test` 41 passed,
`just lint` green, the thirteen ports build, `just boot` 326 passed, ABL 660 passed, the test game
2527 passed. Every ROM differs from main's, as a change to the runtime's streaming does. Not
delivered to `/shared/builds/` (taro paused new work on 2026-12-20).

### 2026-12-22, hornero: Seen by taro, and closed

taro, in chat, of The Frozen World's intro:

> True! Eso anda bien.

Vampires Dawn's map 66 was not mentioned.
