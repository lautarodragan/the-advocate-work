---
name: "What a map does when its planes do not fit"
description: "A map can need more planes than the console's layers: the ground, what goes above the hero, a panorama, a fog or veil; each way out (flattening above into BG1, objects, mode 1, baking the panorama, dropping the fog) costs something seen. Which costs what, map by map, and new ways out: an object mask behind BG1 that hides the hero where something is in front of him"
type: research
status: done
status-changed: 2026-12-04T23:48:32-03:00
created: 2026-12-04T22:59:19-03:00
assignee: taro
author: taro
agents: [Cardón]
links:
  relates: [vampires-dawn-introhaus-the-boy-in-bed-is-drawn-wrong, a-panorama-seen-only-through-a-band-of-the-map]
  found: [decorations-above-the-hero-as-masks-behind-bg1, a-veil-over-mode-1-the-layer-above-in-bg2, masks-for-the-chipsets-tiles-above-the-hero]
---

Out of
[`vampires-dawn-introhaus-the-boy-in-bed-is-drawn-wrong`](vampires-dawn-introhaus-the-boy-in-bed-is-drawn-wrong.md),
taro and Hornero on 2026-12-04.

**The problem**: a map needs some of these planes: the ground, what goes
above the hero (the ChipSet's tiles and the decorative events), a
panorama, a fog or veil. The console has two backgrounds in mode 3 and
three in mode 1. When they do not fit, each way out today costs something
seen:

* **above the hero flattened into BG1**, each 8x8 cell wholly in front of
  or behind the hero: Introhaus's bed (map 27), and in Schauerwald (maps 8
  and 10), where the fog takes BG2:

  > hay tiles que se renderizan incorrectamente en Schauerwald (8 y 10) (completametne detrás del héroe algunos, completamente delante otros). ese mapa usa dos capas, bg1 para el mapa y bg2 para la niebla.

* **objects**, with another palette:

  > pasar cosas de un bg a la capa de objetos le cambia la pelta de colores, y los decorativos llaman mucho la atención. pasás a tener un árbol que corta en línea recta y tiene un cuadrado en otro tono.

  Cardón's first fix on `cardon-introhaus` did that on 33 Vampires Dawn
  maps, and taro found it worse than today everywhere except the bed.
* **mode 1**, the layer above in its own BG2, at the cost of the ground's
  colours (4 bits) and the panorama's (2 bits in BG3): Asgars Schloss.
* **the panorama baked or hidden**: Introhaus's panorama shows only
  through two windows, and taro did not notice it while playing, but it
  takes BG2. Chajá measured, in
  [`a-panorama-seen-only-through-a-band-of-the-map`](a-panorama-seen-only-through-a-band-of-the-map.md),
  that baking the windows did not fit VRAM on maps 77, 238 and 255.
* **the fog left out**. Gebirge (map 11) already uses fog and panorama,
  three layers; nothing breaks there, by chance.

## Ideas to weigh

taro's:

* **More into objects, not less**: the whole bed, or the whole tree, so
  the seam falls on the drawing's own outline and not across it.
* **The same colours in both layers**: where a piece has to be half in a
  background and half in objects, reserve an object palette with the
  colours of the background palette it shares (CGRAM's two halves cannot
  share an entry, but can hold the same colours).
* **The fog disguises colour**: what is under the fog can lose colours
  with less seen.

Hornero's:

* **An object mask behind BG1.** Between objects, the earlier one in OAM
  wins whatever its priority; against the backgrounds, priority decides.
  An object shaped like the piece in front, placed before the hero in
  OAM, with priority below BG1's, hides the hero's pixels where it is
  opaque. There the background shows, with the piece painted in it. The
  piece is drawn in front of the hero to the pixel, in its own background
  colours, with no seam and no palette. It is needed only while someone
  is under it, and costs object tiles shaped like the piece and objects
  on its lines. To check on both cores and on the console, which is
  where this quirk is known from.
* **A fog without a layer**: an even fog drawn with colour math and a
  fixed colour, a gradient through HDMA, loses its texture and frees a
  background.

## What is asked

Not a measurement of everything: taro, "No necesitamos datos para todo,
al menos no medidos". For each idea: where it works and where it breaks,
with numbers only where they decide (VRAM, object tiles and objects a
line, CGRAM). A prototype of the object mask on the bed (map 27) and on
one tree in Schauerwald, on a throwaway branch, with captures in motion.
The 33 maps of `cardon-introhaus`: how many would go to mode 1 if the
decorations counted towards `ABOVE_LOST_MAX` (Hornero's "5"), and how
they look. And a proposal, ordered, for taro to choose from. The page
goes to the book's `src/research/`, and the tasks that come out of it
are opened.

## Comments

### 2026-12-04, Cardón: a question for taro

The object mask works: on Introhaus's bed it hides the hero in the same
pixels the objects did, and the bed keeps the background's colours; the
same on two decorations of Schauerwald. Captures in motion in
`/shared/captures/2026-12-04-planes/`. The page with everything weighed:
[What a map does when its planes do not fit](https://lautarodragan.github.io/the-advocate-docs/research/2026-12-04-what-a-map-does-when-its-planes-do-not-fit.html).

What there is to choose, in the order I propose:

1. **The mask for the decorations above the hero** on flattened and
   veiled maps —the 33 of `cardon-introhaus`—, instead of leaving them
   objects. Fixes the bed, no tone change, costs what the object already
   costs, converter only.
   [`decorations-above-the-hero-as-masks-behind-bg1`](decorations-above-the-hero-as-masks-behind-bg1.md).
2. **Mode 1 under the veil** for the 36 maps whose fog or clouds take
   BG2: 30 of them put more than four cells on the wrong side of the
   hero today, Schauerwald among them, up to 55,000 pixels. The layer
   above gets its own layer; the ground loses colours, under the fog.
   Yours to judge by eye: a prototype on 8, 10 and 179 first.
   [`a-veil-over-mode-1-the-layer-above-in-bg2`](a-veil-over-mode-1-the-layer-above-in-bg2.md).
3. **Masks for the ChipSet's own tiles above the hero**, only if what is
   left after 1 and 2 is seen: new runtime.
   [`masks-for-the-chipsets-tiles-above-the-hero`](masks-for-the-chipsets-tiles-above-the-hero.md).

Not proposed: counting the decorations towards `ABOVE_LOST_MAX` (it moves
one map, 303, by two pixels); the fog without a layer (it loses the
clouds, see `fog-mockup.png`); Introhaus's panorama baked (it fits and
looks right, but the mask fixes the bed without losing the windows'
parallax).

My recommendation: 1 now, in place of `cardon-introhaus`'s rule, which
can then be closed without merging; 2 as a prototype for you to look at.

### 2026-12-05, Hornero: 1 and 2, then 3

Taken: 1 for Cardón now, 2 queued after it (the same files in Wally); 3 waits until both are seen.

## Log

### 2026-12-04, Hornero: opened for Cardón

At taro's request.

### 2026-12-04, Cardón: the object mask, prototyped

Worktrees under `~/scratch/cardon/planes/`: the-advocate on
`cardon-planes` (from `f3247938`, with `cardon-introhaus` merged in), the
ports on `cardon-planes` (from `8ea6b97f`), the book on
`cardon-planes-research`. Both code branches are throwaway, **never to be
merged**.

#### The quirk, in the docs and the cores

Between objects the PPU keeps, at each pixel, the opaque one with the
lowest OAM index, **with its priority**, and only then compares that
priority with the backgrounds'. bsnes does it in `PPU::Object::run`
(`sfc/ppu/object.cpp`): the line's tiles are fetched from the highest
index down and each opaque pixel overwrites colour and priority, so the
lowest index wins whatever the priority. snes9x does it with its depth
buffer: objects are drawn first, and the first to claim a pixel
(`GFX.Z1 = 2` in `DrawOBJS`) keeps it at its own depth. Fullsnes lists the
priority bits as "relative to BG" and the rotation in `OAMADDH`, which
the runtime leaves at 0.

#### The hack

Wally (`map.rs`): on a flattened or veiled map, each opaque decoration
above the hero is painted into the lower layer —BG1 at priority 0— and
stays an object; the object goes at OBJ priority 0 (`mask` through the
answer, the converter and mapdata's `npc_bytes`). Its place in OAM is
still the one of an event above the hero, before the hero. In mode 3,
OBJ 0 is behind BG1 at 0, so it never shows; where it is opaque, it wins
the object pixel over the hero, and BG1 —the piece— shows. A throwaway
cartridge in the ports, `planes` (maps 10, 27 and 8, Valnar, start on
10), and a capture script, `~/scratch/cardon/planes/work/walk.py`.

#### What it showed

Captures in motion in `/shared/captures/2026-12-04-planes/` (its README
says what to look at): the hero walking across and down through the bed,
and right and up under two decorations of Schauerwald, map 10, at (14, 47)
and (14, 48), each a GIF with the builds side by side —before (the tools
of the day), objects (`cardon-introhaus`), mask—, and the ROM of the mask
build.

* **The mask hides the hero in the same pixels as the objects**, with the
  piece in the background's colours: with nobody in bed the mask build
  differs from the day's in 3 pixels and from the objects build in 27, the
  blanket's tone. On map 10 mask and objects are the same frames walking
  right, and differ in up to 39 pixels walking up, the decorations' sprite
  colours; before differs from the mask in up to 238 while he is under
  them.
* **bsnes and snes9x give the same frames to the bit on map 27** in every
  build. On map 10 every frame of every build differs between the cores
  over the whole screen: the fog's blend, not the mask.
* The console was not reached: the FX Pak was off (no device), so nothing
  was booted or written.

### 2026-12-04, Cardón: the other ways out, weighed

* **Introhaus's panorama baked** (`[maps.panorama_ways] 27 = "baked"` in
  the throwaway cartridge): it fits, and draws the bed as the mask does;
  a fourth column in the bed's GIFs.
* **Counting the decorations towards `ABOVE_LOST_MAX`** (Hornero's "5"):
  a note of the prototype's Wally gives, for each of the 33 maps, what the
  decorations add flattened; added to the converter's count of the day,
  **one map crosses, 303, by two pixels**. Thirteen of the 33 have their
  veil in BG2 and no mode 1 to go to. A cold release build with the
  prototype's tools: `~/scratch/cardon/planes/work/five.py`.
* **The veil is what flattens most**: Vampires Dawn has 36 maps whose
  veil takes BG2, and 30 of them put more than `ABOVE_LOST_MAX` on the
  wrong side of the hero, up to 55,585 pixels; Schauerwald is 3,214 and
  6,878. None goes mode 1 because no way puts a veil and a layer above
  together. Draft:
  [`a-veil-over-mode-1-the-layer-above-in-bg2`](a-veil-over-mode-1-the-layer-above-in-bg2.md).
* **Masks for the ChipSet's tiles**, counted from each map's ChipSet
  (`shapes.py`): 33 to 153 shapes a map, at most 20 cells in part under a
  character, four slivers a line more. Draft:
  [`masks-for-the-chipsets-tiles-above-the-hero`](masks-for-the-chipsets-tiles-above-the-hero.md).
* **The fog without a layer**: a mock-up only (`fog-mockup.png` in the
  captures): the clouds go.
* **The whole piece into objects, and a reserved palette**: weighed, not
  built; the mask does both jobs without a palette, and Vampires Dawn's
  busy maps have none to spare.

The page: the book's
[What a map does when its planes do not fit](https://lautarodragan.github.io/the-advocate-docs/research/2026-12-04-what-a-map-does-when-its-planes-do-not-fit.html),
on its branch `cardon-planes-research`. The mask itself, as a draft:
[`decorations-above-the-hero-as-masks-behind-bg1`](decorations-above-the-hero-as-masks-behind-bg1.md).

### 2026-12-04, Cardón: done

The research is the page; the proposal is a question for taro, in
Comments. Branches `cardon-planes` in the-advocate and the ports are
throwaway, **never to be merged**; nothing has to be installed. To merge:
this repo's branch and the book's `cardon-planes-research`.
