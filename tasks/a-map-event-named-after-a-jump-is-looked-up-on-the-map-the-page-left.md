---
name: "A map event named after a jump is looked up on the map the page left"
description: "After a Teleport to another map, RM2k reads a CallEvent's, MoveEvent's or ChangeEventLocation's event id on the map it landed on; the compiler reads it on the page's own map, so the wrong event runs or none does. The Longing Ribbon's start loops in the black for it"
type: bug
game: the-longing-ribbon
status: testing
status-changed: 2026-12-16T08:47:51-03:00
created: 2026-12-15T14:40:33-03:00
author: tijereta
assignee: taro
agents: [Cardón]
links:
  found-in: [the-longing-ribbon-what-it-takes-to-port]
  relates: [a-changepbg-after-a-teleport-keeps-the-picture, past-a-branch-that-jumped-the-events-are-the-other-map-s]
---

Seen by Tijereta on 2026-12-15, measuring The Longing Ribbon with
the-advocate `dc2d6352` (plus its branch `tijereta-ribbon`, a fix to
Wally that has nothing to do with this) and the ports `814eebb4` (branch
`tijereta-ribbon`, not merged: the game is not in the repo).

**What is seen**: after New Game the screen stays black, in snes9x and
bsnes alike, and the game goes round maps 14, 21, 1, 14, 21… forever. In
RPG_RT the dark foyer comes up with "GAMMA TEST / You ought to be able to
see this screen", then a sepia room where three people talk, then the
road where the player first walks.

![The original under Wine, left, and the cartridge, right, at the same moment](images/a-map-event-named-after-a-jump-is-looked-up-on-the-map-the-page-left/gamma-test-original-and-cartridge.png)

**Why**: the start map, 43, has a single autostart page that jumps and,
after each jump, calls the scene's event on the map it landed on:
`Teleport` 14 and `CallEvent` map event 61 page 1; `Teleport` 21 and
event 15 page 3; `Teleport` 1 and event 1; `Teleport` 17 and event 1. In
RPG_RT a map event is found by id on the current map. The compiler looks
it up on the page's own map —`CallEvent` with `p[0] == 1` takes
`map_events.pages(p[1])` in `compile.rs`; `MapEvents::after_jump` in
`pages.rs` says so on purpose: "an event named by id after the jump is
translated against this map and not against the destination. No page of
the game that compiles today does it"—. Map 43 has no event 61 nor 15, so
those calls compile to nothing, silently: no `ShowScreen`, no tint back,
no message. It does have an event 1 —the start page itself—, so the call
after the jump to map 1 pastes the start page again, and the round starts
over.

**How much of the game does it**: 118 map-event `CallEvent`s after a jump
to another map, in 97 pages on 46 maps —73 would run the page map's
event, 45 nothing—; counting `MoveEvent`, `ChangeEventLocation`,
`ShowBattleAnimation`, `FlashSprite` and `TradeEventLocations` that name
an event by id after such a jump, 360 commands in 134 pages on 57 maps.
It is Gibmaker's way of making every scene: a door's page fades out,
jumps, and turns the people on the other side. The `MoveEvent`s whose id
is not on the page's map do not compile, and are most of `culprits`'
"MoveEvent of another event" (29 pages, 10 maps); the ones whose id is
there move the wrong event.

**To reproduce**: `the-longing-ribbon/` on the ports' `tijereta-ribbon`,
with `GAME_DIR` at the game unzipped, `just build`, and play from New
Game. The count is `calls_after_jump.py` and `ids_after_jump.py` in
`~/scratch/tijereta/ribbon/scripts/`, over `data/`. Jumping straight to
the road in a scratch copy of `data/` —map 43's page reduced to its last
`Teleport`, and the road's `CrashInit` made autostart— the road scene
plays: the truck, the friends, their faces and their messages.

## Log

### 2026-12-15, hornero: Promoted to todo

Promoted by Hornero: counted over the whole game with its maps and pages, it is what RM2k does and the compiler does not, and the fix changes what is seen only towards RM2k; engine-wide, whether or not The Longing Ribbon is ported.

### 2026-12-15, hornero: Taken by Cardón

Taken by Cardón, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, Cardón: Fixed: ids after a jump are the destination's

Same root as [`a-page-that-jumped-names-the-new-map-s-events-by-the-old-map-s-ids`](a-page-that-jumped-names-the-new-map-s-events-by-the-old-map-s-ids.md), and fixed for both in one commit of the-advocate's `cardon-fixes`, "An event named after a jump is the destination's".

`MapEvents::after_jump` now takes the destination and swaps in its events, from an `Atlas` of every map of the cartridge as the console loads it, which `prepare` builds for the scan, the compilation and the culprits. RM2k looks every event up on the map it is on (easyrpg's `Game_Interpreter::GetCharacter` → `Game_Map::GetEvent`; `CommandCallEvent` the same). "This event" after the jump is nobody (`Game_Interpreter_Map::OnMapChange` zeroes the frames' event ids); on a map the compiler cannot know (a `RecallToLocation` from variables) no id names anybody. A parallel page keeps its own map's ids, since it does not run on the other side. The landings follow a map event's page called after a jump on the destination too.

Not changed: a `Teleport` inside a branch still counts for every command after it, and a call after a jump is still pasted, not an `OP_CALL_PAGE`.

Tests: `an_event_named_after_a_jump_is_the_destination_s` and the call and landings tests, seen red with the old lookup; the test game's `ids-after-a-jump` (variables 2171-2172), which jumps to the workshop, walks and reads the Mover and calls the Director's page 2.

### 2026-12-16, Cardón: Verified on the merged tree; to testing

The-advocate's `cardon-fixes` at f6221d49 (main baf36e61 merged in), with its tools installed locally, run one suite at a time:

* `just test`, `just lint` (rustfmt, clippy, Goombario over every cartridge of the test game) and the event compiler's, mapdata's and bytecode's crate tests: green.
* `just test-game`, both cores: green but for `test_retro.py`'s two bsnes audio tests, which need a bsnes core built with `bsnes-audio-queue.patch` (merged into main with Carpintero's series) and fail on this machine's core whatever the branch. `test_screen_letters`'s bsnes case went red once in a parallel run and passes alone.
* ABL's `just build` and `just tests`: green.
* The ports, built one game at a time, and `just boot`: green with the ports' `cardon-fixes` (abeff60b), which starts Vampires Dawn's flying-head case with switch 17 on, since map 58's autostart now compiles and runs as in RM2k.
* Vampires Dawn's `culprits.json` against main's: 18,559 map pages compile instead of 18,556 (the ControlSwitches range, a ControlVars and the seven MoveEvents), and none is lost.

The new runtime code (`op_var_range`, `op_switch_range`, `op_var_at`, `var_slot_of`, `op_event_at`) runs in the test game's cases on both cores. What no test covers: a twin's cell in `StoreEventID`, a pointer into a variable no page names, a toggled range past 64, a `Teleport` inside a branch, and The Longing Ribbon and Ib, which are not ported here.

### 2026-12-16, Cardón: What the fix moved elsewhere

Fixing this made "this event" nobody after a jump, and 29 FlashSprites of Vampires Dawn that used to compile onto the wrong event left 7 pages out; the flash is now skipped as RM2k skips it, in [`moveevent-on-an-event-the-map-does-not-have`](moveevent-on-an-event-the-map-does-not-have.md)'s log. And Vampires Dawn's map 58 intro, which now runs, moved the ports' flying-head case, started now with switch 17 on (ports `cardon-fixes`, abeff60b).

### 2026-12-16, Hornero: Merged and verified

Cardón's series is merged into main: the-advocate 8562ddcd, ports 7f375839. Verified on the merged tree, with Hurón's and Cardón's series together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1775 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). At the merge, Cardón's four opcodes moved up one, to 0x62-0x65, after Mulita's OP_EQUIP_HANDS.
