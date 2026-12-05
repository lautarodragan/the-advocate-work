---
name: "A veil over mode 1: the layer above in BG2"
description: "36 Vampires Dawn maps have a veil (fog, clouds) in BG2 and go flattened whatever it costs: 30 put more than ABOVE_LOST_MAX on the wrong side of the hero, up to 55,585 pixels, Schauerwald among them. A way with the ground in BG1 at 4 bits, the layer above in BG2 and the veil in BG3 —the veiled way's layout— would draw what goes above the hero to the pixel, at the cost of the ground's colours under the fog"
type: feature
game: vampires-dawn
status: queued
assignee: cardon
author: cardon
agents: [Cardón]
links:
  found-in: [what-a-map-does-when-its-planes-do-not-fit]
  relates: [masks-for-the-chipsets-tiles-above-the-hero]
---

Found by Cardón on 2026-12-04, weighing ideas for
[`what-a-map-does-when-its-planes-do-not-fit`](what-a-map-does-when-its-planes-do-not-fit.md)
at the-advocate `f3247938` and the ports `8ea6b97f`. The research:
[What a map does when its planes do not fit](https://lautarodragan.github.io/the-advocate-docs/research/2026-12-04-what-a-map-does-when-its-planes-do-not-fit.html).

**What is seen**: on Schauerwald (maps 8 and 10) and every map whose veil
is drawn in BG2 ("is its veil, drawn in BG2 at half over the map" in the
converter's log), what goes above the hero is flattened into BG1, each
8x8 cell wholly in front of the characters or behind them. A veil leaves
the layer above no layer, and mode 1 puts a panorama —the veil, here— in
BG3 behind everything, so the converter goes flattened however much it
loses. In the release build of that day, of the 36 such maps:

* over 10,000 pixels on the wrong side of the hero: 91, 166, 179, 181,
  347, 372, 373, 395;
* 2,000 to 10,000: 1, 8, 10, 62, 133, 161, 170, 247, 319, 381, 384, 456;
* 1,024 to 2,000: 184, 266, 267, 268, 269, 270, 352, 380, 383, 385.

**The way**: mode 1, the ground alone in BG1 at 4 bits, the layer above in
BG2 at 4 bits, the veil in BG3 at 2 bits, blended at half as `veil.s`
does for the `veiled` way. It is that way's layout, `panorama_veil` (the
book's `internals/vram.md`), with BG2's 576 tiles holding the layer above
instead of a panorama, and BG1 holding the ground alone, fewer tiles than
the flattened map the `veiled` way puts there.

**What it costs**: the ground's colours, at 4 bits —Vampires Dawn's maps
keep some 55 of 100-odd in mode 1—, under a fog at half that hides much
of it; the veil's at 2 bits, as on the six `veiled` maps today. That is
taro's to judge by eye, so a prototype on 8, 10 and 179 first. Whether
each map fits next to its veil is the converter's to say: their
flattened grounds have 144 to 485 distinct 8x8 cells.

## Log

### 2026-12-05, Hornero: promoted, queued for Cardón

taro chose it, as a prototype for them to judge by eye on maps 8, 10 and
179. It waits for the masks, which touch the same files in Wally.
