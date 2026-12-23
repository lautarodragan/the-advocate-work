---
name: "A page that stops the animation does not stop a still character"
description: "Whether a character that stands still steps in place is decided once, from the page it has as the map loads; a page that changes it later is not looked at. In The Frozen World time stops on map 9 and its people keep stepping"
type: bug
game: frozen-world
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-18T23:14:48-03:00
assignee: taro
author: taro
agents: [Hornero, Cardón]
---

taro, 2026-12-18, in chat:

> en The Frozen World, mapa Bazaar Stopped (9), el mapa se "detiene correctamente", pero los NPCs no. […] el evento hace un `Change Map Tileset: Stopped Bazaar` para "detener el tiempo del mapa" y un `Control Switches: S[0201:TimeStops1] ON` para "detener el tiempo de los NPCs". puedo confirmar con la pantalla de debug que el switch está en ON, efectivamente.
>
> los NPCs de ese mapa tienen dos páginas, la segunda con movement type non-continuous, condicionada por ese switch.

It is not new.

**The scene**: map 9, event 6, parallel: 1.8 s, a flash, the other ChipSet,
switch 201 on, and 3 s more until it goes black and teleports. Those 3 s are
what should stand still.

| event | first page | with switch 201 |
|---|---|---|
| 1, 2 | stands, continuous | stands, not continuous |
| 3, 4 | walks from side to side, frequency 8, continuous | stands, not continuous |
| 5 | walks from side to side, frequency 4, continuous | stands, not continuous |

Every one keeps its graphic, facing and pattern. In RM2k (easyrpg-player,
`Game_Event::RefreshPage` and `Game_Character::UpdateAnimation`) the new page
sets the animation type: whoever is on a side column goes on to the middle one
and stops there.

**Why, for the two that stand**, read in the code and not yet run: that a still
character steps in place is bit 7 of `npc_buf + 13`, which rm2k-snes-mapdata
writes in the map's row (`record.rs`), and `animate_still` in
`runtime/animated_stills.s` reads. `page_graphic` in `event_pages.s`, which
dresses the row with the new page, writes the tile, the attributes, the pose and
the layer, and never that bit. No one else in `runtime/` writes it.

**For the three that walk, not known**: their steps are another routine's,
`animate_ev_route`, by their route's slot. Whether they keep walking, or only
stepping, and why, has to be seen: the same bit may take over when the slot is
let go.

**How many**, an upper bound counted over each port's `data/`: events whose
first page with a graphic steps in place and a later one that stands does not
("stops"), or the other way round ("starts").

| port | stops | starts | maps |
|---|--:|--:|--:|
| The Frozen World | 23 | 2 | 13 |
| The Longing Ribbon | 19 | 26 | 7 |
| Vampires Dawn | 13 | 30 | 28 |
| Ib | 13 | 11 | 16 |
| El Dorado | 10 | 6 | 8 |
| Dooms 2 | 2 | 10 | 11 |
| Desert Nightmare, Lisa, Sunset, Zounds | 7 | 7 | 12 |
| A Blurred Line, The Book of Three, The Way | 0 | 8 | 7 |

## What to do

1. See the five on map 9, on both cores, and tell the two causes apart.
2. The animation follows the page, both ways. The row's byte has no bit free, by
   its own comment, and the page's record may have to carry it. One that shares
   its slot with twins (`leads`, bit 6) cannot stop the others.
3. One that starts to step with a later page needs its poses in the cartridge
   and a slot in VRAM, as Wally decides in `moves.rs` from the first page: what
   does not fit is listed, and not left out in silence.

## Log

### 2026-12-18, Hornero: Queued

Three agents are working. The first one free takes it, ahead of the rest of the
queue: taro sees it playing, and it reaches most of the ports.

### 2026-12-18, hornero: The three that walk stop walking and keep stepping

taro, 2026-12-18, in chat, on events 3, 4 and 5:

> Mueven los pies en el lugar. No caminan.

So the new page does take their walk away, and only the animation is left
behind, as with the two that stand. Where to look first, not run: a walker's
slot keeps its own "continuous" flag, bit 4 of `route_ev + 18`, which
`animate_ev_route` in `runtime/walking_events.s` reads to keep counting while
it stands. A page without a route may leave it as the last one had it.

### 2026-12-19, Cardón: It follows the page, both ways

**Both causes, seen on map 9 on snes9x and bsnes, equal to the pixel**, with
the-advocate `ce9642b2`: every event's pose each 12 ticks, and then one bit
cleared in RAM at a time, 20 ticks after the switch.

| what was cleared | 1 and 2 | 3, 4 and 5 |
|---|---|---|
| nothing | step | step |
| bit 7 of their rows' +13 | stand | step |
| bit 4 of their slots' `route_ev + 18` | step | stand |

So the two suspicions were right: the two that stood have the converter's bit,
which the runtime never wrote; the three that walked have no route left, as
taro saw, and keep their slot with the old page's "continuous".

**What changed**

* A page with no route of its own says whether it steps in place in bit 4 of
  its +13, where one with a route already did. It was free there: no byte more.
* `row_steps` (`event_pages.s`) writes the row's bit from each new page, and
  `page_pose_into_slot` the slot's. Either the slot or the row steps it, never
  both; a slot that is given up hands it back to the row.
* Who stops by its row goes to its page's column at once, the middle one or its
  own if its graphic is fixed. RM2k finishes the step first; it is written in
  the book's page on the phase. If the upload queue is full it is asked for
  again on the next frame.
* **The other way round too**: one that stands and only a later page starts has
  its slot and its poses from the beginning. It was cheap, so it went in: see
  the numbers below.
* **Twins**: one that a page starts or stops has a slot of its own, and the
  rest go on sharing theirs. On the thirteen ports no map had to give up an
  animation for it.
* **And one that was not asked for and is the same rule**: a character that
  steps in place and that some route also moves stood still for good, before the
  route and after it. They are some 180 in the ports. They already had their
  slot and their twelve poses.

![The Bazaar 60, 76 and 92 ticks after the switch, before](images/a-page-that-stops-the-animation-does-not-stop-a-still-character/map-9-before.png)

![And after](images/a-page-that-stops-the-animation-does-not-stop-a-still-character/map-9-after.png)

### 2026-12-19, Cardón: The numbers, and to testing

**The numbers**, against main at the-advocate `d9ce0f58` and the ports
`a064de12`. The thirteen cartridges link, and all thirteen change: the runtime
does, and every page that steps in place carries its bit.

* Code: 87 bytes of bank 0 and 109 of `FAR4`, in every cartridge; nothing in
  bank 1, which is the tightest one of most.
* Data: no free bank or half is lost. The gaps lose 4 KB in Ib, 1.5 in A Blurred
  Line, 1.3 in Dooms 2 and under 1 in the rest, nearly all of it the poses of who
  starts to step. Vampires Dawn, which has no free bank, loses 27 bytes.
* VRAM: no map gives up an animation. The palettes of a few maps are shared out
  otherwise, because the new poses weigh in: El Dorado's 2 and 4, Vampires Dawn's
  222 and 224, a few colours either way. El Dorado's 2 no longer has events waiting
  for a slot, Ib's 133 no longer lends the timer its colours, and Vampires Dawn's 401
  would lend the rain two.
* Frames for 600 ticks, on the maps with the most characters that now step: The
  Longing Ribbon's 77, 87 rows and 8 stepping where 1 did, 603 against 601. The
  same 600 in Ib's 33, El Dorado's 2 and 5 and Vampires Dawn's 230 and 279, with
  up to 11. The work is done only on the tick a column changes.

**Run, on the branch with main merged** (the-advocate `a909f0fc`, the ports
`c11f4fda`): the whole test game, 2202 passed; `just lint`; the ports' boot, 311;
A Blurred Line's suite, whole and green; `just rust-test`, before that merge. After
the last merge, `2b84a805`, only the tests it and this touch.

**In the test game**: the parade, 470, and the drill, 471. All eight seen red with
the tools of before, and each of the three guards —the full queue, the slot given up,
the slot that steps alone— seen red without it.

**Five goldens change** in the ports, all looked at: The Frozen World's stopped
bazaar, whose walkers stand, and four of characters a route also moves. Side by side
in `/shared/captures/2026-12-19-stepping-by-the-page/`, with map 9 and the maps
whose palettes moved.

**What no test covers**: a map with a cache of slots where one starts or stops,
looked at once by hand, in RAM, on both cores —El Dorado's 2, whose events 3, 17 and
24 stop on their fixed columns and 4 starts, and back—; one that faces the hero, talking, when its page stops it; and the original was not run
beside it: what RM2k does is read from easyrpg-player.

Opened on the way:
[`a-forced-route-goes-at-the-first-page-s-speed`](a-forced-route-goes-at-the-first-page-s-speed.md).

To install when merging: `advocate`.

### 2026-12-19, Cardón: What to look at

To see: in The Frozen World, wait on the Bazaar, map 9, for the flash: its five people should stand still until it goes black.

### 2026-12-19, hornero: Merged

the-advocate `0f9cb086`, ports `b9e128be`, with the whole verification
green on the merged tree: the thirteen builds, boot 311, A Blurred Line 660, the
test game 2208. Not in the builds of `/shared/builds/` yet.

### 2026-12-22, hornero: Seen by taro, and closed

taro, in chat, of the Bazaar's five people when time stops, map 9:

> Eso también anda bien!
