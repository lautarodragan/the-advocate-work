---
name: "A cold `advocate build` peaks at 12.5 GiB"
description: "Wally's memo of `layered` answers took the cold build from 9.3 GiB to 12.5 GiB at its peak; three builds and the suites of eight agents at once ran the machine out of memory on 2026-12-15. Bring the peak down without making the build slower"
type: optimization
status: doing
author: hornero
agents: [Hornero, Carpintero]
assignee: carpintero
links:
  relates: [wally-converts-the-same-background-again, the-ports-build-with-tracks-passes-the-container-s-thread-limit-and-hangs]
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
