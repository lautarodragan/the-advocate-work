---
name: "bsnes draws every frame of the suites"
description: "The harness tells snes9x not to draw the ticks nobody looks at, but bsnes's libretro target does not ask; drawing is 40% of a bsnes frame, and bsnes is most of the emulation in the boot and the test game"
type: refactor
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-11-22T23:47:12-03:00
author: chaja
agents: [Chajá, cardon, Carpintero]
assignee: taro
links:
  found-in: [how-much-of-a-test-is-the-emulator-drawing]
  found: [the-test-game-draws-almost-every-frame-it-runs]
  relates: [the-suites-take-considerably-less]
---

Measured by Chajá on 2026-11-22, with the-advocate at `96cec117` (branch
`chaja-emu`) and the ports at `07229dc`, in
[How much of a test is the emulator drawing](how-much-of-a-test-is-the-emulator-drawing.md).

The boot of the other games and the test game run every test on snes9x
and on bsnes. bsnes runs at ~520 fps against snes9x's ~2800 on the same
scenes, so of the boot's 925 s inside `retro_run` some 750 are bsnes'.
`retro.Console.run(draw=False)` only saves in snes9x: bsnes never asks
`RETRO_ENVIRONMENT_GET_AUDIO_VIDEO_ENABLE`, and its only frame skip,
`Interface::setFrameSkip`, is not reachable from libretro.

With a six-line patch to `bsnes/target-libretro/libretro.cpp`'s
`retro_run` —ask that question and call `emulator->setFrameSkip(skip ? 1
: 0)`—, built in `~/scratch/chaja/emu/bsnes` from `~/ref/bsnes-libretro`
at `a7e88d6` and **not installed**:

- drawing is 41.1% of a bsnes frame on abl, 39.3% on zounds and 41.2% on
  the test game (`~/scratch/chaja/emu/bench/scene.py` with
  `CORE=<that .so> SPAN=200`);
- with `bsnes_entropy=None`, skipping leaves the same screens where they
  are looked at and the same WRAM as drawing every frame
  (`bench/same_b.py`). Its audio differs from run to run in one process
  even drawing everything, so it says nothing.

What it would take, not measured: the patch beside `bsnes-wram.patch` in
`rm2k-snes/harness/cores/`, a rebuilt and reinstalled core, adding
`bsnes` to `SKIPS_DRAWING` in `retro.py`, and the suites with goldens and
`test_cores.py` on it. What skipping touches in bsnes's fast PPU: the
mosaic counter and the sprites' range and time over flags are only kept
on drawn frames.

## Comments

### 2026-11-24, Cardón: a question for taro

Still so at the-advocate `8b069fc2`: `SKIPS_DRAWING = {"Snes9x"}`
(`rm2k-snes/harness/rm2k_snes_harness/retro.py:91`). Measured gain:
drawing is ~40% of a bsnes frame, and bsnes is ~750 of the boot's 925 s in
`retro_run`.

**What to decide**: carrying one more patch to a third-party core (beside
`bsnes-wram.patch`), with a rebuilt and reinstalled core —a cost in the
toolchain— against suite time; and skipping touches bsnes's mosaic counter
and sprites' range/time-over flags, while `test_cores.py` relies on bsnes.

**Options**: (a) `todo`: the patch, `bsnes` in `SKIPS_DRAWING`, the suites
and `test_cores.py` run on it; (b) cancel.

**Recommendation**: (a): six lines in a core already patched, and the CPU
is what every agent waits on; the task checks that `test_cores.py` still
catches uninitialised WRAM with frames skipped.

### 2026-11-28, taro: a comment

> (a)

### 2026-11-28, Hornero: to todo

taro chose (a): to `todo`. The patch to the bsnes core, `bsnes` in `SKIPS_DRAWING`, the suites run on it, and `test_cores.py` shown still catching uninitialised WRAM with frames skipped. Not started.

## Log

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Carpintero

Taken for Carpintero.

### 2026-12-15, Carpintero: the patch, on CI's pin

Branches `carpintero-suites` in the-advocate and the ports, from 80dda272 and 8cbbbdba. The patch, `rm2k-snes/harness/cores/bsnes-frame-skip.patch`, written on bsnes-libretro at CI's pin, 260f5234, on top of `bsnes-wram.patch` (Chajá's build in scratch is gone): at the top of `retro_run` it asks `RETRO_ENVIRONMENT_GET_AUDIO_VIDEO_ENABLE` and calls `emulator->setFrameSkip(skip ? 1 : 0)` every frame, so bsnes's own counter never decides. The core is built in `~/scratch/carpintero/suites/core/`, not installed.

### 2026-12-15, Carpintero: bsnes in SKIPS_DRAWING; test_cores still catches garbage

the-advocate `6a978b2c` and the ports `9f761e7f`.

* `bsnes` in `SKIPS_DRAWING`; bsnes's `videoOut` is copied lazily like snes9x's `GFX.Screen` (it is only written by `videoFrame`). `Console.frames_drawn` counts what the core drew.
* `test_retro.py`: on bsnes with `bsnes_entropy=None`, drawing every frame or only the looked-at ones leaves the same screens and WRAM (not the audio, which differs run to run, as Chajá saw); and `test_a_frame_nobody_looks_at_is_not_drawn[snes9x|bsnes]`, red on the core without the patch ("bsnes drew 20 of 20 frames…"), green with it.
* CI builds the plain core with the frame skip and the audited one from a clean tree without it: its accurate PPU does not look at `frameSkip` (only `ppu-fast` does). ABL's `audit-core` is unchanged.
* The ports named `/usr/lib/libretro/*_libretro.so` by hand in six files, so `BSNES_CORE` did not reach them: they import `BSNES`/`SNES9X` from `rm2k_snes_harness` now.
* **`test_cores.py` still catches uninitialised WRAM with frames skipped**: with a bug planted in `scene_on` (`hofs_table` copied 3 bytes of 10, so HDMA reads 7 bytes nobody wrote), ABL built with it, `test_battle_scene` and `test_the_plant_battle` red on both the skipping core and the one without the patch; reverted.
* Micro-measure, the test game's release, 3000 frames in batches of 8 with the last drawn, the two cores interleaved 5 times, in process time: without the patch 6.96 s at best (median 7.16), with it 4.70 s (median 5.11), drawn frames 3060 → 435.

### 2026-12-15, Carpintero: the suites' time, before and after

On the merged tree (the-advocate `79a4ebb9`, ports `5ae55013`), with this branch's tools in `.local-tools` and `BSNES_CORE` at a bsnes built from the CI pin with only `bsnes-wram.patch` (before; byte for byte the size of the installed one) or with the frame skip too (after), one run each, back to back, before first. **The noise**: four other agents' builds and suites ran throughout, load average 12 to 41 on sixteen threads; so the number to trust is the CPU time —user + sys of pytest and its workers, bash's `time`—, which the others' load moves only through the shared caches and SMT, and wall time is reported but not leaned on. The micro-measure above, interleaved, is the one with the noise controlled for.

| | CPU before | CPU after | wall before | wall after |
|---|---|---|---|---|
| test game, `pytest tests -n 8` | 5287 s | 5181 s (−2%) | 1163 s | 1139 s |
| ports' `just boot` | 2598 s | 2379 s (−8%) | 904 s | 678 s |

The test game gains little because it draws almost every frame it runs: only `Session.run` says `draw=False` —[`the-test-game-draws-almost-every-frame-it-runs`](the-test-game-draws-almost-every-frame-it-runs.md), a draft—. The boot's walks skip, and gain more. Both green with the patched core: the test game 1738 passed, 55 skipped (the bsnes VRAM/SRAM ones), 1 xfailed; the boot 269 passed. Before, the only red was the new `test_a_frame_nobody_looks_at_is_not_drawn[bsnes]`.

### 2026-12-15, Carpintero: to testing; how the core is installed

On the merged tree, with the patched core in `BSNES_CORE`: the test game on both cores, the ports' `just boot` and ABL's `just tests` green (numbers in [`a-missing-external-dependency-fails-its-test`](a-missing-external-dependency-fails-its-test.md)); ABL's `test_cores.py` among them.

**To install, when merging** —with no suite running, since every one loads the plain bsnes—: the core built here, from bsnes-libretro at CI's pin `260f5234` with `bsnes-wram.patch` and `bsnes-frame-skip.patch`, is `~/scratch/carpintero/suites/cores-local/bsnes_libretro.so`:

    install -m 644 ~/scratch/carpintero/suites/cores-local/bsnes_libretro.so /usr/lib/libretro/bsnes_libretro.so

or built again by the harness README's steps (`git am` of both patches at `BSNES_COMMIT`, `make`). Until it is installed, the test game's `test_a_frame_nobody_looks_at_is_not_drawn[bsnes]` is red on purpose, and everything else runs as before. The audited core (`AUDIT_CORE`, ABL's `just audit-core`) does not change. No binary of ours changes.

### 2026-12-15, hornero: Merged and verified

Merged into main with Calandria's, Carpintero's and Tijereta's batches together (the-advocate 6abd879c, ports f11ed804, docs 905b17b) and verified on the merged tree: just test, lint, rust tests with DITTO_CORPUS, the test game on both cores with the frame-skip bsnes (1740 passed), the ports' boot (269 passed) and ABL's suite (659 passed). The patched bsnes is now the machine's global core.

### 2026-12-16, Hornero: Merged and verified

Carpintero's series is merged into main: the-advocate d037a8b3, ports 138dd61b. Verified on the merged tree with the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores, run with Carpintero's patched bsnes core (1752 passed; one bsnes flake, the-name-box-and-items-screen-test-is-flaky-in-bsnes, which passed alone four times); the ports' just build and just boot (269 passed); and ABL's suite (659 passed).

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
