---
name: "The Way: the pictures its opening grows are not drawn"
description: "The opening's logos grow from 1% and the title from 75% to 160%; the console does not zoom small pictures, nor show one over 100%, so map 15 is a white screen and map 32 has no title"
type: feature
status: done
status-changed: 2026-12-15T02:15:01-03:00
created: 2026-12-10T19:52:19-03:00
author: tijereta
assignee: taro
agents: [Calandria]
links:
  found-in: [the-way-ported]
  relates: [the-way-the-mist-pictures-are-not-drawn, pictures-that-grow-by-frames]
  found: [the-way-the-logo-and-the-title-are-shown-over-black]
---

Seen by Tijereta on 2026-12-10, with the-advocate `c7e52759` (branch
`tijereta-the-way`) and the ports' branch `tijereta-the-way`, next to the
original in Wine (RPG_RT 2015).

**What is seen**: the opening, map 15 ("Opening"), is a white screen in
the port. In RM2k it shows "Crestfallen Studios", "Proudly Presents" and
"Lun Calsari Productions" growing out of a point. On map 32
("E1IntroMap6") the title "The Way" does not show, and the hill picture
that grows to fill the screen stays at half its size. Left the original,
right the port:

![The opening's logo](images/the-way-pictures-that-grow-are-not-drawn/opening-logo.png)
![The title](images/the-way-pictures-that-grow-are-not-drawn/title.png)

**Why**: each is a `ShowPicture` at one zoom and a `MovePicture` to
another, larger one:

* map 15: `CrestfallenlogoWay` 1% → 300% → 1000%, `ProudlyPresents` 1% →
  100%, `WayIntroCreatorof` 1% → 65% → 25%, and `WayLuncalsariProd`
  shown at 700%;
* map 32: `Rhue` 6% → 100%, `E1IntroMap6B` 50% → 100%, `TheWay` 75% →
  90% → 160%, `E1IntroMap6` 67% → 1000%.

The console does not zoom small pictures (the `MovePicture` of another
zoom compiles to nothing: `compile.rs` in rm2k-snes-events, "the console
does not zoom small pictures"). A big one carries a mode 7 texture, but
it is cut from the picture as it was shown, and that is made to shrink.
And a picture over 100% is refused as "only shrinking is done". Since
the fix for
[`a-picture-zoomed-under-a-pixel-stops-the-build`](a-picture-zoomed-under-a-pixel-stops-the-build.md),
the three shown at 1% are a transparent pixel, which is what RM2k draws at
that size. They are never seen grown.

**Reproduce**: `just build` in `the-way/` and `just boot -k the-way` at
the root of the ports. The captures are from
`~/scratch/tijereta/the-way/py/trace.py`, which plays the boot and
saves a frame every 120 ticks.

## Comments

### 2026-12-10, Tijereta: a question for taro

The opening's logos and the title grow by zoom, and the console zooms no small picture and shows none over 100%. Which way?

1. **Shown at the size they end at**: each picture as its last `MovePicture` leaves it, up when it is shown, without growing. The logos and the title are seen, still. It is converter work only, and it is a new divergence: the growth is lost.
2. **Grown by frames**: the picture converted at a few sizes along the move, swapped as it grows. ROM and sprite tiles for each step, and runtime work.
3. **Left as it is**: map 15 white, and map 32 with no title. Nothing to do.

I recommend **1**: it is cheap, and it gives back the logos and the title.

### 2026-12-11, taro: a comment

> (1) now, (2) as a research task.

### 2026-12-11, hornero: Option 1 now, option 2 as research

Option 1 is queued and taken now. Option 2 is the research
[`pictures-that-grow-by-frames`](pictures-that-grow-by-frames.md), in `todo`.

## Log

### 2026-12-11, hornero: taro chose; status set by Hornero

taro's answer is in the comments; status follows it.

### 2026-12-11, hornero: Taken for Calandria

From the-advocate d2e6c40e, ports 5ba72754, book f14c488. Test-game map, if needed: Map0080.

### 2026-12-11, Calandria: Started: enlarging, then which size

Worktrees in `~/scratch/calandria/grow/`, branches `calandria-grow`, from the-advocate `d2e6c40e`, ports `5ba72754`, book `f14c488`. Baseline `release` ROMs of every port built there with the global tools (`d2e6c40e`).

Two commits, as AGENTS.md asks:

1. **Enlarging** (mechanical), `5a9e9ba3`: `enlarge.rs` in rm2k-snes-images. RPG_RT enlarges by repeating pixels; that picture is drawn on RM2k's screen and the screen goes to the console's with the LANCZOS every picture takes. Only a window of the screen is drawn, cut on whole cells of the 5x15 grid that maps onto whole console pixels plus a cell each side, so any window has the pixels the whole screen would: the cost is the window's, not the zoom's. The event compiler gathers pictures up to 2000 %.
2. **Which size** (judgement): `zooms.rs` in rm2k-snes-events settles a picture that grows at the size it is *seen best* at, not where its last move leaves it: The Way's logo is taken to 1000 % fading out after six seconds of growing (at 52 % by then), and the title to 160 % fading out after resting at 90 %. "Seen best" = opacity times its size counted up to what fits RM2k's screen, the last such moment, over the time line RM2k plays (moves cut short by the next, waits). Only for pictures that grow or are shown over 100 %: a shrink from a drawable size is left as it was (mode 7 does it for big pictures with a texture).

### 2026-12-11, Calandria: The mechanical commit's diff, and a third commit from it

Built every port's `release` with the tools of `5a9e9ba3` alone (enlarging) and compared with the baseline: abl, book-of-three, el-dorado, frozen-world and vampires-dawn byte for byte the same; desert-nightmare, dooms2, sunset-over-imdahl, the-way and zounds changed. The pictures newly shown, over 100 %:

* the-way: `cloudsky` (maps 3, 7, 29, 36-38), `forestforeground` (27), `ForestForeground2`/`3` (52, 53), `E1Map10ShadowMap` (44), `blackscreen` at 1000 % (30), `WayLuncalsariProd` (15);
* sunset-over-imdahl: `Townclouds` (58), `ThickWinterMist` (10), `MinigameOverlay` (4);
* dooms2: map 1's `Madhouse`, `Mansion`, `Flashback`, `party`, `Church`, `Beach`, `Death cell`;
* zounds: `Uname` (10).

Most of the-way's and sunset's are laid **over a map the player walks**, and as big pictures they hide it: the map went black under a mist or a foreground, where until now it was seen without it. So a third commit, `11423ef8`: a big picture over 100 % is taken only over black (`over_black`, the rule the small ones already go to the layer by); elsewhere it is not shown, as before. Small ones over 100 % go in the sprites as any.

Settle commit: `0e50adc1`.

Test game: map 80, the greenhouse (the gallery's grass), cases `picture-grows` (the caption 10 % → 150 % → 400 % fading out; seen best at 150 %) and `picture-enlarged` (the gondola at 300 % over a black tint). `tests/test_grown_pictures.py` compares the picture's screen with the map's once it is erased, and the goldens. **Red with the global tools (`d2e6c40e`) on both cores**: 38 pixels differ for the caption (a 16x4 dot at 10 %), 0 for the gondola.

Measured, enlarging (`--release`, a 548x277 picture): the window of the tallest canvas the layer takes (256x1248) costs 0.10 s at 300 %, 0.16 s at 1000 %, 0.13 s at 2000 %; the whole picture enlarged and scaled, as the ≤100 % path does it, is 0.30 s at 300 % and 2.7 s at 1000 % (5480x2770 of RM2k's pixels, 61 MB RGBA and 243 MB of floats for the scale), four times that at 2000 %.

### 2026-12-11, Calandria: The settle's ties, the ports' diff, captures

The ports' `release` with the series built, against the baseline: the settle first chose, of moments that tie, the last; Desert Nightmare's `Hausszene2` (map 170, 320x240, three seconds at 100 % and blown up to 450 % opaque) settled at 450 % and stopped being shown. Now, of the ties, the moment it rests at longest, and of those the last (`zooms.rs`, test `of_the_ties_where_it_rests_longest`). The greenhouse's caption settles at 200 %, a fifth into its fade, where it fills RM2k's screen across.

ROMs that change against the baseline (`release`), and why: abl, book-of-three, el-dorado and frozen-world byte for byte the same.

* **the-way**: map 15's four captions shown (the logo at 58 %, "Proudly Presents" 50 %, "From the creator" 65 %, "A Lun Calsari Production" 89 %); map 32's `Rhue`, `E1IntroMap6B` at 100 % and `TheWay` at 90 %; `blackscreen` at 1000 % over black on map 30; map 47's `Lantern` (100-115-105 %) now a veil, at 115 %; the moves of pictures 3 on maps 40 and 41 done at one size.
* **desert-nightmare**: map 55's `Blut_Wasser` (10 % to 100 % fading to 35 %) drawn into the map at 100 %, where before it hid the map over black.
* **dooms2**: map 1's `Flashback`, over black.
* **sunset-over-imdahl**: map 4's `MinigameOverlay`, over black.
* **vampires-dawn**: `alaine2` (maps 17, 87, common events 3 and 50), its slide done.
* **zounds**: map 10's `Uname`, map 109's `Autorización 2 COn Cuedro`, map 49's `Zounds_Nave_Shadow`, map 15's shrink no longer a fade to black.

Captures, before and after, in `/shared/captures/2026-12-11-the-way-grown-pictures/`. They show the logo over black where the original's screen is white, and the title hiding the hill: both big pictures, the documented divergence; draft [`the-way-the-logo-and-the-title-are-shown-over-black`](the-way-the-logo-and-the-title-are-shown-over-black.md), with a question for taro.

The test game's greenhouse captures the caption only at rest: half transparent, snes9x mixes it a step of green off bsnes on some 3,500 pixels, the same every run.

### 2026-12-11, Calandria: Verified, to testing

Branches: the-advocate `calandria-grow` (from `d2e6c40e`; main has not moved), the book `calandria-grow` (main merged in), and this one. The ports: nothing changed; built and booted on ports main `94095998`.

Run, with the branch's tools (`.local-tools`, `advocate`):

* `just test`: 31 passed. `cargo fmt --all --check`: clean. `SOUNDFONT=…/FluidR3_GM.sf2 just lint`: green.
* `just crate-test` images (30 + 5), events (244 + 3 + 2 + 10), convert (112): all passed.
* `just test-game`, both cores: 1667 passed, 3 red. `test_promenade.py`'s `walking-animated` on both: the greenhouse's tester group moved the pond's phase, which the case did not pin; fixed (`3c43841c`, the walk on the water's period) and its four goldens retaken (`d27e3bd2`), the capture now the same with the hub before and after the greenhouse. `test_storm.py`'s `bsnes-258` ("wrong on frames the banner: 1 of them, from 84"): run again three times, it passed once and failed twice; the one Tijereta saw red and then green on this machine's bsnes (`the-way-the-hero-is-not-drawn-on-e1map1`), intermittent before this branch, not looked into.
* The greenhouse's two cases red with the tools of `d2e6c40e`, green with the branch's.
* The ports' `just build` and `just boot` on main `94095998`: 262 passed.
* ABL's `just tests` from `abl/`: 665 passed, 2 skipped.

Not covered by any test: the settle on the ports' own pictures (only its unit tests, with The Way's numbers, and the captures); `big_anywhere` on a map that is not black (the greenhouse's gondola is over black; no case shows an enlarged one left out); a common event's enlarged big picture left out.

### 2026-12-11, Calandria: main merged, verified again

the-advocate main moved (Carpintero's debug screen on START) and was merged into `calandria-grow` (`b23cf1bf`), with the tools reinstalled from the merge. On it: `just test` 31 passed, `cargo fmt` clean, `just test-game` both cores 1673 passed and only the storm's `bsnes-258` red (Hornero's [`the-storm-s-banner-is-wrong-on-one-frame-in-bsnes-now-and-then`](the-storm-s-banner-is-wrong-on-one-frame-in-bsnes-now-and-then.md)); the ports' `just build` and `just boot` on ports main `5dabb80b`, 262 passed; ABL's `just tests`, 665 passed, 2 skipped.

### 2026-12-11, Hornero: merged to main

Calandria's branches merged into the-advocate and the book. Verified on the merged tree, with its `advocate` installed: `cargo fmt --check`, `just test`, `just crate-test` of images, events and convert, `just lint`, the test game on both cores (1674 passed, the storm's flake green this time), the ports' `just build` and `just boot` (262 passed), ABL's `just tests` (665 passed). Delivered: every game from the ports' root; ABL's ROM is byte for byte the same, so not delivered again.
