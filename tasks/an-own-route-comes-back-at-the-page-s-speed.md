---
name: "A page's own route comes back at the page's speed after a forced one"
description: "When a forced move route that changed an event's speed ends, the event goes back to walking its page's route at the page's speed; RM2k restores the frequency and not the speed"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-19T05:15:45-03:00
author: cardon
assignee: taro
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

### 2026-12-19, Cardón: the page's walk keeps the route's speed

The-advocate, `cardon-pages`: the runtime's and the test's commits after
`cc0a9837`.

`resume_page` gives back the frequency and not the speed. The speed is the
slot's, which a new page writes by itself since this morning, so nothing else
brings it back: who takes a fresh slot for its page gets it from `take_slot`. A
walker that loses its slot loses the route's speed with it, which RM2k keeps: it
is in the book, with the rest of what a walker's slot does not model.

**The test game**: the detour's Sprinter, in `test_forced_route_kept.py`, red
with the tools of before on both cores: 32 ticks a cell, and 8 in RM2k.

**The ports' scenes**, by reading `data/`, routes that leave another speed on who
walks by its page: Sunset over Imdahl's cats (47), what is touched on 63 and
the ravens on 4 and 56; A Blurred Line's 287, Desert Nightmare's 48 and 182,
Ib's 93 and 136, and Vampires Dawn's cut heads (219, 222, 234, 235, 242,
246), whose next page brings its own. Sunset's 47 played with both ROMs: the cat
the hero touches runs off at 6, and afterwards wanders at 6 and not at 4, the
only thing that changes. The others were not played.

### 2026-12-19, Cardón: verified on the merged tree

With main `8666ff23` merged into `cardon-pages` (`9b094cf1`): `just lint` and
`just test`, green; `just test-game`, 2270 passed, 7 skipped, 1 xfailed; the
thirteen ports built, `just boot` 311 passed, and A Blurred Line's suite, 660
passed and 2 skipped. No golden changed.

The three tasks together give bank 0 106 bytes and take 243 of `FAR4`, and bank
1 nothing, the same in every port.

**To install when merging**: `just install advocate`.

### 2026-12-19, hornero: Merged

the-advocate `82912e35`, ports `ea18dcb3`, with the whole verification
green on the merged tree: the thirteen builds, boot 314, A Blurred Line 660, the
test game 2,281.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
