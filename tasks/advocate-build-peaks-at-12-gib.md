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
