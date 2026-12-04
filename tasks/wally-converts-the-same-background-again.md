---
name: "Wally converts the same background again"
description: "Within one map's conversion, `layered` is asked the same LayersRequest again and again —for each way of laying out the slots, each count of animated looks, and once more as the decoration's reference—: in Vampires Dawn's cold build 3,578 calls were 1,379 distinct, and the repeats are 81% of Wally's CPU and almost all of the build's wall time"
type: optimization
game: vampires-dawn
status: doing
assignee: cardon
author: carpintero
agents: [Carpintero, Cardón]
links:
  found-in: [where-a-cold-build-spends-its-time]
  relates: [a-chipset-that-draws-alike-is-converted-whole, what-is-left-of-a-background-s-conversion]
---

Measured by Carpintero on 2026-12-04, doing
[`where-a-cold-build-spends-its-time`](where-a-cold-build-spends-its-time.md),
on the-advocate `0b9a27d1` and the ports `300d21d1`, with timing spans
patched into the-advocate and not committed: a
cold `just build` of Vampires Dawn, 16 cores, nothing else running.

**What is seen**: the build takes 35 minutes, and 30 of them are Wally
on two or three maps while the other cores are idle. Map 1 alone is
1,842 s of one core, and its ChipSet variant another 1,773 s on a
second one; map 28's variant, 749 s.

**Why**: `convert_fitting` (`rm2k-snes/wally/src/map.rs:1589`) tries
the map plain, sharing slots, with a cache, with fewer still animations
(`fewer_still_animations`, `:1819`), without its battle animation, and
fused up to four times (`:1759`), each a whole `convert_with` (`:2111`).
Each `convert_with` asks `layered` (`:235`) for the background two to
four times, and the first two are the same request whenever nothing is
baked —`without`, and the decoration's `reference` (`:2331`)—. The modes
and look counts do not change the background, so the same `layered`
comes back for each: map 1 converts its background 102 times per
request, for a handful of different ones, 18 s each.

Adeleine's reduction is already remembered per map
(`background::reduce_colors`, `fadee8cf`); the rest of `layered` —the
quantization, Voodoo, the panorama's mode 3 conversion— is not, and it
is 95% of it.

**Measured** (the spans carry a hash of the `Debug` text of each
`LayersRequest`; a repeat is the same hash on the same thread within the
same map's request):

| | today | without the repeats |
|---|---:|---:|
| `layered`, summed | 6,674 s, 3,578 calls | 1,177 s, 1,379 distinct |
| Wally, summed | 6,797 s | 1,506 s |
| map 1 (each of its two requests) | 1,842 / 1,773 s | 207 / 180 s |
| the maps' phase on 16 workers | 1,906 s | 290 s (237 s dearest first) |
| the whole cold build | 2,130 s | about 515 s |

The last two rows are a simulation from the spans, not a run: the
requests' durations without the repeats, scheduled on 16 workers in the
order the converter asks them.

**What it would take to check**: the ROM of a cold build byte for byte
the same with and without (both instrumented runs gave `c84b0160…` for
`vampires-dawn.sfc`, the same as each other), and every game's
cartridges the same. `layered` reads only the game, the map and its
request; the memos it already uses are keyed the same way and emptied
per map by `layers::forget` (`rm2k-snes/wally/src/layers.rs:571`).

### 2026-12-04, Hornero: promoted to `todo`

Promoted by Hornero when merging: measured, the fix is a cache within the
map's conversion, and the ROM must come out byte for byte the same, so
nothing seen changes.

### 2026-12-04, Hornero: taken for Cardón

At taro's request, after Cardón's lag measurement. Carpintero is
adding phase timings to the build in parallel (`advocate-build-says-where-its-time-went`).
