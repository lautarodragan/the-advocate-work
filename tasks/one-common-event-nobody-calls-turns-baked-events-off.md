---
name: "One common event nobody calls keeps every still event of a game a sprite"
description: "A common event that moves or flashes \"this event\" turns baked_events off on every map, whoever calls it; in Unterwegs in Düsterburg it is one that no page of the game calls"
type: bug
status: doing
status-changed: 2026-12-26T01:00:54-03:00
created: 2026-12-25T21:34:44-03:00
author: mulita
assignee: mulita
agents: [Mulita]
---

Found by Mulita on 2026-12-25, reading what the report of a map left out says of map 312 of Unterwegs in Düsterburg
([`a-map-left-out-says-what-asks-for-its-room`](a-map-left-out-says-what-asks-for-its-room.md)), at the-advocate `959985b11`.

**What happens.** `named` in `rm2k-snes/wally/src/posed.rs` answers `None` as soon as any common event has a `ChangeEventLocation`, a
`FlashSprite`, a `TradeEventLocations`, a `MoveEvent` or a `ShowBattleAnimation` on "this event", since whoever calls it may be any event. Then
`select` draws no still event into the ground, on any map: the log says `N event(s) stay objects, a common event moves or flashes "this event"`.

**In this game it is a common event nobody calls**: 0025 "Dankwart rein", whose trigger is `call`. Of the 16,610 `CallEvent`s in the maps, the
common events and the troops, none calls 25, and none calls by a variable. So `[graphics] baked_events = true`, which the port has, does nothing
in the whole game: 104 events on map 312, 52 on 298, 104 on 178.

**What would fix it**: only the events that can reach that common event are the ones it may move. `reached` in `pieces.rs` follows the calls
already —`may_call`, beside it, asks just that for the report—, and a call by a variable still means any. `placed` in `map.rs`, which
decides who takes turns in a slot, has the same rule and the same fix.

**What it reaches**: no other port has such a common event in its `data/`, counted the same day over the commands above, so the others' cartridges should
come out the same. With the common event emptied in a scratch copy, the ground of
map 312 takes nine still events and 298's one: the trees are drawn past their cells, and stay. The other maps were not measured.

**How to see it**: map 312 out of `excluded` in the port's branch `carpintero-dusterburg`, and `just build`.

## Log

### 2026-12-25, hornero: Promoted by Hornero

Promoted by Hornero: a rule wider than its reason, with the fix's function already there; the other ports' cartridges have to come out equal.
