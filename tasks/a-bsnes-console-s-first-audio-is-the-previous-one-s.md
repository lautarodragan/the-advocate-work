---
name: "A bsnes console's first audio is the previous one's"
description: "The first chunk of audio a bsnes console hands the harness carries up to 799 frames of the previous console's last samples: bsnes-libretro's static audio buffer is not emptied by a load"
type: bug
status: todo
author: tijereta
links:
  found-in: [the-test-game-s-msu-effects-break-bsnes-late-in-the-suite]
  relates: [the-kiosk-s-route-effect-test-is-flaky-in-bsnes]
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
