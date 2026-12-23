---
name: "The revived actor's test missed the battle's COMMAND once in bsnes"
description: "test_revived_conditions.py went red once in bsnes, the battle stuck in mode 200 instead of reaching COMMAND, and green the next six runs: flaky, or a dependency on WRAM's garbage"
type: bug
status: done
status-changed: 2026-11-29T13:01:41-03:00
created: 2026-11-29T07:50:08-03:00
assignee: taro
agents: [cardon]
author: cardon
links:
  relates: [a-revived-actor-keeps-its-conditions-in-battle]
---

Seen by Cardón on 2026-11-29, running the test game's whole suite on
the-advocate `cardon-rom-grid` with main merged (`2c8b1ca2`), in bsnes:

    FAILED tests/test_revived_conditions.py::test_a_fallen_actor_holds_nothing_and_gets_up_clean[bsnes]
    AssertionError: the battle did not reach COMMAND: it is in 200

The same test, alone, right after: green in both cores, and green five
more times in bsnes. snes9x was green every time.

bsnes starts the WRAM with garbage, and snes9x with zeros, so one red in
seven in bsnes alone is what a read of uninitialised memory looks like
—`test_cores.py`'s reasoning—, or a wait in the test too short for one
round. Not looked into: the test came with
[`a-revived-actor-keeps-its-conditions-in-battle`](a-revived-actor-keeps-its-conditions-in-battle.md),
and the branch it ran on changes nothing a battle on the meadow runs (its
code assembles under `rom_grids` and only touches the grid's pointer,
whose flag `enter_map` sets on every map).

**How to reproduce**: `PATH=<tools>/bin:$PATH python3 -m pytest -q
tests/test_revived_conditions.py -k bsnes` in `test-game/`, a dozen times,
counting the reds.

## Log

### 2026-11-29, Cardón: it was the battle's audio package, missing

Not the test: with the vast's grid in the cartridge and main merged it
went red in snes9x every time, and `test_screen_letters.py`'s battle with
it. The test game's battles ask for no song and no sound effect, so the
music stage made no battle package, while the emission wrote `BA_PACKAGE`
as the index after the maps' anyway: `battle_audio_load` read the word
past the end of `packages`, $FFFF, and `place_song` walked whatever
followed the table —the CPU's PC sampled from snes9x's state sat in
`place_sample`/`place_song`, with `PKG_S` 0 and X running up through
`$F93C`…`$FA1B`—; whether it found an $FF depended on where the packing
put the table. Fixed in the-advocate `cardon-merge-fix` (`178f80ac`): the
battle's package is there, empty, whenever there are battles. The test
game's whole suite with it: 242 passed.
