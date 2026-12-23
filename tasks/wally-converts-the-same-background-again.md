---
name: "Wally converts the same background again"
description: "Within one map's conversion, `layered` is asked the same LayersRequest again and again —for each way of laying out the slots, each count of animated looks, and once more as the decoration's reference—: in Vampires Dawn's cold build 3,578 calls were 1,379 distinct, and the repeats are 81% of Wally's CPU and almost all of the build's wall time"
type: optimization
game: vampires-dawn
status: done
status-changed: 2026-12-06T00:19:09-03:00
created: 2026-12-04T11:04:30-03:00
assignee: taro
author: carpintero
agents: [Carpintero, Cardón]
links:
  found-in: [where-a-cold-build-spends-its-time]
  relates: [a-chipset-that-draws-alike-is-converted-whole, what-is-left-of-a-background-s-conversion, advocate-build-peaks-at-12-gib]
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

## Comments

### 2026-12-04, Hornero: a question for taro: 3 GiB more at the peak for a 4x faster cold build

Cardón's branch (`cardon-wally-memo`, the-advocate 2af63227) converts each
distinct background of a map once. Measured on a cold Vampires Dawn build
with an empty cache of its own, on an almost idle machine:

| | wall | CPU user | peak RSS |
|---|---:|---:|---:|
| main (Carpintero's clean baseline) | 2,132 s | 8,149 s | 9.3 GiB (Cardón's run) |
| this branch | 517 s | 3,012 s | 12.5 GiB |

The ROMs come out byte for byte the same in every game. The memory goes
up because maps 1 and 28's variant keep up to four answers alive where
they used to have two or three; remembering everything was 18.1 GiB, and
letting go of the fusion counts that never come back brought it to 12.5.
The machine has 62 GiB, so two cold builds at once still fit.

1. **Take it as it is** (recommended): 35 minutes to under 9, for 3 GiB.
2. **Ask for less memory first**: for instance keep only the answer of
   the last mode; it would cost some of the time back, and has not been
   measured.

### 2026-12-04, taro: take it as it is

Said in the chat, copied here by Hornero:

> Siiii! Increíble esa mejora en tiempo de CPU! El costo de RAM en
> insignificante en comparación. Merge!

### 2026-12-04, Hornero: taken: merging

Option 1: merged as it is, together with Carpintero's phase timings.

## Log

### 2026-12-04, Hornero: promoted to `todo`

Promoted by Hornero when merging: measured, the fix is a cache within the
map's conversion, and the ROM must come out byte for byte the same, so
nothing seen changes.

### 2026-12-04, Hornero: taken for Cardón

At taro's request, after Cardón's lag measurement. Carpintero is
adding phase timings to the build in parallel (`advocate-build-says-where-its-time-went`).

### 2026-12-04, Cardón: `layered` remembers, and lets go of the fusion's old counts

On the-advocate branch `cardon-wally-memo` (from `0b9a27d1`), two
commits, both in `rm2k-snes/wally/`:

* `0501492b`: `layered` (`map.rs`) remembers its answers on the thread,
  keyed by the whole `LayersRequest` —`PartialEq` derived on it, on
  `Decoration` and on `Piece`; no hash, a linear search over the map's
  few requests—, errors too, and `map::convert` empties it on entry next
  to `layers::forget`. The layers are shared through `Rc`, so a repeat
  copies no picture; the blocks at the end of `convert_with`, the one
  place that changes them, take their own copy with `Rc::make_mut`
  (`Clone` on `Converted`, and by hand on `Decided`, because Voodoo's
  `Picture` is not `Clone`).
* `2af63227`: remembering everything **doubled the peak memory**, so a
  fused answer is let go when another fused count is asked. A trace of
  every call (a probe, not committed) showed the fusion asks for each
  count once per mode and then for fewer, never again for one it left:
  map 1 held ten answers of about 530 MB each —its layers' pictures 351
  MB, the veil's upper layer 87 MB, Adeleine's pictures 88 MB—. The
  unfused ones stay, since a conversion without the battle animation or
  the dresses starts from them; the requests stay with no answer, so one
  asked again after all is converted again and counted. Replayed over
  the trace, it converts 1,395 times like keeping everything, and holds
  at most 14 answers in one conversion instead of 21 (map 1: 4, not 10).

The test, `the_same_background_is_converted_once` in
`tests/fused_tiles.rs`, converts the toy map that fits no layout and
checks through a hidden `map::layered_counts` that it asked again and
converted each distinct request once; with the lookup disabled it is
red, "3 asked, 1 different, 3 converted".

#### Measured: a cold Vampires Dawn build

Each with an empty cache of its own under my scratch folder; the wall
time, CPU and peak RSS of `advocate` by `getrusage`:

| | wall | user CPU | peak RSS |
|---|---:|---:|---:|
| without the memo (global tools, `0b9a27d1`) | 3,291 s ¹ | 9,891 s | 9.3 GiB |
| remembering everything (`0501492b`) | 641 s ² | 3,201 s | 18.1 GiB |
| letting go of the old counts (`2af63227`) | **517 s** | 3,012 s | **12.5 GiB** |

¹ Overlapped the whole time with Carpintero's build, my test runs and
two probe builds: Carpintero's 2,132 s on a quiet machine is the
baseline. ² Overlapped with Carpintero's build. The third had the
machine nearly to itself. The ROM, `vampires-dawn.sfc`, is
`c84b0160…` in all three. The peak still costs 3 GiB more than
before: map 1 and its variant hold four answers each where they held
two or three at a time.

#### Verified

With the tools of `2af63227` (merged with main, `f5f50fc9`, which only
brought CI), each build with an empty cache of my own:

* The ROMs byte for byte against the same commits built with the global
  tools: `abl.sfc` (`3c0b2e76…`), the `release` of the eight other
  ports —Vampires Dawn, Book of Three, Desert Nightmare, Dooms2, El
  Dorado, Frozen World, Sunset Over Imdahl, Zounds— and the test game's
  ten cartridges (`just -f test-game/justfile build`, FluidR3).
* `just crate-test wally` (128) and `convert` (96), `just test`,
  `just lint-rust`; ABL's `just tests` (666 passed, 2 skipped) and the
  ports' `just boot` (232 passed); no golden moved.
* The test game's whole suite ran with the tools of `0501492b`: green
  but six cases of `test_music_package.py`, which were the SoundFont
  —I ran it with the Microsoft one—; with CI's, FluidR3, those six
  pass. With `2af63227` only its cartridges were compared.

What no test covers: a request evicted and asked again —a fused count
revisited by a conversion without the battle animation or the dresses—
is only converted again: Vampires Dawn's trace never does it, the other
games were not traced, and the cost would be time, not a different
ROM.

**To install when merging**: `just install advocate`, which Wally is
compiled into (no `wally` or `convert` binary any more).

**2026-12-06, taro**: declared done on the review of 2026-12-05 by Hurón, who measured it on the-advocate 206750ce and the ports 31bc8e74 (VD release cold 572 and 596 s, warm 12.6 s, same ROM).
