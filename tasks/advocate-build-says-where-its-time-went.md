---
name: "advocate build says where its time went"
description: "`advocate build` prints no times; a line per phase of the converter and the dearest Wally maps, in `converter.log` and at the end, would have answered on its own why a cold build of Vampires Dawn takes 35 minutes"
type: tooling
status: done
status-changed: 2026-12-06T00:19:09-03:00
created: 2026-12-04T11:04:30-03:00
assignee: taro
author: carpintero
agents: [Carpintero]
links:
  found-in: [where-a-cold-build-spends-its-time]
---

Seen by Carpintero on 2026-12-04, doing
[`where-a-cold-build-spends-its-time`](where-a-cold-build-spends-its-time.md).

**What is missing**: a cold build gives no clue of where it spends its
time; only the music says it (`volume ceilings: … in 84.7 s`). Finding
out took timing spans patched into the-advocate and never committed
(a `timing.rs` in `rm2k-snes/project/`, and spans in the converter,
Wally, the cartridge and the music), because the machine allows neither
perf events nor `ptrace`.

**What would have been enough**: the converter's phases with their wall
time —preparing the maps, Wally's maps, compiling, the screens, the
music, the emission, `ca65`, `ld65`— and the five Wally requests that
took longest, in `converter.log` and as one line at the end of the
build. It is cheap: a few `Instant`s, nothing per call. The patch's
spans write a file only when `ADVOCATE_TIMINGS` names one; they were
for measuring, and are not the shape this should have.

## Log

### 2026-12-04, Hornero: promoted to `todo`

Promoted by Hornero when merging: taro's measuring task asked whether
this was worth keeping, and it is; it changes only what the build prints.

### 2026-12-04, Hornero: taken for Carpintero

At taro's request, alongside Cardón's lag work: the conflicts, if any,
should be small and mechanical.

### 2026-12-04, Carpintero: the shape

Worktrees under my scratch folder's `timings/`, branch
`carpintero-build-timings` in the-advocate (from 0b9a27d1), the ports
(300d21d1) and the book.

Not the measuring patch's spans: a `Clock` in the converter
(`rm2k-snes/convert/src/timings.rs`) with one `Instant` at each phase's
boundary in `convert::run`, one around each of Wally's requests in
`run_requests`, and two atomic counters per stage call in `stage::call`
—how many answers each phase asked for and how many the cache gave—,
carried to the conversion's threads with the cache and the log. The
converter answers the `Timings`; the cartridge's builder adds the bank
packing, `ca65` (whether its object came from the cache) and `ld65`,
appends the section to `converter.log`, and says the total and the three
dearest phases on the cartridge's `built` line. The MSU-1 tracks' line
says how long they took.

### 2026-12-04, Carpintero: ABL, cold and warm

the-advocate `82a8a09e` on `carpintero-build-timings`, installed only in
my worktree's `.local-tools` (`advocate`); the ports at 300d21d1.

**The ROM does not change**: ABL's `release` built with the global
`advocate` (main, 0b9a27d1) and with mine gives the same `abl.sfc`
(`3c0b2e76…`) and `abl.msu` (`495602cc…`), byte for byte, on the cold
build, the warm one (`--force`, every answer from the cache) and the
suite's build; the same hashes as `abl/build/release/` of the ports'
main checkout.

ABL's `just tests` with my tools: 666 passed, 2 skipped. Its build, cold
for every stage answer that keys on `advocate`, said:

```text
release: built in 4 min 33 s: Wally's maps 3 min 52 s, the music and the .msu 14.8 s, preparing the maps 12.5 s; 193 of 625 answers from the cache
release: MSU-1 tracks, 0 made and 106 that were already there, in 0.9 s
```

and its `converter.log` ended with:

```text
Where the time went: 273.0 s
  reading and scanning the game      1.3 s  none of 3 answers from the cache
  preparing the maps                12.5 s  4 of 56 answers from the cache
  Wally's maps                     232.2 s  none of 308 answers from the cache
  the maps' pictures and battles     2.4 s  188 of 248 answers from the cache
  compiling the events               2.3 s  none of 2 answers from the cache
  the screens                        0.6 s  none of 3 answers from the cache
  the pictures and the battle        1.1 s  none of 4 answers from the cache
  the emission                       1.1 s
  the music and the .msu            14.8 s
  the bank packing                   0.8 s
  ca65                               0.1 s  from the cache
  ld65                               3.7 s
Wally's dearest maps:
  map 3    232.2 s
  map 32    18.8 s
  map 6     13.1 s
  map 66    12.9 s
  map 51     7.1 s
```

The answers some phases found in the cache are the images', whose key
does not carry `advocate` (the pictures, some backgrounds). The warm
build (`just build release --without-tracks --force`, an earlier version
of the line that did not yet count the answers) took 16 s, and its line
named the phases the cache does not keep: the music (11 s, the volume
ceilings already cached), the emission and `ld65`. That is why the line
says how many answers the cache gave: on a warm build the dearest
phases are not the ones that came from it, and Wally's dearest maps are
listed only among those the cache did not answer —on a warm build,
none—.

### 2026-12-04, Carpintero: Vampires Dawn, and to testing

Vampires Dawn's `release` with my tools, cold for everything that keys
on `advocate` (`just build release`, without tracks): the same
`vampires-dawn.sfc` (`c84b0160…`) and `.msu` (`02455671…`) as the ports'
main checkout and as the four cold builds of
[`where-a-cold-build-spends-its-time`](where-a-cold-build-spends-its-time.md),
byte for byte. It took 55 minutes and not 35 because Cardón's tests
and builds ran alongside (a load of 12 to 19 on 16 cores for most of it).

```text
release: built in 55 min 13 s: Wally's maps 53 min 33 s, preparing the maps 1 min 8 s, the screens 8.6 s; 807 of 1521 answers from the cache
```

```text
Where the time went: 3312.9 s
  reading and scanning the game      3.2 s  none of 3 answers from the cache
  preparing the maps                67.5 s  806 of 1028 answers from the cache
  Wally's maps                    3213.4 s  none of 443 answers from the cache
  the maps' pictures and battles     0.6 s  none of 34 answers from the cache
  compiling the events               4.4 s  none of 2 answers from the cache
  the screens                        8.6 s  none of 4 answers from the cache
  the pictures and the battle        1.4 s  none of 6 answers from the cache
  the emission                       2.3 s
  the music and the .msu             8.2 s
  the bank packing                   1.7 s
  ca65                               0.1 s  from the cache
  ld65                               1.5 s
Wally's dearest maps:
  map 1               3106.1 s
  map 1, ChipSet 90   3050.5 s
  map 28, ChipSet 71  1604.9 s
  map 179              256.3 s
  map 181              253.4 s
```

What the measuring took a patch and an afternoon for, the build now
says on its own: map 1 and its ChipSet variant are the half hour.

Checked besides: the-advocate's `just test` (31 passed), `just
crate-test` of `convert` (98), `cartridge` and `advocate`, all green,
and `just lint-rust`. The line and the section have unit tests in
`timings.rs`; the counting of what the cache gave is checked only by
the builds above —cold and warm—, not by a test. The book's
`internals/pipeline.md` has a new section, "Where a build's time went",
on branch `carpintero-build-timings` of the-advocate-docs; its one new
relative link, to the cold-build research, checked.

**To install when merging**: `just install advocate`, from
`~/the-advocate`. Every stage answer keyed on `advocate` goes cold once,
as with any new `advocate`.

**2026-12-06, taro**: declared done on the review of 2026-12-05 by Hurón, who measured it on the-advocate 206750ce and the ports 31bc8e74 (VD release cold 572 and 596 s, warm 12.6 s, same ROM).
