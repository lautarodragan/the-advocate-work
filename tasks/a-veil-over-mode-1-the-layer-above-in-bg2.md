---
name: "A veil over mode 1: the layer above in BG2"
description: "36 Vampires Dawn maps have a veil (fog, clouds) in BG2 and go flattened whatever it costs: 30 put more than ABOVE_LOST_MAX on the wrong side of the hero, up to 55,585 pixels, Schauerwald among them. A way with the ground in BG1 at 4 bits, the layer above in BG2 and the veil in BG3 —the veiled way's layout— would draw what goes above the hero to the pixel, at the cost of the ground's colours under the fog"
type: feature
game: vampires-dawn
status: doing
assignee: Cardón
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

## Comments

### 2026-12-05, Cardón: a question for taro

What there is to decide: whether the veil over mode 1 is worth taking further,
having seen it in `/shared/captures/2026-12-05-veil-over-mode-1/` (GIFs of the
hero walking 8, 10 and 179, today's build on the left, the prototype on the
right).

What it gains: the hero goes under the trees to the pixel, instead of the
8x8 cells flattened leaves above or below him.

What it costs, measured:

* **The fog.** At 2 bits the veil has four colours a tile: in the
  prototype it comes out in hard bands with dark outlines where today it
  is a soft cloud. It is what is seen first.
* **The ground's colours.** At 4 bits a tile, the screen shows about half
  the 15-bit colours it does today (map 8: 535 → 275 in the open, 204 →
  133 under the thick fog; map 10: 646 → 335, 227 → 169). Under the fog
  the difference is hard to see; in the open it shows as flatter grass.
* **Which maps.** 22 Vampires Dawn maps would take it. Five whose ground
  is too big at 4 bits beside a whole veil stay flattened, **179 among
  them** (322 units of ground against the 128 the layout leaves).

Options:

1. **Drop it.** The masks (`decorations-above-the-hero-as-masks-behind-bg1`)
   already put the opaque decorations over the hero to the pixel; what
   is left is the chipset's own upper layer, at 8x8 cells.
2. **Take it, with the veil at 2 bits as it is.**
3. **Take it only where the fog is thin**, keeping flattened where the
   veil is what is seen most.

Recommendation: **1**. The fog at 2 bits is a loss everyone sees at once,
on a map where the fog is the point, to fix something only seen when the
hero stands at the edge of a tree; and the masks already cover most of
what was wrong there. If taro still sees the trees cut on 8 or 10 after
the masks, option 3 is the one I would try next.

### 2026-12-05, Hornero: an opaque grey in the prototype's fog

taro, on 2026-12-05, looking at the captures: on 179 they see no difference
(expected: it stays flattened). On 8 and 10 the fog gets worse, and what is
worst is one tone of it that is not translucent: an opaque grey
(`#7b7b7b` in `after-map10-bsnes-000.png`, 3722 pixels of that frame,
along the bands' edges), almost black in the darker ticks (176, 220). The
rest of the fog looks right at a glance; the banding shows more when dark.

Not measured yet, a hypothesis from the prototype's code: BG3 alone is on
the main screen and the map on the subscreen, with CGADSUB add-and-halve
(`BG3_MATH = $44` in `runtime/veil.s`). Where the subscreen pixel is
transparent the console does not halve: it adds the fixed colour, and the
veil shows at full strength. A ground pixel at colour 0 of its 4-bit
palette would be that. If so, it is a bug of the prototype, not a cost of
the idea, and the fair comparison is with it fixed.

## Log

### 2026-12-05, Hornero: promoted, queued for Cardón

taro chose it, as a prototype for them to judge by eye on maps 8, 10 and
179. It waits for the masks, which touch the same files in Wally.

### 2026-12-05, Cardón: started, a prototype on its own branch

From the-advocate `31b82fff` and the ports `8ea6b97f`, branches
`cardon-veil-mode1`, apart from the masks. The way:

* **Wally** (`veil_way` in `layers.rs`): a veil's map that flattened puts
  more than `ABOVE_LOST_MAX` on the wrong side of the hero, and whose veil
  has no holes, is converted in mode 1 as `Way::Mode1` converts a map with
  a panorama —the ground at 4 bits in BG1, the layer above at 4 bits in
  BG2—, with the veil as that panorama, at 2 bits in BG3. The layers come
  over black and not flattened, kept for it as `Drawn::veil_layers`. If no
  layout of mode 1 holds the ground, it stays flattened.
* **mapdata**: such a record is mode 1's with the veil's bit and a new bit
  6, "the veil is this panorama, in BG3"; it makes the cartridge assemble
  `veil.s`'s part for a veil in BG3, with an empty `veil3_table` if no map
  has a veil over a panorama.
* **runtime** (`veil.s`): bit 6 sets `VEIL_BG3` without a `veil3_table`
  record, so the veil is blended as a veil in BG3 is —BG3 alone on the
  main screen while it is up, the rest on the subscreen—, its colours stay
  out of the tint, and `veil3_load` skips it: its tiles and tilemap are the
  panorama's, which `pano.s` loads and scrolls in mode 1.

### 2026-12-05, Cardón: the prototype built, a question for taro

the-advocate `70aa422e` on `cardon-veil-mode1` (Wally, mapdata and
`veil.s`, all marked PROTOTYPE, no tests). A layout of its own,
`WINDOW_PANORAMA_M1_VEIL`, gives the layer above 256 tiles and the veil
1024 2-bit ones, which leaves the ground 128 units. Vampires Dawn: **22
maps** go over to it (8, 10, 62, 91, 133, 161, 166, 184, 247, 266, 267,
269, 319, 347, 352, 373, 380, 381, 383, 384, 385, 456), **5 stay
flattened** for lack of room (170, 179, 181, 372, 395). 179 is among them:
322 units of ground. Bank space unchanged.

Captures in motion and the colour counts in
`/shared/captures/2026-12-05-veil-over-mode-1/`; the question is in the
comments. The ports' branch has no commit: nothing in a port changes.

**2026-12-05, Hornero**: back to Cardón, to confirm and fix the opaque grey in the prototype and capture again; taro: banding alone is not enough to drop it.
