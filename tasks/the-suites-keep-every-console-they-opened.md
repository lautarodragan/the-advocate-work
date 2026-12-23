---
name: "The suites keep every console they opened"
description: "A worker of the suites grows with each console it opens, to 1.8 GB in ABL's: the old ones wait for Python's cycle collector, and glibc keeps what they free. A trial took ABL's suite from 4.9 GB to 3.0 GB at its peak"
type: optimization
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-17T11:11:31-03:00
author: hornero
agents: [Hornero, Carpintero]
assignee: taro
links:
  relates: [advocate-build-peaks-at-12-gib, the-suites-take-considerably-less]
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

### 2026-12-17, Carpintero: The cycle confirmed, and what the core holds

With the collector off, what refers to a console that gave its core up are
the four callbacks' methods and its own `__dict__`, on both cores: the
cycle is the callbacks. Dropped once the next console's six are in the core,
the old one is freed on the spot.

What is the core's own and no harness can free: bsnes, its game unloaded
and the core deinitialised, keeps some 145 MB: the bus' two tables for the
16 MB of the address space —a byte and a word each, 80 MB— and its fast
PPU's statics, 40.

### 2026-12-17, Carpintero: Four causes, not two, and each one's share

ABL's suite, at its peak, eight workers, each step on top of the last:

| | peak |
|---|---|
| today | 4.9-5.2 GB |
| the cycle broken, the ROM's copy not kept, the allocator's threshold | 3.0 GB |
| and bsnes closed when its console is over | 2.0 GB |
| and one LDB and one song a process, in ABL's own harness | 1.6 GB |

* **The cycle**: the callbacks belong to the tenant now —what the core
  points to—, and reach the console through a weak reference. It goes when
  nobody holds it, earlier than when it gives its core up.
* **The threshold** is `mallopt`, called when `retro.py` is imported: it
  reaches every xdist worker. The variable would have to be there before
  each process starts, in every recipe.
* **bsnes, plain and audited, 160 MB each**, stayed in every worker that had
  opened it once, and most of it is only given back by closing its `.so`:
  `CLOSED_WHEN_OVER`. Opening it again is 15 ms on the 210 a bsnes console
  takes. The WRAM's garbage still differs every time: 15 consoles, 15
  different ones.
* **ABL's own**: up to three LDBs a worker at some 50 MB, and every song's
  writes, 240 MB in the worker that goes through all of them.

### 2026-12-17, Carpintero: Measured, before and after, and what is left

The memory of all the suite's processes (PSS) at its highest, at
the-advocate `42b91398` and the ports `5721da40` against the two branches;
one run of each side one after the other, the after ones repeated.

| | peak, before | peak, after | time, before | after |
|---|---|---|---|---|
| ABL's, 8 workers | 4.9-5.2 GB | **1.6 GB** | 75-77 s | 73-75 s |
| the ports' boot, 8 workers | 5.9 GB | **2.1 GB** | 3:52 | 3:47-4:00 |
| the test game's, in series | 4.2 GB | **0.6 GB** | 39:39 | 44:51, 46:07 |

The boot's is the tests' alone: when its `just build` really has to
assemble, that goes higher for a few seconds, 3.2 GB here, and is the
build's.

**The test game's time is the machine's, not the change's**: seven of its
files, 151 tests, run on both sides at the same moment, twice, gave 300
against 302 s and 301 against 303. Opening and closing a bsnes console takes
15 to 30 ms more on 210 to 250, over a thousand consoles in that suite.

**A fifth cause**, which was the test game's peak: `fifteen_bits` gave a
tuple of its own to each pixel, 4 MB a screen, and the storm's test keeps a
screen per frame, 3 GB. Equal pixels are one tuple now, which is also 14%
faster to make, and that test keeps its images.

**What a worker has left**, 90 to 170 MB between tests and up to some 400
with bsnes open: Python with pytest 35, snes9x with the ROM 25 and the kept
power-on with its copy of the ROM 10, in ABL's the LDB 40; and, only while
a test holds one, bsnes 160. Not taken:

* bsnes' bus tables, 80 MB, and its fast PPU's statics, 40: only with a
  patch to the core the suites trust.
* The power-on's copy of the ROM, 8 MB a worker, to tell that the next
  console's is the same: a hash would cost more than the comparison.
* The audio of a live console, 2 KB a frame: 75 MB in ABL's longest
  playthrough, one worker at a time. Recording it only when asked changes
  every test that listens.
* Collecting before each console: what it gave is here for nothing.

**How many at once**: a suite is at most 2.1 GB, so with the 50 GB free
beside taro's desktop memory stops being what decides: eight agents, each
with a suite and Vampires Dawn's cold build (3.4 GB), would be 44. The eight
cores are the limit, and one parallel suite fills them.

`test_retro_memory.py`, in the test game, holds it: a console nobody holds
is freed with the collector off, one still held keeps what it ran, bsnes
leaves the process, twelve consoles in a row do not grow it, what is freed
goes back, a colour is one tuple. On the old harness nine of its first
eleven cases are red; the colours' came later and was not run there.

Who asks an old console for something: only the tests that hold two at
once; it still keeps its frame, its audio and its counts for whoever holds
it, so nothing was dropped.

Run on the merged branches: `just lint`, `just test` (38), the whole `just
test-game` with FluidR3 (1984 passed, 7 skipped, 1 xfailed), ABL's `just
tests` (660 passed, 2 skipped) and `just boot` (282 passed). One boot run
before it had four reds, from building two of its games by hand under it;
those passed alone and in the whole run after. No golden and no runtime
changed. After those runs only a comment in `retro.py` did.

**To install when merging**: nothing compiled. The harness is a link to the
checkout, so the merge is enough.

### 2026-12-17, Hornero: Merged and verified

Merged into main and pushed: the-advocate ab6edc01, ports fcb579b0. The merged trees are Carpintero's branches', so his runs hold.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
