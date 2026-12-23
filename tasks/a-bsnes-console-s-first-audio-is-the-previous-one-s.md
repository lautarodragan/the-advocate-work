---
name: "A bsnes console's first audio is the previous one's"
description: "The first chunk of audio a bsnes console hands the harness carries up to 799 frames of the previous console's last samples: bsnes-libretro's static audio buffer is not emptied by a load"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-05T01:27:03-03:00
author: tijereta
assignee: taro
agents: [Carpintero]
links:
  found-in: [the-test-game-s-msu-effects-break-bsnes-late-in-the-suite]
  relates: [the-kiosk-s-route-effect-test-is-flaky-in-bsnes]
  found: [the-test-game-s-bsnes-sram-skips-give-a-reason-that-no-longer-holds]
---

Seen by Tijereta on 2026-12-05, doing
[`the-test-game-s-msu-effects-break-bsnes-late-in-the-suite`](the-test-game-s-msu-effects-break-bsnes-late-in-the-suite.md),
on the-advocate `tijereta-msu` (from `31b82fff`), with the test game's
`release` on bsnes.

bsnes-libretro queues its audio in a static `audio_buffer` and hands it
to the frontend only when the index reaches `audio_buffer_max`, 1600
values once the timings were asked (`audio_queue` in
`target-libretro/libretro.cpp`). Neither `retro_load_game` nor
`retro_deinit` nor `retro_init` resets the index, so whatever the previous
console left queued goes out at the start of the next console's audio.

To reproduce, in a fresh process each, with `retro.Console` on
`release`: a console that ran 0 frames, then a new console run one frame,
has 0 bytes of audio; a console that ran 1 frame (or 2), then the new one
run one frame, has 3200 bytes —800 stereo frames, about 798 of them the
previous console's—.

What it reaches: any test that reads a bsnes console's `audio` from its
start, or measures where something sounds by byte counts taken from the
console's start, sees a shift of up to 1/60 s that depends on what ran
before in the process. `test_msu_effects.py` measures from the first
sample that sounds since 2026-11-30, so it does not see it.

## Log

### 2026-12-05, Hornero: promoted to todo

Measured (up to 799 frames); a harness bug with a clear fix: the first chunk after a load is dropped or the buffer emptied.

### 2026-12-15, hornero: Taken by Carpintero

Taken by Carpintero, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, carpintero: Fixed: a fourth bsnes patch empties the queue on unload

On the-advocate `carpintero-fixes` (from `26846bf1`), commit `c92722ea`; ports `carpintero-fixes`, `fa64ca71`.

The harness cannot reach `audio_buffer_index` —a static of the core—, and running whole frames to flush it does not work either: the flush lands mid-frame and the rest of the frame queues again. So the fix is in the core: `rm2k-snes/harness/cores/bsnes-audio-queue.patch` sets the index to 0 in `retro_unload_game`, which `retro.Console` already calls before the next console loads. It goes in the plain core (after the WRAM and frame-skip patches) and in the audited one (after the MSU-1 log's): CI's workflow and cache key, the harness README, `cores.py`'s hint, and ABL's `just audit-core`.

Measured, the test game's `release`, a console that ran N frames and then a new one run 1 frame: the installed core gives 3200 bytes for N = 1 and 2 (0 for N = 0), the patched one 0 for all.

New test `test_a_bsnes_console_hears_only_its_own_audio` in `test-game/tests/test_retro.py`: red on the installed core (`{1: 3200, 2: 3200, 3: 3200, 7: 0}`), green on the patched one; `test_bsnes_skipping_leaves_the_same_console` compares the audio too now. The whole file green on a core built with the patch (`BSNES_CORE` pointing at it).

**When merging**: rebuild `/usr/lib/libretro/bsnes_libretro.so` with the four patches —wram, frame-skip, audio-queue— as the harness README says, or the new test is red; and `just audit-core` in `abl/`. I built mine at `~/scratch/carpintero/fixes/cores/bsnes_libretro.so` (wram + frame-skip + audio-queue, at the pinned commit) and did not touch the global one.

### 2026-12-16, Hornero: The global core rebuilt

The patched core, built with bsnes-audio-queue.patch, is installed as this machine's global bsnes core, and `just audit-core` has rebuilt the audit core with the same patch. Both test_retro cases that asked for it pass with no BSNES_CORE override.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
