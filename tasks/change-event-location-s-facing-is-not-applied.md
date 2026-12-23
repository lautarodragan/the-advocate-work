---
name: "ChangeEventLocation's facing is not applied"
description: "RPG Maker 2003's ChangeEventLocation says which way the event faces where it is placed; the console keeps the facing it had"
type: bug
status: testing
status-changed: 2026-12-16T07:03:27-03:00
created: 2026-11-03T03:29:46-03:00
author: mulita
agents: [Mulita, cardon, Hurón]
assignee: taro
links:
  found-in: [a-teleport-s-facing-is-not-applied]
---

Seen by Mulita on 2026-11-03, over Zounds' dump at ports `3e9b2cc` and the
compiler at the-advocate `36dde02d`, while fixing
[`a-teleport-s-facing-is-not-applied`](a-teleport-s-facing-is-not-applied.md).

RPG Maker 2003 added a fifth parameter to `ChangeEventLocation` (10860):
the facing, 0 to keep it and 1 to 4 for up, right, down and left, applied
only when the cell is constant —`Game_Interpreter::
CommandChangeEventLocation` in easyrpg-player, "RPG2k3 feature",
`SetDirection` and `UpdateFacing`—. The compiler places the event with
`OP_PLACE` and drops it: its comment says "only RM2k3 touches the
direction, and the game is RM2k", which was ABL's.

Zounds asks for it four times, all with a constant cell: map 13, event 30,
page 1 places event 20 at (43,40) facing left; map 99, event 2, places
event 1 at (13,0) facing down; map 144, event 15, places 16 at (1,22)
facing right; map 160, event 6, places 7 at (22,19) facing down. Nobody
has looked at what shows on any of them.

## Log

### 2026-11-24, Cardón: to todo

Still so at the-advocate `8b069fc2`: `CHANGE_EVENT_LOCATION` in
`rm2k-snes/events/src/compile.rs:6490` drops the fifth parameter ("only
RM2k3 touches the direction"). The same 2003 parameter of `Teleport` was
done the same way in `ac0b848b` ("A Teleport's facing turns the hero, in a
cartridge that asks for one"), so the fix is not in doubt: towards RPG_RT,
nothing to choose, four uses in Zounds named above.

### 2026-12-15, hornero: Taken by Hurón

Taken by Hurón, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, Hurón: The facing goes as a forced route of one turn

Branch `huron-fixes` of the-advocate. RPG_RT's `CommandChangeEventLocation`
(easyrpg-player's `game_interpreter.cpp`, "RPG2k3 feature") applies the
fifth parameter only with the cell constant, after `MoveTo`:
`SetDirection` and `UpdateFacing`. The compiler now follows the
`OP_PLACE` with a forced route of the one `face_*` command (`OP_ROUTE`,
no new opcode) when the parameter is 1 to 4; with the cell in variables
it emits nothing more, as RPG_RT. Where it differs from RPG_RT, said in
the comment in `compile.rs`: the turn shows when the route runs, the next
frame; it replaces a forced route the event was walking; and its own
route starts over after it.

Test: `change_event_location_s_facing_turns_the_event_with_a_route` in
rm2k-snes-events, red before the change. **No ROM test**: what Zounds'
four cases look like is seen by no test, only the bytecode.

### 2026-12-16, Hornero: Merged and verified

Hurón's series is merged into main: the-advocate 8562ddcd, ports 7f375839. Verified on the merged tree, with Hurón's and Cardón's series together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1775 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). At the merge, Cardón's four opcodes moved up one, to 0x62-0x65, after Mulita's OP_EQUIP_HANDS.
