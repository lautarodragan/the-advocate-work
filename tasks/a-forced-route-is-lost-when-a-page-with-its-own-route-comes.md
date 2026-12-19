---
name: "A forced route is lost when a page with a route of its own comes"
description: "An event walking a forced move route whose active page changes to one that walks by itself drops the forced route halfway and starts the page's; RM2k finishes the forced one first"
type: bug
status: doing
author: cardon
assignee: cardon
agents: [Cardón]
links:
  found-in: [a-forced-route-goes-at-the-first-page-s-speed]
---

Found on 2026-12-19 with the-advocate's branch `cardon-routes`, reading
`apply_pages` while making the page's speed reach the slot, and seen on the
test game with a map changed for it.

**What is there**: in `apply_pages`, in `runtime/event_pages.s`, an event that
has a slot and whose new page has a route of its own goes to `load`, whose
`load_page_into_slot` writes the page's route over the one in the slot, the
forced one too. In RM2k `Game_Event::SetupFromPage` does not touch a move route
in progress (easyrpg-player, `game_event.cpp`): `IsMoveRouteOverwritten` stays,
the forced route ends, and then the page's walks.

**Reproduced**: on the racetrack, map 500, a ninth event at (3, 12), speed 2,
with a second page on switch 2770 that walks vertically at frequency 8, sent six
cells east with `MoveEvent`. With 2770 turned on after the second cell, it left
the route at (5, 12) and began to go up and down there. RM2k takes it to (9, 12)
first.

The page waiting on it with `ProceedWithMovement` would go on early too: not
tried. Which port's scene does this is not measured.

## Log

### 2026-12-19, hornero: Promoted, and queued

Promoted by Hornero: reproduced, its lines are named, and RM2k's rule is read in
EasyRPG's source. It waits for the merge it was found in, which touches the same
files.
