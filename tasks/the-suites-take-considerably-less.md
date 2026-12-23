---
name: "The suites take considerably less, covering the same"
description: "The test game runs in one process unless told otherwise: 1 h 24 min in series, 13 to 26 in parallel. That first, and then where the time of the whole verification goes, measured, without losing a case, a core or a golden"
type: test
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-18T13:27:26-03:00
author: taro
agents: [Hornero, Carpintero]
assignee: taro
links:
  relates: [bsnes-draws-every-frame-of-the-suites, processes-does-not-follow-the-suites-running, the-suites-keep-every-console-they-opened]
  found: [a-start-shared-as-a-savestate, bsnes-built-with-a-profile-and-loading-once, the-longing-ribbon-s-cold-build-is-a-picture-on-one-core, which-suites-a-change-needs-while-working]
---

taro, 2026-12-18:

> me gustaría ver si podemos lograr que la test suite tarde considerablemente menos, cuando podamos. que tarde una hora o más... no es lo ideal. tal vez hayamos llegado al límite de las optimizaciones y ahora el cuello de botella sea el hardware — no deja se ser un proyecto bastante grande y complejo, con tests de muy alta calidad y covertura (y no sacrificaría nada se eso!)

**What is known already.** `just test-game` is the one suite that runs in
series: `test-game/justfile` calls `pytest` as it is, while A Blurred Line's
`just tests` and the ports' `just boot` take `-n` from `PROCESSES`. The
machine has 16 threads. The same cases, always with other work running
beside, so the times are only roughly comparable:

| how | passed | time |
|---|--:|--:|
| `just test-game` | 2,065 | 1 h 24 min |
| `just test-game -n 8` | 2,061 | 26 min |
| `just test-game -n 8` | 2,065 | 21 min |
| `just test-game -n 8` | 2,079 | 15 min |

In the same verification the ports' boot took 8 minutes, and A Blurred
Line's suite 2.

## What to do

1. **In parallel by default**, as the other two, with the same setting. That
   CI's runner, with fewer threads, does not get slower or short of memory.
2. **Measure the whole verification** —install, lint, the thirteen builds with
   their tracks, `just test`, boot, A Blurred Line, the test game— on a quiet
   machine, and each suite by its slowest cases and by what it repeats: the
   title and the walk to each case, the same start on two cores, the same
   cartridge built twice.
3. **Then what that says**, the mechanical part done and the rest with its
   numbers. To look at: a start shared as a savestate, which must not hide
   what the two cores exist for, bsnes' garbage in RAM; and which suites a
   change needs while working, the whole still running before a merge is
   taken as good.

**What is not given up** (taro's): no case, no core, no golden and no check
weaker than today's.

## Log

### 2026-12-18, Hornero: Queued

It waits for the verification that is running, since it touches the test
game's `justfile`, and for a machine quiet enough to measure. Hornero's own
verification passes `-n 8` from today on.

### 2026-12-18, hornero: With eight processes: 8 min 52 s

The whole test game on main, `just test-game -n 8`, 2,083 passed, with nothing
else heavy beside it. The boot took 4 min 37 s and A Blurred Line's suite
1 min 29 s. So what is left of the verification is mostly the builds with
their tracks: Vampires Dawn's, 570 s.

### 2026-12-18, hornero: A whole verification, stage by stage; Carpintero takes it

The last one, on `2d53a4ba`, with nothing heavy beside it: the boot 4 min 12 s,
A Blurred Line's suite 1 min 8 s, the test game with `-n 8` 8 min 21 s, 2,113
passed. The builds with their tracks, one game after another:

    BUILT abl 121 s
    BUILT book-of-three 30 s
    BUILT desert-nightmare 62 s
    BUILT dooms2 53 s
    BUILT el-dorado 9 s
    BUILT frozen-world 103 s
    BUILT ib 77 s
    BUILT lisa-the-first 10 s
    BUILT sunset-over-imdahl 84 s
    BUILT the-longing-ribbon 778 s
    BUILT the-way 83 s
    BUILT vampires-dawn 450 s
    BUILT zounds 51 s

### 2026-12-18, Carpintero: the test game in parallel by default

Branches `carpintero-suites` in the-advocate, the ports and the docs, from
2d53a4ba, 582000d5 and c7cd0ba. `test-game/justfile` takes `PROCESSES` and
`--dist worksteal`, and stops without xdist before building, as the ports'
`machine.just`; the default is half the machine's threads, because that
repository is public and knows no machine: 8 here. `-n` by hand still wins.
the-advocate `7f1c2f6b`.

**CI**: the job took 51 min 25 s, 43 min 41 s of them this suite in series
(run 50346843920), on a runner of 4 threads and 16 GB. It runs with
`PROCESSES=4`, its every thread; the suite's eight processes are 2.5 GB at
their peak here. How long it takes there is not measured: it needs a push.

### 2026-12-18, Carpintero: where the test game's time goes, and the first two cuts

The whole suite with eight processes and a profiling plugin in each, the
machine otherwise quiet: 10 min 13 s, 4,546 s of CPU, 2.52 GB at its peak.
Of those seconds:

| | share |
|---|--:|
| emulating in bsnes | 68% |
| emulating in snes9x | 12% |
| opening 1,086 bsnes consoles, 0.35 s each | 8% |
| comparing at 15 bits | 6% |
| everything else | 6% |

Read the other way, **the way to each case is half of it**: the guide's
teleport 26%, the boot and the title 15%, the board's menus 10%. The cases
of bsnes are five sixths of the time. One case was three minutes by itself,
the long book's in bsnes; after it, none passes 22 s, and the hundred
slowest of 2,121 are a quarter.

Two things came out of that, both without a case, a core or a golden less:

* **A screen at 15 bits was a Python list of tuples** (`0bc405af`): 272 s
  comparing. Kept as its bytes, 6 s.
* **The way to the case was drawn, frame by frame** (`aa73679f`): undrawn
  now, and the harness refuses to show a screen nobody drew, so a test that
  needed it goes red instead of seeing an old one. Five did.

With both, beside other work of mine: 8 min 12 s, 3,779 s of CPU.

On the way, a quirk of bsnes: the first frame it draws after the power-on or
a reset has its last line black. The harness always draws that first one now.

### 2026-12-18, Carpintero: the builds: the cache outlives a new advocate

The builds' time was not the tracks: they were all in the cache, and cost
each build less than half a second. It was that **the key of every stage's answer
carried the whole `advocate`**. Each merge installs another one, so each
verification converted the thirteen games from nothing, whatever the merge
had touched; and, since a binary names the checkout it was compiled in, what
the agent's worktree had already converted served nobody.

`ca4aca3e` keys each answer by the code of its own stage, which is what
[`a-stage-s-cache-key-once-it-is-a-library`](a-stage-s-cache-key-once-it-is-a-library.md)
asked for. Of the 112 changes to the Rust on main since 2026-12-01 —all of
which threw everything away—, Wally's maps would have been converted again
after 50, and the pictures after 24.

| the thirteen games, with their tracks | |
|---|--:|
| one after another, as verified today | 1,911 s |
| from nothing, twelve with four at a time, and A Blurred Line | 1,113 + 111 s, 4.1 GB |
| from the cache, four at a time, and A Blurred Line | 32 + 15 s, 1.6 GB |
| from the cache, twelve at once, and A Blurred Line | 24 + 15 s, 2.6 GB |

**Several games at once**: the thread limit is still 2,048. The root's
`build` ran all twelve; now it runs `BUILDS` of them, four by default, and
with four, ten games rendered all their tracks from nothing without reaching
it. How many threads that took at its peak was not recorded: the run was cut
before its end. From nothing the wall is The Longing Ribbon, a quarter of an
hour by itself with one or two cores busy:
[`the-longing-ribbon-s-cold-build-is-a-picture-on-one-core`](the-longing-ribbon-s-cold-build-is-a-picture-on-one-core.md).
Two things were tried and gain nothing: its common events' pictures in
parallel, and the largest game first.

**The install** is a stage too, though not in the list above: `advocate`
linked on one thread for six minutes. With thin LTO (`b207d5be`) from an
empty `target/` it takes 96 s against some nine minutes, and what comes out
converts A Blurred Line in the same time.

Every cartridge of the thirteen, and the test game's `release`, is the same
byte for byte by `advocate compare`: from nothing and from the cache, with
both binaries.

### 2026-12-18, Carpintero: the whole verification, before and after, and that nothing is looked at less

**A correction first.** The "before" of the first entry, 10 min 13 s and
4,546 s of CPU, was the machine on a bad hour, and the three commits that
quote it carry it in their messages. The same commit measured again
with the machine quiet takes 6 min 55 s and 3,109 s. That is the one to
compare with; the shares in its table hold.

The whole verification, through the recipes, with nothing beside it. The
"before" of the builds, the boot and A Blurred Line are the last one's,
above; the test game's is mine, quiet:

| | before | after | peak after |
|---|--:|--:|--:|
| install `advocate` | ~9 min | 96 s | |
| the thirteen builds with their tracks | 1,911 s | 49 s | 1.9 GB |
| `just lint` | not measured | 44 s | 1.0 GB |
| `just test` | not measured | 6 s | |
| the ports' `just boot` | 252 s | 176 s | 2.3 GB |
| A Blurred Line's `just tests` | 68 s | 70 s | 1.6 GB |
| `just test-game` | 415 s | 309 s | 2.4 GB |

**The 49 s are with the answers in the cache**: the case of a merge that
leaves the stages as its branch had them. From nothing it is some twenty
minutes, 4.3 GB, and the stages that changed cost what they cost.

**Processes.** The test game with 4 is 536 s and 2,104 s of CPU at 1.4 GB;
with 8, 309 s, 2,410 and 2.4 GB; with 16, 306 s, 4,633 and 4.9 GB. So the second thread of each core gives
nothing: **what is left is the eight cores**, emulating, and two thirds of
it bsnes.

#### Nothing is looked at less

A plugin that writes down every frame a test reads, the whole of both
suites, on the commits from before the undrawn waits and on the branch:

* 793 cases of the test game and 166 of the boot read a frame, the same
  ones before and after, with the same results.
* The frames are the same but in five cases. The long book's two no longer
  read the 799 pages between the ones it compares, which it never compared.
  The storm's with a stall of 260 in bsnes differs between two runs of the
  *old* code too. And two milestones of The Book of Three gave, in one run
  of the old code, other bytes than two more of the old code and the new one;
  they are goldens, and green in all.
* **With one wrong pixel in the middle of every frame read**, the same 690
  cases of the test game and the same 120 of the boot go red, before and
  after.
* And a frame that was not drawn is an error, not an old frame: that is how
  the thirty-odd waits that had to be drawn were found.

**Order**: whole and green with the cases shuffled twice, with other seeds,
with eight processes and with sixteen.

#### Run on the branch, merged with main

`just lint`, `just test` (41), `just boot` (309 passed), A Blurred Line's
`just tests` (660 passed, 2 skipped) and `just test-game` (2,134 passed, 7
skipped, 1 xfailed). The thirteen games and the test game's fourteen
cartridges, the same byte for byte as 2d53a4ba's by `advocate compare`. And
the first CI run of the parallel suite, without the undrawn waits: 1,724 s
where it was 2,681.

**To install when merging**: `just install advocate`, and nothing else. The
first build after it finds the answers this branch left in the cache, if no
stage changed on the way.

### 2026-12-18, hornero: Merged and verified whole: 12 min 19 s

the-advocate `38928622`, the ports `80fca466`. On the merged tree: lint,
`just test` (41), the converter's crate (114), `just boot` (309 passed), A
Blurred Line (660 passed, 2 skipped), the test game (2,134 passed, 7 skipped,
1 xfailed). **739 s from installing to the last suite**: install 89, lint 36,
the thirteen builds with their tracks 48, boot 177, A Blurred Line 69, the
test game 310.

The thirteen cartridges are the same byte for byte as the ones delivered
today, by `advocate compare`, built from the cache; and Ib, The Way and The
Frozen World also with `NO_CACHE=1`. The new commits' time in CI is still to
be read.

### 2026-12-18, hornero: CI too: from 51 minutes to 19

Run 50401590689, on the-advocate `38928622`: green in 18 min 40 s, where it
took 51 min 25 s before this task. Its test game step is 890 s; it was 2,681
in series, and 1,724 with only the processes.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
