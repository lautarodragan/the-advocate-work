---
name: "Vampires Dawn: the morning scene in Valnar's room does not start"
description: "An event on map 88 teleports to map 87 and goes on running there until it turns on switch 127; the AutoStart page that switch opens on map 87, event 27, never runs, and the hero walks free"
type: bug
status: done
status-changed: 2026-12-14T02:04:41-03:00
created: 2026-12-13T15:26:54-03:00
author: hornero
agents: [Hornero, Cardón]
assignee: taro
---

Reported by taro on 2026-12-13, playing Vampires Dawn on the build
the-advocate `eabf6343`, ports `7d717e32`:

> Referencia: `Map 0087 "Valnars Zimmer", event 0027 "EV0027" at (0, 9)`.
>
> No parece dispararse el AutoStart.

The debug screen in taro's captures has switches 121 to 127 ON
(`0127: Nachbalkon`) and 128 to 130 OFF, and the hero is on map 87 and can
walk and talk. Asgar (event 28) and Alaine (event 29) are drawn, and their
only page with a graphic needs switch 127 too, so the map did see that
switch.

**What the data says** (`vampires-dawn/data/maps/`):

* Map 87, event 27, page 1: `auto_start`, condition switch 127. It sends
  events 28 and 29 walking, `ProceedWithMovement`, then the dialogue
  "Good morning, Valnar !!!". Page 2: `auto_start`, switch 128.
* Map 88, event 3, page 1, the branch "He goes back to sleep ...":
  `Teleport` to map 87 (9, 14). Then, **still running on map 87**: it
  moves the hero, two messages ("A bed ! ..."), two `TintScreen`s,
  `ControlSwitches 127 ON`, `ControlVars 4`, end.

So switch 127 turns on from an event of the map before, which is still
running after its `Teleport`. In RM2k, once that event ends, map 87's
pages are refreshed and event 27's AutoStart runs. This is a guess and
not yet measured: our runtime refreshes the pages (Asgar and Alaine
appear) but does not start an AutoStart page that opened while a carried
event was running, or does not look again once the carried event ends.

**What to do**: reproduce it in the test game: an event teleports, keeps
running on the new map and turns on the switch of one of that map's
AutoStart pages. Then fix it in the runtime so the AutoStart runs when
the carried event ends, as RM2k does, and check map 87 in Vampires Dawn.

## Log

### 2026-12-13, hornero: Taken for Cardón

Taken for Cardón, from the-advocate eabf6343, ports 7d717e32, docs 14ec302. Test-game map for it: Map0090.

### 2026-12-13, hornero: taro came by the escape branch

> Yo elegí la otra opción — escapar. Fui al bosque, me encontraron los lobos, y aparecí nuevamente en el castillo.

So the path was map 91 (Asgars Wald), events 27 and 29 to 33, page 1: collision pages on switch 126. Each one does Teleport to map 87 (3, 6), Wait 30, TintScreen, ControlSwitches 127 ON, end. It is the same shape as map 88: a carried event turns on map 87's AutoStart switch after the teleport. Cardón was told.

### 2026-12-13, hornero: taro's save

taro's save (slot 2, at the save stone in map 87, before the balcony) is in /shared/captures/2026-12-13-valnar-morning/, with its README. Cardón was told.

### 2026-12-13, Cardón: A first case in the test game, which does not reproduce it

The test game's map 90, "Bedchamber" (the guide's last teleport), and the tester's case `carried-autostart` ("Commands"): the case —a shelf page the board calls— teleports to map 90, waits 5 frames there and turns switch 1993 on; the Waker, event 1, has an autostart page on 1993 that adds 1 to variable 2050 and shows a box; the Guest, event 2, is drawn on 1993. Switch numbers past 2047 do not fit the ROM's table (SWITCHRAM), so 1993/1994 and not 2050/2051. The map needed `[maps] below = 91` in the test game's `advocate.toml`, or the teleport went to a "missing map 90" box.

**This shape does not reproduce it**: on snes9x, with the runtime at eabf6343, the Waker's autostart runs as soon as the carried page ends (variable 2050 = 1, its box up). So the cause depends on something map 87 or the carried pages of Vampires Dawn have and this case does not. Next: run Vampires Dawn itself, both paths (map 88's balcony choosing to sleep, and map 91's wolves, a collision page), with a scratch script over the ports' harness.

### 2026-12-13, Cardón: The cause: event 27's page asks for Valnar's level, which did not compile

Reproduced in Vampires Dawn with a scratch script over the ports' harness (`~/scratch/cardon/morning/vd_check.py`): new game, switches 121 to 125 on, `go_to_map(88, 3, 11)`, A through the boxes, the second option. On map 87 switch 127 turns on at tick 6431 and then nothing: `auto_n`, `waiting_n` and `ev_active` stay 0, and a forced refresh changes nothing. The page table says why: event 27's two pages have their code pointer at 0 and bit 7 of +13 clear, so no refresh can make them autostart.

**It is not the carried page.** `culprits.json` of the build names it: map 87, event 27, page 1, command 4, `ConditionalBranch [5, 1, 2, 30, 0, 0]`: "is actor 1 at level 30 or more", RM2k's actor question 2 (`actor->GetLevel() >= p[3]` in easyrpg's `CommandConditionalBranch`). The events compiler knew questions 0, 3, 4, 5 and 6 and not 2, so it said `cannot`, and a page that cannot is dropped whole: an autostart page with no code. Both of taro's paths land on the same page.

The test game's case keeps the carried shape and its Waker now asks Bram's level twice, with an `else` each, into variable 2051. Red on both cores with the runtime at eabf6343: no box in 240 ticks.

### 2026-12-13, Cardón: Fixed: ConditionalBranch asks an actor for its level

the-advocate, branch `cardon-morning`: 691ef426 the test game's case (red), f5d6b8bf the fix, 8e60bee9 the golden.

RM2k's actor question 2 of `ConditionalBranch`, `actor->GetLevel() >= p[3]`, is now `OP_IF_ACTOR` with `COND_ACTOR_LEVEL`: the threshold in the operand's low byte, against the level byte of the actor's `FAR_EXP` slot; an actor with no slot answers with its starting level, which the compiler puts in the high byte (`Game::actor_levels`, from `rm2k_rules::actor::initial_level`). In the runtime its piece goes last in `op_if_actor`, past `actor_yes`: anywhere above, the dispatch's `beq`s to the questions below went past 127 bytes.

Vampires Dawn has 84 pages where this question was the only culprit; with the fix the build compiles 18556 of 18562 map pages, against 18472 before, and still fits (0 free data banks before and after, bank 1 with 39 B left).

#### What was run

* `test_carried_autostart.py`: red on both cores with the runtime at eabf6343, green with these tools; golden equal at 15 bits on both.
* `cargo test -p rm2k-snes-events -p rm2k-snes-mapdata`: green, with a new unit test for the bytes; `just test` (the root's pytest): 31 passed.
* Vampires Dawn built with these tools (`just build` in the ports worktree), and `~/scratch/cardon/morning/vd_check.py`: the balcony path (snes9x) and the wolves path (snes9x and bsnes): event 27 starts as soon as the carried page ends, Asgar and Alaine walk to the bed and talk, and on the runs given enough ticks the scene ends with switch 128 on and control back. Before the fix the same script left `auto_n` at 0 and the hero free.
* taro's `.srm` (copied to the scratch): it holds **one** save, in the first slot's place ("File 1", Valnar L 1), and it loads on map 7, not in Valnar's room, with switches 121 to 127 off; slot 2 shows empty. From it, `go_to_map(88)` and the balcony path: the scene runs and ends (128 on) with that save's Valnar too.

Captures: `/shared/captures/2026-12-13-valnar-morning-runs/`.

### 2026-12-13, Cardón: Verified, and main merged

On `cardon-morning` at 8e60bee9 (before merging main), with `.local-tools` from that worktree:

* `cargo fmt --all --check`: clean. `just lint` (with `SOUNDFONT=…/FluidR3_GM.sf2`): exit 0, clippy and Goombario over every test-game cartridge.
* `just test-game`: 1704 passed, 53 skipped, 1 xfailed (46 min).
* Ports: `just build` (every game builds; Vampires Dawn still 0 free data banks, bank 1 with 39 B left) and `just boot`: 264 passed.
* ABL's `just tests` with these tools on the PATH: 659 passed, 2 skipped; `abl.sfc` md5 3e28285bd63127c98aa2b6913a2c8f72.

Then main merged into `cardon-morning` (2b81a0b2: Aguará's leaves above the hero, Wally only, no overlap), reinstalled, the test game rebuilt and `test_carried_autostart.py`, `test_refresh_with_autostart.py` and `test_conditional.py` run again: 10 passed. The ports' branch `cardon-morning` has no commits.

**What no suite runs**: the level question on an actor with no experience slot (the high byte's starting level): every actor of the test game has one. Vampires Dawn's morning scene itself is not a test of the ports' suite: it was run with the scratch script, both paths, snes9x and bsnes for the wolves.

To install when merging: `advocate` (the events compiler and the runtime).

### 2026-12-13, Hornero: Merged and verified

Merged into main with the others (dc713653) and verified on the merged tree: fmt, `just test`, crate tests (convert, wally, events), lint, `just test-game`, the ports' `just build` and `just boot`, ABL's `just tests`: all green. Delivered to /shared/builds/.
