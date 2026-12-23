---
name: "The test game's MSU-1 effects break bsnes late in the suite"
description: "Run whole, the test game's suite crashes bsnes with a segfault, or fails an envelope, in test_msu_effects.py; the file alone, or the test_m* files together, pass"
type: bug
game: test-game
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-11-30T21:01:45-03:00
assignee: taro
agents: [chaja, tijereta]
author: chaja
links:
  found-in: [the-b-twins-terrain-numbers-and-the-inn]
  relates: [the-kiosk-s-route-effect-test-is-flaky-in-bsnes]
  found: [a-bsnes-console-s-first-audio-is-the-previous-one-s, mesen-s-against-snes9x-with-the-core-unloaded-between-consoles, the-harness-s-callbacks-run-on-bsnes-s-32-kb-stacks]
---

Seen by Chajá on 2026-11-30, running the test game's whole suite for
[`the-b-twins-terrain-numbers-and-the-inn`](the-b-twins-terrain-numbers-and-the-inn.md),
in bsnes only, always in `tests/test_msu_effects.py`:

* on the branch `chaja-b` (from the-advocate `9014c749`), twice in a
  row, pytest died with a **segmentation fault inside
  `bsnes_libretro.so`** in
  `test_with_msu_the_sound_effect_plays_whole_and_at_its_rate[bsnes]`,
  from `at_the_kiosk`, after some 810 tests had passed;
* on `9014c749` itself, untouched, built with the global tools, the
  whole suite gave **1 failed**:
  `test_with_msu_a_routes_sound_effect_plays_whole[bsnes]`, "Knock's
  envelope with MSU-1 does not follow the WAV's (0.890)", `> 0.92`.

The same file alone passes (10 passed), and every `tests/test_m*.py`
together too (135 passed): what breaks depends on what the process ran
before, so it looks like state left in the bsnes core —or in the
harness's MSU-1 card— by an earlier test, not the ROM.

To reproduce: `SOUNDFONT=… just test` in `test-game/`, whole, and look
at `test_msu_effects.py`. Not looked for: which earlier file leaves
what.

## Log

### 2026-11-30, Hornero: promoted to todo

Promoted by Hornero: seen twice by Chajá (a segfault in bsnes at
`test_msu_effects.py`, late in the whole suite) and once by Hornero the
same day with the other symptom
([`the-kiosk-s-route-effect-test-is-flaky-in-bsnes`](the-kiosk-s-route-effect-test-is-flaky-in-bsnes.md):
the envelope at 0.890); green alone every time. A flaky test, whose fix is
the tests' or the harness's; nothing seen or heard changes. Both are best
taken together.

### 2026-11-30, Hurón: the same segfault, under gdb; and the envelope is a separate thing

Seen on the-advocate's `huron-b` at `7d2bbf79` (the belfry and the
street, from `9014c749`): twice in a row the same segfault, the same test.
What was found about it, not fixed:

* **Where**, under gdb, running the files before `test_msu_effects.py`
  and it in one process:

      #0  Emulator::Audio::process()      bsnes_libretro.so
      #1  SuperFamicom::DSP::main()
      #2  SuperFamicom::SMP::synchronizeDSP()
      #3  SuperFamicom::SMP::read(unsigned short)

  booting the control's card, the second MSU-1 console of that test.
* **Not one test**: bisected, each half of the files before it followed by
  it passed; it takes all of them. After merging main into the branch
  (`f207d425`) the same run passed (838 passed), and so did the whole
  suite: a crash in the core that heap layout hides or shows.
* **What the harness does that may be its cause**, read in
  `rm2k-snes/harness/rm2k_snes_harness/retro.py` and bsnes's libretro
  target (`target-libretro/libretro.cpp`, `ref/bsnes-libretro`): every
  load that is not a kept power-on —an MSU-1 card, always— calls
  `retro_init` again with the previous game still loaded and without
  `retro_unload_game` or `retro_deinit`; bsnes's `retro_init` deletes the
  old `Interface` and leaks the old `Program`. Unloading and deinitialising
  before such a load was tried: the suite then died much earlier, in
  `test_arrow_and_bar.py`, inside the console's `__init__`. Reverted.
* **The envelope at 0.890 is not this**: it is bsnes's power-on garbage
  moving where the effect starts inside the recorded tick, reproduced
  without load and fixed in the test —see
  [`the-kiosk-s-route-effect-test-is-flaky-in-bsnes`](the-kiosk-s-route-effect-test-is-flaky-in-bsnes.md)—.

What is left: what in `Audio::process` reads freed memory —a stream of a
previous load, the platform pointer of a leaked `Program`—, with a core
built with symbols or ASan, and a load the core expects.

### 2026-11-30, Tijereta: the segfault, alone too, and where in bsnes

Seen on `tijereta-b` (the-advocate, from `9014c749`, with maps 56 to 58
and four guide entries more), in
`test_with_msu_the_sound_effect_plays_whole_and_at_its_rate[bsnes]`:

* **with that branch's ROM the file alone crashes every time**:
  `pytest tests/test_msu_effects.py -k 'bsnes and whole'`, five runs. With
  `9014c749`'s ROM it does not, with the same `.msu` and tracks byte for
  byte, and the branch's ROM copied into a `9014c749` checkout crashes
  there. In the whole suite it crashed three runs of four.
* It is the test's **second** console, the control card with the effects
  negated, booted while the first —which just played Attack1 from the
  `.msu`— is alive. Two cards booted in a row without playing the effect
  first do not crash. gdb:

      #0 Emulator::Audio::process()   bsnes_libretro.so
      #1 SuperFamicom::MSU1::main()
      #2 SuperFamicom::MSU1::Enter()

What looks likely, not checked: the harness loads the core again in the
same process without `retro_unload_game`/`retro_deinit` (`retro.py`,
`_PowerOn`), and bsnes's global `Emulator::Audio` keeps the first
console's MSU-1 stream, so whether it crashes depends on where that
stream was —which moves with what the ROM does before, and the guide's
length moved it for this branch—.

### 2026-12-05, Hornero: red on main, taken for Tijereta

The same crash, three runs in a row on the-advocate `31b82fff` (Chajá's
System change): Chajá's run, Hornero's, and CI run 47473378887, the
first red on main from it. The file alone passes.

### 2026-12-05, Tijereta: it was bsnes's audio buffer, overflowed by asking the timings late

On the-advocate `tijereta-msu`, from `31b82fff`. **My 2026-11-30
hypothesis was wrong**: not the MSU-1's stream, and not the second load.

#### The cause

bsnes-libretro keeps the audio in a static `audio_buffer` of 1920 values
and hands it over in `audio_queue` when the index *equals*
`audio_buffer_max`, a static that starts at 1920 and that
`retro_get_system_av_info` lowers to 1600 for an NTSC game. The harness
asked the timings only in `Console.sample_rate`, so the first time a
process asked was wherever the first test wanting a sample rate on bsnes
was —`_the_effect` in `test_msu_effects.py`—. If at that moment the
buffer held more than 1600 values, the index never equals the length
again: it writes past the buffer and, 192 bytes later, over
`Emulator::platform`, the next symbol in `.bss`. The next sample calls
through it. Under gdb, on a build of the same core with symbols:
`platform` = `0x7fa200000000`, its low half overwritten by two silent
samples, faulting in `Audio::process` from `DSP::main` (Hurón's chain).
In the suite the samples were not silent, the half-written pointer stayed
readable and the fault moved to the vtable load, `Audio::process+0x286`,
the offset 2026-11-30's faulthandler gave. Neither the index nor the
lowered length is reset by a load, so where the index stood was the sum
of all the audio every bsnes console before had made: the file alone
passing, a guide entry more or less moving it, Hurón's bisection needing
every file.

How it was found: an ASan build of the core saw nothing (the overflow is
inside `.bss`, not the heap); disassembling the faulting offset showed a
load through `*Emulator::platform`, and `nm` put `audio_buffer` right
below it.

#### Reproduced deterministically, red before and green after

* In a fresh process: a bsnes console, `k` frames, `sample_rate()`, 60
  frames more. For k from 0 to 12, **k = 6 and k = 12 segfault every
  time**, the rest pass. It is `test_retro_load.py`'s first case: red
  before (`[(6, -11), (12, -11)]`), green after.
* The real test: a preamble test that runs one bsnes console `K` frames,
  then `test_msu_effects.py -k 'bsnes and whole'`. With the old harness
  **K = 3 segfaults three runs of three**, in
  `test_with_msu_the_sound_effect_plays_whole_and_at_its_rate[bsnes]`,
  line 192 —the control's `_from_the_speaker`—, the suite's place;
  K = 0, 1, 2, 4 and 5 pass. With the fix alone, K = 0 to 5 pass; with
  both commits, K = 0 to 5, and K = 3 three runs of three.

#### The fix, in the harness

`retro.py`'s `_load` asks `retro_get_system_av_info` right after
`retro_load_game`, as a frontend does: the first load of a process asks
before any frame, so the length is lowered with the buffer empty. Commit
"Harness: ask the timings at every load, before bsnes's audio buffer
overflows". It names no game.

#### What the same lines had, also fixed: the core was never unloaded

The assignment's hypothesis, checked: every console after the first
called `retro_init` over a core with the previous game still loaded, never
`retro_unload_game` nor `retro_deinit`. It did not cause the crash, but
measured on bsnes it did two other things:

* bsnes's `retro_init` makes a new `Program` without deleting the old
  one: **about 9 MB kept per console** (eight consoles, 191 to 276 MB; a
  pytest of the test game's bsnes cases was at 3 GB a fifth of the way).
  After: 199 to 219 MB.
* bsnes's `retro_load_game` unloads what is still loaded, which **saves
  the previous game's SRAM as the `.srm` beside the new ROM** —the save
  directory is asked from the new console's environment— and then loads
  it: every bsnes console started with the SRAM of the one before.

Now the console that holds a core leaves it when the next one loads: its
pending frame copied, the game unloaded and the core deinitialised while
its own callbacks are still installed —Hurón's 2026-11-30 attempt died
because the previous console could already be collected, and bsnes's
unload calls its environment callback—; it keeps what it ran and refuses
to run. Commit "Harness: a new load unloads the previous console's game
and deinitialises the core"; `test_retro_load.py`'s other two cases, both
red before. ABL's `tests/rpgmaker/test_cores.py` said "a libretro core is
not unloaded" to explain why mesen-s stays out: rewritten as measured
before this, on the ports' `tijereta-msu`, and a draft to measure it again:
[`mesen-s-against-snes9x-with-the-core-unloaded-between-consoles`](mesen-s-against-snes9x-with-the-core-unloaded-between-consoles.md).

#### What it costs

A console's boot, 20 in a row, old harness against new, three rounds on
this loaded machine: snes9x fresh loads 65–130 ms against 57–116 ms,
bsnes 228–611 ms against 226–465 ms; kept power-ons 4.2 against 4.3 ms.
No difference above the noise. The new test file adds about 10 s of CPU
(twelve short bsnes processes).

#### Hurón's "the envelope is a separate thing"

Still separate, and closed in its own task
([`the-kiosk-s-route-effect-test-is-flaky-in-bsnes`](the-kiosk-s-route-effect-test-is-flaky-in-bsnes.md),
in `testing`): measuring from the first sample that sounds holds whatever
moves the start. One more thing that moves it was found here and is not
fixed: the first chunk a bsnes console hands over carries the previous
console's last samples, because bsnes's buffer is not emptied by a load.
A draft:
[`a-bsnes-console-s-first-audio-is-the-previous-one-s`](a-bsnes-console-s-first-audio-is-the-previous-one-s.md).
And another, found on the way:
[`the-harness-s-callbacks-run-on-bsnes-s-32-kb-stacks`](the-harness-s-callbacks-run-on-bsnes-s-32-kb-stacks.md).

### 2026-12-05, Tijereta: verified, and to testing

With the branch's harness (the test game takes its own checkout's through
`pytest.ini`; the ports took it through a `.local-tools/` in the
worktree whose `bin/advocate` links the global binary and whose
`lib/advocate/harness` links the worktree's, so nothing was compiled),
on the-advocate `tijereta-msu` before merging main (`784c265b`) and the
ports' `tijereta-msu`:

* the-advocate's `just test`: 31 passed;
* `just test-game` twice whole, `SOUNDFONT` FluidR3: 1568 passed, 52
  skipped, 1 xfailed, both runs (51 and 50 minutes on this loaded machine);
* the ports' `just boot`: 232 passed;
* ABL's `just tests`: 661 passed and 3 failed, all
  `tests/abl/test_video.py::test_the_video_starts_where_the_playthrough_does`:
  the test asked the conftest's console after booting the video's, which
  now raises. It had been reading the video's console's WRAM through the
  older one, so it compared the video's console with itself. Fixed in the
  test, on the ports' branch: the conftest's console is read first.
  `test_video.py` again: 4 passed.

After merging main (the-advocate `f8ee4416`; the ports' main had not
moved), `test_retro_load.py` and `test_retro.py` again: 7 passed. Main
touched no file of the harness.

What the suites do not cover: a PAL game on bsnes. The fix lowers bsnes's
audio length at the first NTSC load of a process; a process that loaded a
PAL game first on bsnes and then an NTSC one would still ask with whatever
the PAL console left in the buffer. No game here is PAL.

To merge: the-advocate `tijereta-msu` (two commits and the merge of
main), the ports' `tijereta-msu` (two commits, `test_cores.py`'s
docstring and `test_video.py`). Nothing to reinstall: the harness is a
link to `~/the-advocate`'s tree, so it changes when the merge lands.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
