---
name: "A map whose still events ask for more than 128 drawings has no slot cache"
description: "The cache names a still drawing in seven bits, and names all twelve poses of a character a route turns: 312 of Unterwegs in Düsterburg asks for 135, shows 68, and is left out for its sprites, though it fits with a cache"
type: feature
status: testing
status-changed: 2026-12-26T11:56:02-03:00
created: 2026-12-25T21:34:44-03:00
author: mulita
assignee: taro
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

### 2026-12-26, Carpintero: a turned character asks for the poses a turn can show

the-advocate `carpintero-day-night`. A turn moves the row's key by as much as the pose, so a turned character's poses have to be as far apart in the cache's list as they are in the character, but what is between
them need not be its own: `cache::keys` places each one's facings at their distance, first the ones with more, and fills the places between with other characters' and with the drawings nobody turns. Three
characters turned in one column take the twelve places one took. The runtime does not change. The report of a map left out counts the same way.

### 2026-12-26, Carpintero: 312 goes in

Measured with a cartridge of maps 41 and 312, its data as it is: 312 asks for fewer than 128 names and goes in, its ground fused by 530 tiles, a cache of 26 slots for the 25 there can be at once. Beside the original it is the town without
its trees: 342 of its 447 events are left out for the RAM, and none of its trees is painted, for they have a page for the night. That is
[`still-events-with-a-day-and-a-night-page-are-painted`](still-events-with-a-day-and-a-night-page-are-painted.md).

### 2026-12-26, hornero: delivered

In the builds to play: the-advocate 5f5ec9c22, the ports 6cdaca1c.
