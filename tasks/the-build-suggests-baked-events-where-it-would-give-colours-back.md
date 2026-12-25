---
name: "The build suggests baked_events where it would give colours back"
description: "A still event drawn as an object in colours that are not its own could go into the background and have them back; the build knows both things and says neither together, so Ib went without the key until taro saw a square on a wall"
type: feature
status: done
status-changed: 2026-12-25T11:00:53-03:00
created: 2026-12-24T14:01:16-03:00
author: hornero
assignee: huron
agents: [Hurón]
---

taro, 2026-12-24, on [`ib-events-that-cover-the-wall-show-as-a-square-of-another-grey`](ib-events-that-cover-the-wall-show-as-a-square-of-another-grey.md):

> Estaría bueno que el build sugiera baked_events cuando podría tener sentido, no?

**When it makes sense**, with nothing to tune: a map where `baked_events` is
off, and a still event that could be drawn into the background —the same
question `select` in `rm2k-snes/wally/src/posed.rs` answers with the key on—
is today drawn with a sprite palette that is not its own, or is left out. The
background takes an event only if it merges no colour, so there it would
have them all.

**What the build says**: one line for the whole game, as the decisions not
yet taken: how many events, on which maps, the key to write, and that it
costs background tiles. Only the event's own rules are looked at; whether
its tiles fit the map is known only by converting it, and the line says so.
Not said when the project has the key, `false` included: that is a decision
taken.

The same goes for `baked_events_over_panoramas`, on the maps where the
panorama is what keeps them out.

To check it: Ib without the key names map 4 and events 51 to 59; A Blurred
Line, Zounds and Vampires Dawn, which have it on, say nothing.

## Log

### 2026-12-24, Hurón: the build says it

the-advocate's branch `huron-suggest`, `4e9da87b`; the book's, `662d43f`.

Wally answers with the events, `suggest` in `map.rs`: the ones that lose
colours as objects —some colour of theirs is not in the sprite palette they
take, or they are not drawn for lack of one— and that `posed::select` lets
into the background, the same rules as with the key on. A graphic lent a
palette that has all its colours does not count. The converter leaves them in
`degradations.json`, `suggested`, by key and map, and `advocate build` ends
with one line for each key nobody decided, over all the cartridges built.

Checked on a copy of Ib without the key: 254 events on 28 maps, and on map 4
the nine, 51 to 59, among others; and for `baked_events_over_panoramas`, 36
on 7 maps. Its ROM is the one of the tools from before, byte for byte but
for the build's id, and its `.msu`: the suggestion changes nothing drawn.

What it does not see: the events only a group could take, and what a test
page names, whose commands would change the palettes if they were sent.

### 2026-12-24, Hurón: every port, and what each would be told

`just test`, `just lint` and the tests of `wally`, `rm2k-snes-convert` and
`advocate`, green. The twelve ports besides Ib, the copy of Ib without the
key and the test game, built with the tools of before and of now: each ROM
and its `.msu`, equal byte for byte but for the build's id.

What each port would be told, `release`. No key was turned on:

* `baked_events`: El Dorado, 41 events on maps 2, 4, 5, 6, 10 and 11; The
  Book of Three, 18 on 46 and 56; Desert Nightmare, 18 on 48 and 105; The
  Longing Ribbon, 10 on 3, 14, 21, 44 and 94; The Way, 2 on 25.
* `baked_events_over_panoramas`: Ib, 36 on 58, 67, 104 to 107 and 134; The
  Way, 26 on 47; **Vampires Dawn, 15**: it has decided `baked_events` and
  never this one, so it is told of this one and not of the other.
* A Blurred Line, Zounds, The Frozen World, LISA, Dooms 2 and Sunset over
  Imdahl, nothing.

### 2026-12-25, hornero: On main

the-advocate `735d71c9`, docs `158f4ac`, both on `9851ec3bb`. On the merged tree: the test game 2876 passed, A Blurred Line 661, the ports' boot 656, `just lint`, `just test` and `just rust-test` green. With the suggestion alone, El Dorado's and Vampires Dawn's ROMs are main's, byte for byte but for the build's id.

### 2026-12-25, hornero: Done: the-advocate 3baefc0e6, the ports 78c9753e

Nothing one can look for while playing: its tests hold it. In the builds of 2026-12-25 too.
