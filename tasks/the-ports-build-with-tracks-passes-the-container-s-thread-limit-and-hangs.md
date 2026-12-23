---
name: "The ports' build with tracks passes the container's thread limit, and a renderer hangs forever"
description: "The ports' root `just build` builds every game at once; with TRACKS=1, which `just deliver` asks for, their parallel renders passed the container's 2048 pids, so ffmpeg and fluidsynth failed to make threads, and one fluidsynth waited on a futex for four hours, with no CPU and no output, until it was killed"
type: bug
status: todo
status-changed: 2026-12-16T16:31:39-03:00
created: 2026-12-16T16:31:39-03:00
assignee:
author: hornero
agents: [Hornero, Carpintero]
links:
  relates: [advocate-build-peaks-at-12-gib]
---

Seen by Hornero on 2026-12-16, delivering the ports' builds from the
the-advocate `c4dc5f6c` and ports `9d9d0ccd`. taro noticed it: the
delivery had been running for almost four hours with no output and no CPU.

**What happened**: the root's `just deliver` runs the root's `build`, which
starts one `just build` per game, all at once. Each one is told
`TRACKS=1`, and each renders its MSU-1 tracks in parallel. Together they
passed the container's process and thread limit: `pids.max` is 2048 in
its cgroup.
- Desert Nightmare: `ffmpeg … pthread_create() failed: Resource temporarily unavailable`
  and "could not decode wind_Effekt2.mp3".
- The Way: `libgomp: Thread creation failed` and "fluidsynth could not
  render WayStrataTheme.mid".
- Vampires Dawn: `fluidsynth … Catacomb.mid` was left with one thread,
  asleep in `futex_do_wait` with 0 s of CPU, for 3 h 55 min. `advocate
  build` waited for it with no limit, and so did the recipe.

Built one game at a time, the same tracks render.

**What it takes**:
1. **The root's `build` launches at most `PROCESSES` games at once**, the
   variable `machine.just` already gives the boot tests. That is also
   what the RAM asks for: the 9-way build was part of the OOM of
   2026-12-15, see
   [`advocate-build-peaks-at-12-gib`](advocate-build-peaks-at-12-gib.md).
2. **The renders get a time limit in `rm2k-snes-audio`**. A render that
   does not end within a generous multiple of its song's length is killed
   and is an error that names it. It must not be a wait with no end.

## Log

### 2026-12-18, Carpintero: the first half: four games at a time

Its first half is done in [`the-suites-take-considerably-less`](the-suites-take-considerably-less.md): the root's `build` starts `BUILDS` games at a time, four by default. With four, ten games rendered all their tracks from nothing without a failure; Vampires Dawn's and The Longing Ribbon's were not among them, the run was cut first. The time limit on a render is not done.
