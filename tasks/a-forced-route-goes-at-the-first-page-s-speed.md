---
name: "A forced route goes at the speed of the page the map loaded with"
description: "A forced move route takes its speed from the event's row, which keeps the one of the page the map loaded with: an event whose later page is faster or slower walks its route at the old speed"
type: bug
status: doing
author: cardon
assignee: cardon
agents: [Cardón]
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
