---
name: "The Way: the pictures its opening grows are not drawn"
description: "The opening's logos grow from 1% and the title from 75% to 160%; the console does not zoom small pictures, nor show one over 100%, so map 15 is a white screen and map 32 has no title"
type: feature
status: doing
author: tijereta
assignee: calandria
agents: [Calandria]
links:
  found-in: [the-way-ported]
  relates: [the-way-the-mist-pictures-are-not-drawn, pictures-that-grow-by-frames]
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
