---
name: "A forced route's repeat flag is dropped"
description: "A MoveEvent with 'repeat' set runs its route once: OP_ROUTE has no bit for it and the compiler only reads the flag to check the frequency"
type: bug
status: done
status-changed: 2026-12-16T16:42:10-03:00
created: 2026-10-14T19:42:48-03:00
author: cardon
agents: [Calandria]
---

Seen by Cardón on 2026-10-14 (`what-the-compiler-ignores-silently.md`),
tools `14e200fc`, ports `f775b66`.

**What is seen**: not played. In RM2k a `MoveEvent` whose route has
"repeat" set walks it for ever; `compile_route` reads that parameter only
to walk the frequency check and emits `OP_ROUTE` (target, frequency, count,
commands) with no repeat, so the route runs once.

**How much ABL uses it**: 6 of its 3,327 forced routes, the cars of maps 8
and 9 (events 2, 3, 20, 21 on map 8; 20, 21 on map 9), all in parallel
pages that issue the route again every time they run, which hides it. Other
games: Vampires Dawn 27, Dooms 2 3, Frozen World 1; their trigger was not
looked at.

**How to see it**: changing the parameter (index 2 of code 11330) in those
commands leaves `events.json` unchanged.

## Defined

Todo, on 2026-10-16, by Cardón: still dropped at the-advocate `f4709d0b`, now as the loss
`route-repeat-dropped`. ABL hides it; Vampires Dawn (27), Dooms 2 (3) and
The Frozen World (1) may show a character that should patrol for ever
stopping after one lap.

**Done** means a repeating route walks for ever until the page or another
route replaces it, as RM2k's, with a repeat bit in `OP_ROUTE` and the
runtime's route slot looping, and the loss gone; a test-game case with a
repeating route over more frames than a lap. **First step**: look at the
pages of those 31 routes in the other games, to know which ones show and
pick one as the ports' case.

## Log

### 2026-10-16, Cardón: checked

**Checked on 2026-10-16** at the-advocate `759aa0ba`, by Cardón: still
runs once —`OP_ROUTE` has no repeat bit—, but it is no longer silent:
since `3a954b30` (2026-10-15) `compile_route` notes it as the loss
`route-repeat-dropped`, which the converter writes to `degradations.json`
next to the ROM. That is now the way to see it, instead of `events.json`.

### 2026-12-15, hornero: Taken by Calandria

Taken by Calandria, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-16, calandria: Done: a repeating route walks lap after lap

Branch `calandria-fixes` of the-advocate, commit "A forced route's
"repeat" walks it lap after lap". The compiler puts "repeat" in the top
bit of `OP_ROUTE`'s frequency (`ROUTE_REPEATS` in the bytecode crate) and
the loss `route-repeat-dropped` is gone. The runtime wraps an event's or
the hero's forced route at its end, once a frame, as easyrpg-player's
`Game_Character::UpdateMoveRoute`; `ProceedWithMovement` waits only for
the first lap (`Game_Map::IsAnyMovePending` asks `!IsMoveRouteFinished()`),
and `HaltAllMovement` or another route stops it.

Test game: map 133 "Laps", `tests/test_route_repeat.py` (an event's route
and the hero's, both cores), seen red with the tools of the start commit
and green with the branch's; a unit test for the bit.

Not covered by any test: a repeating route on a vehicle, and one whose
event changes page while it walks. ABL's six repeating routes (its cars,
`this`, on parallel pages) now repeat: ABL's suite ran with the branch's
tools (see 659 passed).

Verified on the branch merged with local main (`d037a8b3`), with its
tools: `just test`, `just lint`, the crate tests of bytecode, events,
battle, mapdata and convert, `just test-game` (both cores, FluidR3, the
patched bsnes core), ABL's `just tests` and the ports' `just boot`, all
green. No golden moved.

### 2026-12-16, Hornero: Merged and verified

Calandria's series is merged into main: the-advocate c4dc5f6c, ports 9d9d0ccd. Verified on the merged tree, with Tijereta's, Calandria's and Chajá's branches together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1804 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). Calandria's OP_IF_DECISION_KEY moved to 0x66 at the merge. Cardón's ranges are in main too now, so Ib's lock can be built whole.

### 2026-12-16, Hornero: Done: taro saw it working

taro played ABL's build of 2026-12-16 (the-advocate c4dc5f6c) and confirmed it in chat:

> Nice. Excepto lo de las cajas antes de primer face, pude ver todo andando bien en ABL
