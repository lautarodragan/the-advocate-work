---
name: "Order 34 in a page's own route"
description: "change_graphic inside a page's own route, which route::own rejects —the page is left out whole—: 11 pages in Sunset over Imdahl, 1 in Vampires Dawn. Own routes carry operands since the switches (2026-10-20); the graphic's would go the same way, with the row's bank of poses given by Wally"
type: feature
status: testing
status-changed: 2026-12-25T11:00:52-03:00
created: 2026-10-05T02:44:48-03:00
author: tijereta
assignee: taro
agents: [Calandria]
links:
  relates: [characters-a-route-gives-a-graphic-are-not-drawn]
  found: [a-route-s-graphic-change-shows-the-old-pose-in-the-new-colours-for-a-frame, the-longing-ribbon-a-piece-of-furniture-that-hops-at-random-stands-still]
---

# What

**`change_graphic` —order 34— in a page's own route.** The event compiler
rejects it (`route::own`): an own route is a list of codes with no room for
the operand. None of ABL's own routes use it.

Until 2026-10-05 this was "an event that walks and changes graphic with the
page", and walking won: the row kept the graphic of its first page. That is
done now —each page gives the row its bank of poses and its palette, see
`walker_graphic` in `runtime/event_pages.s`—, and this is what remains,
which is what it was dragging along.

# Status

Noted, not started.

# Why

Order 34 inside a *forced* route is done —on events and on the hero—: see
the book's `internals/events.md` and `decisions/move-route-command-34-on-the-hero.md`.

## Log

### 2026-10-15, Hornero: still open

**Still open on 2026-10-15** (Hornero, when taro asked): `own` in
`rm2k-snes/events/src/route.rs` still returns `None` on a 34, so the page
is left out whole. It is no longer only ABL's question: counted over the
ports' data, own routes with a 34 are **11 pages in Sunset Over Imdahl and
1 in Vampires Dawn**; none in ABL, The Book of Three or the other four.
So it moves from the wishlist to `todo`.

### 2026-10-19, Calandria: not taken with the forced routes' fix

**Not taken with the forced routes' fix** (Calandria, 2026-10-19): the
fix of
[`characters-a-route-gives-a-graphic-are-not-drawn`](characters-a-route-gives-a-graphic-are-not-drawn.md)
gives a row to an event a *forced* route dresses, and reads which graphic
from the compiled `OP_ROUTE`s. An own route still has nowhere to carry the
graphic's operand —`route::own` returns `None` on a 34, and the page record
holds bare codes—, so it does not fall out of that change: it needs the
own route's format to carry the operand and the runtime's own-route walker
to skip it, which that task did not touch.

### 2026-11-17, Hornero: reviewed

Still rejected: `rm2k-snes/events/src/route.rs`, `own()` returns `None`
on `ROUTE_CHANGE_GRAPHIC` (its comment about "the game's 3509 own routes"
is stale). Same count: 11 pages in Sunset, 1 in Vampires Dawn. The
blocker moved: since 9329f602 (2026-10-20) own routes carry the switch
commands' operands (`Page::route_switches`), the precedent for a 34's.
The forced routes' `route_graphics` does not help: it reads only forced
`OP_ROUTE`s.

### 2026-12-23, Hurón: Ib has two, and a sound

Counted on 2026-12-23 over Ib's `data/`, ports `55fbfaae`, the-advocate `94e742b0`: **two pages more**.

* **Map 57, event 2**, a ball that falls off a painting with six knocks and turns on a switch at the end: it hung on
  the wall. Its page is parallel and had no commands, so Ib's `data/` gives it the same route in a `MoveEvent` of its
  own (the ports' `huron-ib-left-out`); it can go back when this is done.
* **Map 104, event 15**, the Ib of a hallucination that walks away nine cells and turns to `black`: she stands still,
  and does not vanish. Not moved to a `MoveEvent`: the scene's own `ProceedWithMovement` would wait for her, and in
  RM2k it does not wait for a page's route.

**The sound of order 35 has the same hole** and could go in the same change: on Ib's map 63 Mary tries a door's
knob in her page's route, and it is not heard.

### 2026-12-24, Calandria: an own route goes with its operands

**The format**: the switches' operands already went after their codes, in the map's code, and
the console walks an own route with the forced ones' machine. So a 34 goes there too, with its
graphic's index in a byte: a route without one is the same bytes as before, and the runtime
reads it as it is. Wally hears of the graphics, `ScannedPage::given_graphics`: they go into the
map's sprite bank, and who draws nothing on its pages gets its row.

**They were not thirteen pages but about a hundred and seventy**: this task's count is from
before The Way and The Longing Ribbon were ports. Counted over every port's `data/`:

| game | maps |
|---|---|
| Sunset over Imdahl | 56, one; 63, ten |
| Vampires Dawn | 177, one |
| Ib | 104, one; and 57's, which was a `MoveEvent` meanwhile |
| The Way | 3, 7, 36, 37 and 38: a hundred and sixteen splashes and flickers |
| The Longing Ribbon | 103: forty pieces of two dancers |

**That brought its own trouble: the console walks twelve routes at once.** With thirty-nine
own routes on a map the first twelve kept every slot, the ones on the screen stood still, and a
scene's `MoveEvent` found none: seen red on the test game's flowerbed, map 861. So a route that
repeats and does not leave its cell lends its slot, as the walkers by type do. And The Longing
Ribbon's forty go in step, two figures the size of the screen: twelve of them dancing would cut
them in two, so all stand still, as until now, and the build says `own-route-out-of-step`. It is
the only page left without its route for this, and
[`the-longing-ribbon-s-map-103-figures-miss-pieces`](the-longing-ribbon-s-map-103-figures-miss-pieces.md)
has it.

**The sound of a 35 too, and 40 and 41**, in the same change: Ib's door knob, Sunset's
silhouette, four maps of Vampires Dawn, A Blurred Line's map 2 and The Longing Ribbon's 33. A
route too long for the console's byte with its sounds would go without them; no port has one.
In Vampires Dawn those effects take room in those maps' packages, and its instruments are
resampled by about a fiftieth, some up and some down.

**Ib's ball**, map 57, is its page's own route again, as in the original, and its neighbour's
`ProceedWithMovement`s are back: the edit went, with its entry in the book's changes of Ib.

Seen before and after: `/shared/captures/2026-12-24-own-route-graphics/`. Sunset's bats fly off,
the silhouette runs over the roofs, and the one on Vampires Dawn's stage dances. Ib's was looked
at too, and is not in the captures.

### 2026-12-24, Calandria: merged with main, and handed over

With `main` of the evening of 2026-12-24 in: the test game 2852 passed, `just lint`, `just test`
41, `just rust-test` 1784, the thirteen builds, `just boot` 654 and one golden, A Blurred Line
661. The last commits after them are the names test's exceptions and that golden.

**The golden**, `vampires-dawn-tradan-under-the-tree`: 61 pixels, the flowers at the edge a tick
before. Tradan's package is 18 bytes longer and its arrival loses one tick more; one tick
later the screen is the old golden, pixel by pixel.

The-advocate, the ports and the book: branch `calandria-own34` in each, for this task,
[`the-battles-item-list-opens-at-the-top`](the-battles-item-list-opens-at-the-top.md) and
[`msu-data-seek-does-not-forget-where-the-effects-left-the-port`](msu-data-seek-does-not-forget-where-the-effects-left-the-port.md).
When merging, `just install advocate`.

### 2026-12-24, hornero: On main

the-advocate `edfaf04d`, ports `66fea7ff`, docs `829092b`. The branches had main whole, so what Calandria ran is what is on main; I read the runtime's changes, and looked at the captures and at the golden that moves.

### 2026-12-25, hornero: delivered

In the builds to play: the-advocate 3baefc0e6, the ports 78c9753e.
