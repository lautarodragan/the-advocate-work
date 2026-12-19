---
name: "A page that stops the animation does not stop a still character"
description: "Whether a character that stands still steps in place is decided once, from the page it has as the map loads; a page that changes it later is not looked at. In The Frozen World time stops on map 9 and its people keep stepping"
type: bug
game: frozen-world
status: doing
assignee: cardon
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
