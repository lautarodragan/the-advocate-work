---
name: "A page change restarts a route with the same commands"
description: "When an event changes page and both pages' own routes have the same length and command codes, RM2k keeps the route's place; the ROM starts it over from the first command"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-11-15T15:57:39-03:00
author: calandria
agents: [Calandria, cardon, Hurón]
assignee: taro
links:
  found-in: [abl-the-chase-follows-the-row-talan-is-on]
---

Seen by Calandria on 2026-11-15, reading the code while measuring the
patched chase of ABL's map 105
([`abl-the-chase-follows-the-row-talan-is-on`](abl-the-chase-follows-the-row-talan-is-on.md)),
at the-advocate c9860b49 and the-advocate-ports 098d3e3.

* **RM2k**, as EasyRPG has it in `Game_Event::RefreshPage`
  (`src/game_event.cpp`): on a page change the own route's index goes back
  to 0, **unless** the old page's route and the new one have the same
  number of commands and the same command codes —the parameters are not
  compared—; then the event goes on from where it was. Not measured in
  RPG_RT: EasyRPG's comment says RPG_RT does it.
* **The ROM**: `apply_pages`, in `runtime/event_pages.s`, loads the new
  page's route from the start whenever the page changes
  (`load_page_into_slot`), whatever the routes are.

On 105 the two pages' routes differ (`T D T U T` against `T U T D T`), so
both restart, and the ROM matches RPG_RT frame for frame there.

Where it would show in ABL: one event of the dump has two pages with own
routes of the same codes, map 37's event 18 at (52,31), pages 1 and 2
(switch 161, and 161 with 225), a ten-step walk left and back right. When
225 turns on with the event mid-route, RM2k would go on and the ROM starts
the walk over. Not looked at in the game.

To find others: the pages of one event with `move_type` custom and the
same list of `command_id`s in `move_route`.

## Log

### 2026-11-24, Cardón: to todo

Still so at `8b069fc2`: `apply_pages` (`runtime/event_pages.s` line 391)
loads the new page's route from the start through `load_page_into_slot`
whatever the routes. easyrpg's `Game_Event::RefreshPage` keeps the index
when both routes have the same length and command codes, and says RPG_RT
does it. A bug against RM2k with nothing to choose; ABL's map 37 event 18
is the one case found.

### 2026-12-15, hornero: Taken by Hurón

Taken by Hurón, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, Hurón: The route's place carries over between pages of one family

Branch `huron-fixes` of the-advocate, from 26846bf1.

The converter numbers the pages of an event whose own routes have the same
RM2k codes —`families` in `rm2k-snes/events/src/route.rs`, easyrpg's
`CompareMoveRouteCommandCodes`— and writes the number at the page's +2,
which held the page's number and which the console never read. The
runtime's `apply_pages` asks `route_keep_note` (FAR4) before
`load_page_into_slot` starts the route over, and `route_keep_apply` puts
the index and the wait back after it. Only while the page's own route is
the one walking: under a forced route the ROM keeps no page index.

Test: the test game's relay, map 146 (`tests/test_route_kept.py`): the
Keeper's second page has the same codes and walks on; the Starter's has a
`face_right` more and starts over. Red with the tools of 26846bf1: the
Keeper started over after four steps. Switch 2021 —2211 to 2220 are past
the ROM's table of 2048—.

### 2026-12-16, Hornero: Merged and verified

Hurón's series is merged into main: the-advocate 8562ddcd, ports 7f375839. Verified on the merged tree, with Hurón's and Cardón's series together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1775 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). At the merge, Cardón's four opcodes moved up one, to 0x62-0x65, after Mulita's OP_EQUIP_HANDS.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
