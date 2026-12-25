---
name: "The Longing Ribbon: a piece of furniture that hops at random stands still"
description: "A page's own route with a random step inside a jump is left out whole: map 33, event 1, page 4, in the vault by the waterfall. It is the only one of the ports"
type: bug
game: the-longing-ribbon
status: testing
status-changed: 2026-12-25T11:00:52-03:00
created: 2026-12-24T02:05:04-03:00
author: calandria
assignee: taro
agents: [Mulita]
links:
  found-in: [order-34-in-a-page-own-route]
---

The build says it: `own-route-not-walked`, map 33, event 1 "Girl/Chair", page 4, at (27, 25).
Its route is a jump with a random step in it and a `Jump` sound, over and over. RM2k jumps it one
cell to a side drawn each time.

`route::own` and `compile_route`, in rm2k-snes-events, refuse a move that asks the hero, the
dice or the facing between a `begin_jump` and its `end_jump`: the console's `build_ev_jump`
only adds up steps. Until this one no route of the ports asked for it.

Found on 2026-12-24, while the rest of that map's own routes got their sounds and their
transparency. Not seen in the game: which switches bring page 4 was not looked at.

## Log

### 2026-12-24, hornero: Promoted by Hornero

Verified, against what RM2k does, and with nothing to choose.

### 2026-12-25, Mulita: The three that ask go in a jump

the-advocate `mulita-branches`. EasyRPG's `BeginMoveRouteJump`: random, toward and away turn the character
—`TurnRandom`, `TurnTowardCharacter` from the cell it has not left yet— and add a step that way; the faces and
turns only turn; forward adds one the way the last of them left it. The console does the first three, in a
page's own route and in a `MoveEvent` alike, the hero's at random included; a jump that is tried again draws
again. Forward stays refused with its warning: the console would have to keep that heading through the
sum, and no port asks for it.

The hopscotch, map 862 of the test game, `tests/test_jumps_that_look.py`: six red before, on the two cores.

### 2026-12-25, Mulita: Which ROMs change

With the runtime apart, The Longing Ribbon, whose map 33 has no `own-route-not-walked` left, and El Dorado: on its
map 3, event 4's two pages, which talk and then jump two cells toward the hero, were left out for that jump,
and run now. The task said it was the only one of the ports; it was of the pages' own routes.

### 2026-12-25, Mulita: Done

Not played on The Longing Ribbon's map 33 nor on El Dorado's map 3: the test game's hopscotch is what walks the
three. To install: `advocate`, and the runtime of its checkout.

### 2026-12-25, hornero: On main: the-advocate 3baefc0e6, ports 78c9753e, docs b324814

Every suite green on the merge: test game 2923, A Blurred Line 666, ports' boot 669, lint, just test and rust-test. It waits for the next delivery.

### 2026-12-25, hornero: delivered

In the builds to play: the-advocate 3baefc0e6, the ports 78c9753e.
