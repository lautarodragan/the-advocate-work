---
name: "The suites keep every console they opened"
description: "A worker of the suites grows with each console it opens, to 1.8 GB in ABL's: the old ones wait for Python's cycle collector, and glibc keeps what they free. A trial took ABL's suite from 4.9 GB to 3.0 GB at its peak"
type: optimization
status: doing
author: hornero
agents: [Hornero, Carpintero]
assignee: carpintero
links:
  relates: [advocate-build-peaks-at-12-gib]
---

taro asked on 2026-12-17 whether the suites' memory could come down too, as
the build's had. Measured by Hornero at the-advocate `42b91398` and the
ports `5721da40`, with Calandria's suites running beside: the times are
rough, the memory is not.

**ABL's suite**, eight workers, the memory of them all (PSS) at the peak:
**4.9 GB**, going up from 1 GB to the end. Most workers end near 0.6 GB and
one at 1.8: `test_scene_each_troop_of_the_cartridge_draws_everyone`, which
opens a console per troop, each with a ROM of its own, adds 1.4 GB alone.

**Why**, two things on top of each other:

* **A console that is over is not freed.** Nothing in the test holds it;
  it frees only when Python's cycle collector passes, so it is in a cycle
  —probably its callbacks, which are methods of its own given to ctypes; not
  looked at—. Until then it keeps what it has: the ROM, 8 MB, and the audio
  of all it ran.
* **glibc keeps what is freed**, as in the build: with nothing else changed,
  collecting by hand at the end gives back 1 MB of 1,000.

The cores do not leak: sixteen different ROMs loaded in a row stay at 70 MB
in snes9x and 236 in bsnes, and at 53 and 186 with the threshold below.

**Tried**, without touching the repo:

| | that test's file, alone | the whole suite, at its peak |
|---|---|---|
| today | 1,000 MB | 4.9 GB |
| `MALLOC_MMAP_THRESHOLD_=1048576` | 980 MB | 4.1 GB |
| and `gc.collect()` before each console | 193 MB | 3.0 GB |

The suite took 120 s with the collector and 80 to 90 without: collecting
each time is not the fix.

**What to do**: break the cycle when a console gives its core up
—`_leave`, in `rm2k-snes/harness/rm2k_snes_harness/retro.py`—, so it is
freed on the spot for nothing, and drop there what nobody asks an old
console for, its audio first if that holds; and set the threshold in the
harness, which every suite goes through. Then measure again ABL's, the
ports' boot and the test game's, and look at what is left: bsnes alone is
some 190 MB a worker, and the rest of a worker's was not looked into. The
suites may not get slower.

## Log

### 2026-12-17, Hornero: measured and written, to todo

> Creés factible bajar la RAM de las test suites también?

taro's question. Not started.

### 2026-12-17, Hornero: The ports' boot suite

The ports' just boot, eight workers, the ports built: 5.9 GB at its peak, 1 GB at the start and some 5 GB from the middle to the end; 282 passed in 4:01 with Calandria's suites beside. The same growth as ABL's. The test game's was not measured.
