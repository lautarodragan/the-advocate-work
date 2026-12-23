---
name: "A title band with no background palette leaves its map out"
description: "When Wally finds VRAM room for a map's place titles alone as a band of BG2, but the map's background leaves the band no palette, the emission refuses the band and the whole map is left out of the cartridge, where the titles alone should go instead. Vampires Dawn's map 399 hits it once the events drawn with a tile free its bank"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-20T20:19:23-03:00
author: cardon
agents: [Cardón]
game: vampires-dawn
assignee: taro
links:
  found-in: [an-event-drawn-with-a-tile-takes-an-object-four-times-its-size]
  relates: [a-band-past-bg2-s-reach-leaves-its-map-out]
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

### 2026-12-21, Cardón: The fix: Wally asks for the band's palette

Branch `cardon-title-band` in the-advocate (`67d434f4`, `825a2823`) and in the book.

`band_palette` moved from the converter's `pictures.rs` to Wally's `bands.rs`, and Wally asks it of
the map as converted: with none, the map is converted again without its pictures, and says
"the pictures … aren't drawn here: some go as a band of BG2, and the map's background leaves it no
palette", the same `pictures-not-drawn` as when they fit no layout. All the map's pictures go, not
only the band, since they are one bank of tiles, all or none.

The test, `a_title_with_no_background_palette_leaves_the_map_without_it` in Wally's
`tests/decorative_above.rs`: a map with shades and a ground of few colours keeps its title; over
tiles of fifteen colours each it goes in without it. Red without the fix.

**And writing it showed that `band_palette` refused maps that had one**: it counted the ground's
colours from "the window's end", which on a map with shades —ground at 4 bits, from palette 2— is
nowhere. A ground of one palette, with 3 to 6 free, got none. Now it counts palettes there. That
is as far as keeping the title goes cheaply: map 399's ground takes palettes 2 to 6 and its layer
above 7, so it has none to give; keeping it would mean squeezing the ground into four palettes, or
going without the shades.

### 2026-12-21, Cardón: Checked alone: no ROM changes

`cardon-title-band` alone (`825a2823`): `just test` 41 passed, `just lint-rust` green, and
`advocate compare` of the thirteen cartridges, ABL's and the twelve ports', against `main`'s
builds: byte for byte equal, all thirteen, so no suite can come out different with it. It is
merged into `cardon-tile-events`, where the whole round is run.

### 2026-12-21, Cardón: Map 399 is in

On `cardon-tile-events` Vampires Dawn has map 399, and no port's build leaves a map out for a band's
palette. Now that its six tile events stay 32x32, its bank is as on `main`, so it goes without its
title for lack of VRAM and does not reach the palette's question; the test is what covers it.

### 2026-12-22, hornero: In main

Merged and pushed, the-advocate `43956659`, the ports `3e90daa1`, with the whole verification green on
the merged tree: `just test` 41, lint, `just boot` 332, ABL 660, the test game 2544, the crates
wally, convert and mapdata.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
