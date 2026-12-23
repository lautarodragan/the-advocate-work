---
name: "The maps' pictures are converted one after another"
description: "Before Wally starts, the converter prepares every map on one thread, and in Vampires Dawn that is a minute of `rm2k-snes-images background` calls —the big pictures a map shows— with fifteen cores idle"
type: optimization
game: vampires-dawn
status: done
status-changed: 2026-12-06T00:19:09-03:00
created: 2026-12-04T11:04:30-03:00
assignee: taro
author: carpintero
agents: [Aguará]
links:
  found-in: [where-a-cold-build-spends-its-time]
---

Measured by Carpintero on 2026-12-04, doing
[`where-a-cold-build-spends-its-time`](where-a-cold-build-spends-its-time.md),
on the-advocate `0b9a27d1` and the ports `300d21d1`.

**What is seen**: in a cold build of Vampires Dawn the first 66 s keep
one core busy. 62 s of them are the loop that prepares each map
(`rm2k-snes/convert/src/convert.rs:670`, `maps::prepare`), and 57 s of
those are 38 calls of the images stage's `background`
(`rm2k-snes/convert/src/images.rs:160`), the dearest 9.8 s, then 7.2,
4.5 and 4.2 s; the rest are 22 animations (2 s) and 154 small pictures
(0.2 s).

**The bound**: the calls do not depend on each other —each is a picture
and its request—, so in parallel the minute goes to about the dearest
one, 10 s: some 50 s of a cold build on a machine with more than a few
cores. They could also run alongside Wally's maps instead of before
them. In a warm build they come from the cache.

The loop is serial because `maps::prepare` takes the `Animations` cache
by `&mut`; the pictures do not need it.

## Log

### 2026-12-04, Hornero: promoted to `todo`

Promoted by Hornero when merging: measured, independent calls run in
parallel, and the ROM must come out byte for byte the same.

### 2026-12-04, Hornero: taken for Aguará

At taro's request, to shorten the build further.

### 2026-12-04, Aguará: the maps prepared in parallel; to testing

On the-advocate branch `aguara-pictures-in-parallel`, `ff2ba67d`, from
`28a430d7`; the ports at `300d21d1`.

`maps::prepare_all` runs `prepare` on a worker per thread and hands the
maps back in order, to `Preparing::finish` one after another. What stays
serial, because the order is part of what it makes:

* **The battle animations.** `Animations` converts, in one call to the
  stage, the animations no map before asked for, so the order of the maps
  says which call converts which, and that call is a cache key. `prepare`
  only gathers the numbers now (`animations::shown_by`); `finish` asks
  for them in order.
* **The log.** Each map says its lines into a log of its own, which
  `finish` says again in the conversion's, in order. A panic's message
  goes there too, and the panic is resumed in `finish`.
* **The errors.** What can stop the conversion after the animations went
  into a closure whose `Result` is raised in `finish` after them, as
  before.

A map that stops the conversion no longer stops the later ones being
prepared: their work is only thrown away.

#### Measured: a cold Vampires Dawn build

`just build --force` in `vampires-dawn/` with `CACHE` empty and of its
own, the peak RSS from `getrusage` of the children. Other agents' suites
and builds were running: load ~7 for the first run, 12–25 for the other
two, so the totals say little; the phase does.

| | before (`28a430d7`) | after | after, again |
|---|---:|---:|---:|
| preparing the maps | 87.9 s | 27.4 s | 34.7 s |
| answers from the cache in it | 806 of 1028 | 799 of 1028 | 801 of 1028 |
| Wally's maps | 328.0 s | 320.0 s | 361.7 s |
| total, `Where the time went` | 595.6 s | 574.4 s | 603.9 s |
| peak RSS | 12.78 GiB | 12.30 GiB | 12.48 GiB |

The phase does not reach the ~10 s bound with the machine shared: the
dearest picture is not alone on its core. The few more calls not from
the cache, seven of 1028, are most likely the same picture asked by two
maps at once, both converting it before either keeps it: not measured.

**Alongside Wally's maps, not done.** Wally's requests do not depend on
the big pictures, so those could go beside Wally instead of before it,
but what that saves is at most what is left of this phase, a few percent
of the build, for a second thread pool beside Wally's. Not worth it now.

#### The ROMs, byte for byte

* Vampires Dawn's `release`, cold, before and after (both runs): the
  `.sfc` and `.msu` identical; `converter.log` identical but for the
  timings and the volume ceilings' seconds.
* The other seven games' `release`, built with my tools (`just build` at
  the ports' root, the shared cache), against what main's tools left in
  each game's `build/` of the ports checkout: identical, and their
  `converter.log` too but for paths and timings.
* `abl.sfc`, against main's: identical, sha256
  `3c0b2e76f151624c106d63e2b13f0a67fa6459e908569258708afc5b9ee230fd`.
* The test game's ten cartridges, from `just test-game`, against the
  ones in the-advocate's main checkout: identical. Those were built at
  14:05, before `28a430d7`'s merge, with that day's earlier tools.

#### What was run

All with my `advocate` (`just install-local .local-tools advocate`):
`just crate-test convert` (98 passed), `just test`, `just lint-rust`,
`SOUNDFONT=…/FluidR3_GM.sf2 just test-game` (1559 passed, 52 skipped, 1
xfailed), ABL's `just tests` (666 passed, 2 skipped), the ports' `just
build` and `just boot` (232 passed). No golden moved.

**What no test runs**: a map that stops the conversion, or panics, with
the others prepared in parallel —the log replay of a failing map and the
resumed panic are read, not exercised—.

To install when merging: `just install advocate`.

**2026-12-06, taro**: declared done on the review of 2026-12-05 by Hurón, who measured it on the-advocate 206750ce and the ports 31bc8e74 (VD release cold 572 and 596 s, warm 12.6 s, same ROM).
