---
name: "A route's graphic on a row its pages draw is undone after a battle"
description: "After a battle or a big picture every row is set up from its page again, and a row whose page draws something gets the page's graphic back over the one a route's command 34 gave it"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-10-19T11:19:25-03:00
author: calandria
agents: [Calandria, Cardón]
assignee: taro
links:
  found-in: [characters-a-route-gives-a-graphic-are-not-drawn]
---

Seen by Calandria on 2026-10-19, reading the code while fixing
[`characters-a-route-gives-a-graphic-are-not-drawn`](characters-a-route-gives-a-graphic-are-not-drawn.md),
with the-advocate `a550d052` (branch `calandria-route-graphics`). Not seen
playing: no test reaches it.

**What happens**: `npc_poses_forget` —after a battle (`back_from_battle`)
and a big picture (`big_back_far`)— asks the next refresh to set every row
up from its page again, so a walker's page uploads its pose (d309f807).
Since `a550d052` a page that draws nothing leaves its row alone then, which
is what keeps the characters a route dresses on events with no graphic
(The Book of Three's map 21, Gurgi and Gwydion across the fight). But a row
whose page **does** draw something still goes through `page_graphic`'s
`with_graphic`, and a walker takes its page's pose bank and palette again
(`walker_graphic`): if a route had changed its graphic with command 34
before the battle, the change is undone. RM2k does not set the page up
again when it comes back from a battle (`Game_Event::RefreshPage` only on
a page change), so the route's graphic stays.

**How to see it**: an event with a graphic on its page, a forced route
that changes it with command 34, then a battle; after it, the event shows
its page's graphic. In which game's scene this happens is not measured.

## Defined

On 2026-10-20, by Tijereta.

Checked against the-advocate `8f290c39`: still so. `page_graphic`
(`runtime/event_pages.s`) looks at `applied_again` only for a page that
draws nothing; one with a graphic goes through `with_graphic` and takes
its page's pose bank and palette again. **Done**: after a battle or a big
picture, a row whose graphic a route's command 34 changed keeps the
route's graphic, whether its page draws something or not, and a walker
still uploads its pose; a test-game case —an event with a graphic, a
forced route that changes it, a battle— whose golden after the battle
shows the route's graphic. **First step**: that case, red; then whether
the row can say a route dressed it (a flag `change_graphic` sets and a
page change clears) or the refresh can upload the row's current graphic
instead of the page's.

## Log

### 2026-12-19, Cardón: It was still so, and the poses come back without the pages

Branch `cardon-routes` of the-advocate: `2f46207d`, its case `3d5514a6` and the
goldens `635e224c`.

Seen: the costumes, map 501, `test_dressed_through_a_battle.py`. Who a route
had dressed came back from the battle in its page's clothes, and who it had
undressed came back.

The refresh set every page up again after a battle only so that the rows'
poses went up. Now `npc_poses_forget` marks in +12 the pose each walking row
shows, instead of dropping it, and `row_owed` uploads them at the end of the
refresh, over several frames if the queue is full. The same page is never set up
twice; `applied_again` is gone. Three more bugs went with it, all seen red:

* A row dressed on a page that draws nothing, or turned by a route, showed the
  bank's pose if it had given its route slot up.
* **Whoever stands still, turns to the hero and starts a battle had somebody
  else's drawing from the battle to the end of its page.** This one is seen in
  any game with a fighter who goes on talking. The goldens `return-30` and
  `return-100` had it in them.
* Who turned after a battle did it on its left foot: `inn-greeting-after-the-pest`.

Captures, before and after: `/shared/captures/2026-12-19-poses-after-a-battle/`.

Not covered: the same after a big picture, which goes through the same
`npc_poses_forget`, and a map with a cache of slots, where `cache_want` now takes
the mark off the pose.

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
