---
name: "The suites take considerably less, covering the same"
description: "The test game runs in one process unless told otherwise: 1 h 24 min in series, 13 to 26 in parallel. That first, and then where the time of the whole verification goes, measured, without losing a case, a core or a golden"
type: test
status: doing
author: taro
agents: [Hornero, Carpintero]
assignee: carpintero
links:
  relates: [bsnes-draws-every-frame-of-the-suites, processes-does-not-follow-the-suites-running, the-suites-keep-every-console-they-opened]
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
