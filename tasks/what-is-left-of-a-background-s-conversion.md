---
name: "What is left of a background's conversion"
description: "Inside Wally's `layered`, the time is Voodoo (30%), `Grid::quantize` (19%), drawing the layers (11%) and the panorama's mode 3 (10%); quantize hashes each 8x8 cell, 64 `Option<[u8; 3]>`, with the standard library's SipHash, and is redone for the same layers on every call"
type: optimization
status: draft
status-changed: 2026-12-04T11:04:30-03:00
created: 2026-12-04T11:04:30-03:00
author: carpintero
links:
  found-in: [where-a-cold-build-spends-its-time]
  relates: [wally-converts-the-same-background-again]
---

Measured by Carpintero on 2026-12-04, doing
[`where-a-cold-build-spends-its-time`](where-a-cold-build-spends-its-time.md),
on the-advocate `0b9a27d1`, with finer spans on three of Vampires
Dawn's dearest maps (181, 128 and 165, as a cartridge of their own),
while the machine was in use: the shares count, not the seconds.

| inside `layered` | s | calls |
|---|---:|---:|
| `background::convert_with`, whole | 215.0 | 476 |
| — `convert_background` | 109.6 | 464 |
| —— of it, `voodoo::convert` | 81.6 | 952 |
| — `Grid::quantize` (lower, upper and variants) | 51.2 | 464 |
| — `panorama::mode3` | 26.0 | 464 |
| — `split_above` (Adeleine's reduction, remembered) | 5.5 | 464 |
| `layers::draw` | 29.5 | 240 |

`Grid::quantize` (`rm2k-snes/wally/src/background/grid.rs:33`) numbers
the distinct cells with a `HashMap<Cell, usize>`, `Cell` being 64
`Option<[u8; 3]>`, hashed element by element with SipHash. A faster
hasher, or the cell packed into 64 `u16` and hashed as bytes, would cut
it; by how much was not measured. Voodoo's share was not looked into.

This is what stays after
[`wally-converts-the-same-background-again`](wally-converts-the-same-background-again.md):
about 1,500 s of Vampires Dawn's Wally CPU, with map 1's 200 s as the
longest pole.

## Log

### 2026-12-04, Hornero: kept as a draft

Kept by Hornero when merging: its gain or its way is not known yet, and
it is measured again once `wally-converts-the-same-background-again` is
done, which changes what is left.
