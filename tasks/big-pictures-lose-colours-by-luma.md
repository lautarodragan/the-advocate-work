---
name: "The big pictures lose their colours by a distance that barely sees blue"
description: "Adeleine's luma distance weighs blue 11 of 100: on Ib's menu, with two palettes, Garry's skin went light blue and a rose's green stem grey. By Lab both keep their hue. The pieces over a big picture use Lab since 2026-12-18; the rest of the big pictures still go by luma, and how many it would help was not measured"
type: research
status: todo
status-changed: 2026-12-18T12:50:06-03:00
created: 2026-12-18T11:43:17-03:00
author: tijereta
agents: [Tijereta]
game: advocate
links:
  found-in: [ib-a-big-picture-with-pieces-over-it]
  relates: [a-colour-s-pixels-are-shared-evenly-among-its-tiles-when-adeleine-reduces, abl-is-there-a-better-palette-grouping]
---

Found by Tijereta on 2026-12-18, at the-advocate `2a757517`, in
[`ib-a-big-picture-with-pieces-over-it`](ib-a-big-picture-with-pieces-over-it.md).

When a picture does not fit its palettes, `reduce_colors` in
`snes/adeleine/src/pack.rs` chooses what to lose by `luma_distance`: red 30,
green 59, blue 11. So a skin tone and a light blue of its light are near,
and so are a dark green and a grey.

![Garry: the original, by luma and by Lab](images/big-pictures-lose-colours-by-luma/garry-original-luma-lab.png)

Left, the original; middle, by luma, the chin light blue and the hair in
patches; right, by Lab. Both with the same two palettes and the same size in
the cartridge.

`reduce_colors_by` takes the distance since that task, and the pieces over a
big picture ask for Lab's. **Every other big picture still goes by luma**,
with seven palettes, where less is lost and it should show less. It was not
measured: which of the ports' pictures lose colours at all, and which come
out better or worse by each. For the maps in mode 1 it was, in part: Lab with
21 starts lost less, in `abl-is-there-a-better-palette-grouping`.

**What to do**: convert every port's big pictures by both, judge them by
CIEDE2000 as the palette researches do, and look at the ones that change
most. If it is worth it, it changes pictures taro has seen: their goldens
with it, and the choice is theirs.

## Log

### 2026-12-18, hornero: Promoted: measure it

Promoted by Hornero as what it is, a measure: nothing changes on the screen until taro sees both and chooses. It goes with the colours taro asked to have measured on 2026-12-17.
