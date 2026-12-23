---
name: a-map-s-parallel-events-first-run-after-the-fade-in-not-in-its-black
description: "On entering a map, RM2k runs its parallel events once in the black, before the fade-in; the console runs them only when the map already shows, 37 frames after its song starts in Vampires Dawn's escape, so a song the event replaces at once is heard for 0.6 s"
type: bug
status: testing
status-changed: 2026-12-17T01:12:29-03:00
created: 2026-12-16T23:35:56-03:00
author: Hornero
agents: [Hurón]
assignee: taro
links:
  relates: [an-autostart-page-a-refresh-activates-starts-in-that-frame, a-parallel-common-events-write-refreshes-pages-a-frame-late]
  found: [a-page-s-teleport-goes-on-before-the-map-s-events-in-rm2k, an-inn-in-a-parallel-page-s-first-run-is-slept-with-the-screen-lit]
---

Asked by taro on 2026-12-16, in chat, about the 0.6 s of map 172's own song
in Vampires Dawn's escape:

> me parece raro que pueda sonar durante .6s el tema del mapa, cortándolo abruptamente, solo para volver. No digo que sea imposible, pero creo que, si es así, tal vez no es intencional.

It is the console's. The door from map 173 to 172 (events 48 and 49) sets
variable 98 to 31, and 172's parallel event adds one and plays `MW-Battle`
at 32: the author makes the song come back at once.

**In easyrpg**, `Scene_Map::FinishPendingTeleport` sets the map up, which
plays its song, and `FinishPendingTeleport2` calls `PreUpdate` —the common
and the map's parallel events— before the transition that shows the map.
Both `BgmPlay`s fall in the same frame, in the black, and the map's song is
never heard. The order is easyrpg's code; RPG_RT was not run.

**On the console**, walking through the door on bsnes with the MSU-1's log,
the-advocate `b51ee95e`, ports `e44e9f37`:

| frame | what | screen |
|---|---|---|
| 1142 | map 172 loads, the old song stops | black |
| 1154 | `Cemetary` starts | black |
| 1191 | the counter goes to 32, `MW-Battle` starts | fully shown |

So 37 frames, some at full brightness. The map's song is started at the end
of the load, in `runtime/enter_map.s`. The script is
`~/scratch/hornero/tempo/door2.py`, run as `door 42 19 up`.

**To do**: one run of the new map's parallel events, and of the common
ones, in the black and after the map's song is asked for, as `PreUpdate`
does. The same should cover whatever else such an event does on its first
run, a tint or a picture that would today appear over the map already
shown; not checked. The load's cost in the black is to be measured, and a
teleport asked for in that run has its own rule in easyrpg
(`defer_recursive_teleports`). A case in the test game: a map with a song
and a parallel event that plays another on its first run.

## Log

### 2026-12-16, Hornero: opened

Found answering taro; born in `todo`: measured, and the right order is RM2k's.

### 2026-12-16, Hornero: The same hole as the autostart mark's, very likely

Asked by taro. The main loop in `runtime/boot.s` skips everything while
`fade_tick` says a teleport's fade lasts, `map_events` included: so from
the load to the end of the fade no parallel event runs, no refresh is done
there and `wait_autostart` does not mark. RPG_RT's `PreUpdate` is one pass
of exactly that, in the black. The fix here is then one run of `map_events`
after the load, not only of the parallels.

That would also be the missing frame of [`an-autostart-page-a-refresh-activates-starts-in-that-frame`](an-autostart-page-a-refresh-activates-starts-in-that-frame.md): it left open on which
frames the refresh's mark is the only one, and guessed "a map's arrival". To
confirm: with this done, take the mark out and run Desert Nightmare's boot
tests. This one goes first. [`a-parallel-common-events-write-refreshes-pages-a-frame-late`](a-parallel-common-events-write-refreshes-pages-a-frame-late.md) is the order inside `map_events`, already
merged, and this pass inherits it.

### 2026-12-17, Hurón: what RM2k does on each way into a map

From the-advocate `b51ee95e`, branch `huron-black-pass`. Read in
easyrpg-player `9e67927`, not run on RPG_RT.

A pre-update is `Game_Map::Update(actx, true)`: the owed refresh,
`UpdateCommonEvents` and `UpdateMapEvents` —each event's parallel page, and
its `Game_Character::Update`: its step and the autostart mark—, and returns
before the hero, the vehicles, the message, the timers, the screen's and the
pictures' effects and the foreground.

| way in | pre-update | a teleport in it |
|---|---|---|
| a teleport between maps, and one inside the same map | yes, `FinishPendingTeleport2` does not ask | taken at once with no erase, its own pre-update |
| Escape and Teleport skills | yes | left for the first frame (the console has no such skills on the map) |
| new game, loaded save | yes, `Start2`, after the map's song | taken at once |
| back from a battle, a menu, a shop | no, `Continue` | - |

It is one run **more**, not the first frame's moved earlier: when the
transition ends, `MainFunction` runs the continuation and then a whole
`Player::Update` in the same frame. In it an `EraseScreen` does not stick, a
`ShowScreen` shows the map with its own transition, and a battle, a shop, a
menu or a save screen waits: "call any requested scenes when transition is
done".

### 2026-12-17, Hurón: done, in the branch

the-advocate `huron-black-pass`, from `6f1c1278` to `43c89b36`; ports,
same branch; the book, `internals/events.md`.

`black_pass`, in `enter_map.s`: the run, after every teleport, one inside
the same map too, a new game and a loaded save. And the map's song is held
on its first note until it ends (`song_hold`): asking for both songs in the
black was not enough, with the MSU-1 the map's still came out for 5 frames.

**Vampires Dawn's door, 173 to 172**, with the tracks, the same script:
`Cemetary` starts at frame 1154 and stops at 0.00 s; `MW-Battle` at 1159, in
the black. Before, 37 frames, some at full brightness.

**Cost.** Mean frames of a whole door, fade to fade, each map from the one
before, snes9x:

| game | maps | before | after | longest |
|---|---|---|---|---|
| frozen-world | 155 | 77.43 | 77.50 | 122, 122 |
| vampires-dawn | 438 | 76.84 | 77.36 | 105, 108 |
| desert-nightmare | 189 | 75.87 | 75.79 | 87, 84 |
| zounds | 189 | 74.23 | 74.24 | 126, 127 |
| abl | 308 | 75.34 | 75.44 | 117, 117 |

Vampires Dawn's 225 went from 104 to 97. The maps that grow are those whose
parallel page shows a picture or plays a sound on its first run, 14 to 24
frames on some fifteen of Vampires Dawn's: the same stall that used to freeze
the map right after the fade. On the 15 that moved most, the frames with no
tick in the 60 after the fade went from 5-24 to 0.

Room in `release`: 62 bytes of bank 0, 23 of bank 1, 5 of `$C1` and about 310
of `$C2` in every game. Zounds is left with 3 bytes in `$C1`: a first version
did not link there.

**Goldens**, all a step of phase, side by side in
`/shared/captures/2026-12-16-pass-in-the-black/`. Apart, ABL's harness now
waits for the loop to turn before its door after the title —it wrote it
inside the first load, and 496 tests asked for a map and got another—, and
that moves its own, in their commit.

**Run**: `just test`, `just lint`, the test game (1829 passed), the ports'
`just boot` (277) and ABL's suite (659). `tests/test_pass_in_the_black.py`
was red before on both cores. ABL's map 217 puts its big picture up in the
black, so its tiles in VRAM are no longer compared.

**Not verified**: RPG_RT itself, only easyrpg-player's code; and the console.

### 2026-12-17, Hornero: Merged and verified

Merged into main: the-advocate 406db83c, ports 08d4c3dd, docs 74b71c5. Verified on the merged tree with its tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores; the ports' just build and just boot; and ABL's suite, all green. The goldens looked at by Hornero: steps of phase.
