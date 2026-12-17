---
name: "The test game's bsnes SRAM skips give a reason that no longer holds"
description: "Some fifteen test-game cases skip bsnes saying it 'keeps the SRAM between tests', which the harness stopped on 2026-12-05; with the skip off, test_title's cases that need no save pass on bsnes, and those that write one fail because the core exposes no SRAM"
type: bug
game: test-game
status: doing
author: carpintero
agents: [Carpintero, Mulita]
assignee: mulita
links:
  found-in: [a-bsnes-console-s-first-audio-is-the-previous-one-s]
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
