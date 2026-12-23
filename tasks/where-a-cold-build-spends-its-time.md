---
name: "Where a cold build spends its time"
description: "A build with an empty cache —Vampires Dawn's takes long— has never been timed by stage nor profiled: which stages cost what, and what in the two or three dearest is intrinsic and what can be made cheaper"
type: research
status: done
status-changed: 2026-12-06T00:19:09-03:00
created: 2026-12-04T02:49:33-03:00
assignee: taro
author: hornero
agents: [Hornero, Carpintero]
links:
  relates: [a-stage-s-cache-key-once-it-is-a-library]
  found: [wally-converts-the-same-background-again, a-chipset-that-draws-alike-is-converted-whole, the-maps-pictures-are-converted-one-after-another, ca65-reads-the-cartridge-s-data-as-text, what-is-left-of-a-background-s-conversion, advocate-build-says-where-its-time-went]
---

taro, on 2026-12-04, after a Vampires Dawn build with the cache thrown
away (a reinstalled `advocate`, and `decorative_events` turned on):

> el build tardó bastante. Hay alguna oportunidad de optimización
> significativa? O el tiempo de CPU es por la complejidad intrínseca del
> proceso?

And then:

> El build frío es lo que me interesa.

The cache —its key carries the running `advocate`— is what makes a warm
build short; [`a-stage-s-cache-key-once-it-is-a-library`](a-stage-s-cache-key-once-it-is-a-library.md)
is about throwing less of it away. This one is about the cold build
itself: nobody measured where its time goes. `advocate build` prints no
times, and nothing was profiled.

## What to measure

* A cold build of Vampires Dawn's `release` —the biggest game: 438 maps—
  with `NO_CACHE=1`, or an empty `--cache`, on an otherwise idle machine:
  the wall time and the CPU time, and how many threads it keeps busy.
* The time of each stage —Wally, the images, the screens, the events,
  the battle, the music, the packing, `ca65` and `ld65`, the `.msu`—, and
  per map where a stage works per map: which maps are dearest.
* A profile (`perf`, or a flamegraph) of the two or three dearest
  stages: what in them is the work itself and what is avoidable —an
  algorithm worse than it needs, the same thing computed twice, the game
  read again, a lock that serialises—.
* The same build for ABL, to see whether the picture is the same.

The result is a research page of the book, with the date and the commits
measured, and for each opportunity found, a task (or a draft) with its
measured gain. If a timing per stage is worth keeping in `advocate build`
itself, say so: it is cheap to print and it would have answered this.

## Log

### 2026-12-04, Hornero: opened in `todo`

At taro's request. To be launched after Cardón's baking above the hero
is merged and Vampires Dawn delivered, so as not to fight for the CPU.

### 2026-12-04, Hornero: taken for Carpintero

Cardón's baking is merged (the-advocate 0b9a27d1, the ports 300d21d1)
and Vampires Dawn delivered; nothing else is running.

### 2026-12-04, Carpintero: the baseline, uninstrumented

the-advocate 0b9a27d1 (the global `advocate`), the ports 300d21d1, in a
ports worktree of my own and an empty `--cache` of my own; 16 cores,
nothing else running. `perf` cannot be installed without a partial
upgrade (`libelf` against `lib32-libelf`), and inside the container
`perf_event_paranoid` is 2 and `ptrace` is not permitted, so neither
samply nor gdb can sample: the measuring is timing spans in a branch.

Vampires Dawn's `just build` (release, without tracks), cold:
**2132 s wall, 8149 s user, 92 s sys, 9.5 GB peak RSS** —an average of
3.8 cores busy out of 16—. The CPU of the process tree, sampled every
second:

| seconds     | cores busy | CPU-s |
|-------------|-----------:|------:|
| 0–68        | 1          |    68 |
| 70–206      | 16         |  2144 |
| 211–311     | 10 → 5     |   601 |
| 312–966     | 3          |  1960 |
| 967–1918    | 2          |  1902 |
| 1919–1992   | 1          |    74 |
| 1998–2080   | 16         |  1289 |
| 2082–2132   | 1          |    50 |

The maps run on all sixteen cores for two minutes and a half, and then
three of them, and later two, keep the build waiting for half an hour.

### 2026-12-04, Carpintero: the machine's window

taro started using the machine around 09:59 (Mesen2, then a call, about
an hour). Clean runs, before it: the baseline (08:21–08:56) and the first
instrumented run, `vd-i1` (08:56–09:32). The second instrumented run,
`vd-i2` (09:28–), had its last minutes —the end of map 1, the music and
`ca65`— inside the window; its per-map numbers are taken as CPU time of
spans that ended before 09:59, and anything after is repeated later.

### 2026-12-04, Carpintero: the spans, and where the half hour goes

A patch on the-advocate, in my worktree and not committed:
`rm2k-snes/project/src/timing.rs`, a span per thread written to the file
`ADVOCATE_TIMINGS` names, and spans on every converter phase, every
stage call (with its map), `ca65`/`ld65`, the music, and inside Wally
each `convert_with`, each `layered` (with a hash of its request) and
the pieces of a background. Installed with `just install-local
.local-tools advocate`, never globally.

Runs, all cold with a `--cache` of their own under my scratch folder:

* `vd-i1` (clean): 2,169 s, 8,257 s user, the same ROM.
* `vd-i2` (its last minutes inside taro's window): 2,130 s, 8,141 s
  user, ROM `c84b0160…`, the same as `vd-i1`'s. Its maps' spans ended
  before the window.
* `vd-p3`, a cartridge of maps 181, 128 and 165 only, with finer spans
  (in the window: shares, not seconds).
* `abl`, ABL's release without tracks (in the window): 382 s, 1,891 s
  user.

What they say:

* Wally's maps are 1,958 s of the 2,132; everything else 170 s
  (preparing the maps 62 s on one thread, the music 88 s —85 s the
  volume ceilings— on sixteen, `ca65` 43 s on one).
* Map 1 is 1,842 s and its ChipSet variant 1,773 s, map 28's variant
  749 s: the phase lasts what map 1 lasts.
* `layered` is asked 3,578 times for 1,379 distinct requests: the
  repeats are 5,497 s of Wally's 6,797 s CPU. Without them the maps'
  phase would be 290 s and the build about 515 s (a simulation from the
  spans).
* `ca65`: 33 s of its 43 are the 33.5 MB of `.byte` text; the same bytes
  by `.incbin`, 0.09 s.
* ABL: the same shape; map 3 is 226 s of the 226 s phase, 86 s without
  its repeats.
* The CPU clock, sampled since taro's word (the probe and ABL's): 3.4–3.6
  GHz with all sixteen busy, about 4.5 GHz with one or two.
* The volume ceilings and `ca65`'s object survive a reinstall of
  `advocate` (their keys are what they read); Wally's answers do not.

Drafts opened, each with its measured gain:
[`wally-converts-the-same-background-again`](wally-converts-the-same-background-again.md),
[`a-chipset-that-draws-alike-is-converted-whole`](a-chipset-that-draws-alike-is-converted-whole.md),
[`the-maps-pictures-are-converted-one-after-another`](the-maps-pictures-are-converted-one-after-another.md),
[`ca65-reads-the-cartridge-s-data-as-text`](ca65-reads-the-cartridge-s-data-as-text.md),
[`what-is-left-of-a-background-s-conversion`](what-is-left-of-a-background-s-conversion.md)
and [`advocate-build-says-where-its-time-went`](advocate-build-says-where-its-time-went.md).
The research page is the book's
`research/2026-12-04-where-a-cold-build-spends-its-time.md`, branch
`carpintero-cold-build` of the-advocate-docs.

ABL and Vampires Dawn are built again from 11:05, after taro's window,
with the clock sampled, to give clean numbers beside these.

### 2026-12-04, Carpintero: the repeats after the window, and to testing

From 11:40, with the machine idle again (load 0.16) and the CPU clock
sampled every second:

* ABL's release without tracks: **372 s** wall, 1,891 s user (382 s in
  the window). Wally 221 s, all of it map 3; 83 s without its repeats.
* Vampires Dawn's release: **2,162 s** wall, 8,265 s user, the same ROM
  (`c84b0160…`) as the two instrumented runs before. Wally 1,947 s;
  without the repeats of `layered` its summed CPU goes 6,916 → 1,522 s,
  as in `vd-i2`.
* The clock: with sixteen threads busy 3.4–3.9 GHz (3.5 on average);
  with one to three, the fastest core 4.0–4.6 GHz (4.4).

So the four cold Vampires Dawn builds were 2,132, 2,169, 2,130 and
2,162 s. The page in the book has the clean numbers.

**Per-stage timing in `advocate build`**: worth having, but not as the
spans I measured with; it is the draft
[`advocate-build-says-where-its-time-went`](advocate-build-says-where-its-time-went.md).
The spans stay out of every commit; the patch is kept in my scratch
folder for whoever implements the drafts and wants to measure again.

Nothing to install when merging: the-advocate has no commits of mine,
and the ports neither. The book's branch `carpintero-cold-build`
(the-advocate-docs) has the page, from `c4edce8`; its relative links
are only `SUMMARY.md`'s and the research README's, checked.

**2026-12-06, taro**: declared done on the review of 2026-12-05 by Hurón, who measured it on the-advocate 206750ce and the ports 31bc8e74 (VD release cold 572 and 596 s, warm 12.6 s, same ROM).
