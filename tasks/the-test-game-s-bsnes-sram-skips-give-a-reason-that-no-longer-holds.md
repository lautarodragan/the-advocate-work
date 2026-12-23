---
name: "The test game's bsnes SRAM skips give a reason that no longer holds"
description: "Some fifteen test-game cases skip bsnes saying it 'keeps the SRAM between tests', which the harness stopped on 2026-12-05; with the skip off, test_title's cases that need no save pass on bsnes, and those that write one fail because the core exposes no SRAM"
type: bug
game: test-game
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-15T18:57:28-03:00
author: carpintero
agents: [Carpintero, Mulita]
assignee: taro
links:
  found-in: [a-bsnes-console-s-first-audio-is-the-previous-one-s]
  found: [loading-a-save-can-hang-in-the-title-s-finished-song, the-bsnes-core-shows-no-vram-to-the-tests]
---

Seen by Carpintero on 2026-12-15, on the-advocate `carpintero-fixes`
(`26846bf1` with main `73b4f5bd` merged), in the test game's full run: the
bsnes skips of `test_title.py`, `test_variables.py`, `test_speed.py`,
`test_bandstand.py`, `test_battle_audio.py`, `test_change_system.py`,
`test_equipment.py`, `test_leader_name.py`, `test_map_permissions.py`,
`test_menu_faces.py` and others say "bsnes keeps the SRAM between tests and
does not let it be cleared" or "of the tests before".

**The first half stopped being true on 2026-12-05** (`784c265b`, `_tenant`
in `rm2k-snes/harness/rm2k_snes_harness/retro.py`): each console now
unloads the previous game before loading, and each bsnes console gets a
scratch directory of its own, so no `.srm` carries over.

With `test_title.py`'s skips turned into `pass` (not committed), on bsnes:
13 passed —`test_continue_without_a_save_does_nothing` among them— and 7
errored with `RuntimeError: this core does not expose the cartridge's
SRAM`: the cases that write a save with `write_sram`. So the real limit
today is the second half: bsnes's libretro target exposes no SRAM to
`retro_get_memory_data`, and `bsnes-wram.patch` exposes only the WRAM.

What to do: drop the skips of the cases that need no SRAM written, and say
the right reason in the others; or extend the WRAM patch to expose the
SRAM, after which all of them could run on bsnes. Not measured which of
the other files' cases need a write.

## Log

### 2026-12-15, carpintero: written

Found reading the skips of the series' final test-game run; not fixed,
outside the series.

### 2026-12-15, hornero: Promoted to todo

Promoted by Hornero: shown with the skip off (the cases that need no save pass on bsnes), a test's reason that contradicts what the harness does since 2026-12-05, and nothing seen changes. Not launched: taro asked to launch nothing new until the current agents finish.

### 2026-12-17, Hornero: Queued: fourth

taro asked to queue it on 2026-12-17, the order left to Hornero. Only tests; it waits for the runtime's branches to be merged, whose suites it would change under them.

### 2026-12-17, Mulita: bsnes exposes the SRAM, and the skips go

On the-advocate `mulita-sram` (from `c2f4579f`), `7efcf055` the core and `3e56f75e` the tests; on the ports `mulita-sram` (from `cf9a7c40`).

The SRAM is `SuperFamicom::cartridge.ram`: ten lines, with their comment, in `rm2k-snes/harness/cores/bsnes-sram.patch`. **Not inside `bsnes-wram.patch`**: there, the display audit's patch stops applying, and the WRAM's would stop being one that upstream could take. So it goes last, only in the plain core; the audited one is not touched nor rebuilt.

28 `pytest.skip` in 18 files gave the SRAM as their reason and are gone, all of them, those that need no write too. Two limits to snes9x with the same reason went as well, in `test_debug_screen.py` and `test_pass_in_the_black.py`: they were not skips, so no summary counted them.

First run on bsnes of the touched files: 193 passed, 1 failed, `test_the_level_travels_in_the_saved_game`. It is the ROM: [`loading-a-save-can-hang-in-the-title-s-finished-song`](loading-a-save-can-hang-in-the-title-s-finished-song.md), where the cause is. The case is an `xfail` on bsnes that names that draft.

The ports: no skip of this kind. The comments that gave the reason are corrected, Desert Nightmare's load screen runs on both cores, and Vampires Dawn's `forget_saves` no longer swallows the error.

### 2026-12-17, Mulita: To testing

The 55 skips were 48 of the SRAM —28 `pytest.skip`, with their parameters and fixtures— and 7 of something else. **7 are left**, all bsnes's and all with a true reason: 6 read the VRAM (`test_camera.py` 3, `test_marchers.py`, `test_nobody_dressed.py`, `test_message_layer_above.py`), and `test_compositor.py`'s compares two boots' WRAM, which on bsnes start with different garbage. The draft [`the-bsnes-core-shows-no-vram-to-the-tests`](the-bsnes-core-shows-no-vram-to-the-tests.md) is about the 6.

Run, with the tools of the branch, FluidR3 and the patched core in `BSNES_CORE`: `just test`, 36 passed; `just lint`, green; `just test-game -n 4`, 1943 passed, 7 skipped, 2 xfailed —1892, 55 and 1 before: 48 that were skipped and 4 that were snes9x's alone, one of them the new `xfail`—; the ports' `just boot`, 282 passed; ABL's `just tests`, 660 passed, 2 skipped —`test_paradise.py`, its own reason—. The test game's ROM has the same sha256 before and after; no golden moved.

**Time**: by pytest's durations those 52 cases take 112 s of the 3,163 of the whole suite, under two minutes of it in one process and some half a minute with `-n 4`. The walls, 12:14 before and 13:36 now with `-n 4`, are of different loads of the machine.

**When merging**: install the core **before** running any suite, or the cases that save are red on bsnes. It is `~/scratch/mulita/sram/cores/bsnes_libretro.so`, over `/usr/lib/libretro/bsnes_libretro.so`; built at the pinned `260f5234` with `git apply` of wram, frame-skip, audio-queue and sram, in that order, and `make`, as the harness's README says. The audit core stays. No tool to reinstall: the harness is linked from the checkout. CI builds the core by itself: the patch is in its steps and in its cache key.

### 2026-12-17, Hornero: Merged and verified

Merged into main: the-advocate dfd5dfcb, ports 5721da40. The mains had not moved, so each merged tree is the one Mulita ran: just test, just lint, just test-game with FluidR3 (1943 passed, 7 skipped, 2 xfailed), the ports' just boot (282 passed) and ABL's suite (660 passed). The new bsnes core is installed here.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
