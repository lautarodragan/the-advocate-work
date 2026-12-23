---
name: "A page that jumped to another map names that map's events by the old map's ids"
description: "After a Teleport to another map, a page that goes on there and names an event —MoveEvent, ControlVars of a character, ChangeEventLocation, FlashSprite— reaches the event that has that id's index on the map the page came from, not the event with that id on the new one, as RM2k does"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-11-29T22:20:46-03:00
assignee: taro
agents: [tijereta, Cardón]
author: tijereta
links:
  found-in: [the-move-events-and-commands]
---

Seen by Tijereta on 2026-11-29, with the-advocate `tijereta-move` (from
`fc1845ae`), in the test game's `release`.

**What happens**: a case of the meadow's tester —a page of the meadow's
shelf— did `Teleport` to the workshop (map 24), then `MoveEvent` on event
1 and `ControlVars` from event 1's cell. RM2k moves and reads the
workshop's event 1, the Mover; the ROM moved the Still, the workshop's
event 2. The case's commands are compiled against the meadow's id→index
table, and the event compiler keeps it after the jump:
`MapEvents::after_jump` in `rm2k-snes/events/src/pages.rs` says so —"an
event named by id after the jump is translated against this map and not
against the destination. No page of the game that compiles today does
it."—. A game whose cutscene teleports and then moves someone on the new
map would move the wrong one, silently.

**To reproduce**: a page on map A with `Teleport` to map B and then
`MoveEvent` naming an id of B whose index differs from that id's on A.
In the test game, a tester case with `Teleport [24, 22, 12]`,
`MoveEvent [1, 8, 0, 0, 2, 2, 2, 2]`, `ProceedWithMovement` and
`ControlVars [0, 2206, 2206, 0, 6, 1, 2]`: the variable reads 16, the
Still moved four cells down from (16, 12), and not 13, the Mover from
(24, 9). The case `variables-cells` does it through the workshop's
Director instead, for this.

**The fix is not in doubt**: after a `Teleport` to a map of the
cartridge, translate ids against the destination's table, which the
compiler knows as it knows `ctx.jump`. It changes no game that compiles
today, by the comment's own account; the test game's case could then
name the Mover itself, as RM2k's would.

## Log

### 2026-12-08, Hornero: promoted by Hornero: towards RM2k, nothing to choose

Reproduced in the test game with the case the draft gives; the fix is
not in doubt (ids after a `Teleport` translated against the
destination's table) and changes no game that compiles today, by
`MapEvents::after_jump`'s own comment, still so at the-advocate
`cd5eadd0`. Written by Chajá for Hornero, 2026-12-08.

### 2026-12-15, hornero: Taken by Cardón

Taken by Cardón, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, Cardón: Fixed with the Longing Ribbon's task: same root

The same root as [`a-map-event-named-after-a-jump-is-looked-up-on-the-map-the-page-left`](a-map-event-named-after-a-jump-is-looked-up-on-the-map-the-page-left.md): fixed for both in one commit of the-advocate's `cardon-fixes`, "An event named after a jump is the destination's". That task's log says what changed.

The test game's case is the one this draft gave, as `ids-after-a-jump`: the meadow's case jumps to the workshop and names the Mover itself, and calls the Director's page 2. `variables-cells` keeps going through the Director, and its docstring no longer says the case cannot name the Mover.

### 2026-12-16, Cardón: Verified on the merged tree; to testing

The-advocate's `cardon-fixes` at f6221d49 (main baf36e61 merged in), with its tools installed locally, run one suite at a time:

* `just test`, `just lint` (rustfmt, clippy, Goombario over every cartridge of the test game) and the event compiler's, mapdata's and bytecode's crate tests: green.
* `just test-game`, both cores: green but for `test_retro.py`'s two bsnes audio tests, which need a bsnes core built with `bsnes-audio-queue.patch` (merged into main with Carpintero's series) and fail on this machine's core whatever the branch. `test_screen_letters`'s bsnes case went red once in a parallel run and passes alone.
* ABL's `just build` and `just tests`: green.
* The ports, built one game at a time, and `just boot`: green with the ports' `cardon-fixes` (abeff60b), which starts Vampires Dawn's flying-head case with switch 17 on, since map 58's autostart now compiles and runs as in RM2k.
* Vampires Dawn's `culprits.json` against main's: 18,559 map pages compile instead of 18,556 (the ControlSwitches range, a ControlVars and the seven MoveEvents), and none is lost.

The new runtime code (`op_var_range`, `op_switch_range`, `op_var_at`, `var_slot_of`, `op_event_at`) runs in the test game's cases on both cores. What no test covers: a twin's cell in `StoreEventID`, a pointer into a variable no page names, a toggled range past 64, a `Teleport` inside a branch, and The Longing Ribbon and Ib, which are not ported here.

### 2026-12-16, Hornero: Merged and verified

Cardón's series is merged into main: the-advocate 8562ddcd, ports 7f375839. Verified on the merged tree, with Hurón's and Cardón's series together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1775 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). At the merge, Cardón's four opcodes moved up one, to 0x62-0x65, after Mulita's OP_EQUIP_HANDS.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
