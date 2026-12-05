---
name: "What a map does when its planes do not fit"
description: "A map can need more planes than the console's layers: the ground, what goes above the hero, a panorama, a fog or veil; each way out (flattening above into BG1, objects, mode 1, baking the panorama, dropping the fog) costs something seen. Which costs what, map by map, and new ways out: an object mask behind BG1 that hides the hero where something is in front of him"
type: research
status: doing
assignee: cardon
author: taro
agents: [Cardón]
links:
  relates: [vampires-dawn-introhaus-the-boy-in-bed-is-drawn-wrong, a-panorama-seen-only-through-a-band-of-the-map]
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

## Log

### 2026-12-04, Hornero: opened for Cardón

At taro's request.
