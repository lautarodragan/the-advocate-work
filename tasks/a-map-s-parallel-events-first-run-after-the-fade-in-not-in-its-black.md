---
name: a-map-s-parallel-events-first-run-after-the-fade-in-not-in-its-black
description: "On entering a map, RM2k runs its parallel events once in the black, before the fade-in; the console runs them only when the map already shows, 37 frames after its song starts in Vampires Dawn's escape, so a song the event replaces at once is heard for 0.6 s"
type: bug
status: doing
author: Hornero
agents: [Hurón]
assignee: huron
links:
  relates: [an-autostart-page-a-refresh-activates-starts-in-that-frame, a-parallel-common-events-write-refreshes-pages-a-frame-late]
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
