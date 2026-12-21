---
name: "A title band with no background palette leaves its map out"
description: "When Wally finds VRAM room for a map's place titles alone as a band of BG2, but the map's background leaves the band no palette, the emission refuses the band and the whole map is left out of the cartridge, where the titles alone should go instead. Vampires Dawn's map 399 hits it once the events drawn with a tile free its bank"
type: bug
status: doing
author: cardon
agents: [Cardón]
game: vampires-dawn
assignee: cardon
links:
  found-in: [an-event-drawn-with-a-tile-takes-an-object-four-times-its-size]
---

Found while verifying
[`an-event-drawn-with-a-tile-takes-an-object-four-times-its-size`](an-event-drawn-with-a-tile-takes-an-object-four-times-its-size.md),
the-advocate `90926ce2` (branch `cardon-tile-events`), the ports `43910f21`.

Vampires Dawn's map 399, "Wald12 (3)". On `main` its pictures fit no VRAM layout, and
none go in. On the branch its six events drawn with a tile leave the bank room, and
Wally takes the titles alone, "eiswald" as a band of BG2. Then the emission —`band_words`
in `rm2k-snes/convert/src/pictures.rs`— finds no background palette for the band
("the map's cells take up to palette 6, the layer above's start at 7…") and refuses it
with `Stop::unfit`, which leaves **the whole map** out (`map-left-out`), and map 1's three
teleports there become message boxes. The ports' `test_boot.py` is red on the branch
(`vampires-dawn goes without maps [399]`).

`lend` in the same file already asks `band_palette` before lending the cache's slots to
bands; the path where they go in the bank does not, and nothing converts the map again
without them. What RM2k does is draw the title; what is right here is the map without its
title, as when it does not fit —its pictures "aren't drawn here"—, not without the map.

## Log

### 2026-12-21, hornero: Promoted and taken for Cardón

Promoted by Hornero: verified (map 399 on `cardon-tile-events`), and the fix is not in doubt: the
map goes in without its title, as when the title does not fit. It holds back the events drawn
with a tile.
