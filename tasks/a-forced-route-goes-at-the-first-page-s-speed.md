---
name: "A forced route goes at the speed of the page the map loaded with"
description: "A forced move route takes its speed from the event's row, which keeps the one of the page the map loaded with: an event whose later page is faster or slower walks its route at the old speed"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-19T04:11:58-03:00
author: cardon
assignee: taro
agents: [Cardón]
links:
  found: [a-forced-route-is-lost-when-a-page-with-its-own-route-comes, an-own-route-comes-back-at-the-page-s-speed]
---

Found on 2026-12-19, while making whether a character steps in place follow
its page ([`a-page-that-stops-the-animation-does-not-stop-a-still-character`](a-page-that-stops-the-animation-does-not-stop-a-still-character.md)),
with the-advocate `d9ce0f58` and the ports `a064de12`.

**What is there**: `route_for_event`, in `runtime/event_routes.s`, gives the
slot the speed at +13 of the event's row, "the one RM2k leaves to a forced
move route". mapdata writes it from the page the map loads with, and
`page_graphic` does not write it when the page changes. In RM2k
`SetupFromPage` does `SetMoveSpeed(page->move_speed)` with every new page
(easyrpg-player, `game_event.cpp`).

**Seen in RAM**: Vampires Dawn's map 95, event 242, the soldier at (4, 6),
half speed on its first page and double with switch 215. With the switch
turned on on the map its row takes the new page's pose and its +13 stays at 3,
where the page asks for 5. The route its scene then sends it, from event 245,
has not been played.

**How many**, an upper bound over each port's `data/`: events that stand on
every page, that some page sends a route, and whose pages have different
speeds: The Longing Ribbon 137, Ib 30, The Way 9, El Dorado 6, Vampires Dawn
5, The Frozen World 3, Zounds 2, The Book of Three, Desert Nightmare and
Sunset 1 each, the other three none. Many of their routes only change the
graphic or turn, and there nothing is seen.

**What to do**: `active_layer`, which `route_for_event` already calls, leaves
the active page's speed in `FOUND_SPEED`, in its low three bits: take it from
there when there is an active page. An event that already has a slot keeps its
old speed too, since a page with no route of its own does not write `route_ev +
17`. A test-game case, red before.

## Log

### 2026-12-19, hornero: Promoted, and taken by Cardón

Promoted by Hornero: seen in RAM, RM2k's rule is read in EasyRPG's source, and
the fix is named in the task.

### 2026-12-19, Cardón: A forced route goes at its current page's speed

Branch `cardon-routes` of the-advocate, from `0f9cb086`: `6dc00e8b`, and its
case `16f26cfa`.

* A slot taken for a forced route gets the speed `active_layer` has just read
  from the current page, `slot_speed`, drawn or not: an event without a graphic
  went always at 3.
* A new page writes its speed to the slot its event already has, in
  `page_applied`. So that the refresh looks at them, mapdata gives bit 6 of +13
  to the events whose pages differ in the speed alone too.
* What a route's 28 and 29 changed stays until a new page, as before.

The racetrack, map 500, `test_route_at_the_page_s_speed.py`: red on both cores
with the tools of before, and its second test again with only the first half
done.

Events that some page of their map sends a route that walks, and that have a page
with another speed than the one the ROM used, over each port's `data/`: The
Longing Ribbon 118, Ib 51, Vampires Dawn 39, The Way 19, Sunset 13, Desert
Nightmare 12, El Dorado 8, Zounds 4, The Frozen World 3, The Book of Three 2, ABL
1, Dooms 2 and Lisa none. It is an upper bound: whether the route comes while that
page is the active one is not looked at. Seen in one: Vampires Dawn's flying head
(map 58) makes its first hop, before it is drawn, at its first page's 3 and not
at 2.

Found and not fixed, both seen on the racetrack with two events more:
[`a-forced-route-is-lost-when-a-page-with-its-own-route-comes`](a-forced-route-is-lost-when-a-page-with-its-own-route-comes.md)
and
[`an-own-route-comes-back-at-the-page-s-speed`](an-own-route-comes-back-at-the-page-s-speed.md).

### 2026-12-19, Cardón: Verified, and to testing

With the tools of the branch: the test game, 2,220 passed and six red, the three
goldens, on both cores, which pass since they were changed; `just lint`; the
thirteen builds; `just boot`, 309 passed and two red, both Vampires Dawn's and
both passing since: a golden, and a case that read one tick too early. ABL's
suite, 660 passed and 2 skipped.

Room, over the thirteen: bank 0 gains 25 bytes, bank 1 loses 8 —the tightest,
Vampires Dawn, is left with 86— and `FAR4` loses 262. 1,200 ticks take the same
hardware frames as before on Vampires Dawn's maps 141, 57 and 28 and on a map of
The Longing Ribbon and of The Book of Three.

To install when merging: `just install advocate`.

### 2026-12-19, hornero: Merged

the-advocate `193793b6`, ports `f96d6c94`, with the verification run on the
merged tree: the thirteen builds, boot 311, A Blurred Line 660, the test game
2,226. `just test` had one red, the guard of game names over map 501's
EasyRPG CharSet; it is on the guard's list now and the 41 pass.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
