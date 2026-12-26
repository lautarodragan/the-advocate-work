---
name: "One common event nobody calls keeps every still event of a game a sprite"
description: "A common event that moves or flashes \"this event\" turns baked_events off on every map, whoever calls it; in Unterwegs in Düsterburg it is one that no page of the game calls"
type: bug
status: testing
status-changed: 2026-12-26T07:27:21-03:00
created: 2026-12-25T21:34:44-03:00
author: mulita
assignee: taro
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

### 2026-12-26, Mulita: fixed: who can call it, and what it changes in Unterwegs in Düsterburg

Branch `mulita-left-out-2` in the-advocate: `callers_that` in `pieces.rs` follows the calls, and `named` (`posed.rs`) and `placed` (`map.rs`) ask it who "this event" can
be. A call by a variable counts as one of any common event. In a test page "this event" stays any event, as it was. `flashed_palettes`, in `map.rs`, has the same wide rule for
the palettes a picture may not borrow: it was left, for it costs colours of pictures and no event.

**What it changes in Unterwegs in Düsterburg**, the whole game built with the tools of `d64ca843b` and with these, on the port's branch `mulita-left-out-uid`:

* **82 maps draw 318 still events into their ground, where none did**: 301 one by one on 79 maps, and 17 in five groups on 174, 206, 210, 328 and 340. Map 35 has the
  most, 7, 88, 346, 113 and 123 after it.
* On 87, 88 and 164 nobody waits for a slot any more, and on 7, 108, 123 and 235 fewer do. Two events more fit in map 7's RAM.
* What it costs: on 206, 210, 328 and 340 a few of the ground's colours are merged for the groups' (`ground-merged-for-a-group`, 79 to 339 pixels a map), and on 164 three events
  that a route dresses are not drawn (`dressed-not-drawn`), since drawing them would make somebody wait for a slot again.

**It broke something else, and that is fixed too**: maps 310, 311 and 315 stopped changing to their ChipSet of the night, because a map with events drawn into its cells cannot
swap its ChipSet (`refused` in the converter's `variants.rs`). A map whose pages swap in one that draws otherwise keeps its still events objects now, but where its panorama
shows, for there the swap is refused anyway. The three have their swaps back, and so would 312 and its neighbours.

**Looked at**, before, after and the original, at the same place: maps 7, 35 (two places), 88, 113, 123, 340 and 346. Before and after are the same picture, and so is the original but for
the fog the port takes out and, on 123, pieces of the great tree that wait for a slot in both. The groups of 206, 210, 328 and 340 were not seen with their switch on.

**No test covers** that the converter tells Wally a map swaps its ChipSet: the test asks Wally with it said.

### 2026-12-26, hornero: Merged

On `main`, the-advocate `7639f3002`, all the suites green. To play, it goes in the next build of Unterwegs in Düsterburg.

### 2026-12-26, hornero: delivered

In the builds to play: the-advocate 9a000a379, the ports 04765986.
