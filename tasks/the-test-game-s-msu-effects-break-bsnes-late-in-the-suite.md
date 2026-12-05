---
name: "The test game's MSU-1 effects break bsnes late in the suite"
description: "Run whole, the test game's suite crashes bsnes with a segfault, or fails an envelope, in test_msu_effects.py; the file alone, or the test_m* files together, pass"
type: bug
game: test-game
status: doing
assignee: tijereta
agents: [chaja, Tijereta]
author: chaja
links:
  found-in: [the-b-twins-terrain-numbers-and-the-inn]
  relates: [the-kiosk-s-route-effect-test-is-flaky-in-bsnes]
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
