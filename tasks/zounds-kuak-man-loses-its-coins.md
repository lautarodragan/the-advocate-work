---
name: "Zounds: the Kuak-Man mini-game loses 206 of its 314 coins"
description: "Map 178 has 327 events and the console keeps 120 rows; the coins are drawn, touch and erase themselves, so no twin folding keeps them"
type: bug
status: wishlist
status-changed: 2026-12-08T02:10:15-03:00
created: 2026-10-17T23:30:20-03:00
assignee: hornero
author: carpintero
agents: [cardon]
links:
  found-in: [zounds-maps-over-120-events]
  relates: [the-event-s-touch-from-another-layer, zounds-map-96-without-its-decoy-switches]
---

Seen by Carpintero on 2026-10-17, measuring
[`zounds-maps-over-120-events`](zounds-maps-over-120-events.md), with the
branch `carpintero-zounds-events` over the-advocate `30786e0b` and the ports
`1d93da4`.

Map 178 "Kuak-Man" is a mini-game: 314 "Coin" events, each drawn with
`Zounds_Animation_001`, touched by the hero, a `PlaySound`, a
`ControlVariables` and an `EraseEvent`. The console's RAM holds 120 events
per map, so the converter keeps 120 rows: the 4 exits, the mini-game's
other events and 108 coins, and leaves out the 206 coins with the highest
ids and the fox that is only seen. Besides that, the NPC table draws 104 events at most, so 10 of
the coins kept are not drawn either (the converter's WARNING).

A twin cannot stand for a coin: twins draw nothing and share the erasing of
the event whose row they share. Keeping them would need something new: a
per-cell erased bit and drawing from a table, or the coins as tiles of the
map that a touch replaces.

**How to see it**: `just cartridges` in `zounds/` of the ports, and
`map 178: WARNING` in `build/release/converter.log`; on the console, the
right half of the maze has no coins.

## Comments

### 2026-11-24, Cardón: a question for taro

**What to decide**: Kuak-Man (map 178) keeps 108 of its 314 coins: still
so in the ports' build of 2026-11-24 (`map 178: WARNING, 327 events … 207
are left out`).

**Options**: (a) something new in the engine: coins as map tiles that a
touch replaces, or a per-cell erased bit drawn from a table —generic,
costs runtime and converter work—; (b) a Zounds patch that redraws the
mini-game with fewer coins, or lowers whatever count it needs to win; (c)
leave it, the right half of the maze empty.

**Recommendation**: first see whether the mini-game can be finished with
108 coins (what its variable asks for); if not, (b), the cheapest; (a)
only if another game needs the same. It is a game's choice and has a cost,
so it is yours.

### 2026-12-07, taro: a comment

> I think this could be related to zounds-map-96-without-its-decoy-switches, if we go (a). Zounds is not important so I wouldn't invest on it, but the concept in general may be valuable. It's another form of event deduplication. 
>
> I guess... let's pick (a), and move the task to wishlist.

### 2026-12-08, Hornero: to the wishlist

(a) it is, in the wishlist: coins as map tiles, a form of event deduplication, related to zounds-map-96-without-its-decoy-switches. Not now.

## Log

### 2026-12-08, Hornero: to wishlist

Moved by Hornero to wishlist: taro chose (a) and the wishlist.
