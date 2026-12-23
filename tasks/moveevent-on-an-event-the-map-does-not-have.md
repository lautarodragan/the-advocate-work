---
name: "A MoveEvent on an event the map does not have leaves its page out"
description: "Vampires Dawn moves events 18 on map 58 and 26, 43 and 44 on map 224, which those maps do not have; the compiler refuses the target and the whole page goes"
type: bug
status: testing
status-changed: 2026-12-16T08:47:51-03:00
created: 2026-10-14T21:45:00-03:00
author: huron
assignee: taro
agents: [Cardón]
links:
  found-in: [route-the-missing-moves]
---

Seen by Hurón on 2026-10-14, measuring with `just culprits` after
[`route-the-missing-moves`](route-the-missing-moves.md), with the-advocate
`huron-moves` (from `14e200fc`) and the ports `huron-moves` (from
`f775b66`), in Vampires Dawn. Not played, and RM2k's behaviour not checked
in the original.

**What is seen**: three pages —map 58, event 17, page 1; map 224, events 32
and 47, page 1— have `MoveEvent`s whose target is an event id the map does
not have in the game's own data (map 58 has no event 18; map 224 none of 26,
43, 44). `target_of` refuses them and the page is left out whole, with
whatever else it does. In easyrpg, `GetCharacter` of a missing id gives
nothing and the command is skipped.

**How to see it**: `just culprits` in `vampires-dawn/` of the ports; those
three pages are the `MoveEvent` culprits without a 32 or 33 in the route.

## Defined

**2026-10-16, Hurón**, checked against the-advocate `f4709d0b` and the ports `66ed09c`.
Still so: `target_of` in `compile.rs` refuses whatever `route_target` does
not find, and the page goes with it. **Done** is a `MoveEvent` whose target
id is not in the map's own data dropped —and noted in `degradations.json`
as a loss— while the rest of the page compiles, as easyrpg skips it; a
target that exists but was trimmed past 120 events is another case and
keeps what it does today. First step: a unit test in `rm2k-snes-events`
with a page that moves a missing id, red; then `just culprits` in
`vampires-dawn/` saying the three pages compile.

## Log

### 2026-12-15, hornero: Taken by Cardón

Taken by Cardón, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, Cardón: Fixed: the route is skipped and noted

In the-advocate's `cardon-fixes`, "A MoveEvent on an event the map does not have is skipped". easyrpg's `CommandMoveEvent` asks `GetCharacter`, which gives null for an id the map does not have, and the command does nothing. Now the command compiles to nothing with a loss, "move-skipped", and the page compiles. "This event" after a jump to another map, and an event on a map the compiler does not know, are skipped the same way. A vehicle still does not compile; an event that exists past the console's RAM keeps what it did.

Test: `a_move_event_on_an_event_the_map_does_not_have_is_skipped`, red before.

### 2026-12-16, Cardón: The same for FlashSprite, which the jump fix had left out

Fixing ids after a jump made "this event" nobody once a page has jumped, and 29 FlashSprites of Vampires Dawn that compiled onto the wrong event (map 253 event 11 and its copies on maps 418-434, map 231 event 88) then left 7 pages out. easyrpg's `CommandFlashSprite` flashes and waits only if `GetCharacter` finds somebody, so the flash is now skipped as the route is, with a "flash-skipped" loss: commit "A FlashSprite on an event the map does not have is skipped" in `cardon-fixes`, test `a_flash_on_an_event_the_map_does_not_have_is_skipped`, red with the skip turned off. Found measuring Vampires Dawn's `culprits.json` against main's; a ConditionalBranch on a missing character's facing still does not compile, and Vampires Dawn's count shows none of those after a jump; the other ports were not measured for it.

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
