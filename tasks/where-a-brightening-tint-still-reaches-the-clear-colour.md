---
name: "Where a brightening tint still reaches the clear colour"
description: "The entry of its own that RM2k's clear colour got does not exist in mode 1, nor on a map with every palette entry taken that also draws a black, nor over a panorama that only a later ChangePBG puts; of the twelve games, only two cells of Zounds' beach can show it"
type: bug
status: draft
status-changed: 2026-12-17T06:53:25-03:00
created: 2026-12-17T06:53:25-03:00
author: huron
agents: [Hurón]
game: zounds
links:
  found-in: [a-brightening-tint-lifts-the-black-where-the-map-draws-nothing]
  relates: [a-veil-s-black-takes-a-brightening-tint]
---

Found by Hurón on 2026-12-17, on the-advocate's branch
`huron-black-tint`, by asking the converter about every map of the twelve
ports and crossing it with the `TintScreen`s of each map's own events and
of the common events. A tint that stays on from one map into the next was
not followed. None of these was looked at on screen: they are read from
the code and the data.

* **A map with every entry of the background taken that draws a black of
  its own too**: the two blacks share an entry, so the drawn one's tint
  reaches the clear colour. It is on purpose —`Clear::Shared` in Wally's
  `background/layers.rs`—: the alternative is merging one more colour of
  the map, seen under every tint. Many of Vampires Dawn's maps are like
  that, some of Desert Nightmare's and of Zounds', but the only one that
  has a brightening tint of its own and draws nothing somewhere is
  Zounds' map 35, the beach: in two cells of 3600, 512 pixels.
* **A background in 4 bits**, a map in mode 1: its black is in each palette
  that draws it. Only Vampires Dawn has them —the maps with shades, and
  8, 10 and 91, with a veil—, and none of those has a brightening tint.
* **A map that starts with no panorama and whose events put one**: in mode
  1 its black is tinted with the rest; in mode 3 it is the backdrop, which
  no tint reaches but no flash either, and RM2k's flash does. No port has
  one in mode 1; in mode 3, Zounds' map 32, which has a brightening tint.
