---
name: "The harness's callbacks run on bsnes's 32 KB stacks"
description: "bsnes calls the harness's Python audio, video and input callbacks from inside its cothreads, whose stacks are 32 KB with no guard page; a callback that goes some 30 C calls deep overflows silently into the heap"
type: bug
status: draft
status-changed: 2026-12-05T01:27:03-03:00
created: 2026-12-05T01:27:03-03:00
author: tijereta
links:
  found-in: [the-test-game-s-msu-effects-break-bsnes-late-in-the-suite]
---

Seen by Tijereta on 2026-12-05, doing
[`the-test-game-s-msu-effects-break-bsnes-late-in-the-suite`](the-test-game-s-msu-effects-break-bsnes-late-in-the-suite.md),
while that crash still looked like a stack overflow (it was not: it was
bsnes's audio buffer).

bsnes runs the CPU, the SMP, the DSP and the coprocessors as libco
cothreads, each on a stack of `Thread::Size` = 4 KiB × `sizeof(void*)` =
32 KB, `malloc`'d, with no guard page (`sfc/sfc.hpp`, `libco/amd64.c`).
The libretro callbacks are called from there: the audio one, for
instance, from `Emulator::Audio::process` under `DSP::main`. So the
harness's Python callbacks (`_on_audio`, `_on_video`, `_on_state`,
`_on_env` in `retro.py`) run on those 32 KB, and Python's own
stack-overflow check does not apply to them.

Measured with a probe that replaces `_on_audio` by one that, on its fifth
call, recurses through a C function (`functools.reduce` with a lambda)
before calling the real one, on the test game's `release`, ten frames:

* on the installed bsnes core, 25 levels pass and 50 segfault;
* on the same core built with a `PROT_NONE` page under each cothread
  stack, 20 pass and 30 fault on the guard: between 20 and 30 levels the
  installed core writes below the stack, into whatever the heap has there,
  without failing.

snes9x has no cothreads: 50 levels pass there.

What the harness's callbacks do today is shallow, and no run of the
suites was seen to overflow. What could go deep there without anyone
writing it: a garbage collection that starts inside a callback, with the
finalizers of whatever was waiting to be collected.
