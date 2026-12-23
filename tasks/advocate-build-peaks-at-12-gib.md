---
name: "A cold `advocate build` peaks at 12.5 GiB"
description: "Wally's memo of `layered` answers took the cold build from 9.3 GiB to 12.5 GiB at its peak; three builds and the suites of eight agents at once ran the machine out of memory on 2026-12-15. Bring the peak down without making the build slower"
type: optimization
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-16T07:03:04-03:00
author: hornero
agents: [Hornero, Carpintero]
assignee: taro
links:
  relates: [wally-converts-the-same-background-again, the-ports-build-with-tracks-passes-the-container-s-thread-limit-and-hangs, the-suites-keep-every-console-they-opened]
---

On 2026-12-15 at 19:21 the machine ran out of RAM (62 GiB plus 4 GiB of
swap): three `advocate` processes held about 11, 12.5 and 5 GB, next to
about a dozen pytest workers of about 1 GB each, a parallel build of the
ports and two `rustc`. The host's OOM killer took taro's desktop apps
first.

The 12.5 GiB comes from
[`wally-converts-the-same-background-again`](wally-converts-the-same-background-again.md),
whose memo bought a 4x faster cold build for 3 GiB more at the peak
(9.3 GiB before), which taro accepted then. The measurements are in that
task's log: forgetting nothing was 18.1 GiB, and letting go of old counts
brought it to 12.5.

What to do: lower the peak **without making the build slower** (taro's
condition). Measure where the peak is first —the memo, the stage answers
held until the end, the pictures— and then try, for example, keying the memo
more tightly, keeping its answers compressed, or freeing what one map no
longer needs before the next. The measured limit of each path matters as
much as the code. Verify with `NO_CACHE=1`: the ROMs have to be byte for
byte equal.

## Log

### 2026-12-16, Hornero: opened from the OOM of 2026-12-15

> Si podemos encontrar una forma de optimizar cuánta RAM consume sin que tarde más, genial.

taro, 2026-12-16. Left in todo; nobody takes it until the running series
finish (at most three agents at a time).

### 2026-12-17, Hornero: Queued: first

taro asked to queue it on 2026-12-17, the order left to Hornero. It goes first: it touches nothing the running branches do, and a smaller build lets more suites run at once. It waits for a free agent.

### 2026-12-17, Carpintero: measuring where the peak is

the-advocate 41949962, the ports 04c7ab02. A cold build is `just build
release` with `NO_CACHE=1` and an empty `build/`; the peak, `advocate`'s
`VmHWM`. What holds it, with a global allocator patched into a copy and not
committed: it counts every live byte and, of each allocation from 16 KiB
up, the stack that asked for it, and writes them down whenever the total
passes its highest so far.

**The 12.5 GiB are Vampires Dawn's, not A Blurred Line's**: ABL peaks at
3.6 GiB. The assignment had them crossed.

Vampires Dawn, at 12.3 GB live and 16.1 of RSS —more than in December 4's
measurement; the game grew—, the maps' phase, with map 1 and its ChipSet
variant holding five answers of `layered` each:

| what | GB |
|---|---:|
| the veil's copies in each `Drawn` that `layered` remembers: `veil_upper`, `veil_layers`, the flattened pictures and their empty layer above, RGBA | 8.2 |
| Adeleine's pictures copied into every `Whole` (`Decided`) | 1.4 |
| the conversions in flight: Voodoo's pictures, cells, and their copies | 1.3 |
| the other maps' drawn layers | 0.3 |
| the stages' answers held to the end | 0.14 |
| everything under 16 KiB | 0.26 |
| what glibc keeps after a free (RSS less live) | 3.8 |

**Nothing reads those RGBA pictures once the layers are converted**, but for
one question —which cells are opaque in every drawing, for the still events
over a panorama that shows— that fits in a `bool` a cell.

### 2026-12-17, Carpintero: what each path gives on Vampires Dawn, and two taken

On the-advocate branch `carpintero-memory`, each measured on one cold build
of Vampires Dawn with other agents' builds and suites running, so the times
only say the order:

| | peak | wall | user CPU |
|---|---:|---:|---:|
| main (with the probe) | 16.05 GiB | 1,348 s | 5,569 s |
| the pictures let go, the veil in place | 4.71 GiB | 933 s | 4,798 s |
| and glibc's threshold fixed at 1 MiB | 3.52 GiB | 839 s | 4,634 s |

* **The pictures**: `Drawn::settled` keeps the map without what it was drawn
  from; what Adeleine decided is shared between the `Whole`s instead of
  copied.
* **The veil** is flattened in place; the copy over black is only made for
  the way that reads it.
* **The allocator**: `mallopt(M_MMAP_THRESHOLD, 1 MiB)`, called from `main`
  with no new crate.
* And, seen on the way, Voodoo cut every picture into cells twice and
  sorted every pixel to know its entries; now once, with a table.

Not taken, with what there is to win, from the probe's count on this
branch before the threshold (3.2 GB live at the peak):

* **Holding the stages' answers on disk**: 0.16 GB, and a read for each.
* **Tighter memo keys, or fewer answers remembered**: the two requests of
  map 1 hold 0.9 GB of Adeleine's pictures, a byte a pixel, and dropping an
  answer is converting it again, 18 s for map 1.
* **Fewer maps in flight**: the pictures being drawn and converted are 1.3
  GB for all the threads. Map 1 alone is 1,020 of the phase's 1,117 s, so
  fewer threads would not cut the peak it makes and would delay the rest.
* **A third-party allocator**: not tried; after the threshold there is
  nothing left that it could give back that would pay for a dependency.

main moved to 84ceecdd meanwhile (Hurón's tint): the comparisons from here
on are between that and this branch with it merged, each built in a worktree
of its own.

### 2026-12-17, Carpintero: measured on every game, and the ROMs the same

Between the-advocate 84ceecdd and the branch with it merged, each side's
tools built in a worktree of its own, the ports at 04c7ab02: cold builds
with `NO_CACHE=1`, one of mine at a time. **The machine was not alone**:
other agents' suites and builds ran all along, load 10 to 70, so the wall
time is noisy and the CPU says more. Peak, the highest of the runs; times,
the median, before and after:

| game | peak, GiB | wall, s | user + sys, s | runs each |
|---|---|---|---|---:|
| Vampires Dawn | 16.18 → **3.40** | 903 → 798 | 4,714 → 4,219 | 3 |
| A Blurred Line | 3.53 → **0.98** | 262 → 265 | 2,172 → 2,159 | 3 |
| The Way | 1.96 → **0.76** | 102 → 107 | 541 → 545 | 3 |
| Sunset Over Imdahl | 0.87 → **0.59** | 86 → 88 | 892 → 906 | 3 |
| El Dorado | 0.25 → **0.16** | 14 → 14 | 71 → 71 | 3 |
| Lisa the First | 1.40 → **0.56** | 11 → 9 | 43 → 35 | 1 |
| Zounds | 1.34 → **0.46** | 82 → 88 | 565 → 568 | 1 |
| Desert Nightmare | 0.80 → **0.48** | 107 → 84 | 668 → 641 | 1 |
| Ib | 0.79 → **0.57** | 86 → 85 | 758 → 753 | 1 |
| The Frozen World | 0.69 → **0.44** | 126 → 139 | 731 → 747 | 1 |
| The Book of Three | 0.65 → **0.28** | 79 → 92 | 647 → 660 | 1 |
| Dooms2 | 0.38 → **0.19** | 124 → 117 | 1,047 → 1,065 | 1 |

All twelve `.sfc` and `.msu` are byte for byte equal by `advocate compare`.

The eleven ports but ABL add up to 25 GiB of peaks before and 8 after:
the bound of a parallel cold build, which was not run.

**What the threshold costs**: Sunset's system time goes from 2 to 10 s of
CPU, about 1 % of its build; 4 and 16 MiB cost the same there, so it stays
at 1.

**Fewer maps at once**, measured with 8 cores instead of 16 on Vampires
Dawn: 2.97 GiB against 3.40, in 960 s against 798. Not worth it.

### 2026-12-17, Carpintero: done, on main as it is today

`main` moved twice more while this was measured, the last time to
the-advocate c2f4579f and the ports cf9a7c40 —the black under a tint, which
changes the ROMs—, so both sides were built again there, one game's before
and after next to each other, `NO_CACHE=1`, one run each. **The machine was
in use on 2026-12-17**, by taro in a video call and by other agents: a
small difference in time says nothing, here or in the table above.

| game | peak, GiB | user + sys, s | wall, s |
|---|---|---|---|
| Vampires Dawn | 15.27 → **3.57** | 4,763 → 4,169 | 910 → 659 |
| A Blurred Line | 3.32 → **1.06** | 2,229 → 2,212 | 305 → 294 |
| The Way | 2.13 → **0.74** | 544 → 525 | 103 → 100 |
| Lisa the First | 1.37 → **0.55** | 51 → 41 | 13 → 11 |
| Zounds | 1.33 → **0.49** | 580 → 583 | 92 → 91 |
| Sunset Over Imdahl | 0.84 → **0.57** | 934 → 933 | 95 → 95 |
| Ib | 0.84 → **0.58** | 799 → 805 | 98 → 103 |
| Desert Nightmare | 0.80 → **0.49** | 662 → 666 | 90 → 90 |
| The Frozen World | 0.76 → **0.45** | 749 → 762 | 153 → 152 |
| The Book of Three | 0.65 → **0.30** | 633 → 619 | 71 → 71 |
| Dooms2 | 0.37 → **0.19** | 1,023 → 1,048 | 121 → 127 |
| El Dorado | 0.26 → **0.16** | 69 → 67 | 15 → 13 |

**The 12.5 GiB this task opens with is Vampires Dawn's**, not ABL's, which
peaked at 3.5.

On that merge, all passing: `advocate compare` of the twelve ports' `.sfc`
and `.msu` and of the test game's fourteen cartridges, equal between main's
tools and the branch's; `just test`; `just lint`; `just crate-test` of
`wally`, `voodoo`, `rm2k-render`, `images`, `convert` and `advocate`; the
ports' `just boot`; ABL's `just tests`. The ports' whole `just build` was
run on the merge before, with eb11b58d. The test game was built and not
played: its cartridges are equal.

Not verified: a parallel build of the ports, whose bound is the sum of the
peaks, and the threshold's sweep, cut after its first round.

**To merge**: install `advocate`.

### 2026-12-17, Carpintero: main merged once more

the-advocate dfd5dfcb and the ports 5721da40: only tests, the harness and
the bsnes core, no Rust and no `runtime/`. `just test` run on it; the rest
of what is above is from the merge before.

### 2026-12-17, Hornero: Merged

Merged into main and pushed: the-advocate 42b91398, docs 5cc00675. The merged trees are the same as Carpintero's branches, so the runs of the report hold: every port's .sfc and .msu and the test game's cartridges equal to main's by advocate compare, just test, just lint, the crates' tests, the ports' just boot and ABL's suite. Not installed here yet: the machine is in use, and it goes in before the next build.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
