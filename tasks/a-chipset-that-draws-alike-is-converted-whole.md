---
name: "A ChipSet that draws alike is converted whole"
description: "A ChipSet variant whose picture and animation are the map's own still costs a whole Wally conversion of the map, though only its blocks are taken from it: in Vampires Dawn all five variants are of that kind, and once the backgrounds stop being converted again, map 28's is the build's longest pole"
type: optimization
game: vampires-dawn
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
on the-advocate `0b9a27d1` and the ports `300d21d1`.

**What is seen**: Vampires Dawn's maps 1, 28, 56, 89 and 90 have a
ChipSet their pages swap in (`variants::asked`), and for each the
converter asks Wally for the whole map again with it
(`rm2k-snes/convert/src/convert.rs:677`, `variants::request`). For all
five, `variants::draws_alike` (`rm2k-snes/convert/src/variants.rs:68`)
says the variant draws the same, and `variants::take` (`:368`) then keeps
the map's own tiles, colours and runs, and takes from the variant only
its blocks —cells, table, passability, terrain—.

**Measured**, in a cold build of the release: the variants' Wally
requests are 1,773 s (map 1), 749 s (map 28) and a few seconds the other
three, of one core each. Today they run alongside their maps and add
little wall time. Once
[`wally-converts-the-same-background-again`](wally-converts-the-same-background-again.md)
is done, map 28's variant (237 s, against 53 s for the map itself) is
the build's longest pole, and without the variants' conversions the
maps' phase would go from about 290 s to about 210 s (map 1's).

**What is not known**: whether the blocks of a variant that draws alike
can be had without converting —the map's own blocks with the other
ChipSet's passability and terrain—. The conversion reads passability
for more than the blocks' bits (what goes below the hero, the reach),
so the variant's cells may be numbered differently, and `variants::join`
reconciles them today. Checking it is comparing, for these five, the
blocks a conversion gives against the map's own re-flagged.

## Log

### 2026-12-04, Hornero: kept as a draft

Kept by Hornero when merging: its gain or its way is not known yet, and
it is measured again once `wally-converts-the-same-background-again` is
done, which changes what is left.
