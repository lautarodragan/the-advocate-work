---
name: "A title the VRAM cannot hold is not drawn"
description: "Vampires Dawn's place titles on maps whose sprite bank has no room for them —Tranak, Klennar, Shannar, the earth shrine, the ice forest, and the ending's pictures— are left out, band or not"
type: bug
game: vampires-dawn
status: doing
assignee: Calandria
agents: [calandria, Calandria]
author: calandria
links:
  found-in: [a-picture-too-wide-for-the-objects-shows-as-a-band-of-bg2]
  found: [vampires-dawn-the-ending-s-pictures-are-not-drawn]
---

Seen by Calandria on 2026-12-08, on the-advocate's `calandria-band`: the
converter routes these titles to a band of BG2 and still warns "aren't
drawn here: with their N tiles the map fits no VRAM layout" —maps 6
(`klennar`), 126 (`Tranak`), 150 (`shannar`), 239 (`klennar`), 249 (the
ending, `ende41` to `ende47`, 852 tiles), 321 (`erdeschrein`) and 399
(`eiswald`)—. Before the band they were left out the same way.

Why: the band takes its cells from the map's sprite bank, where the
objects' tiles were, so it needs the same room there. It costs fewer
tiles than 32x32 blocks, not few enough for these.

What would rescue them: the band's tiles in BG2's own bank, the layer
above's, while it shows —loaded and taken back, as the measure of the
band's task first planned—, which every one of these maps would have to
be measured for. Not done: the first version kept the band inside what
the objects already had.

To see it: `build/release/converter.log` of Vampires Dawn, the "aren't
drawn" lines of those maps.

## Comments

### 2026-12-08, Hornero: a question for taro: ways to rescue them

taro asked on 2026-12-08 what options there are. What the converter log
says today (`build/release/converter.log`, the-advocate 3a0a62a5):

| map | left out | tiles |
|---|---|---|
| 6 | Valnar1-5, klennar | 233 |
| 126 | Valnar1-5, Tranak | 260 |
| 150 | shannar | 84 |
| 239 | klennar | 83 |
| 249 | ende41-ende47 | 852 |
| 321 | erdeschrein, totenk | 109 |
| 399 | eiswald, Valnar1-5, totenk | 225 |

On three maps the title falls with the `Valnar` pictures: a map's small
pictures go in all or none
([`a-map-s-small-pictures-go-in-all-or-none`](a-map-s-small-pictures-go-in-all-or-none.md)).
How short each map is, alone, is not measured yet.

- **(a) Not all or none.** Drop only what does not fit, the title last:
  on maps 6, 126 and 399 the title may fit without the `Valnar`
  pictures. This is that task's (a), for these maps.
- **(b) Borrow sprite slots while the title shows.** The sprite cache
  already decides who waits when it is full (the furthest from the
  hero). A title, a few seconds on arrival, takes slots like a
  character, and the furthest wait meanwhile. No VRAM is lost for good.
- **(c) Borrow other VRAM while it shows**: the battle animations' 64
  tiles when none plays, or the window's tiles when no message is up.
  Each is a case to give back, and the castle shows that a message can
  come with a title.
- **(d) Load it with the map, with the screen off**, into the layer
  above's bank, and take it back when it goes. That is the first plan in
  the band's task: each map must be measured for room.
- **(e) Fewer tiles**: merge near-identical cells, at the cost of a few
  pixels of the letters.
- **(f) The ending (map 249) is not a title**: seven pictures, 852 tiles,
  more like the big pictures (mode 1, the map hidden). It is a task of
  its own.
- **(g) The name in the font**, inside the band: costs no VRAM, but
  loses the art. A last resort.

Recommendation: measure first how short each map is alone; then (a) and
(b), which reuse rules that exist already; (f) as its own task; and (e)
only for what is still a few tiles short.

### 2026-12-08, Hornero: taro's answer: (a) and (b)

taro, on 2026-12-08:

> Me agrada. Coincido con a+b. (e) opcional. (g) podría ser con una
> fuente custom, similar a la original, pero diseñada para las
> limitaciones. La del ShowMessage no funcionaría — en ese caso, prefiero
> usar el sistema de ventanas custom y mostrar una ventana como la de
> ShowMessage pero más chiquita, tal vez en el borde superior de la
> pantalla, con un margen superior de 8 o 16px.

So: first measure how short each map is with its title alone; then (a),
dropping only what does not fit and the title last, and (b), the title
taking sprite slots while it shows. (e) is optional, for a map a few
tiles short. (g), if a title still does not fit: not the message's font,
but a custom font like the original's, designed for the limits, in a
small window of the custom window system, like ShowMessage's, at the top
of the screen with a margin of 8 or 16 pixels. (f), the ending's
pictures on map 249, goes to its own task.

## Log

### 2026-12-08, Hornero: to todo: (a) and (b)

taro chose (a) and (b) on 2026-12-08, (e) optional and (g) as a small custom window as the fallback. To todo; no agent until asked.

### 2026-12-08, Hornero: queued

taro, 2026-12-08: queue the measure. It waits for Cardón's light palettes, merged and in its verification chain: it touches the same sprite bank, so the agent starts from that merge once green.

### 2026-12-08, Hornero: taken for Calandria

Taken for Calandria from the-advocate cd5eadd0, the ports e2d370b0, the docs 4745c2a (Cardón's light palettes merged and verified).
