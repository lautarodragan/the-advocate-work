---
name: "A map whose still events ask for more than 128 drawings has no slot cache"
description: "The cache names a still drawing in seven bits, and names all twelve poses of a character a route turns: 312 of Unterwegs in Düsterburg asks for 135, shows 68, and is left out for its sprites, though it fits with a cache"
type: feature
status: doing
status-changed: 2026-12-26T03:54:58-03:00
created: 2026-12-25T21:34:44-03:00
author: mulita
assignee: carpintero
agents: [Carpintero]
---

Found by Mulita on 2026-12-25, from the report of the maps left out
([`a-map-left-out-says-what-asks-for-its-room`](a-map-left-out-says-what-asks-for-its-room.md)), at the-advocate `959985b11`.

**What happens.** The cache of slots gives one only to what is in view, and is what makes a crowded map fit. `STILLS_MAX` in
`rm2k-snes/wally/src/sprites/cache.rs` is 128: the console keeps what a slot holds in a byte, a still drawing below 128 and an event's own slot as 128 plus
the event. Past it, `convert_unsaid` in `map.rs` makes no cache, and the map is weighed with a slot for each drawing.

**And a still event that a route turns asks for the twelve poses of its character**, for a turn to move the row's key as much as the pose (`can_show`, in the same place), though
the cartridge carries only the facings it can turn to and "the rest of the cache's keys are never asked for", as its comment says.

**What it costs.** Unterwegs in Düsterburg:

| map | names asked for, at the fewest | of them, drawings its events show | sprite tiles with a slot each, at the least |
|---|--:|--:|--:|
| 312, a town | 135 | 68 | 1302, of 512 |
| 298, the ring | 338 | 338 | 5564, of 512 |

**312 fits with a cache**: with three of its kinds of gate made one in a scratch copy of the game, it asks for 112 names and goes in, 26 slots for 22 events at once at the most. The other maps of
[`unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram`](unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram.md) like it were not looked at one by one.

**What would fix it**, none of it measured: for 312, to name only the poses a turned character can show, which is less than the twelve and has to keep a turn a fixed step of the
key; for 298, a second byte for the names past 128, which costs RAM and cycles in `runtime/cache_slots.s`.

## Log

### 2026-12-25, hornero: Promoted by Hornero

Promoted by Hornero for its first half: only the poses a turn can show get a name, which may let map 312 in. The second byte, for the ring, only if the ring still needs it once its turn comes.
