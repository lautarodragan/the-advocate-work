---
name: "A forced route is lost when a page with a route of its own comes"
description: "An event walking a forced move route whose active page changes to one that walks by itself drops the forced route halfway and starts the page's; RM2k finishes the forced one first"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-19T05:15:45-03:00
author: cardon
assignee: taro
agents: [Cardón]
links:
  found-in: [a-forced-route-goes-at-the-first-page-s-speed]
  found: [a-new-page-without-a-route-leaves-the-forced-one-its-frequency, a-page-s-route-skips-what-blocks-it-after-a-forced-one, an-event-left-with-no-page-goes-on-with-its-forced-route, a-parallel-page-that-changes-its-own-page-goes-on-to-its-wait]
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

### 2026-12-19, Cardón: the page waits for the forced route

The-advocate, `cardon-pages`, from `193793b6`: `e7c5092d` and its test
`cc0a9837`.

`page_into_slot`, in `FAR4`, puts the page's route where `resume_page` takes it
from, and says whether a forced one walks: then nothing else starts. As RM2k's
`SetupFromPage`, the page gives at once its speed, its animation type and its
frequency. `ProceedWithMovement` waits, since `any_routes` asks the slot for a
forced route and it is still there; before, it went on early.

**It was wider than the report**:

* a page that turns a switch on and sends the event on the same tick lost the
  whole route, because here the refresh comes a tick later. RM2k has the new page
  first, so the route's frequency stands: the rule is that a route that has given
  no command yet keeps its own;
* on a map with more walkers than slots, a route forced on one without a slot
  was dropped by the next refresh, with no page changing.

**A forced route that is not dropped cannot hang here**: what blocks it is
skipped, always, which is the divergence "A blocked step in a forced route";
RM2k would wait. So no `ProceedWithMovement` waits longer than its route takes.

**The test game**: the detour, map 530, `test_forced_route_kept.py`. Three tests
red with the tools of before on both cores; the fourth, that a route that has
ended gives way at once, guards the other side. And with the rule of the same
tick taken out, its test is red. bsnes caught a slot read before being written.

#### The ports' scenes

`data/` read for a `MoveEvent` with a switch or a variable, on the same tick or
before the wait for it, that gives its event a page that walks or spins. They
are in Desert Nightmare (the monsters that catch the hero, and some ten more),
El Dorado (map 5), Sunset over Imdahl (34), The Longing Ribbon (33), The Way
(17, 38, 44) and Vampires Dawn (85, 104, 105, 113, 164, 171, 222, 252, 289,
294). What another event's page does meanwhile cannot be read that way.

Played with the ROM of before and of after, each event's cell and slot tick by
tick, and the two that change looked at:

* **El Dorado, map 5**: the ship takes the hero up. He did not rise at all: the
  first route was dropped and the next ones went one over another.

  ![El Dorado](images/a-forced-route-is-lost-when-a-page-with-its-own-route-comes/el-dorado-the-hero-rises-to-the-ufo.png)
* **Vampires Dawn, map 222**: the king's crown flies up and comes down spinning,
  55 commands that were dropped whole; the scene takes 216 ticks more and goes
  on as before. The battle in front of it was won by writing RAM.

  ![Vampires Dawn](images/a-forced-route-is-lost-when-a-page-with-its-own-route-comes/vampires-dawn-the-king-s-crown.png)
* **Vampires Dawn, map 171**: a skeleton that rises starts to chase nine ticks
  later. It walks a step first that RM2k would not let it, before this too: the
  draft `a-parallel-page-that-changes-its-own-page-goes-on-to-its-wait`.
* Sunset's fight on 34, the dog on The Longing Ribbon's 33, with A tapped fast,
  and Desert Nightmare's 182: the same, tick by tick.
* Desert Nightmare's 21 was played up to its save, and not to the monster's
  catch: the route and the page it gets have the same drawing, so nothing is
  seen to change, by reading.

The captures, in `/shared/captures/2026-12-19-pages-under-a-forced-route/`.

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
