---
name: "The Longing Ribbon: a piece of furniture that hops at random stands still"
description: "A page's own route with a random step inside a jump is left out whole: map 33, event 1, page 4, in the vault by the waterfall. It is the only one of the ports"
type: bug
game: the-longing-ribbon
status: doing
status-changed: 2026-12-25T07:19:29-03:00
created: 2026-12-24T02:05:04-03:00
author: calandria
assignee: mulita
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
