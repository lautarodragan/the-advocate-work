---
name: "Vampires Dawn: Shannar's and the ice forest's titles have no palette"
description: "Maps 150 and 399: the title fits in the cache's lent slots, but its band needs a background palette of its own and none is left; every option weighed so far costs too much"
type: bug
game: vampires-dawn
status: draft
status-changed: 2026-12-15T00:54:50-03:00
created: 2026-12-15T00:54:50-03:00
author: taro
assignee: hornero
links:
  relates: [tranak-shannar-and-the-ice-forest-titles-are-still-not-shown]
---

Split from
[`tranak-shannar-and-the-ice-forest-titles-are-still-not-shown`](tranak-shannar-and-the-ice-forest-titles-are-still-not-shown.md) on 2026-12-15, at taro's request:

> Los otros dos mapas los dejamos en otra tarea, porque ninguna opción es buena. Tenemos que analizar alternativas. Pero son soluciones distintas de una u otra, así que podemos separarlas.

**What is seen**: the hero arrives in Shannar (map 150) or the ice forest
(map 399) and no title fades in.

**Why** (Calandria, 2026-12-09): the title fits in the slots the cache
lends, but the band needs a background palette of its own, and none is
left. The map's cells use palettes 2 to 6 and the layer above starts at 7.
With shades in BG3, palettes 0 and 1 belong to BG3 in mode 1
(`band_palette` in `rm2k-snes/convert/src/pictures.rs`).

**The options weighed so far, none good for taro**: a palette kept for the
title (the map's colours lose one palette, always); the title in a palette
the map already has (the title changes colour); the name in a custom font
(the art is lost); leaving them out. What is needed are other
alternatives, analysed and measured, before choosing.

## Log

### 2026-12-15, Hornero: Opened

Split from tranak-shannar-and-the-ice-forest-titles-are-still-not-shown at taro's request: analyse other alternatives before choosing.
