---
name: "A page's own route comes back at the page's speed after a forced one"
description: "When a forced move route that changed an event's speed ends, the event goes back to walking its page's route at the page's speed; RM2k restores the frequency and not the speed"
type: bug
status: doing
author: cardon
assignee: cardon
agents: [Cardón]
links:
  found-in: [a-forced-route-goes-at-the-first-page-s-speed]
---

Found on 2026-12-19 with the-advocate's branch `cardon-routes`, on the test
game with a map changed for it.

**What is there**: `resume_page`, in `runtime/event_routes.s`, gives the slot
back the page's frequency and its speed, `route_ev + 28` and `+ 29`. RM2k's
`Game_Character::CancelMoveRoute` (easyrpg-player, `game_character.cpp`) puts
back `original_move_frequency` and leaves the speed, which stays as the route's
28 and 29 left it until a new page sets it. An event whose page has no route of
its own does it right already: the test game's `test_route_at_the_page_s_speed.py`
looks at it.

**Reproduced**: on the racetrack, map 500, an eighth event that walks
vertically at speed 2, sent `speed up, speed up, right, left`. Before it a cell
took it 32 ticks, and after it 32 again. At the speed 4 the route left, RM2k
takes 8.

Which port's scene does this is not measured.

## Log

### 2026-12-19, hornero: Promoted, and queued

Promoted by Hornero: reproduced, its lines are named, and RM2k's rule is read in
EasyRPG's source. It waits for the merge it was found in, which touches the same
files.
